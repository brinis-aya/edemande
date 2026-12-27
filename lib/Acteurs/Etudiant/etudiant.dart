import 'package:edemande/CustomWidgets/custom_card.dart';
import 'package:edemande/CustomWidgets/custom_snackbar.dart';
import 'package:edemande/Data/ai.dart';
import 'package:edemande/Data/demandes.dart';
import 'package:edemande/Data/documents.dart';
import 'package:edemande/Data/save_file.dart';
import 'package:edemande/Localization/labels.dart';
import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class Etudiant extends StatelessWidget {
  const Etudiant({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final store = DemandeStore.instance;

    return RolePage(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showDialog(
          context: context,
          builder: (_) => const NewRequestDialog(),
        ),
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.primaryDark,
        icon: const Icon(Icons.add),
        label: Text(t.newRequest),
      ),
      children: (context) {
        final mine = store.mine();
        int count(bool Function(Demande) f) => mine.where(f).length;
        return [
          PageHeader(
            title: t.helloUser(
              store.user?.name ?? '',
            ), // null for one frame while signing out
            subtitle: t.studentSubtitle,
          ),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              StatCard(
                label: t.statTotal,
                value: mine.length,
                icon: Icons.folder_open,
                color: AppColors.primary,
              ),
              StatCard(
                label: t.statInProgress,
                value: count((d) => d.stage.index < Stage.ready.index),
                icon: Icons.hourglass_top,
                color: AppColors.inProgress,
              ),
              StatCard(
                label: t.statReady,
                value: count((d) => d.stage == Stage.ready),
                icon: Icons.check_circle_outline,
                color: AppColors.success,
              ),
              StatCard(
                label: t.statRejected,
                value: count((d) => d.stage == Stage.rejected),
                icon: Icons.cancel_outlined,
                color: AppColors.danger,
              ),
            ],
          ),
          const SizedBox(height: 32),
          Text(
            t.myRequests,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.titlesText,
            ),
          ),
          const SizedBox(height: 12),
          if (mine.isEmpty && !store.loading)
            EmptyState(icon: Icons.inbox_outlined, text: t.noRequests)
          else
            for (final d in mine)
              RequestCard(
                demande: d,
                actions: [
                  // Only requests signed since dates are kept have a public record for the QR code.
                  if (kIsWeb && d.stage == Stage.ready && d.signedAt != null)
                    FilledButton.tonalIcon(
                      onPressed: () {
                        final lang = Localizations.localeOf(
                          context,
                        ).languageCode;
                        final html = certificateHtml(
                          d,
                          t,
                          lang,
                          verifyUrl(Uri.base, d.id),
                        );
                        if (!openHtml(html)) {
                          CustomSnackBar.show(context, t.popupBlocked);
                        }
                      },
                      icon: const Icon(Icons.description_outlined, size: 18),
                      label: Text(t.viewCertificate),
                    ),
                ],
              ),
        ];
      },
    );
  }
}

/// New request form, with an optional Gemini helper that fills it from a
/// plain-language description of the need.
class NewRequestDialog extends StatefulWidget {
  const NewRequestDialog({super.key});

  @override
  State<NewRequestDialog> createState() => _NewRequestDialogState();
}

class _NewRequestDialogState extends State<NewRequestDialog> {
  var _type = RequestType.scolarite;
  final _motif = TextEditingController();
  final _need = TextEditingController();
  bool _aiBusy = false, _sending = false;
  String? _aiNote;

  @override
  void dispose() {
    _motif.dispose();
    _need.dispose();
    super.dispose();
  }

  Future<void> _askAi() async {
    if (_need.text.trim().isEmpty) return;
    final t = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    setState(() => _aiBusy = true);
    try {
      final s = await AiAssistant.suggest(_need.text, lang);
      setState(() {
        _type = s.type;
        _motif.text = s.motif;
        _aiNote = _need.text.trim();
      });
    } catch (_) {
      if (mounted) CustomSnackBar.show(context, t.aiUnavailable);
    } finally {
      if (mounted) setState(() => _aiBusy = false);
    }
  }

  Future<void> _send() async {
    final t = AppLocalizations.of(context)!;
    setState(() => _sending = true);
    try {
      await DemandeStore.instance.create(_type, _motif.text, aiNote: _aiNote);
      if (!mounted) return;
      Navigator.pop(context);
      CustomSnackBar.show(context, t.requestSent);
    } catch (e) {
      if (mounted) {
        setState(() => _sending = false);
        CustomSnackBar.show(context, t.genericError('$e'));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(t.newRequest),
      content: SizedBox(
        width: 460,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.auto_awesome,
                          color: AppColors.pending,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          t.aiAssistant,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _need,
                      maxLength: 300,
                      maxLines: 2,
                      decoration: InputDecoration(
                        hintText: t.aiNeedHint,
                        filled: true,
                        fillColor: AppColors.surface,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: FilledButton.tonalIcon(
                        onPressed: _aiBusy ? null : _askAi,
                        icon: _aiBusy
                            ? const SizedBox.square(
                                dimension: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.auto_awesome, size: 18),
                        label: Text(t.aiFill),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<RequestType>(
                key: ValueKey(_type), // rebuild when the AI changes the value
                initialValue: _type,
                decoration: InputDecoration(
                  labelText: t.requestType,
                  border: const OutlineInputBorder(),
                ),
                items: [
                  for (final r in RequestType.values)
                    DropdownMenuItem(
                      value: r,
                      child: Row(
                        children: [
                          Icon(r.icon, size: 20, color: AppColors.primary),
                          const SizedBox(width: 10),
                          Text(r.label(t)),
                        ],
                      ),
                    ),
                ],
                onChanged: (v) => setState(() => _type = v!),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _motif,
                maxLength: 120,
                decoration: InputDecoration(
                  labelText: t.motif,
                  border: const OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(t.cancel),
        ),
        FilledButton(onPressed: _sending ? null : _send, child: Text(t.submit)),
      ],
    );
  }
}
