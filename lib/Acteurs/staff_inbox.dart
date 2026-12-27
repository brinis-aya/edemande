import 'package:edemande/CustomWidgets/custom_card.dart';
import 'package:edemande/CustomWidgets/custom_snackbar.dart';
import 'package:edemande/CustomWidgets/stats_panel.dart';
import 'package:edemande/Data/ai.dart';
import 'package:edemande/Data/demandes.dart';
import 'package:edemande/Data/documents.dart';
import 'package:edemande/Data/save_file.dart';
import 'package:edemande/Localization/labels.dart';
import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

enum _View { todo, history, stats }

/// Shared page for Assistante, Chef de service and Vice-doyen: the requests
/// waiting at this role's stage, plus the ones it already handled.
class StaffInbox extends StatefulWidget {
  final Role role;
  const StaffInbox({super.key, required this.role});

  @override
  State<StaffInbox> createState() => _StaffInboxState();
}

class _StaffInboxState extends State<StaffInbox> {
  var _view = _View.todo;
  final _search = TextEditingController();
  RequestType? _type;
  final _aiAdvice = <String, ({bool forward, String reason})>{};
  final _aiBusy = <String>{};

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _run(Future<void> Function() action, String done) async {
    try {
      await action();
      if (mounted) CustomSnackBar.show(context, done);
    } catch (e) {
      if (mounted) {
        CustomSnackBar.show(
          context,
          AppLocalizations.of(context)!.genericError('$e'),
        );
      }
    }
  }

  Future<void> _reject(Demande d) async {
    final t = AppLocalizations.of(context)!;
    // Pre-fill with the AI's reason when it advised rejecting.
    final advice = _aiAdvice[d.id];
    final reason = TextEditingController(
      text: advice != null && !advice.forward ? advice.reason : '',
    );
    final formKey = GlobalKey<FormState>();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(t.reject),
        content: SizedBox(
          width: 420,
          child: Form(
            key: formKey,
            child: TextFormField(
              controller: reason,
              autofocus: true,
              maxLength: 160,
              decoration: InputDecoration(
                labelText: t.rejectReason,
                border: const OutlineInputBorder(),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? t.fieldRequired : null,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(t.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.danger),
            onPressed: () {
              if (formKey.currentState!.validate()) Navigator.pop(ctx, true);
            },
            child: Text(t.reject),
          ),
        ],
      ),
    );
    if (ok == true && mounted) {
      await _run(
        () => DemandeStore.instance.reject(d, reason.text),
        t.requestRejected,
      );
    }
    reason.dispose();
  }

  Future<void> _askAi(Demande d) async {
    final t = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    setState(() => _aiBusy.add(d.id));
    try {
      final r = await AiAssistant.review(d, widget.role, lang);
      if (mounted) setState(() => _aiAdvice[d.id] = r);
    } catch (_) {
      if (mounted) CustomSnackBar.show(context, t.aiUnavailable);
    } finally {
      if (mounted) setState(() => _aiBusy.remove(d.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final store = DemandeStore.instance;
    final isSigner = widget.role == Role.viceDoyen;

    return RolePage(
      children: (context) {
        final todo = atStage(store.all, widget.role.stage!);
        final handled = handledBy(store.all, widget.role);
        final shown = _view == _View.history ? handled : todo;
        final list = search(shown, _search.text, _type);
        return [
          PageHeader(
            title: t.helloUser(
              store.user?.name ?? '',
            ), // null for one frame while signing out
            subtitle: t.staffSubtitle,
          ),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              StatCard(
                label: t.statToProcess,
                value: todo.length,
                icon: Icons.pending_actions,
                color: AppColors.pending,
              ),
              StatCard(
                label: t.statHandled,
                value: handled.length,
                icon: Icons.task_alt,
                color: AppColors.success,
              ),
            ],
          ),
          const SizedBox(height: 28),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SegmentedButton<_View>(
              segments: [
                ButtonSegment(
                  value: _View.todo,
                  icon: const Icon(Icons.inbox),
                  label: Text('${t.toProcess} (${todo.length})'),
                ),
                ButtonSegment(
                  value: _View.history,
                  icon: const Icon(Icons.history),
                  label: Text(t.history),
                ),
                ButtonSegment(
                  value: _View.stats,
                  icon: const Icon(Icons.bar_chart),
                  label: Text(t.statistics),
                ),
              ],
              selected: {_view},
              onSelectionChanged: (s) => setState(() => _view = s.first),
            ),
          ),
          const SizedBox(height: 16),
          if (_view == _View.stats)
            StatsPanel(all: store.all)
          else ...[
            _filters(t, list),
            const SizedBox(height: 16),
          ],
          if (_view == _View.stats)
            const SizedBox.shrink()
          else if (list.isEmpty && !store.loading)
            EmptyState(
              icon: shown.isNotEmpty
                  ? Icons.search_off
                  : _view == _View.history
                  ? Icons.history
                  : Icons.celebration_outlined,
              text: shown.isNotEmpty
                  ? t.noMatch
                  : _view == _View.history
                  ? t.nothingHandled
                  : t.nothingToProcess,
            )
          else
            for (final d in list)
              RequestCard(
                demande: d,
                showStudent: true,
                aiAdvice: _aiAdvice[d.id],
                actions: _view == _View.history
                    ? const []
                    : [
                        TextButton.icon(
                          onPressed: _aiBusy.contains(d.id)
                              ? null
                              : () => _askAi(d),
                          icon: _aiBusy.contains(d.id)
                              ? const SizedBox.square(
                                  dimension: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.auto_awesome, size: 18),
                          label: Text(t.aiReview),
                        ),
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.danger,
                            side: const BorderSide(color: AppColors.danger),
                          ),
                          onPressed: () => _reject(d),
                          icon: const Icon(Icons.close, size: 18),
                          label: Text(t.reject),
                        ),
                        FilledButton.icon(
                          style: isSigner
                              ? FilledButton.styleFrom(
                                  backgroundColor: AppColors.success,
                                )
                              : null,
                          onPressed: () => _run(
                            () => store.approve(d),
                            isSigner ? t.requestSigned : t.requestForwarded,
                          ),
                          icon: Icon(
                            isSigner ? Icons.draw : Icons.arrow_forward,
                            size: 18,
                          ),
                          label: Text(isSigner ? t.sign : t.forward),
                        ),
                      ],
              ),
        ];
      },
    );
  }

  /// Search box, document filter and CSV export of what is listed.
  Widget _filters(AppLocalizations t, List<Demande> list) => Wrap(
    spacing: 12,
    runSpacing: 12,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      SizedBox(
        width: 320,
        child: TextField(
          controller: _search,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            isDense: true,
            prefixIcon: const Icon(Icons.search),
            hintText: t.searchHint,
            filled: true,
            fillColor: AppColors.surface,
            border: const OutlineInputBorder(),
          ),
        ),
      ),
      SizedBox(
        width: 260,
        child: DropdownButtonFormField<RequestType?>(
          initialValue: _type,
          isExpanded: true,
          decoration: const InputDecoration(
            isDense: true,
            filled: true,
            fillColor: AppColors.surface,
            border: OutlineInputBorder(),
          ),
          items: [
            DropdownMenuItem(value: null, child: Text(t.allTypes)),
            for (final r in RequestType.values)
              DropdownMenuItem(
                value: r,
                child: Text(r.label(t), overflow: TextOverflow.ellipsis),
              ),
          ],
          onChanged: (v) => setState(() => _type = v),
        ),
      ),
      if (kIsWeb)
        OutlinedButton.icon(
          onPressed: list.isEmpty
              ? null
              : () => saveText(
                  'edemande-${DateFormat('yyyy-MM-dd').format(DateTime.now())}.csv',
                  'text/csv;charset=utf-8',
                  requestsCsv(list, t),
                ),
          icon: const Icon(Icons.download, size: 18),
          label: Text(t.exportCsv),
        ),
    ],
  );
}
