// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get login => 'Connexion';

  @override
  String get signInToContinue => 'Connectez-vous pour continuer';

  @override
  String get email => 'Adresse e-mail';

  @override
  String get password => 'Mot de passe';

  @override
  String get forgotPassword => 'Mot de passe oublié ?';

  @override
  String get edemande => 'EDEMANDE';

  @override
  String get french => 'Français';

  @override
  String get english => 'Anglais';

  @override
  String get pageContent => 'Contenu de la page';

  @override
  String get responsable => 'Responsable';

  @override
  String get agent => 'Agent';

  @override
  String get demandeur => 'Demandeur';

  @override
  String get chooseYourRole => 'Choisissez votre rôle';
}
