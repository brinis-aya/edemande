import 'package:edemande/Data/demandes.dart';
import 'package:edemande/Localization/labels.dart';
import 'package:edemande/Localization/language_selector.dart';
import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Public page behind the QR code of a signed document: anyone can check that
/// eDemande issued it, without signing in.
class VerifyPage extends StatefulWidget {
  final String id;
  const VerifyPage({super.key, required this.id});

  @override
  State<VerifyPage> createState() => _VerifyPageState();
}

class _VerifyPageState extends State<VerifyPage> {
  late final _record = DemandeStore.verify(widget.id);

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Align(alignment: AlignmentDirectional.centerEnd, child: LanguageSelector()),
                  const SizedBox(height: 24),
                  Text(
                    t.verifyTitle,
                    style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.titlesText),
                  ),
                  const SizedBox(height: 20),
                  FutureBuilder(
                    future: _record,
                    builder: (context, snap) {
                      if (snap.connectionState != ConnectionState.done) {
                        return const Padding(
                          padding: EdgeInsets.all(32),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }
                      final r = snap.data;
                      final ok = r != null;
                      final color = ok ? AppColors.success : AppColors.danger;
                      return Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: color, width: 1.5),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(ok ? Icons.verified : Icons.gpp_maybe_outlined, color: color, size: 32),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (ok)
                                    Text(
                                      t.verifyGenuine,
                                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: color),
                                    ),
                                  if (ok) const SizedBox(height: 6),
                                  Text(
                                    ok
                                        ? t.verifyDetails(
                                            r.type.label(t),
                                            r.studentName,
                                            DateFormat.yMMMMd(lang).format(r.signedAt),
                                          )
                                        : snap.hasError
                                        ? t.genericError('${snap.error}')
                                        : t.verifyNotFound,
                                    style: const TextStyle(fontSize: 15, height: 1.4, color: AppColors.contentText),
                                  ),
                                  if (ok) ...[
                                    const SizedBox(height: 10),
                                    Text(t.certDemo, style: const TextStyle(fontSize: 13, color: AppColors.mutedText)),
                                  ],
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: TextButton.icon(
                      onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/', (_) => false),
                      icon: const Icon(Icons.home_outlined),
                      label: Text(t.goToApp),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
