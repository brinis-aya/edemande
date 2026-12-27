import 'package:edemande/CustomWidgets/custom_appbar.dart';
import 'package:edemande/Data/demandes.dart';
import 'package:edemande/Localization/labels.dart';
import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Signed-in page layout: app bar, then a centred, scrollable column that
/// rebuilds whenever the requests change.
class RolePage extends StatelessWidget {
  final List<Widget> Function(BuildContext) children;
  final Widget? floatingActionButton;

  const RolePage({super.key, required this.children, this.floatingActionButton});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: floatingActionButton,
      body: Column(
        children: [
          const CustomAppBar(),
          Expanded(
            child: ListenableBuilder(
              listenable: DemandeStore.instance,
              builder: (context, _) => SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 28, 20, 96),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 960),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (DemandeStore.instance.error != null)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: Text(
                              AppLocalizations.of(context)!
                                  .genericError('${DemandeStore.instance.error}'),
                              style: const TextStyle(color: AppColors.danger),
                            ),
                          ),
                        if (DemandeStore.instance.loading)
                          const LinearProgressIndicator(),
                        ...children(context),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PageHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  const PageHeader({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: const TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.w800,
          color: AppColors.titlesText,
        ),
      ),
      const SizedBox(height: 4),
      Text(subtitle, style: const TextStyle(color: AppColors.contentText)),
      const SizedBox(height: 24),
    ],
  );
}

class StatCard extends StatelessWidget {
  final String label;
  final int value;
  final IconData icon;
  final Color color;

  const StatCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) => Container(
    width: 200,
    padding: const EdgeInsets.all(16),
    decoration: _cardDecoration,
    child: Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color),
        ),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$value',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: AppColors.titlesText,
              ),
            ),
            Text(
              label,
              style: const TextStyle(fontSize: 13, color: AppColors.mutedText),
            ),
          ],
        ),
      ],
    ),
  );
}

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String text;
  const EmptyState({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 48),
    child: Column(
      children: [
        Icon(icon, size: 48, color: AppColors.mutedText),
        const SizedBox(height: 12),
        Text(text, style: const TextStyle(color: AppColors.mutedText)),
      ],
    ),
  );
}

class StageChip extends StatelessWidget {
  final Stage stage;
  const StageChip(this.stage, {super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      color: stage.color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      stage.label(AppLocalizations.of(context)!),
      style: TextStyle(
        color: stage.color,
        fontSize: 12,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

/// One request: type, dates, status, progress through the 4 steps,
/// and optional action buttons (for staff).
class RequestCard extends StatelessWidget {
  final Demande demande;
  final bool showStudent;
  final List<Widget> actions;
  final ({bool forward, String reason})? aiAdvice;

  const RequestCard({
    super.key,
    required this.demande,
    this.showStudent = false,
    this.actions = const [],
    this.aiAdvice,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final d = demande;
    final locale = Localizations.localeOf(context).languageCode;
    final date = DateFormat.yMMMd(locale).format(d.createdAt);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: _cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: AppColors.primary.withValues(alpha: 0.08),
                child: Icon(d.type.icon, color: AppColors.primary),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      d.type.label(t),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.titlesText,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      [
                        '\u2066#${d.ref}\u2069', // kept left to right inside Arabic text
                        if (showStudent) d.studentName,
                        t.submittedOn(date),
                      ].join('  ·  '),
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.mutedText,
                      ),
                    ),
                    if (d.motif.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(
                        '« ${d.motif} »',
                        style: const TextStyle(color: AppColors.contentText),
                      ),
                    ],
                    if (showStudent && d.aiNote != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        t.studentNeed(d.aiNote!),
                        style: const TextStyle(
                          fontSize: 13,
                          fontStyle: FontStyle.italic,
                          color: AppColors.mutedText,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              StageChip(d.stage),
            ],
          ),
          const SizedBox(height: 16),
          if (d.stage == Stage.rejected)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.danger.withValues(alpha: 0.07),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '${t.rejectedBecause(d.rejectedBy?.label(t) ?? '', d.rejectReason ?? '')}\n'
                '${t.rejectedOn(DateFormat.yMMMd(locale).format(d.updatedAt))}',
                style: const TextStyle(color: AppColors.danger, fontSize: 13, height: 1.4),
              ),
            )
          else
            _Progress(d),
          if (aiAdvice case final a?) ...[
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.accent.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.auto_awesome, size: 18, color: AppColors.pending),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '${a.forward ? t.aiSaysForward : t.aiSaysReject} ${a.reason}',
                      style: const TextStyle(fontSize: 13, color: AppColors.titlesText),
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (actions.isNotEmpty) ...[
            const SizedBox(height: 14),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: 8,
              runSpacing: 8,
              children: actions,
            ),
          ],
        ],
      ),
    );
  }
}

/// Four steps: submitted → checked (assistante) → validated (chef) → signed
/// (vice-doyen), each with the day it happened when known.
class _Progress extends StatelessWidget {
  final Demande demande;
  const _Progress(this.demande);

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final stage = demande.stage;
    final day = DateFormat.MMMd(Localizations.localeOf(context).languageCode);
    final dates = demande.stepDates;
    final labels = [t.stepSubmitted, t.stepChecked, t.stepValidated, t.stepSigned];
    // Steps done: "submitted" is always done, then one per stage passed.
    final done = stage.index + 1;
    return Row(
      children: [
        for (var i = 0; i < labels.length; i++)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 6,
                  margin: const EdgeInsetsDirectional.only(end: 4),
                  decoration: BoxDecoration(
                    color: i < done
                        ? (stage == Stage.ready
                              ? AppColors.success
                              : AppColors.primary)
                        : AppColors.textFieldOutline,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  labels[i],
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    color: i < done ? AppColors.titlesText : AppColors.mutedText,
                    fontWeight: i < done ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
                if (i < done && dates[i] != null)
                  Text(
                    day.format(dates[i]!),
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 11, color: AppColors.mutedText),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

final _cardDecoration = BoxDecoration(
  color: AppColors.cardBackground,
  borderRadius: BorderRadius.circular(16),
  border: Border.all(color: const Color(0xFFE6E9F0)),
  boxShadow: const [
    BoxShadow(color: AppColors.lightShadow, blurRadius: 12, offset: Offset(0, 4)),
  ],
);
