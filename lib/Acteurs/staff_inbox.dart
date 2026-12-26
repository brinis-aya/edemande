import 'package:edemande/CustomWidgets/custom_card.dart';
import 'package:edemande/CustomWidgets/custom_snackbar.dart';
import 'package:edemande/Data/ai.dart';
import 'package:edemande/Data/demandes.dart';
import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

/// Shared page for Assistante, Chef de service and Vice-doyen: the requests
/// waiting at this role's stage, plus the ones it already handled.
class StaffInbox extends StatefulWidget {
  final Role role;
  const StaffInbox({super.key, required this.role});

  @override
  State<StaffInbox> createState() => _StaffInboxState();
}

class _StaffInboxState extends State<StaffInbox> {
  bool _showHistory = false;
  final _aiAdvice = <String, ({bool forward, String reason})>{};
  final _aiBusy = <String>{};

  Future<void> _run(Future<void> Function() action, String done) async {
    try {
      await action();
      if (mounted) CustomSnackBar.show(context, done);
    } catch (e) {
      if (mounted) {
        CustomSnackBar.show(context, AppLocalizations.of(context)!.genericError('$e'));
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
      await _run(() => DemandeStore.instance.reject(d, reason.text), t.requestRejected);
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
        final list = _showHistory ? handled : todo;
        return [
          PageHeader(
            title: t.helloUser(store.user!.name),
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
          Align(
            alignment: Alignment.centerLeft,
            child: SegmentedButton<bool>(
              segments: [
                ButtonSegment(
                  value: false,
                  icon: const Icon(Icons.inbox),
                  label: Text('${t.toProcess} (${todo.length})'),
                ),
                ButtonSegment(
                  value: true,
                  icon: const Icon(Icons.history),
                  label: Text(t.history),
                ),
              ],
              selected: {_showHistory},
              onSelectionChanged: (s) => setState(() => _showHistory = s.first),
            ),
          ),
          const SizedBox(height: 16),
          if (list.isEmpty && !store.loading)
            EmptyState(
              icon: _showHistory ? Icons.history : Icons.celebration_outlined,
              text: _showHistory ? t.nothingHandled : t.nothingToProcess,
            )
          else
            for (final d in list)
              RequestCard(
                demande: d,
                showStudent: true,
                aiAdvice: _aiAdvice[d.id],
                actions: _showHistory
                    ? const []
                    : [
                        TextButton.icon(
                          onPressed: _aiBusy.contains(d.id) ? null : () => _askAi(d),
                          icon: _aiBusy.contains(d.id)
                              ? const SizedBox.square(
                                  dimension: 16,
                                  child: CircularProgressIndicator(strokeWidth: 2),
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
}
