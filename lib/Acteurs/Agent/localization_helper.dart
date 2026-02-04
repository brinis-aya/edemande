import 'package:edemande/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

class LocalizationHelper {
  /// Returns a map of value -> localized label
  static Map<String, String> getLocalizationMap(BuildContext context) {
    return {
      // Headers
      'demandeur': AppLocalizations.of(context)!.demandeur,
      'type de demande': AppLocalizations.of(context)!.requestType,
      'date et temps debut de demande': AppLocalizations.of(
        context,
      )!.requestDateTime,
      'date et temps fin de demande': AppLocalizations.of(
        context,
      )!.requestEndDateTime,
      'duree estimee': AppLocalizations.of(context)!.estimatedDuration,
      'etat de demande': AppLocalizations.of(context)!.requestStatus,
      'priorite': AppLocalizations.of(context)!.priority,

      // Row values
      'studentCard': AppLocalizations.of(context)!.studentCard,
      'enrollmentCertificate': AppLocalizations.of(
        context,
      )!.enrollmentCertificate,
      'goodConductCertificate': AppLocalizations.of(
        context,
      )!.goodConductCertificate,
      'oui': AppLocalizations.of(context)!.priorite_oui,
      'non': AppLocalizations.of(context)!.priorite_non,
      'recue': AppLocalizations.of(context)!.etat_recue,
      'en cour de traitement': AppLocalizations.of(context)!.etat_en_cours,
      'rejete': AppLocalizations.of(context)!.etat_rejetee,
      'termine': AppLocalizations.of(context)!.etat_terminee,
      'envoye': AppLocalizations.of(context)!.etat_envoyee,
    };
  }

  /// Returns localized headers from a list of keys
  static List<String> localizeHeaders(
    BuildContext context,
    List<String> headers,
  ) {
    final map = getLocalizationMap(context);
    return headers.map((h) => map[h] ?? h).toList();
  }

  /// Returns localized rows from a list of rows
  static List<List<String>> localizeRows(
    BuildContext context,
    List<List<String>> rows,
  ) {
    final map = getLocalizationMap(context);
    return rows.map((row) => row.map((v) => map[v] ?? v).toList()).toList();
  }
}
