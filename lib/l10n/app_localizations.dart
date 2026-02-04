import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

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
    Locale('en'),
    Locale('fr'),
  ];

  ///
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  ///
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue'**
  String get signInToContinue;

  ///
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  ///
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  ///
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPassword;

  ///
  ///
  /// In en, this message translates to:
  /// **'EDEMANDE'**
  String get edemande;

  ///
  ///
  /// In en, this message translates to:
  /// **'French'**
  String get french;

  ///
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  ///
  ///
  /// In en, this message translates to:
  /// **'page Content'**
  String get pageContent;

  ///
  ///
  /// In en, this message translates to:
  /// **'Responsible'**
  String get responsable;

  ///
  ///
  /// In en, this message translates to:
  /// **'Agent'**
  String get agent;

  ///
  ///
  /// In en, this message translates to:
  /// **'Requester'**
  String get demandeur;

  ///
  ///
  /// In en, this message translates to:
  /// **'Choose your role'**
  String get chooseYourRole;

  ///
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  ///
  ///
  /// In en, this message translates to:
  /// **'Incorrect password'**
  String get incorrectPassword;

  ///
  ///
  /// In en, this message translates to:
  /// **'You are not authorized as'**
  String get notAuthorized;

  ///
  ///
  /// In en, this message translates to:
  /// **'Matricule not found'**
  String get matriculeNotFound;

  ///
  ///
  /// In en, this message translates to:
  /// **'Please fill all fields'**
  String get fillAllFields;

  ///
  ///
  /// In en, this message translates to:
  /// **'You have reached the maximum number of attempts. Try again in'**
  String get maxAttemptsRetry;

  ///
  ///
  /// In en, this message translates to:
  /// **'You have reached the maximum number of attempts. Try again in 15 minutes.'**
  String get maxAttemptsRetry15;

  ///
  ///
  /// In en, this message translates to:
  /// **'Student ID'**
  String get matricule;

  /// Prompt asking the user to enter their email to complete account
  ///
  /// In en, this message translates to:
  /// **'Enter your email to complete your account'**
  String get enterEmailToCompleteAccount;

  /// Message shown when registration fails
  ///
  /// In en, this message translates to:
  /// **'Error during registration'**
  String get registrationError;

  /// Message shown when the email format or domain is incorrect
  ///
  /// In en, this message translates to:
  /// **'Invalid email. Use an authorized domain.'**
  String get invalidEmail;

  /// Prompt asking the user to input their email
  ///
  /// In en, this message translates to:
  /// **'Please enter your email'**
  String get enterYourEmail;

  ///
  ///
  /// In en, this message translates to:
  /// **'Complete your account'**
  String get completeYourAccount;

  ///
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// Button or menu item text to log out of the account
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  ///
  ///
  /// In en, this message translates to:
  /// **'New Request'**
  String get newRequest;

  ///
  ///
  /// In en, this message translates to:
  /// **'Document Request'**
  String get documentRequest;

  ///
  ///
  /// In en, this message translates to:
  /// **'Appointment Request'**
  String get appointmentRequest;

  ///
  ///
  /// In en, this message translates to:
  /// **'View Requests'**
  String get viewRequests;

  ///
  ///
  /// In en, this message translates to:
  /// **'View Document Request'**
  String get viewDocumentRequest;

  ///
  ///
  /// In en, this message translates to:
  /// **'View Appointment Request'**
  String get viewAppointmentRequest;

  ///
  ///
  /// In en, this message translates to:
  /// **'You can choose to request a document or schedule an appointment with the vice dean'**
  String get chooseDocumentOrOppointment;

  ///
  ///
  /// In en, this message translates to:
  /// **'Other document'**
  String get otherDocument;

  ///
  ///
  /// In en, this message translates to:
  /// **'Select the type of document'**
  String get selectDocumentType;

  ///
  ///
  /// In en, this message translates to:
  /// **'Choose the document you want to request'**
  String get chooseRequestedDocument;

  ///
  ///
  /// In en, this message translates to:
  /// **'You can benefit from one priority request every 3 months.'**
  String get priorityEveryMonths;

  ///
  ///
  /// In en, this message translates to:
  /// **'Student card'**
  String get studentCard;

  ///
  ///
  /// In en, this message translates to:
  /// **'Enrollment certificate'**
  String get enrollmentCertificate;

  ///
  ///
  /// In en, this message translates to:
  /// **'Certificate of good conduct'**
  String get goodConductCertificate;

  ///
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  ///
  ///
  /// In en, this message translates to:
  /// **'Prioritize'**
  String get prioritize;

  /// No description provided for @selectAppointmentDate.
  ///
  /// In en, this message translates to:
  /// **'Select an appointment date'**
  String get selectAppointmentDate;

  /// No description provided for @chooseAppointmentDate.
  ///
  /// In en, this message translates to:
  /// **'Choose a date for your appointment'**
  String get chooseAppointmentDate;

  ///
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get saturday;

  ///
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get sunday;

  ///
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get monday;

  ///
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get tuesday;

  ///
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get wednesday;

  ///
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get thursday;

  ///
  ///
  /// In en, this message translates to:
  /// **'AM'**
  String get am;

  ///
  ///
  /// In en, this message translates to:
  /// **'PM'**
  String get pm;

  ///
  ///
  /// In en, this message translates to:
  /// **'Request Management'**
  String get requestManagement;

  ///
  ///
  /// In en, this message translates to:
  /// **'Update request statuses'**
  String get updateRequestStatus;

  ///
  ///
  /// In en, this message translates to:
  /// **'Create on-site request'**
  String get createRequestsOnSite;

  ///
  ///
  /// In en, this message translates to:
  /// **'Update on-site requests'**
  String get viewRequestsOnSite;

  ///
  ///
  /// In en, this message translates to:
  /// **'View requests finalized this month'**
  String get viewRequestsFinalizedThisMonth;

  ///
  ///
  /// In en, this message translates to:
  /// **'Student Management'**
  String get studentManagement;

  ///
  ///
  /// In en, this message translates to:
  /// **'Manage student accounts'**
  String get manageStudentAccounts;

  ///
  ///
  /// In en, this message translates to:
  /// **'Appointment Management'**
  String get appointmentManagement;

  ///
  ///
  /// In en, this message translates to:
  /// **'Manage appointment sessions'**
  String get manageAppointmentSessions;

  ///
  ///
  /// In en, this message translates to:
  /// **'Manage appointment sessions'**
  String get titleManageAppointmentSessions;

  ///
  ///
  /// In en, this message translates to:
  /// **'Select the available time slots for each day'**
  String get descSelectAvailableSlots;

  ///
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  ///
  ///
  /// In en, this message translates to:
  /// **'Here you can change the status of requests and send the ready documents by email'**
  String get changeRequestStatesAndSendDocuments;

  ///
  ///
  /// In en, this message translates to:
  /// **'Requester'**
  String get requester;

  ///
  ///
  /// In en, this message translates to:
  /// **'Request type'**
  String get requestType;

  ///
  ///
  /// In en, this message translates to:
  /// **'Date and time of the request start'**
  String get requestDateTime;

  ///
  ///
  /// In en, this message translates to:
  /// **'Date and time of request end'**
  String get requestEndDateTime;

  ///
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get priority;

  ///
  ///
  /// In en, this message translates to:
  /// **'Estimated duration'**
  String get estimatedDuration;

  ///
  ///
  /// In en, this message translates to:
  /// **'Request status'**
  String get requestStatus;

  ///
  ///
  /// In en, this message translates to:
  /// **'Send document'**
  String get sendDocument;

  ///
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get etat_recue;

  ///
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get etat_en_cours;

  ///
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get etat_rejetee;

  ///
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get etat_terminee;

  ///
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get etat_envoyee;

  ///
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get priorite_oui;

  ///
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get priorite_non;

  ///
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @updateOnSiteRequests.
  ///
  /// In en, this message translates to:
  /// **'Update On-Site Requests'**
  String get updateOnSiteRequests;

  /// No description provided for @updateOrSendRequestsDescription.
  ///
  /// In en, this message translates to:
  /// **'Here you can update the status of requests or send completed requests.'**
  String get updateOrSendRequestsDescription;

  /// No description provided for @manageStudentAccountsTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage Student Accounts'**
  String get manageStudentAccountsTitle;

  /// No description provided for @addStudentsBatch.
  ///
  /// In en, this message translates to:
  /// **'Add a group of students:'**
  String get addStudentsBatch;

  /// No description provided for @uploadFile.
  ///
  /// In en, this message translates to:
  /// **'Upload an Excel file'**
  String get uploadFile;

  /// No description provided for @pickExcelFirst.
  ///
  /// In en, this message translates to:
  /// **'Please select an Excel file first'**
  String get pickExcelFirst;

  /// No description provided for @noValidIdsFound.
  ///
  /// In en, this message translates to:
  /// **'No valid student IDs found'**
  String get noValidIdsFound;

  /// No description provided for @studentsFound.
  ///
  /// In en, this message translates to:
  /// **'Students found: {count}'**
  String studentsFound(Object count);

  /// No description provided for @excelReadError.
  ///
  /// In en, this message translates to:
  /// **'Error reading the Excel file'**
  String get excelReadError;

  /// No description provided for @addSingleStudent.
  ///
  /// In en, this message translates to:
  /// **'Add a student:'**
  String get addSingleStudent;

  /// No description provided for @enterStudentId.
  ///
  /// In en, this message translates to:
  /// **'Enter student ID'**
  String get enterStudentId;

  /// No description provided for @removeStudentsBatch.
  ///
  /// In en, this message translates to:
  /// **'Remove a group of students:'**
  String get removeStudentsBatch;

  /// No description provided for @studentsReadyToRemove.
  ///
  /// In en, this message translates to:
  /// **'Students ready to be removed: {count}'**
  String studentsReadyToRemove(Object count);

  /// No description provided for @removeSingleStudent.
  ///
  /// In en, this message translates to:
  /// **'Remove a student:'**
  String get removeSingleStudent;

  /// No description provided for @searchStudent.
  ///
  /// In en, this message translates to:
  /// **'Search for a student:'**
  String get searchStudent;

  ///
  ///
  /// In en, this message translates to:
  /// **'Send prepared request'**
  String get sendPreparedRequest;

  ///
  ///
  /// In en, this message translates to:
  /// **'You must upload the document here'**
  String get uploadDocumentInstruction;

  ///
  ///
  /// In en, this message translates to:
  /// **'Upload the document'**
  String get uploadDocumentHint;

  ///
  ///
  /// In en, this message translates to:
  /// **'Please pick a pdf file first'**
  String get pickFileFirst;

  ///
  ///
  /// In en, this message translates to:
  /// **'Create on-site request'**
  String get createOnSiteRequestTitle;

  ///
  ///
  /// In en, this message translates to:
  /// **'Here you can create an urgent request for a student'**
  String get createUrgentRequestDescription;

  ///
  ///
  /// In en, this message translates to:
  /// **'View finalized requests this month'**
  String get viewFinalizedRequestsThisMonthTitle;

  ///
  ///
  /// In en, this message translates to:
  /// **'Here you can see the requests you completed this month'**
  String get viewFinalizedRequestsDescription;

  ///
  ///
  /// In en, this message translates to:
  /// **'Manage time estimation'**
  String get manageTimeEstimation;

  ///
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get hours;

  ///
  ///
  /// In en, this message translates to:
  /// **'Here you can view all the document requests you have made'**
  String get viewAllDocumentRequestsDescription;

  ///
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get day;

  ///
  ///
  /// In en, this message translates to:
  /// **'Time period'**
  String get timePeriod;

  ///
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  ///
  ///
  /// In en, this message translates to:
  /// **'Here you can view all the appointments you have previously requested'**
  String get viewAllAppointmentsDescription;

  ///
  ///
  /// In en, this message translates to:
  /// **'Download the report'**
  String get downloadReport;

  ///
  ///
  /// In en, this message translates to:
  /// **'Monthly_Report.xlsx'**
  String get monthlyReportFileName;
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
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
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
