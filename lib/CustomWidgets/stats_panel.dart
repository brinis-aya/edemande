import 'package:edemande/Data/demandes.dart';
import 'package:edemande/Localization/labels.dart';
import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Counts by document and by stage as bars (one colour, value written next
/// to each bar), then the mean time to signature and the rejection rate.
class StatsPanel extends StatelessWidget {
  final List<Demande> all;
  const StatsPanel({super.key, required this.all});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    final byType = countBy(all, (d) => d.type);
    final byStage = countBy(all, (d) => d.stage);
    final mean = meanDaysToSign(all);
    final rejected = byStage[Stage.rejected] ?? 0;
    final decided = (byStage[Stage.ready] ?? 0) + rejected;
    const text = TextStyle(
      fontSize: 15,
      height: 1.4,
      color: AppColors.contentText,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Bars(
          title: t.statsByType,
          rows: [
            for (final r in RequestType.values) (r.label(t), byType[r] ?? 0),
          ],
        ),
        const SizedBox(height: 16),
        _Bars(
          title: t.statsByStage,
          rows: [for (final s in Stage.values) (s.label(t), byStage[s] ?? 0)],
        ),
        const SizedBox(height: 20),
        Text(
          mean == null
              ? t.statsNoSigned
              : mean < 1
              ? t.statsUnderADay
              : t.statsMeanDays(NumberFormat('0.#', lang).format(mean)),
          style: text,
        ),
        if (decided > 0) ...[
          const SizedBox(height: 6),
          Text(
            t.statsRejectRate(
              NumberFormat.percentPattern(lang).format(rejected / decided),
            ),
            style: text,
          ),
        ],
      ],
    );
  }
}

class _Bars extends StatelessWidget {
  final String title;
  final List<(String, int)> rows;
  const _Bars({required this.title, required this.rows});

  @override
  Widget build(BuildContext context) {
    final most = rows.fold(0, (m, r) => r.$2 > m ? r.$2 : m);
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE6E9F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.titlesText,
            ),
          ),
          const SizedBox(height: 14),
          for (final (label, n) in rows)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  SizedBox(
                    width: 190,
                    child: Text(
                      label,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: AppColors.contentText),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: FractionallySizedBox(
                        widthFactor: most == 0 ? 0 : n / most,
                        child: Container(
                          height: 12,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 36,
                    child: Text(
                      '$n',
                      textAlign: TextAlign.end,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: AppColors.titlesText,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
