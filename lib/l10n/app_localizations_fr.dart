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
  String get appTagline => 'Vos démarches universitaires, en ligne.';

  @override
  String get appPitch1 => 'Demandez vos attestations en quelques clics';

  @override
  String get appPitch2 => 'Suivez chaque étape en temps réel';

  @override
  String get appPitch3 => 'Fini les files d\'attente au bureau';

  @override
  String demoAccounts(String password) {
    return 'Comptes de démo (mot de passe : $password)';
  }

  @override
  String get demoNotice => 'Propulsé par Firebase et l\'IA Gemini.';

  @override
  String get enterEmailFirst => 'Saisissez d\'abord votre e-mail.';

  @override
  String get resetSent => 'E-mail de réinitialisation envoyé.';

  @override
  String get noAccount => 'Pas encore de compte ?';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get signupSubtitle =>
      'Étudiants : inscrivez-vous pour demander vos documents.';

  @override
  String get fullName => 'Nom complet';

  @override
  String get badCredentials => 'E-mail ou mot de passe incorrect.';

  @override
  String get emailInUse => 'Cet e-mail est déjà utilisé.';

  @override
  String get weakPassword => 'Mot de passe : 6 caractères minimum.';

  @override
  String get tooManyRequests => 'Trop de tentatives. Réessayez plus tard.';

  @override
  String genericError(String code) {
    return 'Une erreur est survenue ($code).';
  }

  @override
  String get aiAssistant => 'Assistant IA';

  @override
  String get aiNeedHint =>
      'Décrivez votre besoin, ex. « il me faut un papier pour mon visa »';

  @override
  String get aiFill => 'Remplir avec l\'IA';

  @override
  String get aiUnavailable =>
      'L\'assistant IA est indisponible pour le moment.';

  @override
  String get aiReview => 'Avis IA';

  @override
  String get aiSaysForward => 'L\'IA suggère de transmettre :';

  @override
  String get aiSaysReject => 'L\'IA suggère de rejeter :';

  @override
  String studentNeed(String text) {
    return 'Besoin exprimé : $text';
  }

  @override
  String get fieldRequired => 'Champ requis';

  @override
  String get logout => 'Déconnexion';

  @override
  String get roleEtudiant => 'Étudiant';

  @override
  String get roleAssistante => 'Assistante';

  @override
  String get roleChefService => 'Chef de service';

  @override
  String get roleViceDoyen => 'Vice-doyen';

  @override
  String get typeScolarite => 'Certificat de scolarité';

  @override
  String get typeReleveNotes => 'Relevé de notes';

  @override
  String get typeReussite => 'Attestation de réussite';

  @override
  String get typeStage => 'Convention de stage';

  @override
  String get typeCarte => 'Duplicata de carte étudiant';

  @override
  String get stageAssistante => 'Chez l\'assistante';

  @override
  String get stageChefService => 'Chez le chef de service';

  @override
  String get stageViceDoyen => 'En attente de signature';

  @override
  String get stageReady => 'Prête à retirer';

  @override
  String get stageRejected => 'Rejetée';

  @override
  String get stepSubmitted => 'Déposée';

  @override
  String get stepChecked => 'Vérifiée';

  @override
  String get stepValidated => 'Validée';

  @override
  String get stepSigned => 'Signée';

  @override
  String helloUser(String name) {
    return 'Bonjour, $name';
  }

  @override
  String get studentSubtitle =>
      'Demandez vos documents et suivez leur avancement.';

  @override
  String get staffSubtitle => 'Demandes en attente de votre décision.';

  @override
  String get newRequest => 'Nouvelle demande';

  @override
  String get requestType => 'Type de document';

  @override
  String get motif => 'Motif (facultatif)';

  @override
  String get submit => 'Envoyer';

  @override
  String get cancel => 'Annuler';

  @override
  String get myRequests => 'Mes demandes';

  @override
  String get noRequests => 'Aucune demande pour le moment. Créez la première !';

  @override
  String get statTotal => 'Total';

  @override
  String get statInProgress => 'En cours';

  @override
  String get statReady => 'Prêtes';

  @override
  String get statRejected => 'Rejetées';

  @override
  String get statToProcess => 'À traiter';

  @override
  String get statHandled => 'Traitées';

  @override
  String get toProcess => 'À traiter';

  @override
  String get history => 'Historique';

  @override
  String get nothingToProcess => 'Plus rien à traiter. Bravo !';

  @override
  String get nothingHandled => 'Vous n\'avez encore traité aucune demande.';

  @override
  String get forward => 'Transmettre';

  @override
  String get sign => 'Signer';

  @override
  String get reject => 'Rejeter';

  @override
  String get rejectReason => 'Motif du rejet';

  @override
  String get requestSent => 'Demande envoyée';

  @override
  String get requestForwarded => 'Demande transmise';

  @override
  String get requestSigned => 'Demande signée : l\'étudiant peut la retirer';

  @override
  String get requestRejected => 'Demande rejetée';

  @override
  String submittedOn(String date) {
    return 'Déposée le $date';
  }

  @override
  String rejectedBecause(String role, String reason) {
    return 'Rejetée par $role : $reason';
  }
}
