import 'package:edemande/l10n/app_localizations.dart';

String localizedSlotLabel(String value, AppLocalizations l10n) {
  final parts = value.split('_');

  if (parts.length != 2) {
    return value; // fallback, avoids crash
  }

  final dayKey = parts[0];
  final periodKey = parts[1];

  final dayLabel = _localizedDay(dayKey, l10n);
  final periodLabel = _localizedPeriod(periodKey, l10n);

  return '$dayLabel $periodLabel';
}

String _localizedDay(String day, AppLocalizations l10n) {
  switch (day) {
    case 'saturday':
      return l10n.saturday;
    case 'sunday':
      return l10n.sunday;
    case 'monday':
      return l10n.monday;
    case 'tuesday':
      return l10n.tuesday;
    case 'wednesday':
      return l10n.wednesday;
    case 'thursday':
      return l10n.thursday;
    default:
      return day;
  }
}

String _localizedPeriod(String period, AppLocalizations l10n) {
  switch (period) {
    case 'am':
      return l10n.am;
    case 'pm':
      return l10n.pm;
    default:
      return period;
  }
}
