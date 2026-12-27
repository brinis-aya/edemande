// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get login => 'Login';

  @override
  String get signInToContinue => 'Sign in to continue';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get forgotPassword => 'Forgot Password?';

  @override
  String get edemande => 'EDEMANDE';

  @override
  String get french => 'French';

  @override
  String get english => 'English';

  @override
  String get appTagline => 'Your university paperwork, online.';

  @override
  String get appPitch1 => 'Request your certificates in a few clicks';

  @override
  String get appPitch2 => 'Follow every step in real time';

  @override
  String get appPitch3 => 'No more queues at the office';

  @override
  String demoAccounts(String password) {
    return 'Demo accounts (password: $password)';
  }

  @override
  String get demoNotice => 'Powered by Firebase and Gemini AI.';

  @override
  String get enterEmailFirst => 'Enter your e-mail first.';

  @override
  String get resetSent => 'Password reset e-mail sent.';

  @override
  String get noAccount => 'No account yet?';

  @override
  String get createAccount => 'Create an account';

  @override
  String get signupSubtitle => 'Students: register to request your documents.';

  @override
  String get fullName => 'Full name';

  @override
  String get badCredentials => 'Wrong e-mail or password.';

  @override
  String get emailInUse => 'This e-mail is already used.';

  @override
  String get weakPassword => 'Password: at least 6 characters.';

  @override
  String get tooManyRequests => 'Too many attempts. Try again later.';

  @override
  String genericError(String code) {
    return 'Something went wrong ($code).';
  }

  @override
  String get aiAssistant => 'AI assistant';

  @override
  String get aiNeedHint =>
      'Describe your need, e.g. \"I need a paper for my visa\"';

  @override
  String get aiFill => 'Fill with AI';

  @override
  String get aiUnavailable => 'The AI assistant is unavailable right now.';

  @override
  String get aiReview => 'AI review';

  @override
  String get aiSaysForward => 'AI suggests forwarding:';

  @override
  String get aiSaysReject => 'AI suggests rejecting:';

  @override
  String studentNeed(String text) {
    return 'Student\'s words: $text';
  }

  @override
  String get fieldRequired => 'Required';

  @override
  String get logout => 'Log out';

  @override
  String get roleEtudiant => 'Student';

  @override
  String get roleAssistante => 'Assistant';

  @override
  String get roleChefService => 'Head of department';

  @override
  String get roleViceDoyen => 'Vice-dean';

  @override
  String get typeScolarite => 'Certificate of enrolment';

  @override
  String get typeReleveNotes => 'Transcript of records';

  @override
  String get typeReussite => 'Pass certificate';

  @override
  String get typeStage => 'Internship agreement';

  @override
  String get typeCarte => 'Student card duplicate';

  @override
  String get stageAssistante => 'With the assistant';

  @override
  String get stageChefService => 'With the head of department';

  @override
  String get stageViceDoyen => 'Awaiting vice-dean signature';

  @override
  String get stageReady => 'Ready to collect';

  @override
  String get stageRejected => 'Rejected';

  @override
  String get stepSubmitted => 'Submitted';

  @override
  String get stepChecked => 'Checked';

  @override
  String get stepValidated => 'Validated';

  @override
  String get stepSigned => 'Signed';

  @override
  String helloUser(String name) {
    return 'Hello, $name';
  }

  @override
  String get studentSubtitle =>
      'Request your documents and follow their progress.';

  @override
  String get staffSubtitle => 'Requests waiting for your decision.';

  @override
  String get newRequest => 'New request';

  @override
  String get requestType => 'Document type';

  @override
  String get motif => 'Reason (optional)';

  @override
  String get submit => 'Submit';

  @override
  String get cancel => 'Cancel';

  @override
  String get myRequests => 'My requests';

  @override
  String get noRequests => 'No requests yet. Create your first one!';

  @override
  String get statTotal => 'Total';

  @override
  String get statInProgress => 'In progress';

  @override
  String get statReady => 'Ready';

  @override
  String get statRejected => 'Rejected';

  @override
  String get statToProcess => 'To process';

  @override
  String get statHandled => 'Handled';

  @override
  String get toProcess => 'To process';

  @override
  String get history => 'History';

  @override
  String get nothingToProcess => 'Nothing left to process. Well done!';

  @override
  String get nothingHandled => 'You have not handled any request yet.';

  @override
  String get forward => 'Forward';

  @override
  String get sign => 'Sign';

  @override
  String get reject => 'Reject';

  @override
  String get rejectReason => 'Reason for rejection';

  @override
  String get requestSent => 'Request sent';

  @override
  String get requestForwarded => 'Request forwarded';

  @override
  String get requestSigned => 'Request signed: the student can collect it';

  @override
  String get requestRejected => 'Request rejected';

  @override
  String submittedOn(String date) {
    return 'Submitted on $date';
  }

  @override
  String rejectedBecause(String role, String reason) {
    return 'Rejected by $role: $reason';
  }

  @override
  String get recaptchaNotice =>
      'This site is protected by reCAPTCHA. Google\'s Privacy Policy and Terms of Service apply.';

  @override
  String rejectedOn(String date) {
    return 'Rejected on $date';
  }

  @override
  String get viewCertificate => 'View the certificate';

  @override
  String get popupBlocked =>
      'Your browser blocked the new tab. Allow pop-ups for this site, then try again.';

  @override
  String certIssuedTo(String name) {
    return 'Issued to $name';
  }

  @override
  String certReason(String motif) {
    return 'Reason: $motif';
  }

  @override
  String certRef(String ref) {
    return 'Reference $ref';
  }

  @override
  String certRequested(String date) {
    return 'Requested on $date';
  }

  @override
  String certSigned(String date) {
    return 'Signed by the vice-dean on $date';
  }

  @override
  String get certScan =>
      'Scan this code to check that the document is genuine.';

  @override
  String get certDemo =>
      'Demo document made with eDemande. It has no official value.';

  @override
  String get certPrintButton => 'Print or save as PDF';

  @override
  String get verifyTitle => 'Document check';

  @override
  String get verifyGenuine => 'Genuine document';

  @override
  String verifyDetails(String type, String name, String date) {
    return '$type, issued to $name, signed on $date.';
  }

  @override
  String get verifyNotFound =>
      'No signed document matches this link. The link may be incomplete, or the document was not issued by eDemande.';

  @override
  String get goToApp => 'Open eDemande';

  @override
  String get searchHint => 'Name, reference or reason';

  @override
  String get allTypes => 'All documents';

  @override
  String get exportCsv => 'Export (CSV)';

  @override
  String get csvHeader =>
      'Reference,Student,Document,Reason,Status,Submitted,Signed,Reason for rejection';

  @override
  String get noMatch => 'No request matches this search.';

  @override
  String get statistics => 'Statistics';

  @override
  String get statsByType => 'Requests by document';

  @override
  String get statsByStage => 'Where requests are now';

  @override
  String statsMeanDays(String days) {
    return 'On average, a signed request took $days days from submission to signature.';
  }

  @override
  String get statsUnderADay =>
      'On average, a request is signed less than a day after it is submitted.';

  @override
  String get statsNoSigned =>
      'No request has been signed since dates are recorded.';

  @override
  String statsRejectRate(String percent) {
    return '$percent of decided requests were rejected.';
  }

  @override
  String get arabic => 'Arabic';
}
