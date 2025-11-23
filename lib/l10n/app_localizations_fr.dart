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

  @override
  String get error => 'Erreur';

  @override
  String get incorrectPassword => 'Mot de passe incorrect';

  @override
  String get notAuthorized => 'Vous n\'êtes pas autorisé en tant que';

  @override
  String get matriculeNotFound => 'Matricule introuvable';

  @override
  String get fillAllFields => 'Veuillez remplir tous les champs';

  @override
  String get maxAttemptsRetry =>
      'Vous avez atteint le nombre maximum d\'essais. Réessayez dans';

  @override
  String get maxAttemptsRetry15 =>
      'Vous avez atteint le nombre maximum d\'essais. Réessayez dans 15 minutes.';

  @override
  String get matricule => 'Matricule';

  @override
  String get enterEmailToCompleteAccount =>
      'Entrez votre email pour compléter votre compte';

  @override
  String get registrationError => 'Erreur lors de l\'enregistrement';

  @override
  String get invalidEmail => 'Email non valide. Utilisez un domaine autorisé.';

  @override
  String get enterYourEmail => 'Veuillez entrer votre email';

  @override
  String get completeYourAccount => 'Complétez votre compte';

  @override
  String get submit => 'Soumettre';

  @override
  String get logout => 'Déconnexion';

  @override
  String get newRequest => 'Nouvelle demande';

  @override
  String get documentRequest => 'Demande de document';

  @override
  String get appointmentRequest => 'Demande de rendez-vous';

  @override
  String get viewRequests => 'Consulter demande';

  @override
  String get viewDocumentRequest => 'Consulter demande de document';

  @override
  String get viewAppointmentRequest => 'Consulter demande de rendez-vous';

  @override
  String get chooseDocumentOrOppointment =>
      'Vous pouvez choisir de demander un document ou de demander un rendez-vous avec le vice-doyen';

  @override
  String get otherDocument => 'Autre document';

  @override
  String get selectDocumentType => 'Sélectionnez le type de document';

  @override
  String get chooseRequestedDocument =>
      'Choisissez le document que vous souhaitez demander';

  @override
  String get priorityEveryMonths =>
      'Vous pouvez bénéficier d’une demande prioritaire tous les 3 mois.';

  @override
  String get studentCard => 'Carte étudiant';

  @override
  String get enrollmentCertificate => 'Attestation d’inscription';

  @override
  String get goodConductCertificate => 'Certificat de bonne conduite';

  @override
  String get other => 'Autre';

  @override
  String get prioritize => 'Prioriser';

  @override
  String get selectAppointmentDate => 'Sélectionnez une date de rendez-vous';

  @override
  String get chooseAppointmentDate =>
      'Choisissez une date pour votre rendez-vous';
}
