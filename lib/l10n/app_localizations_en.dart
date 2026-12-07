// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Roshita';

  @override
  String get splashTagline => 'Your Smart Health Companion';

  @override
  String get comingSoon => 'This feature is coming soon.';

  @override
  String get somethingWentWrong => 'Something went wrong. Please try again.';

  @override
  String get retry => 'Retry';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get back => 'Back';

  @override
  String get onboardingOrganizedTitle => 'Your Healthcare, Organized';

  @override
  String get onboardingOrganizedBody =>
      'Easily manage and track all your prescriptions, clinical records, and medical schedules in one place';

  @override
  String get onboardingPrescriptionsTitle => 'Understand Your Prescriptions';

  @override
  String get onboardingPrescriptionsBody =>
      'No more confusing handwriting. Get clear dosage schedules, refill reminders, and verified pharmacy guidance.';

  @override
  String get illustrationVerified => 'Verified';

  @override
  String get illustrationDrugName => 'Amoxicillin';

  @override
  String get illustrationDrugStrength => '500 mg';

  @override
  String get illustrationDosage => '1 capsule  •  Twice daily (12h)';

  @override
  String get illustrationTakeWithFood => 'Take with food';

  @override
  String get illustrationFullGlass => 'Full glass water';

  @override
  String get selectYourRole => 'Select Your Role';

  @override
  String get rolePatient => 'Patient';

  @override
  String get rolePharmacist => 'Pharmacist';

  @override
  String get signUp => 'Sign Up';

  @override
  String get logIn => 'Log In';

  @override
  String get welcomeBack => 'Welcome Back';

  @override
  String get emailAddress => 'Email Address';

  @override
  String get emailHint => 'name@example.com';

  @override
  String get password => 'Password';

  @override
  String get passwordHint => 'Enter your password';

  @override
  String get rememberMe => 'Remember me';

  @override
  String get forgotPasswordLink => 'forgot password?';

  @override
  String get noAccountQuestion => 'Don\'t have an account?';

  @override
  String get haveAccountQuestion => 'Already have an account?';

  @override
  String get logInLink => 'Log In';

  @override
  String get joinRoshita => 'Join Roshita';

  @override
  String get fullName => 'Full Name';

  @override
  String get fullNameHint => 'Enter your full name';

  @override
  String get createPassword => 'Create Password';

  @override
  String get agreePrefix => 'I agree to Roshita\'s ';

  @override
  String get termsOfServices => 'Terms of Services';

  @override
  String get agreeAnd => ' and ';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get createAccount => 'Create Account';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get errorIncorrectPassword => 'Incorrect password. Please try again.';

  @override
  String get errorAccountNotFound =>
      'No account found with this email. Sign up to create a new account.';

  @override
  String get errorEmailRegistered =>
      'This email is already registered. Please log in instead.';

  @override
  String get errorInvalidEmail => 'Please enter a valid email address.';

  @override
  String get errorWeakPassword =>
      'Password must be at least 8 characters with an uppercase letter, a lowercase letter, a number and a symbol.';

  @override
  String get errorEmptyName => 'Please enter your full name.';

  @override
  String get errorEmptyPassword => 'Please enter your password.';

  @override
  String get errorTermsNotAccepted =>
      'Please accept the Terms of Services and Privacy Policy.';

  @override
  String get errorPasswordMismatch => 'Passwords do not match.';

  @override
  String get errorInvalidCode =>
      'The code is not valid. Please check it and try again.';

  @override
  String get accountRecovery => 'Account Recovery';

  @override
  String get forgotPasswordTitle => 'Forgot Password?';

  @override
  String get forgotPasswordBody =>
      'Enter your verified email and we will send you a link to choose a new password.';

  @override
  String get registeredEmailAddress => 'Registered Email Address';

  @override
  String get sendVerificationCode => 'Send Verification Code';

  @override
  String get checkYourEmail => 'Check Your Email';

  @override
  String get enterCodeSent => 'Enter the code sent to your Email';

  @override
  String get didntReceiveCode => 'Didn\'t receive code?';

  @override
  String get resendCode => 'Resend code';

  @override
  String resendIn(String time) {
    return 'Resend in $time';
  }

  @override
  String get codeResent => 'A new code was sent.';

  @override
  String get verificationCode => 'Verification code';

  @override
  String get createNewPassword => 'Create New Password';

  @override
  String get enterNewPassword => 'Enter your new password';

  @override
  String get newPassword => 'New Password';

  @override
  String get confirmNewPassword => 'Confirm New Password';

  @override
  String get resetPassword => 'Reset Password';

  @override
  String get passwordResetDone =>
      'Your password was reset. Log in with the new password.';

  @override
  String stepOf(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get aboutYouTitle => 'Tell us about you';

  @override
  String get aboutYouBody => 'Help us personalise your Experience';

  @override
  String get age => 'Age';

  @override
  String get increaseAge => 'Increase age';

  @override
  String get decreaseAge => 'Decrease age';

  @override
  String get gender => 'Gender';

  @override
  String get male => 'Male';

  @override
  String get female => 'Female';

  @override
  String get arePregnant => 'Are You Pregnant?';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get medicalConditionsTitle => 'Your Medical Conditions';

  @override
  String get medicalConditionsBody => 'Select any conditions you have';

  @override
  String get conditionDiabetes => 'Diabetes';

  @override
  String get conditionHypertension => 'Hypertension';

  @override
  String get conditionAsthma => 'Asthma';

  @override
  String get conditionKidneyDisease => 'Kidney Disease';

  @override
  String get conditionHeartDisease => 'Heart Disease';

  @override
  String get conditionThyroid => 'Thyroid';

  @override
  String get addOtherCondition => 'Add other condition';

  @override
  String get conditionName => 'Condition name';

  @override
  String get add => 'Add';

  @override
  String get cancel => 'Cancel';

  @override
  String get allergiesTitle => 'Any Allergies?';

  @override
  String get allergiesBody => 'Let us know about any medication allergies';

  @override
  String get searchOrAddAllergy => 'Search or add allergy...';

  @override
  String get currentMedicationsTitle => 'Your Current Medications';

  @override
  String get currentMedicationsBody =>
      'List the medications you currently take';

  @override
  String get searchOrAddMedication => 'Search or add medication...';

  @override
  String get finish => 'Finish';

  @override
  String get save => 'Save';

  @override
  String removeItem(String item) {
    return 'Remove $item';
  }

  @override
  String get goodMorning => 'Good Morning,';

  @override
  String get goodAfternoon => 'Good Afternoon,';

  @override
  String get goodEvening => 'Good Evening,';

  @override
  String greetingName(String name) {
    return '$name!';
  }

  @override
  String get takeCare => 'Take care, one step at a time';

  @override
  String get patientId => 'Patient ID';

  @override
  String get viewProfile => 'View Profile';

  @override
  String get todaysMedications => 'Today\'s Medications';

  @override
  String get seeAll => 'See All';

  @override
  String get taken => 'Taken';

  @override
  String get nextMedication => 'Next Medication';

  @override
  String get noUpcomingDose => 'No more doses today';

  @override
  String get lastTaken => 'Last Taken';

  @override
  String get morningDose => 'Morning dose';

  @override
  String todayAt(String time) {
    return 'Today at $time';
  }

  @override
  String get noDoseTakenYet => 'No dose taken yet';

  @override
  String get activePrescriptions => 'Active Prescriptions';

  @override
  String activePrescriptionsSummary(int prescriptions, int medications) {
    return '$prescriptions active prescriptions • $medications medications';
  }

  @override
  String get view => 'View';

  @override
  String get navHome => 'Home';

  @override
  String get navPrescriptions => 'Prescriptions';

  @override
  String get navMedications => 'Medications';

  @override
  String get navProfile => 'Profile';

  @override
  String get openAssistant => 'Open Roshi assistant';

  @override
  String get medicationsTitle => 'Medications';

  @override
  String get assistantPrompt => 'Have any questions? Ask ';

  @override
  String get assistantShortName => 'Roshi';

  @override
  String get assistantName => 'Roshi Assistant';

  @override
  String get assistantSubtitle => 'Always here to help';

  @override
  String assistantGreeting(String name) {
    return 'Hello $name!\nHow can I help you today?\n\nYou can ask me about your medications, prescriptions, or any health-related questions?';
  }

  @override
  String get askRoshi => 'Ask Roshi...';

  @override
  String get replyToRoshi => 'Reply to Roshi...';

  @override
  String get send => 'Send';

  @override
  String get attach => 'Attach';

  @override
  String get more => 'More options';

  @override
  String get share => 'Share';

  @override
  String get pin => 'Pin';

  @override
  String get unpin => 'Unpin';

  @override
  String get findInChat => 'Find in chat';

  @override
  String get delete => 'Delete';

  @override
  String get chatCopied => 'Conversation copied to the clipboard.';

  @override
  String get chatPinned => 'Conversation pinned.';

  @override
  String get chatUnpinned => 'Conversation unpinned.';

  @override
  String get assistantTyping => 'Roshi is typing...';

  @override
  String get chatHistory => 'Chat history';

  @override
  String get newConversation => 'New conversation';

  @override
  String get noConversationsTitle => 'No conversations yet';

  @override
  String get noConversationsBody => 'Your chats with Roshi will appear here.';

  @override
  String get untitledConversation => 'Untitled conversation';

  @override
  String conversationMessageCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages',
      one: '1 message',
    );
    return '$_temp0';
  }

  @override
  String get deleteConversationTitle => 'Delete this conversation?';

  @override
  String get deleteConversationBody =>
      'The conversation and all of its messages will be deleted. This can\'t be undone.';

  @override
  String get prescriptionsTitle => 'Prescriptions';

  @override
  String filterAll(int count) {
    return 'All($count)';
  }

  @override
  String filterActive(int count) {
    return 'Active($count)';
  }

  @override
  String filterPrevious(int count) {
    return 'Previous($count)';
  }

  @override
  String get statusActive => 'Active';

  @override
  String get statusPrevious => 'Previous';

  @override
  String get noPrescriptions => 'No prescriptions here yet.';

  @override
  String get profileTitle => 'Profile';

  @override
  String get sectionAccount => 'Account';

  @override
  String get sectionPreferences => 'Preferences';

  @override
  String get sectionSupport => 'Support';

  @override
  String get accountSettings => 'Account Settings';

  @override
  String get medicalProfile => 'Medical Profile';

  @override
  String get notifications => 'Notifications';

  @override
  String get appearance => 'Appearance';

  @override
  String get helpAndSupport => 'Help & Support';

  @override
  String get aboutRoshita => 'About Roshita';

  @override
  String get logOut => 'Log Out';

  @override
  String get logOutMessage =>
      'Are you sure you want to log out from your account?';

  @override
  String get close => 'Close';

  @override
  String get yourId => 'Your ID';

  @override
  String get copyId => 'Copy ID';

  @override
  String get idCopied => 'ID copied.';

  @override
  String get patientQrCode => 'QR code of your patient ID';

  @override
  String get ageAndGender => 'Age & Gender';

  @override
  String get medicalConditions => 'Medical Conditions';

  @override
  String get allergies => 'Allergies';

  @override
  String get edit => 'Edit';

  @override
  String get none => 'None';

  @override
  String get notSet => 'Not set';

  @override
  String get changePhoto => 'Change Photo';

  @override
  String get personalInformation => 'Personal Information';

  @override
  String get deleteAccount => 'Delete Account';

  @override
  String get deleteAccountMessage =>
      'This permanently deletes your Roshita account, profile, data and chats from the server, and signs you out. This cannot be undone. Enter your password to confirm.';

  @override
  String get deleteAccountGoogleMessage =>
      'This permanently deletes your Roshita account and its data from the server, and signs you out. This cannot be undone. Confirm with your Google account.';

  @override
  String get confirmWithGoogle => 'Confirm with Google';

  @override
  String get orUseGoogleToConfirm =>
      'Signed up with Google? Confirm with Google instead.';

  @override
  String get errorReauthenticationFailed =>
      'We could not confirm it is you. Check your password or Google account and try again.';

  @override
  String get errorAccountCannotBeDeleted =>
      'This account cannot be deleted from the app.';

  @override
  String get errorDeletionConflict =>
      'Your data changed while deleting. Nothing was deleted. Please try again.';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get changesSaved => 'Your changes were saved.';

  @override
  String get enableNotifications => 'Enable Notifications';

  @override
  String get enableNotificationsBody =>
      'Get important updates about your prescriptions and medications';

  @override
  String get notificationTypes => 'Notification Types';

  @override
  String get medicationReminders => 'Medication Reminders';

  @override
  String get medicationRemindersBody =>
      'Get reminders for your medication schedule';

  @override
  String get prescriptionUpdates => 'Prescription Updates';

  @override
  String get prescriptionUpdatesBody => 'Be notified about new prescriptions';

  @override
  String get appUpdates => 'App Updates';

  @override
  String get appUpdatesBody => 'Learn about new features and improvements';

  @override
  String get theme => 'Theme';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get language => 'Language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get faqs => 'FAQs';

  @override
  String get faqsSubtitle => 'Find answers to common questions';

  @override
  String get contactUs => 'Contact Us';

  @override
  String get contactUsSubtitle => 'Reach out to our team';

  @override
  String get reportAnIssue => 'Report an issue';

  @override
  String get reportAnIssueSubtitle => 'Let us know if you find a bug';

  @override
  String get searchQuestion => 'Search for a question...';

  @override
  String questionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Questions',
      one: '1 Question',
    );
    return '$_temp0';
  }

  @override
  String get noQuestionsFound => 'No questions match your search.';

  @override
  String get sectionAccountAndProfile => 'Account & Profile';

  @override
  String get faqRecognition => 'Medical Recognition';

  @override
  String get faqTechnical => 'Technical Issues';

  @override
  String get faqGeneral => 'General Questions';

  @override
  String get contactHeadline => 'We\'re here to help you';

  @override
  String get sendUsMessage => 'Send Us a Message';

  @override
  String get name => 'Name';

  @override
  String get nameHint => 'Enter your name';

  @override
  String get email => 'Email';

  @override
  String get enterEmailHint => 'Enter your email';

  @override
  String get subject => 'Subject';

  @override
  String get subjectHint => 'What is your inquiry about?';

  @override
  String get message => 'Message';

  @override
  String get messageHint => 'Write your message here...';

  @override
  String get sendMessage => 'Send Message';

  @override
  String get messageSentTitle => 'Message Sent!';

  @override
  String get messageSentBody =>
      'Your message has been sent successfully.\nWe\'ll get back to you soon';

  @override
  String get errorRequiredFields => 'Please fill in all the fields.';

  @override
  String get reportIssueTitle => 'Report an Issue';

  @override
  String get reportIssueSubtitle => 'Help us improve Roshita';

  @override
  String get issueCategory => 'Issue Category';

  @override
  String get selectIssueType => 'Select issue type';

  @override
  String get issueAppCrash => 'App crashes or freezes';

  @override
  String get issueLogin => 'Login or Registration Problem';

  @override
  String get issueRecognition => 'Incorrect Medication Recognition';

  @override
  String get issueMissingInfo => 'Incorrect or Missing Information';

  @override
  String get issueOther => 'Other';

  @override
  String get describeIssue => 'Describe the Issue';

  @override
  String get describeIssueHint => 'Please describe what happened...';

  @override
  String get reportIssueButton => 'Report Issue';

  @override
  String get reportSubmittedTitle => 'Report Submitted!';

  @override
  String get reportSubmittedBody =>
      'Thank you for helping us improve Roshita.\nOur team will review your report';

  @override
  String get aboutTagline => 'Your Smart Medication Assistant';

  @override
  String versionLabel(String version) {
    return 'Version $version';
  }

  @override
  String get aboutBody =>
      'Roshita is here to help you manage your Medications easily and safely';

  @override
  String get madeForHealthcare => 'Made for better healthcare';

  @override
  String get pharmacistWithAccess => 'Pharmacist with Access';

  @override
  String get pharmacistAccessBody =>
      'Here are the pharmacists who have access to your profile and prescriptions.';

  @override
  String accessGrantedSince(String date) {
    return 'Access granted  •  Since $date';
  }

  @override
  String get revoke => 'Revoke';

  @override
  String get revokeAccess => 'Revoke Access';

  @override
  String revokeAccessMessage(String name) {
    return 'Stop $name from viewing and editing your profile?';
  }

  @override
  String get revokeAccessNote =>
      'You can revoke access at any time if you no longer want a pharmacist to view or edit your profile.';

  @override
  String get noPharmacists => 'No pharmacist has access to your profile.';

  @override
  String get accessRequestTitle => 'Access Request';

  @override
  String accessRequestDetail(String name) {
    return '$name, a pharmacist, wants to view and edit your profile and prescriptions.';
  }

  @override
  String get accessAllowsTitle => 'This will allow them to:';

  @override
  String get accessAllowsView => 'View your profile';

  @override
  String get accessAllowsEdit => 'Edit your prescriptions and medications';

  @override
  String get accept => 'Accept';

  @override
  String get decline => 'Decline';

  @override
  String accessAccepted(String name) {
    return '$name can now access your profile.';
  }

  @override
  String get accessDeclined => 'The request was declined.';

  @override
  String get noPendingRequest => 'There is no pending access request.';

  @override
  String get filterAllNotifications => 'All';

  @override
  String get filterAccessRequests => 'Access Requests';

  @override
  String get newLabel => 'New';

  @override
  String accessRequestSummary(String name) {
    return '$name has requested to access your profile.';
  }

  @override
  String get newPrescriptionTitle => 'New Prescription';

  @override
  String minutesAgo(int count) {
    return '$count min ago';
  }

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours ago',
      one: '1 hour ago',
    );
    return '$_temp0';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String get noNotifications => 'Nothing here yet.';

  @override
  String get reminders => 'Reminders';

  @override
  String get addReminder => 'Add Reminder';

  @override
  String doseCapsules(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count capsules',
      one: '1 capsule',
    );
    return '$_temp0';
  }

  @override
  String doseTablets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tablets',
      one: '1 tablet',
    );
    return '$_temp0';
  }

  @override
  String get daily => 'daily';

  @override
  String timesDaily(int count) {
    return '$count times daily';
  }

  @override
  String get asNeeded => 'as needed';

  @override
  String get pharmacistAccount => 'Pharmacist account';

  @override
  String yesterdayAt(String time) {
    return 'Yesterday at $time';
  }

  @override
  String dateAt(String date, String time) {
    return '$date · $time';
  }

  @override
  String get errorEmptyLicence => 'Please enter your licence or syndicate ID.';

  @override
  String get errorEmptyPharmacy => 'Please enter the pharmacy name.';

  @override
  String get errorMissingLicenceCard => 'Please upload your licence card.';

  @override
  String get editDetails => 'Edit your details';

  @override
  String get pharmacistLicenceId => 'Pharmacist Licence / Syndicate ID';

  @override
  String get pharmacyName => 'Pharmacy Name';

  @override
  String get uploadLicenceCard => 'Upload licence card';

  @override
  String get licenceCardFormats => 'JPG, PNG or PDF · up to 10 MB';

  @override
  String get saveAndResubmit => 'Save & Resubmit';

  @override
  String get verifyEmail => 'Verify email';

  @override
  String get editSubmittedDetails => 'Edit submitted details';

  @override
  String get accountUnderReview => 'Account under review';

  @override
  String get verifyingLicence => 'We\'re verifying your licence';

  @override
  String get verifyingLicenceBody =>
      'This usually takes up to 24 hours. We\'ll email you and send a notification once you\'re approved.';

  @override
  String get accountCreated => 'Account created';

  @override
  String get emailVerified => 'Email verified';

  @override
  String get licenceReview => 'Licence review';

  @override
  String licenceReviewBody(String licence) {
    return 'Checking $licence with the syndicate';
  }

  @override
  String get clinicalToolsUnlocked => 'Clinical tools unlocked';

  @override
  String get whileYouWait => 'While you wait';

  @override
  String get whileYouWaitBody =>
      'Patient lookup, scanning and reports stay locked until your licence is approved.';

  @override
  String get licenceVerified => 'Licence verified';

  @override
  String get sectionProfessional => 'Professional';

  @override
  String get drugDatabase => 'Drug database & filters';

  @override
  String get navPatients => 'Patients';

  @override
  String get doctorDecisions => 'Doctor decisions';

  @override
  String pharmacistGreetingName(String name) {
    return 'Pharmacist $name!';
  }

  @override
  String get pharmacistDashboard => 'Pharmacist Dashboard';

  @override
  String get lookupPatient => 'Lookup Patient';

  @override
  String get lookupPatientHint => 'By unique code or QR';

  @override
  String get accessRequestsHint => 'Review & track requests';

  @override
  String get newPrescriptionHint => 'Capture, extract & run safety check';

  @override
  String get pendingReviews => 'Pending Reviews';

  @override
  String pendingReviewsSummary(int waiting, int alerts) {
    return '$waiting waiting · $alerts with alerts';
  }

  @override
  String get verified => 'Verified';

  @override
  String get sentToDoctor => 'Sent to doctor';

  @override
  String get todaysActivity => 'Today\'s Activity';

  @override
  String get patientsSubtitle => 'Find patients and follow their consent';

  @override
  String get recentPatients => 'Recent patients';

  @override
  String get accessGranted => 'Access Granted';

  @override
  String get statusPending => 'Pending';

  @override
  String get accessRevoked => 'Access revoked';

  @override
  String get noAccessYet => 'No access yet';

  @override
  String get lookupPatientSubtitle => 'Find a patient to request access';

  @override
  String get byUniqueCode => 'By Unique Code';

  @override
  String get byQrCode => 'By QR Code';

  @override
  String get or => 'or';

  @override
  String get scanPatientQr => 'Scan Patient QR Code';

  @override
  String get scanPatientQrBody =>
      'Use the camera to scan the patient\'s QR for quick lookup';

  @override
  String get openCamera => 'Open Camera';

  @override
  String get recent => 'Recent';

  @override
  String get enterPatientCode => 'Enter Patient Unique Code';

  @override
  String get findPatient => 'Find Patient';

  @override
  String get accessRequestSubtitle =>
      'Request to view the patient\'s medical profile';

  @override
  String get cancelRequest => 'Cancel Request';

  @override
  String get requestAccess => 'Request Access';

  @override
  String get youRequest => 'You Request';

  @override
  String get patientConsent => 'Patient Consent';

  @override
  String get pendingConsent => 'Pending Patient Consent';

  @override
  String pendingConsentBody(String time) {
    return 'Request sent: $time. Waiting for the patient to accept in the Roshita app.';
  }

  @override
  String get patientConsentBody =>
      'The patient reviews what you\'ll see and accepts or declines.';

  @override
  String get accessWindowTitle => '24-hour access window';

  @override
  String get accessWindowBody =>
      'Once accepted you can open the profile for 24 hours. The patient can revoke it at any time.';

  @override
  String get patientAccessTitle => 'Patient Access to Medical Profile';

  @override
  String get accessDeniedTitle => 'Access Denied';

  @override
  String get accessDeniedBody =>
      'You don\'t have active access to this patient\'s medical profile.';

  @override
  String get whatCanYouDo => 'What can you do?';

  @override
  String get whatCanYouDoBody =>
      'Send a new access request to the patient. The profile opens as soon as they approve it.';

  @override
  String patientAgeGender(int age, String gender) {
    return 'Age: $age years · $gender';
  }

  @override
  String get errorEmptyPatientCode => 'Please enter the patient\'s code.';

  @override
  String get errorPatientNotFound => 'No patient has this code.';

  @override
  String get errorNoMedications => 'Add at least one medication.';

  @override
  String get errorIncompleteMedication =>
      'Add the strength, dose, frequency and duration of every medication.';

  @override
  String get errorUnverifiedMedication =>
      'Confirm or correct the unclear medication names first.';

  @override
  String get errorNotChecked =>
      'The safety check has not been run for these medications.';

  @override
  String get errorApprovalBlocked =>
      'This prescription cannot be approved. Send it to a doctor.';

  @override
  String get errorNoteRequired => 'Write a note explaining why you approve it.';

  @override
  String get errorAlreadyClosed =>
      'This prescription has already been decided or sent.';

  @override
  String get errorNoDoctorSelected => 'Choose a doctor first.';

  @override
  String get errorNotesTooLong => 'The notes are longer than 500 characters.';

  @override
  String get stepAccess => 'Access';

  @override
  String get stepUpload => 'Upload';

  @override
  String get stepReview => 'Review';

  @override
  String get stepReport => 'Report';

  @override
  String get pregnant => 'Pregnant';

  @override
  String get notPregnant => 'Not pregnant';

  @override
  String get accessApproved => 'Access approved by the patient';

  @override
  String accessApprovedBody(String time) {
    return 'Granted: $time · valid for 24 hours';
  }

  @override
  String get tabOverview => 'Overview';

  @override
  String get tabHistory => 'History';

  @override
  String get basicInformation => 'Basic Information';

  @override
  String get bloodType => 'Blood Type';

  @override
  String get height => 'Height';

  @override
  String get weight => 'Weight';

  @override
  String centimetres(int value) {
    return '$value cm';
  }

  @override
  String kilograms(int value) {
    return '$value kg';
  }

  @override
  String get noneRecorded => 'None recorded';

  @override
  String get unknownValue => 'Unknown';

  @override
  String get frequencyOnceDaily => 'Once a day';

  @override
  String get frequencyTwiceDaily => 'Twice daily';

  @override
  String get frequencyThreeTimesDaily => '3 times a day';

  @override
  String get frequencyEvery8Hours => 'Every 8 hours';

  @override
  String get frequencyEvery6Hours => 'Every 6 hours';

  @override
  String dayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get pendingPrescriptions => 'Pending Prescriptions';

  @override
  String get pendingPrescriptionsSubtitle =>
      'Prescriptions to review and process';

  @override
  String get search => 'Search';

  @override
  String get searchPrescriptions => 'Search by number or patient';

  @override
  String queueWithAlerts(int count) {
    return 'With Alerts ($count)';
  }

  @override
  String queueRoutine(int count) {
    return 'Routine ($count)';
  }

  @override
  String get flagSafetyAlert => 'Safety Alert';

  @override
  String get flagInteraction => 'Interaction';

  @override
  String get flagLowOcr => 'Low OCR';

  @override
  String get flagReview => 'Review';

  @override
  String patientNameLine(String name) {
    return 'Patient: $name';
  }

  @override
  String receivedAt(String time) {
    return 'Received: $time';
  }

  @override
  String get addMedication => 'Add Medication';

  @override
  String get editMedication => 'Edit medication';

  @override
  String get medicationName => 'Medication name';

  @override
  String get strength => 'Strength';

  @override
  String get confirmed => 'Confirmed';

  @override
  String matchHigh(int percent) {
    return '$percent% match';
  }

  @override
  String matchCheck(int percent) {
    return '$percent% · check';
  }

  @override
  String matchVerify(int percent) {
    return '$percent% · verify';
  }

  @override
  String get dose => 'Dose';

  @override
  String get select => 'Select';

  @override
  String get frequency => 'Frequency';

  @override
  String get duration => 'Duration';

  @override
  String get handwritingUnclear =>
      'Handwriting unclear. Check the name and confirm it.';

  @override
  String get confirmName => 'Confirm name';

  @override
  String get reviewExtractedTitle => 'Review Medication';

  @override
  String get saveAndRunCheck => 'Save & Run Safety Check';

  @override
  String get reviewExtractedBody =>
      'Review these medication details against the prescription and correct anything that looks wrong.';

  @override
  String medicationsCount(int count) {
    return 'Medications ($count)';
  }

  @override
  String get capturePrescription => 'Capture Prescription';

  @override
  String get upload => 'Upload';

  @override
  String linkedToPatient(String name, String id) {
    return 'Linked to $name · $id';
  }

  @override
  String get viewPhoto => 'View photo';

  @override
  String get errorCameraDenied =>
      'Camera access is off. Allow it in your settings, then try again.';

  @override
  String get scanQrHint => 'Hold the patient\'s QR code inside the frame.';

  @override
  String get scanNeedsConsent =>
      'Scanning only finds the patient. They still have to approve access.';

  @override
  String get notPatientCode => 'That isn\'t a Roshita patient code.';

  @override
  String get qrUnsupported => 'Live scanning isn\'t available on this device.';

  @override
  String get qrCameraFailed => 'The camera couldn\'t start.';

  @override
  String get typeCodeInstead => 'Type the code instead';

  @override
  String get severityCritical => 'Critical';

  @override
  String get severityModerate => 'Moderate';

  @override
  String get severityMinor => 'Minor';

  @override
  String get highSeverity => 'High Severity';

  @override
  String get allergyAlert => 'Allergy Alert';

  @override
  String get potentialInteraction => 'Potential Interaction';

  @override
  String get rulePenicillinAllergy =>
      'Amoxicillin is a penicillin. The patient has a documented penicillin allergy.';

  @override
  String get ruleAmoxicillinWarfarin =>
      'Amoxicillin with Warfarin may raise INR and bleeding risk.';

  @override
  String get ruleCefuroximeCrossReaction =>
      'Cephalosporin with a penicillin allergy: possible cross-reaction.';

  @override
  String get ruleParacetamolWarfarin =>
      'Regular use above 2 g/day can raise INR. Monitor.';

  @override
  String get ruleAzithromycinWarfarin =>
      'Azithromycin with Warfarin may raise INR. Monitor.';

  @override
  String get missingKidneyFunction => 'kidney function';

  @override
  String get missingWeight => 'weight';

  @override
  String get safetyReport => 'Safety Report';

  @override
  String get reviewMedications => 'Review medications';

  @override
  String get approvePrescription => 'Approve Prescription';

  @override
  String get searchSaferAlternatives => 'Search Safer Alternatives';

  @override
  String get approvalNote => 'Pharmacist note';

  @override
  String get approvalNoteHint =>
      'Required to approve: why is it safe to proceed?';

  @override
  String checkedAgainst(String name) {
    return 'Checked against $name\'s allergies and current medications';
  }

  @override
  String get notCheckedTitle => 'Not checked';

  @override
  String notCheckedBody(String items) {
    return 'The sample rules cannot assess: $items. This is not a safe result.';
  }

  @override
  String get noRuleAlerts => 'The sample rules raised no alerts.';

  @override
  String missingDataBody(String items) {
    return 'Missing data: $items not recorded. Check is partial.';
  }

  @override
  String get demoSafetyNote =>
      'Demo check with a few sample rules. It does not check doses or conditions. Not for clinical use.';

  @override
  String get doctorFinalDecision => 'Final decision';

  @override
  String get criticalBlocks =>
      'Critical alerts block approval. A doctor must review and decide.';

  @override
  String get uncheckedBlocks =>
      'An incomplete check blocks approval. A doctor must review and decide.';

  @override
  String get alertDetailTitle => 'Safety Alert Detail';

  @override
  String get minorAlertBody =>
      'Monitor only. This alert does not block approval.';

  @override
  String get seriousAlertBody =>
      'A potential safety concern was identified for this prescription.';

  @override
  String get contraindication => 'Contraindication';

  @override
  String get drugInteraction => 'Drug Interaction';

  @override
  String get whyThisAlert => 'Why this alert';

  @override
  String get alertSubject => 'Clash';

  @override
  String get rule => 'Rule';

  @override
  String get severity => 'Severity';

  @override
  String get alertContext => 'Context';

  @override
  String get alertContextBody =>
      'Triggered by the patient\'s record. The safety rules set the severity. This explanation is fixed sample text.';

  @override
  String get prescriptionApproved => 'Prescription Approved';

  @override
  String get statusLabel => 'Status';

  @override
  String addedToCurrent(int count) {
    return '$count added to current';
  }

  @override
  String get scheduleCreated => 'Schedule created';

  @override
  String get patientNotified => 'Patient notified';

  @override
  String get viewPrescription => 'View Prescription';

  @override
  String get backToDashboard => 'Back to Dashboard';

  @override
  String prescriptionApprovedBody(String id, String name) {
    return '$id was approved and added to the record of $name.';
  }

  @override
  String get demoDeliveryNote =>
      'Demo: nothing is really sent, and no reminders or notifications are created.';

  @override
  String get classPenicillin => 'Penicillin';

  @override
  String get classCephalosporin => 'Cephalosporin';

  @override
  String get classMacrolide => 'Macrolide';

  @override
  String get conflictFound => 'Conflict';

  @override
  String get conflictCaution => 'Caution';

  @override
  String get conflictClear => 'Clear';

  @override
  String get majorInteraction => 'Major interaction';

  @override
  String allergyRiskFor(String name) {
    return 'Allergy risk for $name';
  }

  @override
  String get possibleCrossReaction => 'Caution · possible cross-reaction';

  @override
  String get notAssessed => 'Not assessed';

  @override
  String get noSampleRuleConflict => 'No sample-rule conflict';

  @override
  String monitorInteraction(String medication) {
    return 'No allergy alert · monitor with $medication';
  }

  @override
  String get searchAlternatives => 'Search Alternatives';

  @override
  String get searchAlternativesBody =>
      'Find therapeutic alternatives and compare two options.';

  @override
  String get searchDrug => 'Search for a medication';

  @override
  String searchResults(int count) {
    return 'Search Results ($count)';
  }

  @override
  String get noAlternatives => 'No alternatives are available for this search.';

  @override
  String get compareTwo => 'Compare Two';

  @override
  String get firstDrug => 'First medication';

  @override
  String get secondDrug => 'Second medication';

  @override
  String get compare => 'Compare';

  @override
  String get comparisonTitle => 'Alternatives Comparison';

  @override
  String get addAsSuggestion => 'Add to Report as Suggestion';

  @override
  String get returnToReport => 'Return to Report';

  @override
  String get safetyNotice => 'Safety Notice';

  @override
  String get comparisonNotice =>
      'Sample figures for comparison only. They do not replace professional judgment.';

  @override
  String get notRecorded => 'Not recorded';

  @override
  String timesADay(int count) {
    return '$count× daily';
  }

  @override
  String get attribute => 'Attribute';

  @override
  String get drugClass => 'Drug class';

  @override
  String get form => 'Form';

  @override
  String get usualCourse => 'Usual course';

  @override
  String get penicillinAllergy => 'Penicillin allergy';

  @override
  String withMedication(String name) {
    return 'With $name';
  }

  @override
  String get estimatedPrice => 'Est. price';

  @override
  String priceEgp(int price) {
    return 'EGP $price';
  }

  @override
  String get statusModified => 'Modified';

  @override
  String get statusRejected => 'Rejected';

  @override
  String get reportsSent => 'Reports Sent';

  @override
  String sentAt(String time) {
    return 'Sent: $time';
  }

  @override
  String get sampleReportNoDetails =>
      'The contents of this earlier sample report are not available.';

  @override
  String get reportSentStep => 'Report Sent';

  @override
  String get prepareReport => 'Prepare Report';

  @override
  String get prepareReportBody =>
      'Document safety findings and add your pharmacist notes.';

  @override
  String get findingAllergy => 'Allergy risk identified';

  @override
  String get findingInteraction => 'Interaction risk identified';

  @override
  String get findingDose => 'Dose review needed';

  @override
  String findingAlternative(String drug) {
    return 'Suggest alternative: $drug';
  }

  @override
  String get safetyFindings => 'Safety Findings';

  @override
  String get pharmacistNotesHint => 'Write your notes for the doctor…';

  @override
  String get selectDoctor => 'Select Doctor';

  @override
  String get selectDoctorBody =>
      'Choose a doctor to send the report for a clinical decision.';

  @override
  String get searchDoctor => 'Search doctor name';

  @override
  String get reportToSend => 'Report to Send';

  @override
  String get reportToSendBody => 'Safety findings and pharmacist notes';

  @override
  String get prescriberNotOnRoshita =>
      'Prescriber not on Roshita? Share a PDF summary instead.';

  @override
  String get exportPdf => 'Export a PDF summary';

  @override
  String get verifiedDoctor => 'verified';

  @override
  String get prescriber => 'Prescriber';

  @override
  String toDoctor(String name, String specialty) {
    return 'To: $name · $specialty';
  }

  @override
  String get clinicalNotes => 'Pharmacist Clinical Notes';

  @override
  String get reviewedMedicationList => 'Reviewed Medication List';

  @override
  String get currentChip => 'Current';

  @override
  String get prescriptionPhoto => 'Prescription photo';

  @override
  String safetyReportAttachment(int count) {
    return 'Safety report · $count critical';
  }

  @override
  String get patientProfile => 'Patient profile';

  @override
  String get forDoctorReviewBody =>
      'This report shares relevant information only. The doctor alone makes the final clinical decision.';

  @override
  String get newFlagged => 'New · flagged';

  @override
  String reportSentTo(String name) {
    return 'Your report has been sent to $name.';
  }

  @override
  String get doctorDecision => 'Doctor Decision';

  @override
  String get patientRecordUpdated => 'Patient record updated';

  @override
  String get afterDecision => 'After the decision';

  @override
  String get pendingReviewNote => 'Status: pending clinical review.';

  @override
  String get errorReportChanged =>
      'The patient\'s record changed, so the safety report was updated. Review it before approving.';

  @override
  String get viewMedicationDetails => 'View Medication Details';

  @override
  String get noMedicationsHere => 'No medications here yet.';

  @override
  String get medicationDetails => 'Medication Details';

  @override
  String get instructionsTitle => 'Instructions';

  @override
  String takeDose(String dose, int times) {
    String _temp0 = intl.Intl.pluralLogic(
      times,
      locale: localeName,
      other: '$times times daily',
      two: 'twice daily',
      one: 'once daily',
    );
    return 'Take $dose, $_temp0.';
  }

  @override
  String takeDoseAfterMeals(String dose, int times) {
    String _temp0 = intl.Intl.pluralLogic(
      times,
      locale: localeName,
      other: '$times times daily',
      two: 'twice daily',
      one: 'once daily',
    );
    return 'Take $dose, $_temp0 (after meals).';
  }

  @override
  String untilDate(String date) {
    return 'Until $date';
  }

  @override
  String dateRange(String start, String end) {
    return '$start to $end';
  }

  @override
  String get sideEffectsNote =>
      'If you experience any side effects, contact your doctor.';

  @override
  String get addToReminder => 'Add to Reminder';

  @override
  String get prescriptionDetails => 'Prescription Details';

  @override
  String get medicationsInPrescription => 'Medications in this Prescription';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get doctorAccount => 'Doctor account';

  @override
  String get uploadSyndicateCard => 'Upload syndicate card';

  @override
  String get doctorWhileYouWaitBody =>
      'Incoming reports and clinical decisions stay locked until your licence is approved.';

  @override
  String reportsWaiting(int count) {
    return 'Reports waiting: $count';
  }

  @override
  String nameAndAge(String name, int age) {
    return '$name · $age years';
  }

  @override
  String get sharedPatients => 'Patients';

  @override
  String get noSharedPatients =>
      'No patient has shared a profile with you yet.';

  @override
  String grantedBy(String name, String time) {
    return 'Granted by $name · $time';
  }

  @override
  String notCheckedList(String items) {
    return 'Not checked by the sample rules: $items';
  }

  @override
  String missingDataList(String items) {
    return 'Missing from the record: $items';
  }

  @override
  String get noSampleAlerts => 'The sample rules raised no alert.';

  @override
  String get editPrescription => 'Edit Prescription';

  @override
  String get currentPrescriptionFromReport =>
      'Current Prescription (From Report)';

  @override
  String get reset => 'Reset';

  @override
  String get chipAllergy => 'Allergy';

  @override
  String get chipInteraction => 'Interaction';

  @override
  String get chipEdited => 'Edited';

  @override
  String get chipDoseChanged => 'Dose changed';

  @override
  String get chipUnchanged => 'Unchanged';

  @override
  String get original => 'Original';

  @override
  String get recheckPassed => 'Safety recheck passed';

  @override
  String get recheckWarnings => 'Safety recheck found warnings';

  @override
  String get recheckFailed => 'Safety recheck failed';

  @override
  String get runSafetyRecheck => 'Run Safety Recheck';

  @override
  String get recheckDone => 'The safety check ran again.';

  @override
  String get rejectionReason => 'Rejection Reason';

  @override
  String get changeAndApprove => 'Change dose & approve';

  @override
  String changedTo(String name, String instructions) {
    return '$name changed to $instructions';
  }

  @override
  String get approveReportBody =>
      'Apply the decision and update the patient\'s medications.';

  @override
  String get rejectReportBody => 'Return it to the pharmacist for revision.';

  @override
  String get submittedAt => 'Submitted at';

  @override
  String doctorNoteLine(String note) {
    return 'Doctor: $note';
  }

  @override
  String get errorNotYourReport => 'This report is not available to you.';

  @override
  String get errorNoOutcome => 'Choose a clinical decision first.';

  @override
  String get errorNoChanges => 'Change the prescription before saving it.';

  @override
  String get errorWrongKindOfChange =>
      'This change does not match the chosen decision. To replace a drug, choose Substitute drug.';

  @override
  String get errorRecheckRequired =>
      'The safety check changed. Review it, then confirm again.';

  @override
  String get errorCriticalAlert =>
      'The changed prescription has a critical alert and cannot be approved.';

  @override
  String get doseAndFrequency => 'Dose and frequency';

  @override
  String get errorRoleNotAllowed =>
      'This kind of account can\'t be created here.';

  @override
  String get verification => 'Verification';

  @override
  String get verificationSubtitle => 'All pharmacists';

  @override
  String get showPendingApplications => 'Show pending applications';

  @override
  String get searchNameOrLicence => 'Search name or licence ID';

  @override
  String get noApplications => 'No applications here.';

  @override
  String get noMatchingApplication => 'No application matches your search.';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get flagWaitingForPhoto => 'Waiting for a new photo';

  @override
  String get flagBlurryPhoto => 'Licence photo blurry';

  @override
  String get flagNameMismatch => 'Name doesn\'t match ID';

  @override
  String get flagNotInRegistry => 'Not active in the register';

  @override
  String get reviewApplicant => 'Review applicant';

  @override
  String get cardNotUploaded =>
      'No picture is uploaded yet. This is a placeholder.';

  @override
  String get checkName => 'Name';

  @override
  String get checkLicenceId => 'Licence ID';

  @override
  String get checkExpiry => 'Expiry';

  @override
  String get checkRegistry => 'Registry';

  @override
  String get checkMatches => 'Matches';

  @override
  String get checkMismatch => 'Doesn\'t match';

  @override
  String get checkValid => 'Valid';

  @override
  String get checkExpired => 'Expired';

  @override
  String get checkChecked => 'Checked';

  @override
  String get checkFailed => 'Failed';

  @override
  String get checkNotChecked => 'Not checked';

  @override
  String get registryFound => 'Found · active member';

  @override
  String get registryNotFound => 'No active membership found';

  @override
  String get registryNotLookedUp => 'Not looked up';

  @override
  String get nothingCheckedWarning =>
      'Nothing was checked automatically. Check the licence yourself before approving.';

  @override
  String get checksNotPassedWarning =>
      'Not every check passed. Look into it before approving.';

  @override
  String get confirmCheckedMyself => 'I have checked this licence myself.';

  @override
  String get noteToApplicant => 'Reason for rejecting';

  @override
  String get noteToApplicantHint =>
      'Needed only to reject. Approving sends no note.';

  @override
  String get askForClearerPhoto => 'Ask for a clearer photo';

  @override
  String get approveAccount => 'Approve account';

  @override
  String get rejectApplication => 'Reject';

  @override
  String get accountApproved => 'Account approved.';

  @override
  String get applicationRejected => 'Application rejected.';

  @override
  String get photoRequested => 'A clearer photo was requested.';

  @override
  String get noReviewNote => 'No note was left.';

  @override
  String get navVerify => 'Verify';

  @override
  String get administrator => 'Administrator';

  @override
  String get errorNotAdmin => 'Only an administrator can do this.';

  @override
  String get errorUnknownApplicant =>
      'This application is no longer available.';

  @override
  String get errorApplicantNotWaiting =>
      'This application is not waiting for a decision.';

  @override
  String get errorApplicantNoteRequired =>
      'Write why you are rejecting this application.';

  @override
  String get errorChecksNotConfirmed =>
      'Confirm that you have checked this licence.';

  @override
  String get licenceRejectedChip => 'Licence rejected';

  @override
  String get licenceRejectedTitle => 'Your licence was not approved';

  @override
  String get licenceRejectedBody => 'Correct your details and send them again.';

  @override
  String get newPhotoChip => 'New photo needed';

  @override
  String get newPhotoTitle => 'We need a clearer photo';

  @override
  String get newPhotoBody =>
      'Upload a clearer picture of your licence card and send it again.';

  @override
  String get noteFromReviewer => 'Note from the reviewer';

  @override
  String get filterAllRoles => 'All';

  @override
  String get suspend => 'Suspend';

  @override
  String get noMatchingDrug => 'No medication matches.';

  @override
  String get errorNoConnection =>
      'No connection. Check your internet and try again.';

  @override
  String get errorTimeout =>
      'The server took too long to respond. Please try again.';

  @override
  String get errorSessionExpired =>
      'Your session has ended. Please log in again.';

  @override
  String get errorForbidden => 'You don\'t have permission to do this.';

  @override
  String get errorNotFound => 'This could not be found.';

  @override
  String get errorConflict =>
      'This was changed elsewhere. Reload and try again.';

  @override
  String get errorTooManyRequests =>
      'Too many requests. Please wait a moment and try again.';

  @override
  String get errorServiceUnavailable =>
      'The service is unavailable right now. Please try again later.';

  @override
  String get errorUpdateRequired =>
      'This version of Roshita is no longer supported. Please update the app.';

  @override
  String get newReminder => 'New Reminder';

  @override
  String get editReminder => 'Edit Reminder';

  @override
  String get reminderMedicationLabel => 'Medication';

  @override
  String get reminderMedicationHint => 'Such as Amoxicillin 500 mg';

  @override
  String get reminderDoseHint => 'Such as 1 capsule';

  @override
  String get reminderQuickSetup => 'Quick setup';

  @override
  String get reminderQuickSetupNote =>
      'Choose how often it is taken and the times are filled in for you. You can still change them.';

  @override
  String get frequencyEvery12Hours => 'Every 12 hours';

  @override
  String get frequencyFourTimesDaily => '4 times a day';

  @override
  String get frequencyBedtime => 'At bedtime';

  @override
  String get mealTimingLabel => 'With food?';

  @override
  String get mealAnyTime => 'Any time';

  @override
  String get mealBeforeFood => 'Before food';

  @override
  String get mealWithFood => 'With food';

  @override
  String get mealAfterFood => 'After food';

  @override
  String get mealEmptyStomach => 'Empty stomach';

  @override
  String get mealBeforeFoodNote =>
      'Times are 30 minutes before usual meal times.';

  @override
  String get mealWithFoodNote =>
      'Times are at usual meal times. Take the dose with the meal.';

  @override
  String get mealAfterFoodNote =>
      'Times are 30 minutes after usual meal times.';

  @override
  String get mealEmptyStomachNote =>
      'Times are an hour before usual meal times. Wait before eating.';

  @override
  String get doseSuggestionsLabel => 'Suggested doses';

  @override
  String get doseHalfTablet => 'Half a tablet';

  @override
  String doseMilliliters(String amount) {
    return '$amount ml';
  }

  @override
  String doseDrops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count drops',
      one: '1 drop',
    );
    return '$_temp0';
  }

  @override
  String dosePuffs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count puffs',
      one: '1 puff',
    );
    return '$_temp0';
  }

  @override
  String doseSachets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sachets',
      one: '1 sachet',
    );
    return '$_temp0';
  }

  @override
  String get doseInjection => '1 injection';

  @override
  String get doseApplyThin => 'Apply a thin layer';

  @override
  String get reminderFrequencyHint => 'Choose how often';

  @override
  String get doseSuggestionHint => 'Choose a suggested dose';

  @override
  String get reminderTimesLabel => 'Times';

  @override
  String get addReminderTime => 'Add a Time';

  @override
  String get removeReminderTime => 'Remove this time';

  @override
  String get reminderNoTimesNote =>
      'Without a time the medication is kept as needed and no notification is sent.';

  @override
  String get saveReminder => 'Save Reminder';

  @override
  String get deleteReminder => 'Delete Reminder';

  @override
  String get deleteReminderTitle => 'Delete this reminder?';

  @override
  String deleteReminderBody(String medication) {
    return 'You will no longer be notified about $medication.';
  }

  @override
  String get reminderSaved => 'Reminder saved.';

  @override
  String get reminderDeleted => 'Reminder deleted.';

  @override
  String get reminderNotificationsDenied =>
      'Notifications are off for Roshita, so reminders can\'t alert you. Turn them on in your device settings.';

  @override
  String get reminderInexact =>
      'Reminders may arrive a few minutes late. Allow \"Alarms & reminders\" for Roshita in your device settings for exact times.';

  @override
  String get remindersTurnedOff =>
      'Medication reminders are turned off in notification settings, so none will be sent.';

  @override
  String get openNotificationSettings => 'Notification Settings';

  @override
  String get noRemindersYet =>
      'No reminders yet. Add one to be notified when it\'s time for a dose.';

  @override
  String get reminderNotificationTitle => 'Time for your medication';

  @override
  String reminderNotificationBody(String medication, String dose) {
    return '$medication · $dose';
  }

  @override
  String get errorEmptyReminderMedication => 'Enter the medication\'s name.';

  @override
  String get errorTooManyReminderTimes =>
      'A reminder can have up to 12 times a day.';

  @override
  String get markTaken => 'Mark as Taken';

  @override
  String get doseMarkedTaken => 'Marked as taken.';

  @override
  String get errorEmailNotVerified =>
      'Your email address hasn\'t been verified yet. Open the link we sent you, or ask for a new one.';

  @override
  String get errorAwaitingApproval =>
      'Your account is waiting for an administrator to approve your licence.';

  @override
  String get errorRegistrationRejected =>
      'Your registration was rejected. Please contact the administrator.';

  @override
  String get errorLicenceRegistered =>
      'This licence number is already registered.';

  @override
  String get errorEmptyCurrentPassword =>
      'Enter your current password to change your email or password.';

  @override
  String get errorSameEmail => 'This is already your email address.';

  @override
  String get resendVerificationEmail => 'Resend Verification Email';

  @override
  String verifyEmailLinkBody(String email) {
    return 'We sent a link to $email. Open it, then press the button on the page that opens to verify your address.';
  }

  @override
  String get verifyEmailNotSent =>
      'Your account was created, but we couldn\'t send the verification email. Ask for a new one below.';

  @override
  String get awaitingApprovalNote =>
      'After you verify your email, an administrator reviews your licence. You can log in once it is approved.';

  @override
  String get verifiedGoToLogin => 'I\'ve Verified, Log In';

  @override
  String resetLinkSentBody(String email) {
    return 'If a verified account uses $email, we sent it a link to choose a new password. Open it, set the new password on that page, then log in.';
  }

  @override
  String get backToLogIn => 'Back to Log In';

  @override
  String get sendResetLink => 'Send Reset Link';

  @override
  String get linkResent =>
      'If the account still needs it, a new link has been sent.';

  @override
  String get didntReceiveEmail => 'Didn\'t receive the email?';

  @override
  String get resendLink => 'Resend link';

  @override
  String get currentPassword => 'Current Password';

  @override
  String get currentPasswordHint => 'Needed to change your email or password';

  @override
  String emailChangeLinkSent(String email) {
    return 'We sent a confirmation link to $email. Your email changes when you open it.';
  }

  @override
  String get passwordChangedLogInAgain =>
      'Your password was changed. Please log in again.';

  @override
  String takePrescribedDose(String dose, String frequency, String route) {
    return 'Take $dose, $frequency, $route.';
  }

  @override
  String sinceDate(String date) {
    return 'Since $date, with no end date';
  }

  @override
  String get aboutThisDrug => 'About This Medication';

  @override
  String get drugBankSource =>
      'From DrugBank. General information, not advice for you.';

  @override
  String get prescriptionCancelled => 'Cancelled';

  @override
  String get checkSafety => 'Medication Safety Check';

  @override
  String get accessCode => 'Access Code';

  @override
  String get accessCodeNote =>
      'Give this code to your pharmacist to open this prescription.';

  @override
  String get codeCopied => 'Code copied.';

  @override
  String get copyCode => 'Copy Code';

  @override
  String get safetyRisksFound =>
      'Possible risks were found. Review each one with a doctor or pharmacist.';

  @override
  String get safetyNoKnownRisks =>
      'No known risks were found. This is not proof that the medications are safe.';

  @override
  String get safetyIncomplete =>
      'Some checks could not be completed, so finding nothing there means nothing.';

  @override
  String analyzedAt(String moment) {
    return 'Checked $moment';
  }

  @override
  String get missingInformation => 'Missing';

  @override
  String patientReportedSeverity(String severity) {
    return 'Patient says $severity';
  }

  @override
  String get checkDrugInteraction => 'Drug interactions';

  @override
  String get checkAllergy => 'Allergies';

  @override
  String get checkMedicalCondition => 'Medical conditions';

  @override
  String get checkAge => 'Age';

  @override
  String get checkPregnancy => 'Pregnancy';

  @override
  String get checkOther => 'Other check';

  @override
  String get statusRisksDetected => 'Risks found';

  @override
  String get statusNoKnownRisk => 'No known risk';

  @override
  String get statusCouldNotComplete => 'Not checked';

  @override
  String get statusNotApplicable => 'Not applicable';

  @override
  String get findingKnownInteraction => 'Known interaction';

  @override
  String get findingExactAllergy => 'Matches an allergy';

  @override
  String get findingPossibleAllergy => 'May match an allergy';

  @override
  String get findingSourceMention => 'Mentioned in the drug\'s information';

  @override
  String get findingOther => 'Finding';

  @override
  String get accessCodeForPatient =>
      'Give this code to the patient. A pharmacist opens the prescription with it.';

  @override
  String addAsTyped(String text) {
    return 'Add \"$text\"';
  }

  @override
  String ageYears(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: '$age years old',
      one: '1 year old',
    );
    return '$_temp0';
  }

  @override
  String get alternatives => 'Alternatives';

  @override
  String get approve => 'Approve';

  @override
  String get assistantDisclaimerTitle => 'Before you ask';

  @override
  String get assistantDisclaimerBody =>
      'Your messages are sent to an external AI service. Roshi gives general information only, can\'t see your records, and is not a substitute for your doctor or pharmacist.';

  @override
  String get iUnderstand => 'I Understand';

  @override
  String get cancelPrescription => 'Cancel Prescription';

  @override
  String get cancellationReason => 'Reason for cancelling';

  @override
  String get cancellationReasonHint => 'Why is this prescription cancelled?';

  @override
  String get prescriptionWasCancelled => 'Prescription cancelled.';

  @override
  String get chooseDate => 'Choose a date';

  @override
  String get choosePatientFirst => 'Choose a linked patient first';

  @override
  String get dateOfBirth => 'Date of Birth';

  @override
  String get dispense => 'Dispense';

  @override
  String get dispensed => 'Medications dispensed.';

  @override
  String get dispenseNote =>
      'You can hand out part of a medication now and the rest later. The total can\'t exceed what was prescribed.';

  @override
  String get dispensingHistory => 'Dispensing History';

  @override
  String get nothingDispensedYet => 'Nothing has been dispensed yet.';

  @override
  String get doctorLicenceOptional => 'Doctor\'s licence number (optional)';

  @override
  String get doctorName => 'Prescribing doctor\'s name';

  @override
  String get doctorNameHint => 'As written on the prescription';

  @override
  String get doseAmount => 'Dose';

  @override
  String get doseUnitLabel => 'Unit';

  @override
  String drugBankMatched(String id) {
    return 'Matched to DrugBank $id. It can be checked for interactions.';
  }

  @override
  String durationDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get durationDaysLabel => 'Duration in days (optional)';

  @override
  String get errorMessageTooLong => 'Messages can be up to 2000 characters.';

  @override
  String get frequencyHint => 'Such as Every 8 hours';

  @override
  String get frequencyFieldLabel => 'How often';

  @override
  String get interactsWithOriginal =>
      'Known interaction with the prescribed drug';

  @override
  String get licenceApprovedByAdmin =>
      'An administrator approved your licence.';

  @override
  String get linkPatientHint => 'By the ID they show you';

  @override
  String linkRequestsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count waiting for you',
      one: '1 waiting for you',
      zero: 'None waiting',
    );
    return '$_temp0';
  }

  @override
  String get medicationLabel => 'Medication';

  @override
  String get noCandidatesFound => 'None found.';

  @override
  String noDrugBankMatch(String query) {
    return 'No DrugBank match for \"$query\". You can still save it as written, but it can\'t be checked for interactions.';
  }

  @override
  String get noRecordedPrescriptions =>
      'You haven\'t recorded any prescriptions yet.';

  @override
  String get notAccessCode => 'That isn\'t a prescription access code.';

  @override
  String get notesLabel => 'Notes';

  @override
  String get openPrescription => 'Open Prescription';

  @override
  String get openPrescriptionBody =>
      'Enter the 12-character access code from the patient\'s app. Opening it lets you check and dispense it.';

  @override
  String get openPrescriptionHint => 'With the patient\'s access code';

  @override
  String get otherIngredientTitle => 'Different active ingredient';

  @override
  String get patientDetails => 'Patient';

  @override
  String get patientEmail => 'Patient\'s email';

  @override
  String get patientHidden => 'Patient';

  @override
  String get patientLabel => 'Patient';

  @override
  String get patientMatchNote =>
      'The patient must have a Roshita account with this email and date of birth.';

  @override
  String patientsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count patients',
      one: '1 patient',
      zero: 'No patients yet',
    );
    return '$_temp0';
  }

  @override
  String get prescribingDoctor => 'Prescribing doctor';

  @override
  String get prescriptionDate => 'Prescription date';

  @override
  String get quantityLabel => 'Quantity (optional)';

  @override
  String quantityLeft(String left, String total, String unit) {
    return '$left of $total $unit left';
  }

  @override
  String quantityToDispense(String unit) {
    return 'Quantity to hand out $unit';
  }

  @override
  String get quantityUnitLabel => 'Counted in';

  @override
  String get recordPrescription => 'Record Prescription';

  @override
  String get recordPrescriptionHint => 'From paper or an electronic copy';

  @override
  String get recordedPrescriptions => 'Recorded Prescriptions';

  @override
  String recordedTodaySummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count today',
      one: '1 today',
      zero: 'None today',
    );
    return '$_temp0';
  }

  @override
  String get reject => 'Reject';

  @override
  String get routeInhaled => 'Inhaled';

  @override
  String get routeInjection => 'Injection';

  @override
  String get routeLabel => 'Route';

  @override
  String get routeOral => 'Oral';

  @override
  String get routeTopical => 'Topical';

  @override
  String get sameIngredientTitle => 'Same active ingredient';

  @override
  String get scanAccessCode => 'Scan Access Code';

  @override
  String get scanAccessCodeHint =>
      'Point the camera at the QR code on the patient\'s prescription screen.';

  @override
  String get searchConditions => 'Search conditions';

  @override
  String get searchDrugBankHint => 'Search DrugBank by name or brand';

  @override
  String get sourceElectronic => 'Electronic copy';

  @override
  String get sourceLabelTitle => 'Recorded from';

  @override
  String get sourcePaper => 'Paper';

  @override
  String get unverifiedDrug => 'Not matched to DrugBank';

  @override
  String get unverifiedDrugNote =>
      'Medications not matched to DrugBank can\'t be checked for interactions.';

  @override
  String get verifiedDrug => 'Matched to DrugBank';

  @override
  String get waitingToDispense => 'Waiting to Dispense';

  @override
  String waitingToDispenseSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prescriptions',
      one: '1 prescription',
      zero: 'Nothing waiting',
    );
    return '$_temp0';
  }

  @override
  String get walkInPatient => 'Walk-in patient';

  @override
  String writtenAs(String name) {
    return 'Written as $name';
  }

  @override
  String get errorEmptyAccessCode => 'Enter the prescription\'s access code.';

  @override
  String get errorEmptyClaimCode =>
      'Enter the claim code the pharmacist gave you.';

  @override
  String get errorEmptyReason => 'Write the reason.';

  @override
  String get errorReasonTooLong => 'The reason is longer than 500 characters.';

  @override
  String get errorInvalidDose => 'Enter a dose greater than zero.';

  @override
  String get errorInvalidDuration =>
      'Enter a duration of 1 to 3650 days, or leave it empty.';

  @override
  String get errorInvalidQuantity =>
      'Enter a quantity greater than zero, or leave it empty.';

  @override
  String get errorInvalidPrescriptionDate =>
      'The prescription date can\'t be more than a day ahead or over five years ago.';

  @override
  String get errorMissingDateOfBirth => 'Choose the patient\'s date of birth.';

  @override
  String get errorMissingDoctorName => 'Enter the prescribing doctor\'s name.';

  @override
  String get errorMissingDoseUnit => 'Enter the dose unit, such as mg.';

  @override
  String get errorMissingDrugName => 'Choose a medication or type its name.';

  @override
  String get errorMissingFrequency => 'Enter how often it is taken.';

  @override
  String get errorMissingRoute => 'Enter how it is taken, such as Oral.';

  @override
  String get errorNothingToDispense =>
      'Enter a quantity for at least one medication.';

  @override
  String get errorQuantityTooLarge =>
      'That is more than what is left to dispense.';

  @override
  String get errorTooManyItems =>
      'A prescription can hold up to 50 medications.';

  @override
  String get notDispensed => 'Not dispensed';

  @override
  String get partiallyDispensed => 'Partly dispensed';

  @override
  String get fullyDispensed => 'Fully dispensed';

  @override
  String get quantityNotSpecified => 'No quantity prescribed';

  @override
  String get sourceDoctor => 'Written by the doctor';

  @override
  String get sourceUnknown => 'Unknown';

  @override
  String get ringAsAlarm => 'Ring like an alarm';

  @override
  String get ringAsAlarmNote =>
      'Plays the alarm sound until you answer, even in silent mode, and shows over the lock screen.';

  @override
  String get snoozeAlarm => 'Snooze 10 min';

  @override
  String get dismissAlarm => 'Dismiss';

  @override
  String get alarmSnoozed => 'It will ring again in 10 minutes.';

  @override
  String get alarmChannelName => 'Medication alarms';

  @override
  String get reminderChannelName => 'Medication reminders';

  @override
  String get accessApprovedByPatient => 'Access approved by the patient';

  @override
  String accessApprovedSince(String date) {
    return 'Approved on $date';
  }

  @override
  String get accessDeclinedBody =>
      'The patient declined your request to view their medical profile.';

  @override
  String get accessRevokedBody =>
      'Your access to this patient\'s medical profile has been revoked or is no longer active.';

  @override
  String get accessDurationTitle => 'Until the patient ends it';

  @override
  String get accessDurationBody =>
      'Once accepted you can open the profile until the patient revokes your access.';

  @override
  String get accessNone => 'No access';

  @override
  String get accessPending => 'Waiting for the patient';

  @override
  String get accessRequests => 'Access Requests';

  @override
  String get accessRequestsScope =>
      'Only requests sent since the app was opened are listed. Approved patients are in the Patients tab.';

  @override
  String get noAccessRequests => 'No requests sent yet.';

  @override
  String get activityRecorded => 'Recorded';

  @override
  String get affectedMedications => 'Medications';

  @override
  String get allChecksRan =>
      'Every check ran. This does not prove the prescription is safe.';

  @override
  String get someChecksDidNotRun => 'Some checks could not be completed.';

  @override
  String get alternativesComparison => 'Alternatives Comparison';

  @override
  String approvedOn(String date) {
    return 'Approved on $date';
  }

  @override
  String get approvedPatientsSubtitle =>
      'Patients who share their profile with you';

  @override
  String get biologicalSex => 'Sex';

  @override
  String get checkAccess => 'Check My Access';

  @override
  String get checkAgain => 'Check Again';

  @override
  String get checkNotRunBody =>
      'This check could not be completed. Review it yourself.';

  @override
  String get checkTypeLabel => 'Check';

  @override
  String get chipCancelled => 'Cancelled';

  @override
  String get chipDispensed => 'Dispensed';

  @override
  String get chipToDispense => 'To dispense';

  @override
  String get comparisonOnly =>
      'This lists what the drug database holds. It does not rank them or replace clinical judgment.';

  @override
  String get dispensingRecorded => 'Dispensing Recorded';

  @override
  String dispensingRecordedBody(String id) {
    return 'The dispensing for $id was recorded.';
  }

  @override
  String get doctorFinalDecisionBody =>
      'A medical professional decides whether an alternative is suitable.';

  @override
  String get drugCategories => 'Categories';

  @override
  String get drugSearchFailed =>
      'The search could not be completed. Try again.';

  @override
  String get enterPatientId => 'Enter Patient ID';

  @override
  String get patientIdHint => 'Pharmacy ID from the patient\'s My ID screen';

  @override
  String get errorChooseMedication => 'Choose the medication to replace.';

  @override
  String get errorEmptyPatientId => 'Enter the patient ID.';

  @override
  String get errorInvalidPatientId => 'That doesn\'t look like a patient ID.';

  @override
  String get errorNotOnServer =>
      'This feature isn\'t available on the server yet.';

  @override
  String get indication => 'Indication';

  @override
  String get mechanism => 'How it works';

  @override
  String get medicalProfileTitle => 'Medical Profile';

  @override
  String get medicationsFromPrescriptions =>
      'From prescriptions on Roshita. The patient may take other medicines.';

  @override
  String get noApprovedPatients => 'No patient has approved your access yet.';

  @override
  String get noCurrentPrescribed =>
      'No current medications in these prescriptions.';

  @override
  String get noFindingsIsNotSafety =>
      'No findings were returned. This is not proof that the prescription is safe.';

  @override
  String get noMatchingPatient => 'No patient matches.';

  @override
  String get noPrescriptionHistory => 'No prescriptions to show.';

  @override
  String get noneInProfile => 'None recorded in the profile';

  @override
  String notCompletedCount(int count) {
    return '$count not completed';
  }

  @override
  String risksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count risks found',
      one: '1 risk found',
      zero: 'No findings returned',
    );
    return '$_temp0';
  }

  @override
  String get notProvided => 'Not provided';

  @override
  String get notStated => 'Not stated';

  @override
  String get openMedicalProfile => 'Open Medical Profile';

  @override
  String get patientAccess => 'Patient Access';

  @override
  String get patientConsentExplained =>
      'The patient accepts or declines in the Roshita app. The server emails you their answer.';

  @override
  String get patientFactorLabel => 'Patient factor';

  @override
  String get pendingConsentTitle => 'Pending Patient Consent';

  @override
  String get pendingConsentNoTime =>
      'Waiting for the patient to accept in the Roshita app.';

  @override
  String get pharmacistPrescriptionsSubtitle => 'Prescriptions you recorded';

  @override
  String get pregnancyStatus => 'Pregnancy';

  @override
  String get prescriptionLabel => 'Prescription';

  @override
  String prescriptionsByYou(int count) {
    return 'Prescriptions by you: $count';
  }

  @override
  String get readOnlyHistory => 'Read only';

  @override
  String recordedOn(String date) {
    return 'Prescribed: $date';
  }

  @override
  String sentOn(String date) {
    return 'Sent: $date';
  }

  @override
  String get reportDetailsTitle => 'Report Details';

  @override
  String get requestAgainBody =>
      'Send a new access request to the patient. The profile opens once they approve it.';

  @override
  String get requestProfileForChecks =>
      'Find the patient to request their profile for these checks';

  @override
  String get safetyAlertDetail => 'Safety Alert Detail';

  @override
  String get safetyReportTitle => 'Safety Report';

  @override
  String get saveAndCheck => 'Save & Run Safety Check';

  @override
  String get searchAlternativesTitle => 'Search Alternatives';

  @override
  String get searchAlternativesSubtitle =>
      'Pick one drug to suggest, or two to compare.';

  @override
  String get searchPatientName => 'Search patient name';

  @override
  String get selectedToCompare => 'Selected';

  @override
  String get severityLabel => 'Severity';

  @override
  String get findingSourceLabel => 'Source';

  @override
  String get stepYouRequest => 'You Request';

  @override
  String get stepPatientConsent => 'Patient Consent';

  @override
  String get stepAccessGranted => 'Access Granted';

  @override
  String get tabMedications => 'Medications';

  @override
  String get typeIdInstead => 'Type the ID instead';

  @override
  String get typeToSearchDrugs => 'Type a drug name to search.';

  @override
  String get shareIdNote =>
      'Let a pharmacist scan the code or type this ID. It gives no access by itself.';

  @override
  String get forYourDoctor => 'Give this number to your doctor.';

  @override
  String get forPharmacies => 'For pharmacies';

  @override
  String get pharmacyCodeNote =>
      'A pharmacist scans this code or types this ID to find you. It gives no access by itself.';

  @override
  String get copyPharmacyId => 'Copy pharmacy ID';

  @override
  String get pharmacyIdCopied => 'Pharmacy ID copied.';

  @override
  String get pharmacistAccess => 'Pharmacist Access';

  @override
  String get pharmacistAccessNote =>
      'Choose which pharmacists can read your medical profile. Pull down to check for new requests.';

  @override
  String get pharmacistRequestsHeading => 'Waiting for your answer';

  @override
  String get noPharmacistRequests => 'No requests are waiting.';

  @override
  String get authorizedPharmacistsHeading => 'Pharmacists with access';

  @override
  String get noAuthorizedPharmacists => 'No pharmacist has access.';

  @override
  String get sharedIfAccepted =>
      'If you accept, this pharmacist can see your date of birth, sex, pregnancy status, allergies, medical conditions and prescriptions until you remove them.';

  @override
  String pharmacistAskedOn(String date) {
    return 'Asked on $date';
  }

  @override
  String accessSince(String date) {
    return 'Has access since $date';
  }

  @override
  String get acceptRequest => 'Accept';

  @override
  String get declineRequest => 'Reject';

  @override
  String get removeAccess => 'Remove access';

  @override
  String get removeAccessQuestion => 'Remove this pharmacist\'s access?';

  @override
  String removeAccessMessage(String name) {
    return '$name won\'t be able to read your medical profile any more.';
  }

  @override
  String get removeAccessConfirm => 'Remove';

  @override
  String get pharmacistAccepted => 'The pharmacist can now read your profile.';

  @override
  String get pharmacistDeclined => 'Request rejected.';

  @override
  String get pharmacistAccessRemoved => 'Access removed.';

  @override
  String get errorDoctorNumber =>
      'That\'s not a pharmacy ID. Ask for the ID on their My ID screen, or scan its QR code.';

  @override
  String get aboutApplicant => 'About';

  @override
  String get navErasure => 'Erasure';

  @override
  String get erasureTitle => 'Erasure Requests';

  @override
  String get erasureSubtitle => 'Walk-in patient details waiting to be erased';

  @override
  String get erasureNoDetailsNote =>
      'The patient\'s personal details are never shown here.';

  @override
  String get noErasureRequests => 'No erasure requests are waiting.';

  @override
  String get erasureRequestTitle => 'Erasure Request';

  @override
  String get erasureReasonLabel => 'Reason';

  @override
  String get erasureByPatient => 'Asked by the patient';

  @override
  String get erasureByGuardian => 'Asked by a guardian';

  @override
  String get erasureConsentWithdrawn => 'Consent withdrawn';

  @override
  String erasedByItselfOn(String date) {
    return 'Erased automatically on $date';
  }

  @override
  String get requestedLabel => 'Requested';

  @override
  String get erasedLabel => 'Erased';

  @override
  String get automaticErasureLabel => 'Automatic erasure';

  @override
  String get eraseDetails => 'Erase personal details';

  @override
  String get eraseQuestion => 'Erase these details?';

  @override
  String get eraseWarning =>
      'This removes the patient\'s name, birth date, guardian details and notes. The prescription and its history stay. It can\'t be undone.';

  @override
  String get eraseConfirm => 'Erase';

  @override
  String get detailsErased => 'The personal details were erased.';

  @override
  String get errorUnknownErasure => 'This request is no longer waiting.';

  @override
  String get errorAlreadyErased => 'These details have already been erased.';

  @override
  String get errorNoErasureReason => 'Choose a reason for erasing.';

  @override
  String get errorErasureNotConfirmed => 'Confirm the erasing first.';

  @override
  String get allRoles => 'All roles';

  @override
  String get statusUnknown => 'Unknown status';

  @override
  String get reportsToReview => 'Reports to Review';

  @override
  String get reportsToReviewHint => 'Alternatives waiting for a decision';

  @override
  String get reasonGivenLabel => 'Reason given';

  @override
  String reportsWaitingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reports waiting',
      one: '1 report waiting',
      zero: 'No reports waiting',
    );
    return '$_temp0';
  }

  @override
  String get reportsLoadFailed => 'Couldn\'t load. Tap to try again.';

  @override
  String get reviewsSubtitle =>
      'Alternatives waiting for your decision, the oldest first.';

  @override
  String get noReviewsWaiting => 'No reports are waiting for your decision.';

  @override
  String fromSender(String name) {
    return 'From $name';
  }

  @override
  String get reviewReportTitle => 'Review Report';

  @override
  String get sentByLabel => 'Sent by';

  @override
  String get alternativeKindLabel => 'Kind';

  @override
  String helloName(String name) {
    return 'Hello, $name';
  }

  @override
  String get howCanWeHelp => 'How can we help you today?';

  @override
  String get quickActions => 'Quick Actions';

  @override
  String get recentActivities => 'Recent Activities';

  @override
  String get noRecentActivity => 'No reports or access requests to show yet.';

  @override
  String lastPrescriptionOn(String date) {
    return 'Last prescription $date';
  }

  @override
  String get accessRequestActivity => 'Access Request';

  @override
  String get viewDetails2 => 'View details';

  @override
  String get findPatientPrompt =>
      'Enter the patient’s ID, or scan their QR code.';

  @override
  String get patientNotFound => 'Patient Not Found';

  @override
  String get patientNotFoundBody => 'No patient found with this ID.';

  @override
  String get sendRequest => 'Send Request';

  @override
  String get sentRequest => 'Sent Request';

  @override
  String get requestSentTitle => 'Access Request Sent!';

  @override
  String get requestSentBody =>
      'Your request has been sent. The patient decides whether to share their profile.';

  @override
  String get patientProfileTitle => 'Patient Profile';

  @override
  String get drugAlternativesTitle => 'Drug Alternatives';

  @override
  String get enterDrugName => 'Enter Drug Name';

  @override
  String get drugAlternativesPrompt =>
      'Search for a drug and tap it to see its possible alternatives.';

  @override
  String get findAlternatives => 'Find alternatives';

  @override
  String get alternativeNotFound => 'Alternative Not Found';

  @override
  String get alternativeNotFoundBody =>
      'The drug database lists no alternative for this drug.';

  @override
  String get drugNotFound => 'Drug Not Found';

  @override
  String get drugNotFoundBody => 'No drug in the database matches this name.';

  @override
  String alternativesFor(String drug) {
    return 'Alternatives for $drug';
  }

  @override
  String get drugGuideTitle => 'Drug Guide';

  @override
  String get drugGuidePrompt =>
      'Search for a drug to see its listed strengths and forms.';

  @override
  String get noDoseAdvice =>
      'Roshita does not recommend doses. This is what the drug database lists; the prescriber decides the dose.';

  @override
  String get listedForms => 'Listed strengths and forms';

  @override
  String get noListedForms => 'The database lists no products for this drug.';

  @override
  String get drugInformationTitle => 'Drug Information';

  @override
  String get drugDescription => 'Description';

  @override
  String get clinicalReviewTitle => 'Clinical Review';

  @override
  String get searchPatientHint => 'Search your records or the drug database';

  @override
  String get searchPharmacistHint =>
      'Search patients, prescriptions, reports or drugs';

  @override
  String get scopeDrugs => 'Drugs';

  @override
  String get scopeMyMedication => 'My Medication';

  @override
  String get searchPrescriptionsHint => 'Search your prescriptions';

  @override
  String get searchMedicationsHint => 'Search your medication or the drugs';

  @override
  String get searchNoResults => 'No results found';

  @override
  String get searchNoResultsBody =>
      'Try a different spelling or another filter.';

  @override
  String searchTypeMore(int count) {
    return 'Type at least $count letters to search the drug database.';
  }

  @override
  String get searchNothingYet => 'There is nothing to search here yet.';

  @override
  String get findByIdInstead => 'Find a patient by ID or QR code';

  @override
  String get searchPatientsNote => 'Only patients who approved you are listed.';

  @override
  String get addPrescription => 'Add Prescription';

  @override
  String get drugSearchSlow =>
      'The drug database is slow to answer. Still searching…';

  @override
  String accessGrantedSummary(String name) {
    return '$name let you view their medical profile.';
  }

  @override
  String get recordedPrescriptionTitle => 'Prescription Added';

  @override
  String recordedPrescriptionSummary(String name) {
    return 'A pharmacist added a prescription written by $name.';
  }

  @override
  String get dispensedTitle => 'Medication Dispensed';

  @override
  String dispensedSummary(String name, String drugs) {
    return '$name dispensed $drugs.';
  }

  @override
  String get prescriptionCancelledTitle => 'Prescription Cancelled';

  @override
  String prescriptionCancelledSummary(String drugs) {
    return 'A prescription for $drugs was cancelled.';
  }

  @override
  String get aDoctor => 'A doctor';

  @override
  String get aPharmacist => 'A pharmacist';

  @override
  String get aPatient => 'A patient';

  @override
  String get aMedication => 'a medication';

  @override
  String get notificationsIncomplete =>
      'Some updates couldn\'t be loaded. Pull down to try again.';

  @override
  String get notificationOptions => 'Notification options';

  @override
  String get markAsRead => 'Mark as read';

  @override
  String get markAllAsRead => 'Mark all as read';

  @override
  String get removeNotification => 'Remove';

  @override
  String get notificationRemoved => 'Notification removed';

  @override
  String get undo => 'Undo';

  @override
  String get forDoctors => 'For your doctor';

  @override
  String get pharmacistAccessHint => 'Choose who can read your medical profile';

  @override
  String get viewYourId => 'View Your ID';

  @override
  String lastTakenLine(String medication, String when) {
    return '$medication • $when';
  }

  @override
  String get everyDay => 'Every day';

  @override
  String get forAPeriod => 'For a period';

  @override
  String get reminderRepeatLabel => 'Repeat';

  @override
  String get reminderEveryDayNote =>
      'Reminds you every day until you turn it off.';

  @override
  String get periodStarts => 'Starts';

  @override
  String get periodEnds => 'Ends';

  @override
  String reminderPeriodLine(String start, String end) {
    return '$start – $end';
  }

  @override
  String reminderEnded(String date) {
    return 'Ended on $date';
  }

  @override
  String get errorInvalidReminderPeriod =>
      'The end date can\'t be before the start date.';

  @override
  String get errorReminderPeriodTooLong =>
      'A period can\'t be longer than a year.';

  @override
  String get errorReminderPeriodEnded => 'That period has already ended.';

  @override
  String get doseTakenTitle => 'Dose taken';

  @override
  String nextDoseOf(String medication) {
    return 'Next dose of $medication';
  }

  @override
  String get noMoreDoses => 'No more doses are scheduled for this medicine.';

  @override
  String get otherMedicines => 'Other medicines';

  @override
  String get dueNow => 'Due now';

  @override
  String get doneLabel => 'Done';

  @override
  String get viewAllTimes => 'View all times';

  @override
  String tomorrowAt(String time) {
    return 'Tomorrow at $time';
  }

  @override
  String get reminderSchedule => 'Schedule';

  @override
  String get scheduleToday => 'Today';

  @override
  String get scheduleTomorrow => 'Tomorrow';

  @override
  String get doseNotTaken => 'Not taken';

  @override
  String get doseUpcoming => 'Upcoming';

  @override
  String scheduleShowing(int count) {
    return 'Showing the next $count days.';
  }

  @override
  String get scheduleTurnedOff =>
      'This reminder is turned off, so none of these will ring.';

  @override
  String get scheduleNoTimes =>
      'This medicine has no times, so it is taken as needed.';

  @override
  String get viewSchedule => 'View schedule';

  @override
  String get snoozeLabel => 'Snooze';

  @override
  String get snoozeFor => 'Snooze for';

  @override
  String snoozeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String alarmSnoozedFor(String duration) {
    return 'It will ring again in $duration.';
  }

  @override
  String get skipDose => 'Skip this dose';

  @override
  String get doseSkippedTitle => 'Dose skipped';

  @override
  String get doseSkippedStatus => 'Skipped';

  @override
  String get pauseReminders => 'Pause all reminders';

  @override
  String get pauseRemindersNote => 'Nothing rings until the day you choose.';

  @override
  String get remindersPaused => 'Reminders are paused';

  @override
  String remindersResumeOn(String date) {
    return 'They ring again from $date.';
  }

  @override
  String get resumeNow => 'Resume now';

  @override
  String get remindersResumed => 'Reminders are on again.';

  @override
  String get pauseUntilHelp => 'Reminders ring again from';

  @override
  String remindersPausedUntil(String date) {
    return 'Reminders are paused, so nothing rings before $date.';
  }

  @override
  String get errorInvalidReminderPause =>
      'Choose a day after today, within a year.';

  @override
  String get activeSessions => 'Active sessions';

  @override
  String get activeSessionsNote =>
      'These are the devices your account is signed in on.';

  @override
  String get thisDevice => 'This device';

  @override
  String get unknownDevice => 'Unknown device';

  @override
  String lastActive(String when) {
    return 'Last active $when';
  }

  @override
  String get endSession => 'End session';

  @override
  String get endSessionTitle => 'End this session?';

  @override
  String get endSessionMessage => 'That device will be signed out.';

  @override
  String get sessionEnded => 'Session ended.';

  @override
  String get logOutEverywhere => 'Sign out of all devices';

  @override
  String get logOutEverywhereMessage =>
      'Every device, this one included, will be signed out.';

  @override
  String get prescriptionAddedSummary =>
      'A new prescription was added to your account.';

  @override
  String get accessRejectedTitle => 'Access request declined';

  @override
  String get accessRejectedSummary =>
      'A patient declined your request to see their profile.';

  @override
  String get accessRevokedTitle => 'Access ended';

  @override
  String get accessRevokedSummary =>
      'A patient ended your access to their profile.';

  @override
  String get newNotificationPush => 'You have a new notification.';

  @override
  String activeIngredients(String names) {
    return 'Active ingredients: $names';
  }

  @override
  String get ingredientsNotAllChecked =>
      'Some ingredients could not be matched to DrugBank, so the checks that need them are incomplete.';

  @override
  String get localMedicinesUnavailable =>
      'Local medicines are temporarily unavailable. Showing DrugBank drugs.';

  @override
  String get errorRegistrationIncomplete =>
      'Your registration is not finished. Add your professional details to complete it.';

  @override
  String get errorAccountLocked =>
      'This account is locked for now. Please try again later.';

  @override
  String get errorGoogleRegistrationRequired =>
      'No Roshita account uses this Google account yet.';

  @override
  String get errorAccountLinkingRequired =>
      'An account with this email already exists. Log in with your email and password, then link Google in the account settings.';

  @override
  String get errorGoogleEmailNotVerified =>
      'Google says this email address is not verified. Use another Google account, or log in with your email.';

  @override
  String get errorGoogleTokenInvalid =>
      'Google sign-in could not be confirmed. Please try again.';

  @override
  String get errorGoogleNotConfigured =>
      'Sign in with Google is not available right now.';

  @override
  String get errorGoogleUnavailable =>
      'Google could not be reached to confirm your sign-in. Please try again later.';

  @override
  String get errorGoogleAlreadyRegistered =>
      'This Google account already has an account. Use Continue with Google to log in.';

  @override
  String get errorGoogleLinkedElsewhere =>
      'This Google account belongs to another Roshita account.';

  @override
  String get errorAccountHasOtherGoogle =>
      'This account is already linked to a different Google account.';

  @override
  String get errorRegistrationAlreadyCompleted =>
      'This account has already finished its registration.';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get orContinueWith => 'Or Continue With';

  @override
  String get googleSignUp => 'Create an account with Google';

  @override
  String get professionalDetails => 'Professional details';

  @override
  String get googleLicenceNote =>
      'Google confirms who you are. Add your licence so an administrator can verify it.';

  @override
  String get completeRegistration => 'Complete registration';

  @override
  String get googleAwaitingApproval =>
      'Registration complete. Your account is waiting for admin verification.';

  @override
  String get linkGoogleAccount => 'Link Google account';

  @override
  String get googleLinked => 'Your Google account is now linked.';

  @override
  String get googleAlreadyLinked => 'This Google account is already linked.';

  @override
  String get navDashboard => 'Dashboard';

  @override
  String get navUsers => 'Users';

  @override
  String get navMore => 'More';

  @override
  String get dashboardTitle => 'Dashboard';

  @override
  String get dashboardSubtitle => 'How Roshita is being used.';

  @override
  String get dashUsers => 'Users';

  @override
  String get dashActiveUsers => 'Active users';

  @override
  String get dashWaitingReview => 'Waiting for review';

  @override
  String get dashPatients => 'Patients';

  @override
  String get dashPharmacists => 'Pharmacists';

  @override
  String get dashPrescriptions => 'Prescriptions';

  @override
  String get dashSuggestions => 'Alternative suggestions';

  @override
  String get dashStatusActive => 'Active';

  @override
  String get dashStatusCancelled => 'Cancelled';

  @override
  String get dashStatusPending => 'Pending';

  @override
  String get dashStatusApproved => 'Approved';

  @override
  String get dashStatusRejected => 'Rejected';

  @override
  String get chartNewUsers => 'New patients and pharmacists per month';

  @override
  String get chartDailyPrescriptions => 'Prescriptions per day, last 30 days';

  @override
  String get chartNoData => 'Nothing to show yet.';

  @override
  String get recentAdminActions => 'Recent admin actions';

  @override
  String get noAdminActions => 'No actions yet.';

  @override
  String get dashLimitations => 'What these figures do not cover';

  @override
  String get usersTitle => 'Users';

  @override
  String get usersSubtitle => 'Every account. Tap one to manage it.';

  @override
  String get searchUsersHint => 'Search name or email';

  @override
  String get allStatuses => 'All statuses';

  @override
  String get accountActive => 'Active';

  @override
  String get accountSuspended => 'Suspended';

  @override
  String get accountDeactivated => 'Deactivated';

  @override
  String get noUsersFound => 'No accounts match.';

  @override
  String get showMore => 'Show more';

  @override
  String get roleResearcher => 'Researcher';

  @override
  String suspendedUntilDate(String date) {
    return 'Suspended until $date';
  }

  @override
  String get emailNotConfirmed => 'Email not confirmed';

  @override
  String get emailConfirmedLine => 'Email confirmed';

  @override
  String get signsInWithPassword => 'Signs in with a password';

  @override
  String get signsInWithGoogle => 'Signs in with Google';

  @override
  String get hasPatientProfileLine => 'Has a patient profile';

  @override
  String professionalLicenceLine(String number, String status) {
    return 'Licence $number · $status';
  }

  @override
  String get accountDetailsTitle => 'Account';

  @override
  String get actionEditName => 'Edit name';

  @override
  String get actionSuspend => 'Suspend';

  @override
  String get actionDeactivate => 'Deactivate';

  @override
  String get actionActivate => 'Activate';

  @override
  String get actionChangeRole => 'Change role';

  @override
  String get actionDeleteAccount => 'Delete account';

  @override
  String get userNameSaved => 'Name saved.';

  @override
  String get userSuspendedDone => 'Account suspended.';

  @override
  String get userDeactivatedDone => 'Account deactivated.';

  @override
  String get userActivatedDone => 'Account activated.';

  @override
  String get userRoleChangedDone => 'Role changed.';

  @override
  String get userDeletedDone => 'Account deleted.';

  @override
  String get adminFullName => 'Full name';

  @override
  String get reasonOptional => 'Reason (optional)';

  @override
  String get suspendTitle => 'Suspend account';

  @override
  String get suspendBody =>
      'They are signed out everywhere and cannot sign in until this date.';

  @override
  String get suspendUntilLabel => 'Until';

  @override
  String get chooseSuspensionDate => 'Choose date';

  @override
  String get deactivateTitle => 'Deactivate account?';

  @override
  String get deactivateBody =>
      'They are signed out everywhere and cannot sign in until you activate the account.';

  @override
  String get activateTitle => 'Activate account?';

  @override
  String get activateBody =>
      'They can sign in again. Every device needs a new sign in.';

  @override
  String get changeRoleTitle => 'Change role';

  @override
  String get changeRoleBody =>
      'They are signed out. A pharmacist needs an approved profile.';

  @override
  String get deleteAccountTitle => 'Delete this account?';

  @override
  String get deleteAccountBody =>
      'This cannot be undone. Prescriptions stay as anonymous research records. Type DELETE to confirm.';

  @override
  String get typeDeleteHint => 'DELETE';

  @override
  String get confirmSuspend => 'Suspend';

  @override
  String get confirmDeactivate => 'Deactivate';

  @override
  String get confirmActivate => 'Activate';

  @override
  String get confirmChangeRole => 'Change';

  @override
  String get confirmDelete => 'Delete';

  @override
  String get saveName => 'Save';

  @override
  String get errorNameRequired => 'Enter a name.';

  @override
  String get errorInvalidSuspensionEnd =>
      'Choose an end date in the future, within a year.';

  @override
  String get errorDeletionNotConfirmed => 'Type DELETE to confirm.';

  @override
  String get moreTitle => 'More';

  @override
  String get auditLogTitle => 'Audit log';

  @override
  String get auditLogSubtitle =>
      'What administrators changed. It cannot be edited.';

  @override
  String get allActions => 'All actions';

  @override
  String get auditUserActivated => 'Account activated';

  @override
  String get auditUserDeactivated => 'Account deactivated';

  @override
  String get auditUserSuspended => 'Account suspended';

  @override
  String get auditUserRoleChanged => 'Role changed';

  @override
  String get auditUserUpdated => 'Name edited';

  @override
  String get auditUserDeleted => 'Account deleted';

  @override
  String auditBy(String name) {
    return 'By $name';
  }

  @override
  String auditChange(String previous, String next) {
    return '$previous → $next';
  }

  @override
  String get noAuditEntries => 'Nothing recorded yet.';

  @override
  String get showCharts => 'Show charts';

  @override
  String get hideCharts => 'Hide charts';

  @override
  String get maintenanceTitle => 'Under maintenance';

  @override
  String get maintenanceBody =>
      'Roshita is being worked on. Please try again in a little while.';

  @override
  String get updateRequiredTitle => 'Update Roshita';

  @override
  String latestVersionLine(String version) {
    return 'Latest version: $version';
  }

  @override
  String get copyStoreLink => 'Copy the store link';

  @override
  String get storeLinkCopied => 'Link copied';

  @override
  String get administratorSignIn => 'Administrator sign in';

  @override
  String get announcementsTitle => 'Announcements';

  @override
  String get announcementsSubtitle =>
      'Send a message to users and see past ones.';

  @override
  String get announcementTitle => 'Announcement';

  @override
  String get newAnnouncement => 'New announcement';

  @override
  String get noAnnouncements => 'Nothing has been announced yet.';

  @override
  String get audienceAll => 'Everyone';

  @override
  String sentToAudience(String audience) {
    return 'Sent to: $audience';
  }

  @override
  String recipientsCount(int count) {
    return 'Recipients: $count';
  }

  @override
  String get announcementTitleLabel => 'Title';

  @override
  String get announcementBodyLabel => 'Message';

  @override
  String get sendAnnouncementTitle => 'Send this announcement?';

  @override
  String sendAnnouncementBody(String audience) {
    return 'It goes to: $audience. It cannot be taken back.';
  }

  @override
  String get confirmSend => 'Send';

  @override
  String announcementSent(int count) {
    return 'Sent. Recipients: $count';
  }

  @override
  String get announcementAlreadySent => 'This announcement was already sent.';

  @override
  String get errorAnnouncementIncomplete => 'Enter a title and a message.';

  @override
  String get deliveryRecipients => 'Recipients';

  @override
  String get deliveryRead => 'Read';

  @override
  String get deliveryPushed => 'Pushed to phone';

  @override
  String get deliveryPending => 'Waiting';

  @override
  String get deliveryNoPhone => 'No phone registered';

  @override
  String get deliveryFailed => 'Failed';

  @override
  String get auditAnnouncementSent => 'Announcement sent';

  @override
  String get auditPharmacistApproved => 'Pharmacist approved';

  @override
  String get auditPharmacistRejected => 'Pharmacist rejected';

  @override
  String get audienceSelected => 'Selected users';

  @override
  String get chooseRecipients => 'Choose users';

  @override
  String doneWithCount(int count) {
    return 'Done ($count)';
  }

  @override
  String recipientsSkipped(int count) {
    return 'Skipped, cannot sign in: $count';
  }

  @override
  String get errorNoRecipients => 'Choose at least one user.';

  @override
  String get errorTooManyRecipients => 'Choose no more than 500 users.';

  @override
  String toDispenseCount(int count) {
    return 'To dispense: $count';
  }

  @override
  String get errorUnsupportedAccount =>
      'This kind of account is not available in this version.';
}
