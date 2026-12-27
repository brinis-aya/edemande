import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @signInToContinue.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue'**
  String get signInToContinue;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPassword;

  /// No description provided for @edemande.
  ///
  /// In en, this message translates to:
  /// **'EDEMANDE'**
  String get edemande;

  /// No description provided for @french.
  ///
  /// In en, this message translates to:
  /// **'French'**
  String get french;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Your university paperwork, online.'**
  String get appTagline;

  /// No description provided for @appPitch1.
  ///
  /// In en, this message translates to:
  /// **'Request your certificates in a few clicks'**
  String get appPitch1;

  /// No description provided for @appPitch2.
  ///
  /// In en, this message translates to:
  /// **'Follow every step in real time'**
  String get appPitch2;

  /// No description provided for @appPitch3.
  ///
  /// In en, this message translates to:
  /// **'No more queues at the office'**
  String get appPitch3;

  /// No description provided for @demoAccounts.
  ///
  /// In en, this message translates to:
  /// **'Demo accounts (password: {password})'**
  String demoAccounts(String password);

  /// No description provided for @demoNotice.
  ///
  /// In en, this message translates to:
  /// **'Powered by Firebase and Gemini AI.'**
  String get demoNotice;

  /// No description provided for @enterEmailFirst.
  ///
  /// In en, this message translates to:
  /// **'Enter your e-mail first.'**
  String get enterEmailFirst;

  /// No description provided for @resetSent.
  ///
  /// In en, this message translates to:
  /// **'Password reset e-mail sent.'**
  String get resetSent;

  /// No description provided for @noAccount.
  ///
  /// In en, this message translates to:
  /// **'No account yet?'**
  String get noAccount;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get createAccount;

  /// No description provided for @signupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Students: register to request your documents.'**
  String get signupSubtitle;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @badCredentials.
  ///
  /// In en, this message translates to:
  /// **'Wrong e-mail or password.'**
  String get badCredentials;

  /// No description provided for @emailInUse.
  ///
  /// In en, this message translates to:
  /// **'This e-mail is already used.'**
  String get emailInUse;

  /// No description provided for @weakPassword.
  ///
  /// In en, this message translates to:
  /// **'Password: at least 6 characters.'**
  String get weakPassword;

  /// No description provided for @tooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Try again later.'**
  String get tooManyRequests;

  /// No description provided for @genericError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong ({code}).'**
  String genericError(String code);

  /// No description provided for @aiAssistant.
  ///
  /// In en, this message translates to:
  /// **'AI assistant'**
  String get aiAssistant;

  /// No description provided for @aiNeedHint.
  ///
  /// In en, this message translates to:
  /// **'Describe your need, e.g. \"I need a paper for my visa\"'**
  String get aiNeedHint;

  /// No description provided for @aiFill.
  ///
  /// In en, this message translates to:
  /// **'Fill with AI'**
  String get aiFill;

  /// No description provided for @aiUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The AI assistant is unavailable right now.'**
  String get aiUnavailable;

  /// No description provided for @aiReview.
  ///
  /// In en, this message translates to:
  /// **'AI review'**
  String get aiReview;

  /// No description provided for @aiSaysForward.
  ///
  /// In en, this message translates to:
  /// **'AI suggests forwarding:'**
  String get aiSaysForward;

  /// No description provided for @aiSaysReject.
  ///
  /// In en, this message translates to:
  /// **'AI suggests rejecting:'**
  String get aiSaysReject;

  /// No description provided for @studentNeed.
  ///
  /// In en, this message translates to:
  /// **'Student\'s words: {text}'**
  String studentNeed(String text);

  /// No description provided for @fieldRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get fieldRequired;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logout;

  /// No description provided for @roleEtudiant.
  ///
  /// In en, this message translates to:
  /// **'Student'**
  String get roleEtudiant;

  /// No description provided for @roleAssistante.
  ///
  /// In en, this message translates to:
  /// **'Assistant'**
  String get roleAssistante;

  /// No description provided for @roleChefService.
  ///
  /// In en, this message translates to:
  /// **'Head of department'**
  String get roleChefService;

  /// No description provided for @roleViceDoyen.
  ///
  /// In en, this message translates to:
  /// **'Vice-dean'**
  String get roleViceDoyen;

  /// No description provided for @typeScolarite.
  ///
  /// In en, this message translates to:
  /// **'Certificate of enrolment'**
  String get typeScolarite;

  /// No description provided for @typeReleveNotes.
  ///
  /// In en, this message translates to:
  /// **'Transcript of records'**
  String get typeReleveNotes;

  /// No description provided for @typeReussite.
  ///
  /// In en, this message translates to:
  /// **'Pass certificate'**
  String get typeReussite;

  /// No description provided for @typeStage.
  ///
  /// In en, this message translates to:
  /// **'Internship agreement'**
  String get typeStage;

  /// No description provided for @typeCarte.
  ///
  /// In en, this message translates to:
  /// **'Student card duplicate'**
  String get typeCarte;

  /// No description provided for @stageAssistante.
  ///
  /// In en, this message translates to:
  /// **'With the assistant'**
  String get stageAssistante;

  /// No description provided for @stageChefService.
  ///
  /// In en, this message translates to:
  /// **'With the head of department'**
  String get stageChefService;

  /// No description provided for @stageViceDoyen.
  ///
  /// In en, this message translates to:
  /// **'Awaiting vice-dean signature'**
  String get stageViceDoyen;

  /// No description provided for @stageReady.
  ///
  /// In en, this message translates to:
  /// **'Ready to collect'**
  String get stageReady;

  /// No description provided for @stageRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get stageRejected;

  /// No description provided for @stepSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get stepSubmitted;

  /// No description provided for @stepChecked.
  ///
  /// In en, this message translates to:
  /// **'Checked'**
  String get stepChecked;

  /// No description provided for @stepValidated.
  ///
  /// In en, this message translates to:
  /// **'Validated'**
  String get stepValidated;

  /// No description provided for @stepSigned.
  ///
  /// In en, this message translates to:
  /// **'Signed'**
  String get stepSigned;

  /// No description provided for @helloUser.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}'**
  String helloUser(String name);

  /// No description provided for @studentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Request your documents and follow their progress.'**
  String get studentSubtitle;

  /// No description provided for @staffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Requests waiting for your decision.'**
  String get staffSubtitle;

  /// No description provided for @newRequest.
  ///
  /// In en, this message translates to:
  /// **'New request'**
  String get newRequest;

  /// No description provided for @requestType.
  ///
  /// In en, this message translates to:
  /// **'Document type'**
  String get requestType;

  /// No description provided for @motif.
  ///
  /// In en, this message translates to:
  /// **'Reason (optional)'**
  String get motif;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @myRequests.
  ///
  /// In en, this message translates to:
  /// **'My requests'**
  String get myRequests;

  /// No description provided for @noRequests.
  ///
  /// In en, this message translates to:
  /// **'No requests yet. Create your first one!'**
  String get noRequests;

  /// No description provided for @statTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get statTotal;

  /// No description provided for @statInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get statInProgress;

  /// No description provided for @statReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get statReady;

  /// No description provided for @statRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get statRejected;

  /// No description provided for @statToProcess.
  ///
  /// In en, this message translates to:
  /// **'To process'**
  String get statToProcess;

  /// No description provided for @statHandled.
  ///
  /// In en, this message translates to:
  /// **'Handled'**
  String get statHandled;

  /// No description provided for @toProcess.
  ///
  /// In en, this message translates to:
  /// **'To process'**
  String get toProcess;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @nothingToProcess.
  ///
  /// In en, this message translates to:
  /// **'Nothing left to process. Well done!'**
  String get nothingToProcess;

  /// No description provided for @nothingHandled.
  ///
  /// In en, this message translates to:
  /// **'You have not handled any request yet.'**
  String get nothingHandled;

  /// No description provided for @forward.
  ///
  /// In en, this message translates to:
  /// **'Forward'**
  String get forward;

  /// No description provided for @sign.
  ///
  /// In en, this message translates to:
  /// **'Sign'**
  String get sign;

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

  /// No description provided for @rejectReason.
  ///
  /// In en, this message translates to:
  /// **'Reason for rejection'**
  String get rejectReason;

  /// No description provided for @requestSent.
  ///
  /// In en, this message translates to:
  /// **'Request sent'**
  String get requestSent;

  /// No description provided for @requestForwarded.
  ///
  /// In en, this message translates to:
  /// **'Request forwarded'**
  String get requestForwarded;

  /// No description provided for @requestSigned.
  ///
  /// In en, this message translates to:
  /// **'Request signed: the student can collect it'**
  String get requestSigned;

  /// No description provided for @requestRejected.
  ///
  /// In en, this message translates to:
  /// **'Request rejected'**
  String get requestRejected;

  /// No description provided for @submittedOn.
  ///
  /// In en, this message translates to:
  /// **'Submitted on {date}'**
  String submittedOn(String date);

  /// No description provided for @rejectedBecause.
  ///
  /// In en, this message translates to:
  /// **'Rejected by {role}: {reason}'**
  String rejectedBecause(String role, String reason);

  /// No description provided for @recaptchaNotice.
  ///
  /// In en, this message translates to:
  /// **'This site is protected by reCAPTCHA. Google\'s Privacy Policy and Terms of Service apply.'**
  String get recaptchaNotice;

  /// No description provided for @rejectedOn.
  ///
  /// In en, this message translates to:
  /// **'Rejected on {date}'**
  String rejectedOn(String date);

  /// No description provided for @viewCertificate.
  ///
  /// In en, this message translates to:
  /// **'View the certificate'**
  String get viewCertificate;

  /// No description provided for @popupBlocked.
  ///
  /// In en, this message translates to:
  /// **'Your browser blocked the new tab. Allow pop-ups for this site, then try again.'**
  String get popupBlocked;

  /// No description provided for @certIssuedTo.
  ///
  /// In en, this message translates to:
  /// **'Issued to {name}'**
  String certIssuedTo(String name);

  /// No description provided for @certReason.
  ///
  /// In en, this message translates to:
  /// **'Reason: {motif}'**
  String certReason(String motif);

  /// No description provided for @certRef.
  ///
  /// In en, this message translates to:
  /// **'Reference {ref}'**
  String certRef(String ref);

  /// No description provided for @certRequested.
  ///
  /// In en, this message translates to:
  /// **'Requested on {date}'**
  String certRequested(String date);

  /// No description provided for @certSigned.
  ///
  /// In en, this message translates to:
  /// **'Signed by the vice-dean on {date}'**
  String certSigned(String date);

  /// No description provided for @certScan.
  ///
  /// In en, this message translates to:
  /// **'Scan this code to check that the document is genuine.'**
  String get certScan;

  /// No description provided for @certDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo document made with eDemande. It has no official value.'**
  String get certDemo;

  /// No description provided for @certPrintButton.
  ///
  /// In en, this message translates to:
  /// **'Print or save as PDF'**
  String get certPrintButton;

  /// No description provided for @verifyTitle.
  ///
  /// In en, this message translates to:
  /// **'Document check'**
  String get verifyTitle;

  /// No description provided for @verifyGenuine.
  ///
  /// In en, this message translates to:
  /// **'Genuine document'**
  String get verifyGenuine;

  /// No description provided for @verifyDetails.
  ///
  /// In en, this message translates to:
  /// **'{type}, issued to {name}, signed on {date}.'**
  String verifyDetails(String type, String name, String date);

  /// No description provided for @verifyNotFound.
  ///
  /// In en, this message translates to:
  /// **'No signed document matches this link. The link may be incomplete, or the document was not issued by eDemande.'**
  String get verifyNotFound;

  /// No description provided for @goToApp.
  ///
  /// In en, this message translates to:
  /// **'Open eDemande'**
  String get goToApp;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Name, reference or reason'**
  String get searchHint;

  /// No description provided for @allTypes.
  ///
  /// In en, this message translates to:
  /// **'All documents'**
  String get allTypes;

  /// No description provided for @exportCsv.
  ///
  /// In en, this message translates to:
  /// **'Export (CSV)'**
  String get exportCsv;

  /// No description provided for @csvHeader.
  ///
  /// In en, this message translates to:
  /// **'Reference,Student,Document,Reason,Status,Submitted,Signed,Reason for rejection'**
  String get csvHeader;

  /// No description provided for @noMatch.
  ///
  /// In en, this message translates to:
  /// **'No request matches this search.'**
  String get noMatch;

  /// No description provided for @statistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statistics;

  /// No description provided for @statsByType.
  ///
  /// In en, this message translates to:
  /// **'Requests by document'**
  String get statsByType;

  /// No description provided for @statsByStage.
  ///
  /// In en, this message translates to:
  /// **'Where requests are now'**
  String get statsByStage;

  /// No description provided for @statsMeanDays.
  ///
  /// In en, this message translates to:
  /// **'On average, a signed request took {days} days from submission to signature.'**
  String statsMeanDays(String days);

  /// No description provided for @statsUnderADay.
  ///
  /// In en, this message translates to:
  /// **'On average, a request is signed less than a day after it is submitted.'**
  String get statsUnderADay;

  /// No description provided for @statsNoSigned.
  ///
  /// In en, this message translates to:
  /// **'No request has been signed since dates are recorded.'**
  String get statsNoSigned;

  /// No description provided for @statsRejectRate.
  ///
  /// In en, this message translates to:
  /// **'{percent} of decided requests were rejected.'**
  String statsRejectRate(String percent);

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
