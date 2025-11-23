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

  /// Button text for submitting a form or request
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
