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
  String get pageContent => 'page Content';

  @override
  String get responsable => 'Responsible';

  @override
  String get agent => 'Agent';

  @override
  String get demandeur => 'Requester';

  @override
  String get chooseYourRole => 'Choose your role';

  @override
  String get error => 'Error';

  @override
  String get incorrectPassword => 'Incorrect password';

  @override
  String get notAuthorized => 'You are not authorized as';

  @override
  String get matriculeNotFound => 'Matricule not found';

  @override
  String get fillAllFields => 'Please fill all fields';

  @override
  String get maxAttemptsRetry =>
      'You have reached the maximum number of attempts. Try again in';

  @override
  String get maxAttemptsRetry15 =>
      'You have reached the maximum number of attempts. Try again in 15 minutes.';

  @override
  String get matricule => 'Student ID';

  @override
  String get enterEmailToCompleteAccount =>
      'Enter your email to complete your account';

  @override
  String get registrationError => 'Error during registration';

  @override
  String get invalidEmail => 'Invalid email. Use an authorized domain.';

  @override
  String get enterYourEmail => 'Please enter your email';

  @override
  String get completeYourAccount => 'Complete your account';

  @override
  String get submit => 'Submit';

  @override
  String get logout => 'Logout';

  @override
  String get newRequest => 'New Request';

  @override
  String get documentRequest => 'Document Request';

  @override
  String get appointmentRequest => 'Appointment Request';

  @override
  String get viewRequests => 'View Requests';

  @override
  String get viewDocumentRequest => 'View Document Request';

  @override
  String get viewAppointmentRequest => 'View Appointment Request';

  @override
  String get chooseDocumentOrOppointment =>
      'You can choose to request a document or schedule an appointment with the vice dean';

  @override
  String get otherDocument => 'Other document';

  @override
  String get selectDocumentType => 'Select the type of document';

  @override
  String get chooseRequestedDocument =>
      'Choose the document you want to request';

  @override
  String get priorityEveryMonths =>
      'You can benefit from one priority request every 3 months.';

  @override
  String get studentCard => 'Student card';

  @override
  String get enrollmentCertificate => 'Enrollment certificate';

  @override
  String get goodConductCertificate => 'Certificate of good conduct';

  @override
  String get other => 'Other';

  @override
  String get prioritize => 'Prioritize';

  @override
  String get selectAppointmentDate => 'Select an appointment date';

  @override
  String get chooseAppointmentDate => 'Choose a date for your appointment';

  @override
  String get saturday => 'Saturday';

  @override
  String get sunday => 'Sunday';

  @override
  String get monday => 'Monday';

  @override
  String get tuesday => 'Tuesday';

  @override
  String get wednesday => 'Wednesday';

  @override
  String get thursday => 'Thursday';

  @override
  String get am => 'AM';

  @override
  String get pm => 'PM';

  @override
  String get requestManagement => 'Request Management';

  @override
  String get updateRequestStatus => 'Update request statuses';

  @override
  String get createRequestsOnSite => 'Create on-site request';

  @override
  String get viewRequestsOnSite => 'Update on-site requests';

  @override
  String get viewRequestsFinalizedThisMonth =>
      'View requests finalized this month';

  @override
  String get studentManagement => 'Student Management';

  @override
  String get manageStudentAccounts => 'Manage student accounts';

  @override
  String get appointmentManagement => 'Appointment Management';

  @override
  String get manageAppointmentSessions => 'Manage appointment sessions';

  @override
  String get titleManageAppointmentSessions => 'Manage appointment sessions';

  @override
  String get descSelectAvailableSlots =>
      'Select the available time slots for each day';

  @override
  String get send => 'Send';

  @override
  String get changeRequestStatesAndSendDocuments =>
      'Here you can change the status of requests and send the ready documents by email';

  @override
  String get requester => 'Requester';

  @override
  String get requestType => 'Request type';

  @override
  String get requestDateTime => 'Date and time of the request start';

  @override
  String get requestEndDateTime => 'Date and time of request end';

  @override
  String get priority => 'Priority';

  @override
  String get estimatedDuration => 'Estimated duration';

  @override
  String get requestStatus => 'Request status';

  @override
  String get sendDocument => 'Send document';

  @override
  String get etat_recue => 'Received';

  @override
  String get etat_en_cours => 'In progress';

  @override
  String get etat_rejetee => 'Rejected';

  @override
  String get etat_terminee => 'Completed';

  @override
  String get etat_envoyee => 'Sent';

  @override
  String get priorite_oui => 'Yes';

  @override
  String get priorite_non => 'No';

  @override
  String get search => 'Search';

  @override
  String get updateOnSiteRequests => 'Update On-Site Requests';

  @override
  String get updateOrSendRequestsDescription =>
      'Here you can update the status of requests or send completed requests.';

  @override
  String get manageStudentAccountsTitle => 'Manage Student Accounts';

  @override
  String get addStudentsBatch => 'Add a group of students:';

  @override
  String get uploadFile => 'Upload an Excel file';

  @override
  String get pickExcelFirst => 'Please select an Excel file first';

  @override
  String get noValidIdsFound => 'No valid student IDs found';

  @override
  String studentsFound(Object count) {
    return 'Students found: $count';
  }

  @override
  String get excelReadError => 'Error reading the Excel file';

  @override
  String get addSingleStudent => 'Add a student:';

  @override
  String get enterStudentId => 'Enter student ID';

  @override
  String get removeStudentsBatch => 'Remove a group of students:';

  @override
  String studentsReadyToRemove(Object count) {
    return 'Students ready to be removed: $count';
  }

  @override
  String get removeSingleStudent => 'Remove a student:';

  @override
  String get searchStudent => 'Search for a student:';

  @override
  String get sendPreparedRequest => 'Send prepared request';

  @override
  String get uploadDocumentInstruction => 'You must upload the document here';

  @override
  String get uploadDocumentHint => 'Upload the document';

  @override
  String get pickFileFirst => 'Please pick a pdf file first';

  @override
  String get createOnSiteRequestTitle => 'Create on-site request';

  @override
  String get createUrgentRequestDescription =>
      'Here you can create an urgent request for a student';

  @override
  String get viewFinalizedRequestsThisMonthTitle =>
      'View finalized requests this month';

  @override
  String get viewFinalizedRequestsDescription =>
      'Here you can see the requests you completed this month';

  @override
  String get manageTimeEstimation => 'Manage time estimation';

  @override
  String get hours => 'Hours';

  @override
  String get viewAllDocumentRequestsDescription =>
      'Here you can view all the document requests you have made';

  @override
  String get day => 'Day';

  @override
  String get timePeriod => 'Time period';

  @override
  String get date => 'Date';

  @override
  String get viewAllAppointmentsDescription =>
      'Here you can view all the appointments you have previously requested';

  @override
  String get downloadReport => 'Download the report';

  @override
  String get monthlyReportFileName => 'Monthly_Report.xlsx';
}
