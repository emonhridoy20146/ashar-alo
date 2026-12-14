// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Ashar Alo';

  @override
  String get navToday => 'Today';

  @override
  String get navCustomers => 'Customers';

  @override
  String get actionCollect => 'Collect';

  @override
  String get actionVisit => 'Visit';

  @override
  String get actionPromise => 'Promise';

  @override
  String get actionNote => 'Note';

  @override
  String get actionNavigate => 'Navigate';

  @override
  String get actionSave => 'Save';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionContinue => 'Continue';

  @override
  String get actionBack => 'Back';

  @override
  String get actionDone => 'Done';

  @override
  String get actionRetry => 'Try again';

  @override
  String get actionSyncNow => 'Sync now';

  @override
  String get actionReceiptPdf => 'Receipt as PDF (print or save)';

  @override
  String get actionShareReceipt => 'Share receipt';

  @override
  String get actionNewPromise => 'New promise';

  @override
  String get loginSubtitle =>
      'Use the phone number and password from your branch manager';

  @override
  String get loginPhone => 'Phone number';

  @override
  String get loginPassword => 'Password';

  @override
  String get loginButton => 'Sign in';

  @override
  String get loginErrorInvalid => 'Phone number or password is wrong';

  @override
  String get loginErrorNetwork =>
      'No internet. The first sign-in needs internet.';

  @override
  String loginErrorLocked(String time) {
    return 'Too many wrong passwords. Try again after $time.';
  }

  @override
  String get loginErrorLockedNoTime =>
      'Too many wrong passwords. Try again a little later.';

  @override
  String loginErrorLockedIp(String time) {
    return 'Too many wrong attempts from this network. Try again after $time.';
  }

  @override
  String get loginErrorLockedIpNoTime =>
      'Too many wrong attempts from this network. Try again a little later.';

  @override
  String loginDeviceRequestId(String id) {
    return 'Request number: $id';
  }

  @override
  String get loginDeviceNotApproved =>
      'This phone is new. An approval request has been sent to the office. Sign in again once your manager approves it.';

  @override
  String get loginRetry => 'Try again';

  @override
  String get loginErrorOtherUserUnsynced =>
      'This phone still has data from the previous user that hasn\'t been sent to the office. Ask that user to sign in on this phone and send everything, then sign in again.';

  @override
  String loginErrorForbidden(String code) {
    return 'Can\'t sign in (code: $code). Tell your branch manager this code.';
  }

  @override
  String get loginDemoHint =>
      'Demo: 01712345678 (field officer) or 01712345679 (manager) / demo1234';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get changePasswordTitle => 'Set a new password';

  @override
  String get changePasswordBody =>
      'For your security, choose a new password before you start.';

  @override
  String get changePasswordCurrent => 'Current password';

  @override
  String get changePasswordNew => 'New password (at least 8 characters)';

  @override
  String get changePasswordConfirm => 'Confirm new password';

  @override
  String get changePasswordMismatch => 'The two passwords do not match';

  @override
  String get changePasswordTooShort => 'Use at least 8 characters';

  @override
  String get changePasswordWrong => 'Current password is wrong';

  @override
  String get changePasswordOnline => 'Changing the password needs internet';

  @override
  String get pinSetupTitle => 'Set a 4-digit PIN';

  @override
  String get pinSetupBody =>
      'You will use this PIN to open the app quickly. It stays on this phone.';

  @override
  String get pinConfirmTitle => 'Enter the PIN again';

  @override
  String get pinMismatch => 'PINs did not match. Try again.';

  @override
  String get pinWeak => 'Too easy to guess. Avoid 1234 or 1111.';

  @override
  String get pinUnlockTitle => 'Enter your PIN';

  @override
  String get pinChecking => 'Checking your PIN and signing you in…';

  @override
  String pinUnlockGreeting(String name) {
    return 'Welcome back, $name';
  }

  @override
  String pinWrong(int left) {
    return 'Wrong PIN. $left tries left.';
  }

  @override
  String get pinLockedOut =>
      'Too many wrong PINs. Sign in with your password. Your saved work is safe.';

  @override
  String get pinForgot => 'Forgot PIN? Sign in with password';

  @override
  String get keypadBackspace => 'Delete';

  @override
  String get keypadClear => 'Clear';

  @override
  String get consentTitle => 'What this app records';

  @override
  String get consentIntro => 'Please read this before you start work.';

  @override
  String get consentDutyOnly =>
      'Location is recorded only while you are on duty (from work-in to work-out). Never outside duty hours.';

  @override
  String get consentWhy =>
      'It is used to show visits on the map, confirm collections and plan routes.';

  @override
  String get consentVisible =>
      'When tracking is on you will always see a notification and a status chip.';

  @override
  String get consentPhotos =>
      'Photos are taken only with the camera, with date, time and place.';

  @override
  String get consentRetention => 'Location points are deleted after 90 days.';

  @override
  String get consentMembers =>
      'Member NID, phone and guarantor details are personal data. Use them for your work only; never share them.';

  @override
  String get consentAgree => 'I understand and agree';

  @override
  String consentVersion(String version) {
    return 'Privacy notice $version';
  }

  @override
  String get primerTitle => 'Allow these on your phone';

  @override
  String get primerLocation => 'Location';

  @override
  String get primerLocationBody =>
      'To attach your position to collections and visits, and to share it while you are on duty. \"While using the app\" is enough: a visible notification keeps tracking on with the screen off.';

  @override
  String get primerCamera => 'Camera';

  @override
  String get primerCameraBody =>
      'For visit and deposit-slip photos. The gallery is never used.';

  @override
  String get primerNotifications => 'Notifications';

  @override
  String get primerNotificationsBody =>
      'For promise reminders and messages from your manager.';

  @override
  String get primerBattery => 'Battery optimisation';

  @override
  String get primerBatteryBody =>
      'Some phones stop apps in the background. We will show you how to keep this app running during duty.';

  @override
  String get primerAllow => 'Allow';

  @override
  String get primerAllowed => 'Allowed';

  @override
  String get bootstrapTitle => 'Getting your customers';

  @override
  String get bootstrapBody =>
      'Downloading your assigned customers so you can work offline.';

  @override
  String greetingMorning(String name) {
    return 'Good morning, $name';
  }

  @override
  String greetingAfternoon(String name) {
    return 'Good afternoon, $name';
  }

  @override
  String greetingEvening(String name) {
    return 'Good evening, $name';
  }

  @override
  String get syncSynced => 'Synced';

  @override
  String get syncSyncing => 'Syncing…';

  @override
  String syncQueued(String count) {
    return '$count waiting';
  }

  @override
  String syncProblems(String count) {
    return '$count problems';
  }

  @override
  String get syncOffline => 'Offline';

  @override
  String get networkOnline => 'Online';

  @override
  String get savedOnPhone => 'Saved on phone · will sync';

  @override
  String get reachedServer => 'Reached the server';

  @override
  String get dutyOff => 'Off duty';

  @override
  String get dutyOn => 'On duty';

  @override
  String dutyOnSince(String time) {
    return 'On duty · since $time';
  }

  @override
  String get dutyOnBreak => 'On break';

  @override
  String dutyBreakSince(String duration) {
    return 'On break · $duration';
  }

  @override
  String get dutyTracking => 'Tracking on';

  @override
  String get dutyStartWork => 'Start work';

  @override
  String get dutyEndWork => 'End work';

  @override
  String get dutyStartBreak => 'Start break';

  @override
  String get dutyEndBreak => 'End break';

  @override
  String get dutyDetails => 'Today\'s duty details';

  @override
  String get expandShow => 'Details';

  @override
  String get expandHide => 'Hide';

  @override
  String get todayCollectedDetails => 'Today\'s collection details';

  @override
  String get dutyRowShift => 'Office time';

  @override
  String get dutyRowIn => 'Attendance';

  @override
  String get dutyRowBreak => 'Break';

  @override
  String get dutyRowOut => 'Work end';

  @override
  String get dutyRowOvertime => 'Overtime';

  @override
  String get dutyOnTime => 'On time';

  @override
  String get dutyNotYet => 'Not yet';

  @override
  String dutyBreakOf(String taken, String limit) {
    return '$taken of $limit';
  }

  @override
  String get dutyOfficeOver => 'Office time is over. You can end work now.';

  @override
  String get dutyEndBreakFirst =>
      'End your break first, then you can end work.';

  @override
  String get dutyNotStarted => 'You have not started work today';

  @override
  String dutyEnded(String time) {
    return 'Work ended at $time';
  }

  @override
  String get todayCollected => 'Collected today';

  @override
  String todayOfTarget(String target) {
    return 'of $target';
  }

  @override
  String get todayVisits => 'Visits';

  @override
  String get todayCashOnHand => 'Cash on hand';

  @override
  String todayProblemsBanner(String count) {
    return '$count problems need your attention';
  }

  @override
  String get todayPromisedSection => 'Promised today';

  @override
  String get todayDueSection => 'Due today';

  @override
  String get todayOverdueSection => 'Overdue · nearest first';

  @override
  String get todayAllDone => 'All caught up';

  @override
  String get todayAllDoneBody => 'No promises or dues left for today.';

  @override
  String get homeKpiPromised => 'Promised';

  @override
  String get homeKpiDue => 'Due today';

  @override
  String get homeKpiOverdue => 'Overdue';

  @override
  String homeKpiLabel(String label, String count) {
    return '$label: $count customers';
  }

  @override
  String get homeWorkListTitle => 'Today\'s work list';

  @override
  String get homeWorkListBody => 'Promised, due today, then nearest overdue';

  @override
  String get homeLoading => 'Loading…';

  @override
  String homeTargetPct(String pct) {
    return '$pct% done';
  }

  @override
  String todayCashWarning(String pct) {
    return 'Cash on hand is $pct% of your limit. Please deposit soon.';
  }

  @override
  String get customersTitle => 'Customers';

  @override
  String get customersSearch => 'Name, code, mobile or loan no.';

  @override
  String get filterAll => 'All';

  @override
  String get filterDueToday => 'Due today';

  @override
  String get filterOverdue => 'Overdue';

  @override
  String get filterPromisedToday => 'Promised today';

  @override
  String get filterMine => 'Mine';

  @override
  String get filterBadSuggested => 'Possibly bad';

  @override
  String get filterTagged => 'Tagged';

  @override
  String get filterNoPin => 'No pin';

  @override
  String get filterPaidThisMonth => 'Paid this month';

  @override
  String get filterNotPaidThisMonth => 'Not paid this month';

  @override
  String get sortDistance => 'Nearest';

  @override
  String get sortDaysOverdue => 'Most overdue';

  @override
  String get sortAmount => 'Highest balance';

  @override
  String get sortName => 'Name';

  @override
  String get customersEmpty => 'No customers match';

  @override
  String get customersEmptyBody => 'Try another filter or search.';

  @override
  String get customersReload => 'Reload customers';

  @override
  String customersLoadingCount(String count) {
    return 'Loading customers… ($count so far)';
  }

  @override
  String get customersLoading => 'Loading your branch\'s customers…';

  @override
  String get customersLoadingBody =>
      'The first load can take a minute. Keep the internet on.';

  @override
  String get customersNone => 'No customers on this phone yet';

  @override
  String get customersNoneBody =>
      'Pull down or tap Reload to load your branch\'s customers.';

  @override
  String get customersLoadFailed => 'Couldn\'t load customers';

  @override
  String customersLoadFailedBody(String code) {
    return 'Check the internet, then pull down or tap Reload. Code: $code';
  }

  @override
  String customersCount(String count) {
    return '$count customers';
  }

  @override
  String get statusOverdue => 'Overdue';

  @override
  String statusOverdueDays(String days) {
    return '$days overdue';
  }

  @override
  String get statusDueToday => 'Due today';

  @override
  String get statusPromised => 'Promised';

  @override
  String get statusCurrent => 'Current';

  @override
  String get statusPaid => 'Paid up';

  @override
  String get statusBadSuggested => 'Possibly bad';

  @override
  String get statusTagged => 'Tagged';

  @override
  String get statusPending => 'Pending';

  @override
  String get statusMock => 'Fake GPS';

  @override
  String get statusQueued => 'On phone';

  @override
  String get statusSent => 'Waiting at the office';

  @override
  String get statusPosted => 'Recorded';

  @override
  String get statusConflict => 'Manager is reviewing';

  @override
  String get statusRejected => 'Not accepted';

  @override
  String get statusVoided => 'Voided';

  @override
  String get statusVoidedByOffice => 'Voided by office';

  @override
  String get statusDeletedByYou => 'Deleted by you';

  @override
  String collectionVoidedBy(String name) {
    return 'by $name';
  }

  @override
  String get detailOutstanding => 'Total outstanding';

  @override
  String detailAsOfErp(String time) {
    return 'As per the server · $time';
  }

  @override
  String detailPendingField(String amount) {
    return 'Your $amount is waiting to be posted by the office';
  }

  @override
  String get detailPlans => 'Loans';

  @override
  String get detailInstallment => 'Installment';

  @override
  String detailInstallments(String paid, String total) {
    return '$paid of $total paid';
  }

  @override
  String detailFinalDue(String date) {
    return 'Final due $date';
  }

  @override
  String get detailTimeline => 'Timeline';

  @override
  String get detailGuarantor => 'Guarantor';

  @override
  String get detailBadSuggestion => 'Possibly bad customer';

  @override
  String detailBadSuggestionBody(String date, String amount) {
    return 'Final due date passed on $date with $amount outstanding. This is only a suggestion.';
  }

  @override
  String detailTaggedBy(String name, String reason) {
    return 'Tagged by $name: $reason';
  }

  @override
  String detailOpenPromise(String amount, String date) {
    return 'Promised $amount on $date';
  }

  @override
  String get detailNothingYet => 'Nothing here yet';

  @override
  String get scheduleDue => 'Due';

  @override
  String get schedulePaid => 'Paid';

  @override
  String get scheduleOverdue => 'Overdue';

  @override
  String get scheduleUpcoming => 'Upcoming';

  @override
  String get schedulePartial => 'Partly paid';

  @override
  String timelineErpPayment(String amount, String source) {
    return 'Paid $amount at $source';
  }

  @override
  String get timelineOffice => 'office';

  @override
  String get timelineField => 'field';

  @override
  String timelineCollection(String amount) {
    return 'Collected $amount';
  }

  @override
  String timelineVisit(String outcome) {
    return 'Visit · $outcome';
  }

  @override
  String timelinePromise(String amount, String date) {
    return 'Promise $amount for $date';
  }

  @override
  String get collectTitle => 'Collect payment';

  @override
  String get collectStepAmount => 'Amount';

  @override
  String get collectStepMethod => 'Method';

  @override
  String get collectStepReview => 'Review';

  @override
  String collectChipInstallment(String amount) {
    return 'Installment $amount';
  }

  @override
  String collectChipOverdue(String amount) {
    return 'Overdue $amount';
  }

  @override
  String collectChipPromise(String amount) {
    return 'Promise $amount';
  }

  @override
  String get collectOverOutstanding =>
      'More than the outstanding balance. It will be flagged for review.';

  @override
  String get collectEnterAmount => 'Enter amount';

  @override
  String get collectMethodCash => 'Cash';

  @override
  String get collectMethodBkash => 'bKash';

  @override
  String get collectMethodNagad => 'Nagad';

  @override
  String get collectMethodRocket => 'Rocket';

  @override
  String get collectMethodBank => 'Bank';

  @override
  String get collectMethodOther => 'Other';

  @override
  String get collectTxnId => 'Transaction ID';

  @override
  String get collectTxnInvalid =>
      'Check the transaction ID: bKash 10, Nagad/Rocket 8–12, others 8–20 letters and numbers';

  @override
  String get collectPhysicalReceipt => 'Paper receipt no. (optional)';

  @override
  String get collectPayerName => 'Paid by (if not the customer)';

  @override
  String get collectNote => 'Note (optional)';

  @override
  String get collectReviewCustomer => 'Customer';

  @override
  String get collectReviewPlan => 'Loan';

  @override
  String get collectReviewAmount => 'Amount';

  @override
  String get collectReviewMethod => 'Method';

  @override
  String get collectReviewReceipt => 'Receipt no.';

  @override
  String collectGpsAccurate(String meters) {
    return 'Location $meters m accurate';
  }

  @override
  String get collectGpsSearching => 'Finding location…';

  @override
  String get collectGpsNone => 'No location. It will be saved and flagged.';

  @override
  String get collectGpsMock => 'Fake location detected. It will be flagged.';

  @override
  String get collectHoldToConfirm => 'Hold to confirm';

  @override
  String get collectHoldHint => 'Keep holding…';

  @override
  String get collectSuccessTitle => 'Collection saved';

  @override
  String get collectCashLimitBlocked =>
      'Cash on hand is over your limit. Deposit cash before collecting more.';

  @override
  String get collectOfflineReceipt =>
      'Offline receipt number used. It will be reviewed.';

  @override
  String get receiptTitle => 'Field receipt';

  @override
  String get receiptPendingErp => 'On this phone · not synced yet';

  @override
  String get receiptCollector => 'Collected by';

  @override
  String get receiptHotline => 'Hotline';

  @override
  String get visitTitle => 'Visit check-in';

  @override
  String get visitOutcome => 'What happened?';

  @override
  String get visitOutcomePaid => 'Paid';

  @override
  String get visitOutcomePartial => 'Paid part';

  @override
  String get visitOutcomePromised => 'Promised';

  @override
  String get visitOutcomeNotHome => 'Not at home';

  @override
  String get visitOutcomeRefused => 'Refused';

  @override
  String get visitOutcomeShifted => 'Moved address';

  @override
  String get visitOutcomeDead => 'Customer died';

  @override
  String get visitOutcomeRunaway => 'Runaway';

  @override
  String get visitOutcomeReturn => 'Wants to return product';

  @override
  String get visitOutcomeOther => 'Other';

  @override
  String get visitTakePhoto => 'Take photo';

  @override
  String get visitRetake => 'Retake';

  @override
  String get visitCameraOnly => 'Camera only. The gallery cannot be used.';

  @override
  String get visitSaved => 'Visit saved';

  @override
  String visitFar(String distance) {
    return 'You are $distance from the customer pin';
  }

  @override
  String get promiseTitle => 'Promise to pay';

  @override
  String get promiseDate => 'Date';

  @override
  String get promiseAmount => 'Amount';

  @override
  String get promiseToday => 'Today';

  @override
  String get promiseTomorrow => 'Tomorrow';

  @override
  String get promiseIn3 => 'In 3 days';

  @override
  String get promiseIn7 => 'In 7 days';

  @override
  String get promisePickDate => 'Pick date';

  @override
  String get promiseReminder => 'You will get a reminder at 9:00 AM that day.';

  @override
  String get promiseSaved => 'Promise saved';

  @override
  String get noteTitle => 'Add note';

  @override
  String get noteHint => 'Write what happened…';

  @override
  String get noteCatGeneral => 'General';

  @override
  String get noteCatAddress => 'Address';

  @override
  String get noteCatFamily => 'Family';

  @override
  String get noteCatPayment => 'Payment';

  @override
  String get noteSaved => 'Note saved';

  @override
  String get tagReason => 'Reason';

  @override
  String get meAttendance => 'Attendance';

  @override
  String get meSyncCentre => 'Sync centre';

  @override
  String get meSettings => 'Settings';

  @override
  String get meLogout => 'Sign out';

  @override
  String meInToday(String time) {
    return 'In $time';
  }

  @override
  String meBreakTotal(String duration) {
    return 'Break $duration';
  }

  @override
  String get cashOnHand => 'On hand';

  @override
  String get cashTodayCash => 'Cash today';

  @override
  String get cashTodayMobile => 'Mobile today';

  @override
  String get syncCentreTitle => 'Sync centre';

  @override
  String syncLastSuccess(String time) {
    return 'Last synced $time';
  }

  @override
  String get syncNever => 'Not synced yet';

  @override
  String syncOldest(String time) {
    return 'Oldest waiting item: $time';
  }

  @override
  String get syncWaitingTitle => 'Waiting to upload';

  @override
  String get syncNothingWaiting => 'Everything is uploaded';

  @override
  String get syncProblemsTitle => 'Problems';

  @override
  String get syncNoProblems => 'No problems';

  @override
  String get syncProblemManager => 'Your manager has been notified.';

  @override
  String get syncProblemMoneyHint =>
      'Money items are never deleted. Contact your manager.';

  @override
  String get syncEntityCollection => 'Collections';

  @override
  String get syncEntityVisit => 'Visits';

  @override
  String get syncEntityNote => 'Notes';

  @override
  String get syncEntityPromise => 'Promises';

  @override
  String get syncEntityDeposit => 'Deposits';

  @override
  String get syncEntityAttendance => 'Attendance';

  @override
  String get syncEntityTag => 'Tags';

  @override
  String get syncEntityLoans => 'Loans';

  @override
  String get syncEntityCollections => 'Collections';

  @override
  String get syncEntityNotes => 'Notes';

  @override
  String get syncEntityNotices => 'Notices';

  @override
  String get syncEntityBranches => 'Branches';

  @override
  String get syncEntityStaff => 'Staff';

  @override
  String get syncEntityShifts => 'Shifts';

  @override
  String get syncEntityHolidays => 'Holidays';

  @override
  String get syncEntityOther => 'Other';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsDigits => 'Numbers';

  @override
  String get settingsDigitsBn => 'বাংলা ১২৩';

  @override
  String get settingsDigitsEn => 'English 123';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsPrivacy => 'Privacy notice';

  @override
  String get settingsAbout => 'About';

  @override
  String get logoutTitle => 'Sign out?';

  @override
  String logoutBlocked(String count) {
    return '$count items are not uploaded yet. Connect to the internet and sync first. Nothing will be deleted.';
  }

  @override
  String get logoutConfirm => 'All data on this phone will be removed.';

  @override
  String get workInTitle => 'Start your day';

  @override
  String get workOutTitle => 'End of day';

  @override
  String workOutUnsynced(String count) {
    return '$count items not uploaded yet. They are safe on your phone and will upload when online.';
  }

  @override
  String get workOutCollections => 'Collections';

  @override
  String get workOutCash => 'Cash';

  @override
  String get workOutMobile => 'Mobile';

  @override
  String get attHubTitle => 'Attendance';

  @override
  String get attHubHistory => 'Attendance history';

  @override
  String get attHubWorkTime => 'Work time';

  @override
  String attHubOverBreak(String minutes) {
    return 'Break over by $minutes';
  }

  @override
  String attHubOvertime(String minutes) {
    return 'Overtime $minutes';
  }

  @override
  String attHubOffDayWork(String minutes) {
    return 'Worked on a day off: $minutes';
  }

  @override
  String get attHubNoHistory => 'No attendance history yet';

  @override
  String get attHubStatusOnDuty => 'On duty';

  @override
  String get attHubStatusOnBreak => 'On break';

  @override
  String get attHubStatusOffDuty => 'Clocked out';

  @override
  String get attHubStatusNotStarted => 'Not started';

  @override
  String attHubOut(String time) {
    return 'Out at $time';
  }

  @override
  String get todayWorkBtn => 'Today\'s work';

  @override
  String get performanceBtn => 'Performance';

  @override
  String get attendanceBtn => 'Attendance';

  @override
  String get updateTitle => 'Update required';

  @override
  String get updateBody =>
      'A newer version is needed. Your saved work stays on the phone and will upload after the update.';

  @override
  String get updateButton => 'Update';

  @override
  String get errorGeneric => 'Something went wrong';

  @override
  String get demoBanner => 'Demo mode · sample data';

  @override
  String get required => 'Required';

  @override
  String get tagSeverity => 'Level';

  @override
  String get tagSeverityBad => 'Bad';

  @override
  String get tagSeverityLegal => 'Legal action';

  @override
  String get promiseNote => 'Note (optional)';

  @override
  String get promiseNoActiveLoan =>
      'This member has no active loan, so a promise cannot be taken.';

  @override
  String promiseReplaces(String amount, String date) {
    return 'This replaces the current promise of $amount on $date.';
  }

  @override
  String get promiseStatusOpen => 'Open';

  @override
  String get promiseStatusKept => 'Kept';

  @override
  String get promiseStatusPartial => 'Partly kept';

  @override
  String get promiseStatusBroken => 'Broken';

  @override
  String get promiseStatusCancelled => 'Cancelled';

  @override
  String get promiseStatusSuperseded => 'Replaced';

  @override
  String reminderTitle(String name) {
    return 'Promise today: $name';
  }

  @override
  String reminderBody(String amount) {
    return '$amount promised for today.';
  }

  @override
  String syncProblemRejected(String reason) {
    return 'Not accepted: $reason';
  }

  @override
  String syncProblemConflict(String reason) {
    return 'Needs office check: $reason';
  }

  @override
  String get syncMediaTitle => 'Photos waiting';

  @override
  String syncMediaCount(String count) {
    return '$count photos';
  }

  @override
  String get syncBlockedUpgrade => 'Update the app to continue syncing';

  @override
  String get settingsLanguageBn => 'বাংলা';

  @override
  String get settingsLanguageEn => 'English';

  @override
  String meStaffCode(String code) {
    return 'Staff code $code';
  }

  @override
  String get logoutButton => 'Sign out and remove data';

  @override
  String get mapNoPins => 'No customers with a map pin';

  @override
  String get mapMyLocation => 'My location';

  @override
  String mapPinsCount(String count) {
    return '$count on map';
  }

  @override
  String get todayNoTarget => 'No target set';

  @override
  String todayMore(String count) {
    return '$count more';
  }

  @override
  String todayReceiptsLow(String count) {
    return 'Only $count receipt numbers left. Connect to get more.';
  }

  @override
  String get actionMore => 'More';

  @override
  String get callHowWasIt => 'How did the call go?';

  @override
  String get callConnected => 'Talked';

  @override
  String get callNoAnswer => 'No answer';

  @override
  String get callBusy => 'Busy';

  @override
  String get callSwitchedOff => 'Phone off';

  @override
  String get callWrongNumber => 'Wrong number';

  @override
  String get callUnknown => 'Called';

  @override
  String get callSaved => 'Call saved';

  @override
  String timelineCall(String outcome) {
    return 'Call · $outcome';
  }

  @override
  String get trackingNotificationTitle => 'On duty · location shared';

  @override
  String get trackingNotificationText => 'Stops when you end work.';

  @override
  String get trackingTitle => 'Location tracking';

  @override
  String trackingOn(String provider) {
    return 'On · $provider';
  }

  @override
  String get trackingOff => 'Off (only while on duty)';

  @override
  String get trackingProviderFree => 'standard';

  @override
  String get trackingProviderPaid => 'premium';

  @override
  String get trackingFallback =>
      'Premium tracking is not in this app version; using standard.';

  @override
  String trackingLastPoint(String time) {
    return 'Last point $time';
  }

  @override
  String trackingPending(String count) {
    return '$count points waiting';
  }

  @override
  String get oemGuideTitle => 'Battery & Background Settings';

  @override
  String get oemGuideSubtitle =>
      'Some phones stop GPS when the screen turns off. Follow the steps for your phone brand to keep tracking on while on duty.';

  @override
  String get oemGuideDone => 'Got it';

  @override
  String get trackNotifReauth =>
      'Live location can\'t be sent. Please open the app once.';

  @override
  String get trackHealthOff =>
      'You are on duty, but live location is not running. Tap to fix.';

  @override
  String get trackHealthAuth =>
      'Live location was paused and is reconnecting. Keep the internet on.';

  @override
  String get trackHealthBattery =>
      'Battery saver may stop live location. Tap to allow.';

  @override
  String get trackSetupTitle => 'Background location';

  @override
  String get trackSetupEntry => 'Background setup';

  @override
  String get trackSetupWhy =>
      'On duty, the office sees your live location even when the app is closed. Many phones stop apps to save battery, so please allow the settings below. Location is never collected off duty.';

  @override
  String get trackSetupBatteryTitle => '1. Turn off battery optimisation';

  @override
  String get trackSetupBatteryBody =>
      'Let the app run in the background so the phone does not stop it. On the next screen tap “Allow”.';

  @override
  String get trackSetupAllow => 'Allow';

  @override
  String get trackSetupAllowed => 'Allowed';

  @override
  String get trackSetupNotAllowed => 'Not allowed';

  @override
  String get trackSetupUnknown => 'Unknown';

  @override
  String get trackSetupAutostartTitle =>
      '2. Allow autostart and background running';

  @override
  String trackSetupAutostartBody(String brand) {
    return 'Your phone: $brand. Follow the steps below; “Open settings” goes straight to that screen where possible.';
  }

  @override
  String get trackSetupOpenSettings => 'Open settings';

  @override
  String get trackSetupOpenFailed =>
      'Could not open the settings. Please follow the steps by hand.';

  @override
  String get trackSetupAllBrands => 'Steps for other phones';

  @override
  String get trackSetupStatusTitle => '3. Right now';

  @override
  String get trackSetupRunning => 'Live location is running';

  @override
  String get trackSetupNotRunning =>
      'On duty, but live location is not running';

  @override
  String get trackSetupOffDuty => 'Off duty — location is not collected';

  @override
  String get trackSetupAuthFailed =>
      'The server is not taking location; it fixes itself while the app is open';

  @override
  String get oemGuideXiaomiName => 'Xiaomi / Redmi / POCO (MIUI)';

  @override
  String get oemGuideXiaomiStep1 =>
      'Settings → Apps → Manage apps → [this app] → Battery saver → No restrictions';

  @override
  String get oemGuideXiaomiStep2 =>
      'Settings → Apps → Manage apps → [this app] → Autostart → turn ON';

  @override
  String get oemGuideXiaomiStep3 =>
      'Settings → Battery & performance → App battery saver → find this app → No restrictions';

  @override
  String get oemGuideSamsungName => 'Samsung (One UI)';

  @override
  String get oemGuideSamsungStep1 =>
      'Settings → Apps → [this app] → Battery → Unrestricted';

  @override
  String get oemGuideSamsungStep2 =>
      'Settings → Device care → Battery → App power management → Sleeping apps → remove this app';

  @override
  String get oemGuideSamsungStep3 =>
      'Settings → Apps → [this app] → Mobile data → Allow background data usage';

  @override
  String get oemGuideOppoName => 'Oppo / Realme (ColorOS)';

  @override
  String get oemGuideOppoStep1 =>
      'Settings → Battery → App power saving → find this app → turn OFF';

  @override
  String get oemGuideOppoStep2 =>
      'Settings → Apps → [this app] → Battery usage → Allow background activity';

  @override
  String get oemGuideOppoStep3 =>
      'Settings → Battery → More → App quick freeze → exclude this app';

  @override
  String get oemGuideVivoName => 'Vivo (Funtouch OS)';

  @override
  String get oemGuideVivoStep1 =>
      'Settings → Battery → Background app power management → turn OFF for this app';

  @override
  String get oemGuideVivoStep2 =>
      'iManager → App Management → [this app] → Background run → Allow';

  @override
  String get oemGuideVivoStep3 =>
      'Settings → Apps → [this app] → Battery → Unrestricted';

  @override
  String get oemGuideHuaweiName => 'Huawei / Honor (EMUI / MagicUI)';

  @override
  String get oemGuideHuaweiStep1 =>
      'Phone Manager → Launch manager → find this app → Manage manually';

  @override
  String get oemGuideHuaweiStep2 =>
      'Turn on Auto-launch, Secondary launch, and Run in background';

  @override
  String get oemGuideHuaweiStep3 =>
      'Settings → Battery → App launch → find this app → Manage manually → allow all three';

  @override
  String get oemGuideOneplusName => 'OnePlus / Nothing (OxygenOS)';

  @override
  String get oemGuideOneplusStep1 =>
      'Settings → Apps → [this app] → Battery → Allow background activity';

  @override
  String get oemGuideOneplusStep2 =>
      'Settings → Battery → Battery optimization → All apps → [this app] → Don\'t optimize';

  @override
  String get oemGuideOtherName => 'Other Android phones';

  @override
  String get oemGuideOtherStep1 =>
      'Settings → Apps → [this app] → Battery → Unrestricted (or Don\'t optimize)';

  @override
  String get oemGuideOtherStep2 =>
      'Settings → Battery → Battery optimization → find this app → Don\'t optimize';

  @override
  String visitSuggestTitle(String name) {
    return 'Near $name?';
  }

  @override
  String visitSuggestBody(String minutes) {
    return 'You have been here $minutes. Record a visit?';
  }

  @override
  String get visitSuggestNo => 'Not now';

  @override
  String get visitSuggestYes => 'Record visit';

  @override
  String get actionSetLocation => 'Set location';

  @override
  String get actionCorrectLocation => 'Correct location';

  @override
  String get pinIntro =>
      'Move the map until the pin sits on the customer\'s door. Tap a spot to bring it under the pin.';

  @override
  String get pinOutside => 'This position is outside Bangladesh.';

  @override
  String get pinNoteHint => 'Landmark, gate colour, floor…';

  @override
  String get pinSubmit => 'Send for approval';

  @override
  String get pinSent => 'Sent. The pin changes after a manager approves it.';

  @override
  String get pinPending => 'New location sent · waiting for manager approval';

  @override
  String get pinFailed =>
      'The server refused this location. Open the map and send it again.';

  @override
  String pinDistanceFromOld(String distance) {
    return '$distance from the current pin';
  }

  @override
  String get pinMapLabel =>
      'Map. Drag it to put the pin on the customer\'s door.';

  @override
  String get pinAt => 'Pin at';

  @override
  String pinPhoneDistance(String distance) {
    return 'You are $distance from the pin';
  }

  @override
  String pinPhoneFar(String distance) {
    return 'You are $distance from the pin. Check it is the right house: the manager sees this distance.';
  }

  @override
  String get pinPhoneUnknown => 'Your own location is not known yet.';

  @override
  String get pinPhoneMock =>
      'Your phone reports a fake location, so a manager checks this pin.';

  @override
  String get pinWillApply =>
      'This customer has no location yet: the pin is set as soon as it is sent.';

  @override
  String get pinWillApplyApprover =>
      'You can approve pins: the pin is set as soon as it is sent.';

  @override
  String get pinNeedsManager =>
      'A manager checks the new pin before it changes.';

  @override
  String get pinPhotoOptional => 'Photo of the house or shop (optional)';

  @override
  String get pinSubmitApply => 'Set pin';

  @override
  String get pinSentApplied => 'Saved. The pin is set as soon as it is sent.';

  @override
  String get pinApplyWhenSent =>
      'New location saved · it is set as soon as it is sent';

  @override
  String get pinTypeCoords => 'Type or paste coordinates';

  @override
  String get pinTypeCoordsHelp =>
      'For example 22.70123, 90.37011, or a map link';

  @override
  String get pinTypeCoordsError => 'Could not read these coordinates.';

  @override
  String get pinGo => 'Go';

  @override
  String mapNoPinCount(String count) {
    return '$count without location';
  }

  @override
  String get mapNoPinTitle => 'Customers without location';

  @override
  String pinRejected(String reason) {
    return 'Location not approved: $reason. Tap to send a new one.';
  }

  @override
  String get attendanceSelfieNeeded =>
      'Attendance needs a photo of you. Tap again and take the photo.';

  @override
  String get attendanceSelfieHint =>
      'The front camera opens to take your photo. Camera only.';

  @override
  String get mapViewMap => 'Map';

  @override
  String get mapViewList => 'List';

  @override
  String get mapFilterClear => 'Clear';

  @override
  String get mapListEmpty => 'No customers match these filters';

  @override
  String get mapListNoFix =>
      'No GPS yet · distances appear when the phone finds you';

  @override
  String coworkInviteFrom(String name) {
    return '$name wants to work with you today';
  }

  @override
  String todayVisitsJoint(String n) {
    return '$n co-work';
  }

  @override
  String get todayTargetMet => 'Target met';

  @override
  String get todayTargetPersonal => 'My target';

  @override
  String get todayOffDay => 'Day off, no target today';

  @override
  String get todayVisitTarget => 'Visit target';

  @override
  String todayVisitTargetOf(String done, String target) {
    return '$done / $target';
  }

  @override
  String get notifTitle => 'Notifications';

  @override
  String get notifMeSubtitle => 'Messages from the office and the system';

  @override
  String get notifEmpty => 'No notifications';

  @override
  String get notifEmptyBody => 'New ones appear here and stay for 90 days.';

  @override
  String get notifMarkAll => 'Mark all read';

  @override
  String get officeTitle => 'Admin';

  @override
  String get officeCollectedToday => 'Collected today';

  @override
  String get officeOutstanding => 'Outstanding';

  @override
  String get officeBrokenPromises => 'Broken promises';

  @override
  String get officePinsWaiting => 'Pins waiting';

  @override
  String get officeConflicts => 'Collection conflicts';

  @override
  String get officeActiveLoans => 'Active loans';

  @override
  String officeAsOf(String date) {
    return 'As of $date';
  }

  @override
  String get officeInbox => 'Inbox';

  @override
  String get officeInboxEmpty => 'Nothing needs attention';

  @override
  String get officeResolve => 'Resolve';

  @override
  String get officeOnDuty => 'Staff on duty';

  @override
  String get officeOnDutyEmpty => 'No one is on duty now';

  @override
  String get officeNoFix => 'No location yet';

  @override
  String officeSeenAgo(String minutes) {
    return 'Seen $minutes min ago';
  }

  @override
  String get officeBrokenEmpty =>
      'No broken promise is waiting for a follow-up';

  @override
  String get officePins => 'Pin approvals';

  @override
  String get officePinsEmpty => 'No pin move is waiting';

  @override
  String officePinDistance(String metres) {
    return 'Moved $metres m from the old pin';
  }

  @override
  String get officeApprove => 'Approve';

  @override
  String get officeReject => 'Reject';

  @override
  String get officeOpenCustomer => 'Open customer';

  @override
  String get officePinRejectReason => 'Rejected from the app';

  @override
  String get officeNotAllowed => 'You are not allowed to see or do this.';

  @override
  String get officeGone =>
      'This is no longer there. It may already be settled, or it is outside your branch.';

  @override
  String get officeResolved => 'Resolved';

  @override
  String get officePinApproved => 'Pin approved';

  @override
  String get officePinRejected => 'Pin rejected';

  @override
  String officeBattery(String percent) {
    return 'Battery $percent';
  }

  @override
  String get officeNothingYet => 'Nothing here for your permissions.';

  @override
  String get officeConflictsEmpty => 'No collection is waiting for a decision';

  @override
  String get officeConflictsNote =>
      'Only to look at. The office decides each one in admin-web: apply to another loan, apply anyway, refund or void, always with a note.';

  @override
  String get officeConflictLoanClosed => 'Loan was already closed';

  @override
  String get officeConflictLoanNotFound => 'Loan not found';

  @override
  String get officeConflictCustomerClosed => 'Customer was already closed';

  @override
  String get officeConflictOutOfScope =>
      'Outside the staff member\'s branches when taken';

  @override
  String get officeConflictOther => 'Held for the office';

  @override
  String get officeOnDutyMap => 'Show on map';

  @override
  String get officeOnDutyMapTitle => 'Staff on duty · map';

  @override
  String officeMapNoFix(String count) {
    return '$count without a location yet';
  }

  @override
  String officeFixAt(String time, String minutes) {
    return 'Last location $time · $minutes min ago';
  }

  @override
  String get officeOnBreak => 'On a break';

  @override
  String get officeFresh => 'Up to date';

  @override
  String get officeStale => 'Old location';

  @override
  String get officeLost => 'Location lost';

  @override
  String get officeMock => 'A fake-location app was on';

  @override
  String officeMapStaffA11y(String name, String state) {
    return '$name, $state';
  }

  @override
  String get officeCollectionsToday => 'Today\'s collections';

  @override
  String get officeCollectionsEmpty =>
      'No collection has reached the office today';

  @override
  String get officeCollectionsNote =>
      'Only collections that have reached the office. Collections still on phones come here after they sync. Each group has its own total; there is no single total.';

  @override
  String get officeColPosted => 'Posted';

  @override
  String get officeColWaiting => 'Waiting for check';

  @override
  String get officeColProblem => 'Problem';

  @override
  String get officeColVoided => 'Voided or refunded · not counted';

  @override
  String officeColSum(String amount, String count) {
    return '$amount · $count';
  }

  @override
  String officeColMeta(String time, String who, String receipt) {
    return '$time · $who · receipt $receipt';
  }

  @override
  String officeColVoidReason(String reason) {
    return 'Void reason: $reason';
  }

  @override
  String get pageNotFoundTitle => 'Page not found';

  @override
  String get pageNotFoundBody => 'This link does not open any page in the app.';

  @override
  String get pageNotFoundHome => 'Back to Today';

  @override
  String get navOffice => 'Admin';

  @override
  String get perfTitle => 'My performance';

  @override
  String get perfMeSubtitle => 'This month\'s collections, visits, promises';

  @override
  String get perfPrevMonth => 'Previous month';

  @override
  String get perfNextMonth => 'Next month';

  @override
  String perfCachedAt(String time) {
    return 'No internet. Showing figures from $time.';
  }

  @override
  String get perfCollected => 'Collected this month';

  @override
  String get perfPendingErp => 'Pending at the office';

  @override
  String get perfPromisesKept => 'Promises kept';

  @override
  String perfReceipts(String count) {
    return '$count receipts';
  }

  @override
  String get perfVisitsTotal => 'Visits';

  @override
  String get perfPromisesMade => 'Promises made';

  @override
  String get reportNotAllowed => 'You are not allowed to see this report.';

  @override
  String get perfPresentDays => 'Days present';

  @override
  String get perfLateDays => 'Late days';

  @override
  String get reportOffline => 'Needs internet. Try again when connected.';

  @override
  String get noticesTitle => 'Notices';

  @override
  String get noticeTitle => 'Notice';

  @override
  String get noticesEmpty => 'No notices';

  @override
  String get noticesEmptyBody => 'Notices from the office show here';

  @override
  String get noticeRead => 'Read';

  @override
  String get noticeMustRead => 'Confirm reading';

  @override
  String get noticeUnread => 'New';

  @override
  String noticeFrom(String name) {
    return 'From $name';
  }

  @override
  String get noticeMarkRead => 'I have read it';

  @override
  String get noticeThanks => 'Thanks, the office will see it';

  @override
  String noticeReadAt(String time) {
    return 'Read at $time';
  }

  @override
  String noticeReadQueued(String time) {
    return 'Read at $time · reaches the office when online';
  }

  @override
  String get noticeReadFailed =>
      'Could not be sent to the office. See the sync centre.';

  @override
  String todayNoticeOne(String title) {
    return 'New notice: $title';
  }

  @override
  String todayNoticeMany(String n) {
    return '$n notices to read and confirm';
  }

  @override
  String noticesUnreadCount(String n) {
    return '$n new';
  }

  @override
  String get noticesAllRead => 'All read';

  @override
  String get leaveTitle => 'Leave';

  @override
  String get leaveMeSubtitle => 'Ask for leave and see the answer';

  @override
  String get leaveNew => 'Ask for leave';

  @override
  String get leaveTypeCasual => 'Casual';

  @override
  String get leaveTypeSick => 'Sick';

  @override
  String get leaveTypeOther => 'Other';

  @override
  String get leavePending => 'Pending';

  @override
  String get leaveApproved => 'Approved';

  @override
  String get leaveRejected => 'Not approved';

  @override
  String get leaveCancelled => 'Withdrawn';

  @override
  String get leaveCancelDone => 'Request withdrawn';

  @override
  String leaveDays(String n) {
    return '$n days';
  }

  @override
  String leaveTotalDays(String n) {
    return '$n days in total';
  }

  @override
  String leaveAskedAt(String time) {
    return 'Asked $time';
  }

  @override
  String leaveManagerSaid(String reason) {
    return 'Manager: $reason';
  }

  @override
  String get leaveCancelAction => 'Withdraw';

  @override
  String get leaveCancelTitle => 'Withdraw this request?';

  @override
  String leaveCancelBody(String from, String to) {
    return 'The request for $from – $to will be withdrawn. You can ask again if needed.';
  }

  @override
  String get leaveCancelConfirm => 'Yes, withdraw';

  @override
  String get leaveEmpty => 'No leave requests';

  @override
  String get leaveEmptyBody => 'Tap the button below to ask';

  @override
  String leaveCachedAt(String time) {
    return 'Offline · showing what the phone had at $time';
  }

  @override
  String get leaveNeedsInternet => 'Needs internet. Try again when connected.';

  @override
  String get leaveType => 'Type of leave';

  @override
  String get leaveFrom => 'From';

  @override
  String get leaveTo => 'To';

  @override
  String get leaveReason => 'Reason (optional)';

  @override
  String get leaveReasonHint => 'e.g. sister\'s wedding';

  @override
  String get leaveOnlineNote =>
      'Sending needs internet. The manager\'s answer shows here.';

  @override
  String get leaveSend => 'Send request';

  @override
  String get leaveSent => 'Request sent';

  @override
  String get leaveErrToBeforeFrom => 'The end date cannot be before the start';

  @override
  String get leaveErrTooLong => 'At most 31 days in one request';

  @override
  String get leaveErrOverlaps =>
      'You already have a request for some of these days';

  @override
  String get leaveErrDecided => 'The manager has already decided';

  @override
  String get calendarTitle => 'Holidays and shift';

  @override
  String get calendarMeSubtitle => 'Holidays, weekly off and duty hours';

  @override
  String get calendarMyShift => 'My shift';

  @override
  String get calendarDefaultShift => 'Branch default shift';

  @override
  String calendarShiftHours(String start, String end) {
    return '$start – $end';
  }

  @override
  String calendarWeeklyOff(String days) {
    return 'Weekly off: $days';
  }

  @override
  String get calendarNoWeeklyOff => 'No weekly off';

  @override
  String calendarLateGrace(String grace, String brk) {
    return 'Late after $grace · break $brk';
  }

  @override
  String get calendarMyLeave => 'My approved leave';

  @override
  String get calendarHolidays => 'Holidays';

  @override
  String get calendarNoHolidays => 'No holidays entered for this year';

  @override
  String get calendarNoHolidaysBody =>
      'They show here once the office adds them';

  @override
  String get calendarNational => 'National';

  @override
  String get calendarBranch => 'Branch';

  @override
  String get weekdaySun => 'Sunday';

  @override
  String get weekdayMon => 'Monday';

  @override
  String get weekdayTue => 'Tuesday';

  @override
  String get weekdayWed => 'Wednesday';

  @override
  String get weekdayThu => 'Thursday';

  @override
  String get weekdayFri => 'Friday';

  @override
  String get weekdaySat => 'Saturday';

  @override
  String timelineGuarantorCall(String outcome) {
    return 'Guarantor call · $outcome';
  }

  @override
  String get guarantorNoName => 'No name';

  @override
  String get guarantorCall => 'Call the guarantor';

  @override
  String get guarantorCallShort => 'Call';

  @override
  String get guarantorNoPhone => 'No phone number';

  @override
  String get planCreditSale => 'Credit sale';

  @override
  String planPayBy(String date) {
    return 'Pay by $date';
  }

  @override
  String get planReturned => 'Returned by the office · not collectable';

  @override
  String get planCancelled => 'Cancelled by the office · not collectable';

  @override
  String get planFreqMonthly => 'Monthly';

  @override
  String get planFreqWeekly => 'Weekly';

  @override
  String get planFreqDaily => 'Daily';

  @override
  String planFreqEveryNDays(String n) {
    return 'Every $n days';
  }

  @override
  String get planFreqCustom => 'Custom dates';

  @override
  String get planProducts => 'Products';

  @override
  String planSerials(String list) {
    return 'Serial: $list';
  }

  @override
  String get planGuarantor => 'Guarantor for this plan';

  @override
  String planWrittenOff(String amount) {
    return 'Written off $amount';
  }

  @override
  String scheduleLateFee(String amount) {
    return 'incl. late fee $amount';
  }

  @override
  String scheduleLinePaidOn(String date) {
    return 'Paid on $date';
  }

  @override
  String scheduleDaysLate(String days) {
    return '$days days late';
  }

  @override
  String get scheduleMissed => 'Missed';

  @override
  String scheduleLinePayments(String seq) {
    return 'Payments for installment $seq';
  }

  @override
  String scheduleReceiptNo(String no) {
    return 'Receipt $no';
  }

  @override
  String schedulePaidOf(String paid, String left) {
    return 'Paid $paid · left $left';
  }

  @override
  String get planTotal => 'Loan total';

  @override
  String get planPaidSoFar => 'Paid so far';

  @override
  String get planLeft => 'Outstanding';

  @override
  String planRemainingInstallments(String n) {
    return '$n remaining';
  }

  @override
  String get phoneErpPrimary => 'Office';

  @override
  String get phoneAdded => 'Added';

  @override
  String get phoneAddNumber => 'Add number';

  @override
  String get phoneAddTitle => 'Add phone numbers';

  @override
  String get phoneAddHint =>
      'You can add several numbers at once. The office\'s number stays as it is.';

  @override
  String phoneNumberN(String n) {
    return 'Number $n';
  }

  @override
  String get phoneWhose => 'Whose number';

  @override
  String get phoneWhoseHint => 'wife, shop, son';

  @override
  String phoneDropRow(String n) {
    return 'Drop number $n';
  }

  @override
  String get phoneAnother => 'Another number';

  @override
  String get phoneErrInvalid =>
      'Enter a Bangladesh mobile number (01XXXXXXXXX)';

  @override
  String get phoneErrDuplicate => 'The customer already has this number';

  @override
  String get phoneErrRepeated => 'This number is typed twice';

  @override
  String get phoneErrEmpty => 'Type at least one number';

  @override
  String get phoneKeptHere =>
      'These numbers are for field work only; they do not change the member\'s main record.';

  @override
  String get phoneSave => 'Save numbers';

  @override
  String phoneSavedN(String n) {
    return 'Numbers added: $n';
  }

  @override
  String get phonePending => 'Waiting to be sent to the server';

  @override
  String get phoneRemove => 'Remove number';

  @override
  String get phoneRemoveTitle => 'Remove this number?';

  @override
  String phoneRemoveBody(String number) {
    return '$number will be removed from the customer. Only numbers added in the field can be removed; the office\'s numbers stay.';
  }

  @override
  String get phoneRemoved => 'Number removed';

  @override
  String get phoneRemoveOffline =>
      'Internet is needed to remove a number. Try again when online.';

  @override
  String get phoneRemoveNotAllowed => 'This number cannot be removed.';

  @override
  String get receiptView => 'Receipt';

  @override
  String get receiptOpenCustomer => 'Open customer';

  @override
  String get receiptNotOnPhone => 'This receipt is not on this phone';

  @override
  String collectionEditedWas(String amount) {
    return 'edited · was $amount';
  }

  @override
  String get collectionDeletedTag => 'deleted';

  @override
  String get alertsTitle => 'Notifications';

  @override
  String get alertsEmptyTitle => 'Nothing is waiting for you';

  @override
  String get alertsEmptyBody =>
      'Promises due today, new tasks, co-work requests and notices from the office show here.';

  @override
  String alertPromiseToday(String amount) {
    return 'Promised $amount for today';
  }

  @override
  String get alertNoticeUnread => 'Notice from the office, not read yet';

  @override
  String get alertNoticeMustRead =>
      'Notice from the office: please confirm you read it';

  @override
  String get filterAllBranches => 'All branches';

  @override
  String get farTitle => 'Far from the customer\'s pin';

  @override
  String farBody(String distance) {
    return 'You are $distance from the customer\'s pin. You can still record it; the office will see the distance.';
  }

  @override
  String get farConfirm => 'Record anyway';

  @override
  String get attTilePending => 'Not given yet';

  @override
  String get attTileDone => 'Given';

  @override
  String get workPosted => 'Posted by the office';

  @override
  String get workPromises => 'Promises';

  @override
  String get workEmptyTitle => 'No work recorded on this day';

  @override
  String get workTabMine => 'My work';

  @override
  String get workTabTeam => 'Other staff';

  @override
  String get teamEmptyTitle => 'No work by other staff on this day';

  @override
  String get teamEmptyBody =>
      'Visits, promises, collections and pins of your branch colleagues show here with their names.';

  @override
  String get alertsTeamSection => 'Other staff today';

  @override
  String get alertsTeamMore => 'See all';

  @override
  String get workEmptyBody =>
      'Visits, collections, promises, notes, pins, calls and finished tasks show here.';

  @override
  String get workPrevDay => 'Previous day';

  @override
  String get workNextDay => 'Next day';

  @override
  String get workPin => 'Map pin sent';

  @override
  String get marksVisitToday => 'Visited today';

  @override
  String get marksVisitMonth => 'Visited this month';

  @override
  String get marksVisitNone => 'Not visited this month';

  @override
  String get marksPaid => 'Paid this month';

  @override
  String get marksPending => 'Collected, waiting to sync';

  @override
  String get marksPaidNone => 'Nothing paid this month';

  @override
  String get marksPromiseOpen => 'Has an open promise';

  @override
  String get marksPromiseNone => 'No open promise';

  @override
  String get marksPinSet => 'Map pin set';

  @override
  String get marksPinMissing => 'No map pin';

  @override
  String get monthTitle => 'This month';

  @override
  String monthLastVisit(String date) {
    return 'Last visit $date';
  }

  @override
  String monthPending(String amount) {
    return 'Waiting to sync: $amount';
  }

  @override
  String monthPromise(String date) {
    return 'Promise on $date';
  }

  @override
  String monthInvoices(String total, String open) {
    return 'Loans: $total · with a balance: $open';
  }

  @override
  String planRolledHidden(String n) {
    return '$n unpaid instalments were moved to a later one and are hidden';
  }

  @override
  String get detailDirections => 'Directions';

  @override
  String get detailNoAddress => 'No address';

  @override
  String erpRiskBadge(String grade) {
    return 'Risk grade $grade';
  }

  @override
  String get erpRiskLow => 'low risk';

  @override
  String get erpRiskMedium => 'medium risk';

  @override
  String get erpRiskHigh => 'high risk';

  @override
  String timelineCollector(String name) {
    return 'by $name';
  }

  @override
  String timelineVisitBy(String name) {
    return 'visited by $name';
  }

  @override
  String timelinePromiseBy(String name) {
    return 'promise taken by $name';
  }

  @override
  String timelinePinBy(String name) {
    return 'pin set by $name';
  }

  @override
  String get timelinePinSet => 'Customer pin set';

  @override
  String get timelinePinPending =>
      'Customer pin proposed · waiting for approval';

  @override
  String get timelinePinRejected => 'Customer pin not approved';

  @override
  String get timelineAdvance => 'advance';

  @override
  String get timelineRemoved => 'removed by the office';

  @override
  String get collectSameDayWarning =>
      'This loan already has a collection today. The office may need to decide on this one.';

  @override
  String get customerAssignedToMe => 'Your customer';

  @override
  String get customerUnassigned => 'Not assigned to anyone';

  @override
  String customerAssignedTo(String name) {
    return '$name\'s customer';
  }

  @override
  String customerBranch(String branch) {
    return '$branch branch';
  }

  @override
  String get exitAppTitle => 'Close the app?';

  @override
  String get exitAppBody =>
      'Work that is not sent yet stays safe on this phone.';

  @override
  String get exitAppStay => 'Stay';

  @override
  String get exitAppConfirm => 'Close the app';

  @override
  String visitAlreadyToday(String time, String count) {
    return 'This customer was already visited $count time(s) today (last at $time). You can still record another visit.';
  }

  @override
  String get primerRequired => 'All permissions are needed to use this app';

  @override
  String get primerDeniedLocation =>
      'Location is required so your manager can track your field work. Tap to allow.';

  @override
  String get primerDeniedCamera =>
      'Camera is required for visit photos and selfies. Tap to allow.';

  @override
  String get primerDeniedNotifications =>
      'Notifications are needed for reminders and messages. Tap to allow.';

  @override
  String get primerDeniedBattery =>
      'Battery optimisation must be turned off so tracking keeps running. Tap to allow.';

  @override
  String get primerOpenSettings => 'Open settings';

  @override
  String get primerDeniedForever =>
      'You blocked this permission. Open phone settings to allow it.';

  @override
  String get locationGatePermission => 'Allow location permission';

  @override
  String get locationGateRetry => 'Check again';

  @override
  String get attendanceNeedsLocation =>
      'Location is required to record attendance. Turn on GPS and try again.';

  @override
  String get gpsStatusOn => 'GPS is on';

  @override
  String get gpsStatusOff => 'GPS is off';

  @override
  String get gpsTurnOn => 'Turn on GPS';

  @override
  String get gpsMockWarning =>
      'Fake/mock location is not allowed. Disable mock locations to continue.';

  @override
  String get statusDeposited => 'Deposited';

  @override
  String get collectWhichInvoice => 'Which loan';

  @override
  String collectInvoiceCount(String count) {
    return '$count active loans for this member — pick the right one';
  }

  @override
  String get customerRefresh => 'Reload from server';

  @override
  String get customerRefreshDone => 'Updated from the server';

  @override
  String get customerRefreshOffline =>
      'Needs internet. Showing the data saved on this phone.';

  @override
  String get customerRefreshBusy =>
      'The server is busy. Try again in a minute.';

  @override
  String get customerRefreshNotFound =>
      'The server no longer has this customer for you. The data on this phone is kept.';

  @override
  String get customerRefreshDenied =>
      'You don\'t have permission to reload this customer.';

  @override
  String customerRefreshFailed(String code) {
    return 'Couldn\'t reload. Showing the saved data. Code: $code';
  }

  @override
  String get placeIconShop => 'Shop';

  @override
  String get placeIconMarket => 'Market';

  @override
  String get placeIconMosque => 'Mosque';

  @override
  String get placeIconSchool => 'School';

  @override
  String get placeIconBank => 'Bank';

  @override
  String get placeIconHospital => 'Hospital';

  @override
  String get placeIconBusStop => 'Bus stop';

  @override
  String get placeIconOffice => 'Office';

  @override
  String get placeIconLandmark => 'Landmark';

  @override
  String get placeIconOther => 'Other';

  @override
  String get placeNewTitle => 'New place on the map';

  @override
  String get placeEditTitle => 'Change this place';

  @override
  String get placeNewHint =>
      'Everyone in your branch sees the name next to the marker.';

  @override
  String get placeName => 'Name';

  @override
  String get placeNameHint => 'e.g. Karim Store';

  @override
  String get placeNameRequired => 'Write a name';

  @override
  String get placeKind => 'Kind of place';

  @override
  String get placeNote => 'Note (optional)';

  @override
  String get placeNoteHint => 'e.g. Blue gate, next to the tea stall';

  @override
  String get placeAdd => 'Add to the map';

  @override
  String get placeSave => 'Save';

  @override
  String placeSavedNew(String name) {
    return '$name is on the map';
  }

  @override
  String get placeSaved => 'Saved';

  @override
  String get placeGone => 'This place is no longer on the map.';

  @override
  String get placeAddedByMe => 'You added this place';

  @override
  String placeAddedBy(String name) {
    return 'Added by $name';
  }

  @override
  String get placeWaitingToSend =>
      'Saved on the phone; it is sent when there is internet.';

  @override
  String get placeMoveQueued =>
      'Your move request is saved and is sent when there is internet. The marker stays until the office approves.';

  @override
  String placeMovePending(String name) {
    return '$name asked to move it; waiting for the office.';
  }

  @override
  String get placeMoveApproved => 'The office moved it as asked.';

  @override
  String placeMoveRejected(String reason) {
    return 'The office did not move it: $reason';
  }

  @override
  String get placeEdit => 'Edit';

  @override
  String get placeRequestMove => 'Ask to move';

  @override
  String placeUpdatedAt(String at) {
    return 'Last change $at';
  }

  @override
  String get placeErrMovePending => 'Someone else already asked to move it.';

  @override
  String get placeErrMoveTooShort =>
      'The new point is almost the same as the old one.';

  @override
  String get placeErrOutside => 'This point is outside Bangladesh.';

  @override
  String get placeErrNotOwner =>
      'Only the person who added it or the office can change it.';

  @override
  String get placeErrGeneric => 'The server did not accept this change.';

  @override
  String placeMoveTitle(String name) {
    return 'Move $name';
  }

  @override
  String get placeMoveHint =>
      'Move the map until the pin sits on the right spot.';

  @override
  String placeMoveDistance(String n) {
    return '$n m from where it is now';
  }

  @override
  String get placeMoveReason => 'Why? (optional)';

  @override
  String get placeMoveDragFirst => 'Move the map first';

  @override
  String get placeMoveSend => 'Send to the office';

  @override
  String get placeMoveNow => 'Move';

  @override
  String get placeMoveNowHint =>
      'Move the map until the pin sits on the right spot. The marker moves as soon as you save, even without internet.';

  @override
  String get placeMoveNowSave => 'Move here';

  @override
  String get placeMovedNow =>
      'Moved. It is sent to the server when there is internet.';

  @override
  String get syncEntityPlace => 'Map place';

  @override
  String get placeErrMoveNeedsManage =>
      'Only the office can move a place directly.';

  @override
  String get filterInstallment => 'Installment';

  @override
  String get filterCredit => 'Credit sale';

  @override
  String get kindInstallment => 'Installment';

  @override
  String get kindCredit => 'Credit';

  @override
  String kindInstallmentCount(String n) {
    return '$n installment';
  }

  @override
  String kindCreditCount(String n) {
    return '$n credit';
  }

  @override
  String kindLabelA11y(String kinds) {
    return 'Active loans: $kinds';
  }

  @override
  String monthVisitWho(String name) {
    return 'Visit: $name';
  }

  @override
  String get monthToday => 'today';

  @override
  String monthPaidAmount(String amount) {
    return 'Paid: $amount';
  }

  @override
  String monthPromiseAmount(String amount) {
    return 'Promise: $amount';
  }

  @override
  String promisedBy(String name) {
    return 'Promised by $name';
  }

  @override
  String get kindCash => 'Cash';

  @override
  String kindCashCount(String n) {
    return '$n cash';
  }

  @override
  String get planCashSale => 'Cash sale';

  @override
  String get monthOffice => 'office';

  @override
  String monthMore(String n) {
    return '+$n';
  }

  @override
  String get mediaQueueHint =>
      'Photos go to the server on their own, separately from the other work. Nothing is deleted from this phone until the server has the photo.';

  @override
  String get mediaStuckHint =>
      'These photos keep failing. The phone still tries them on its own; tap Retry to try now. Nothing is deleted from this phone until the server has the photo.';

  @override
  String get mediaKindSelfie => 'Attendance photo';

  @override
  String get mediaKindVisit => 'Visit photo';

  @override
  String get mediaKindSlip => 'Deposit slip';

  @override
  String get mediaKindPin => 'Map pin photo';

  @override
  String get mediaKindOther => 'Photo';

  @override
  String get mediaStateWaiting => 'Waiting to upload';

  @override
  String mediaStateFailed(String reason) {
    return 'Not uploaded yet: $reason';
  }

  @override
  String mediaNextTry(String tries, String time) {
    return 'Tried $tries times · tries again at $time';
  }

  @override
  String get mediaRetryAll => 'Upload all now';

  @override
  String get mediaReasonNetwork => 'no connection to the server';

  @override
  String get mediaReasonTimeout => 'the network was too slow';

  @override
  String get mediaReasonMissing => 'the photo file is no longer on this phone';

  @override
  String get mediaReasonDeleted =>
      'the office deleted this photo on the server';

  @override
  String get mediaReasonInvalid =>
      'the server did not accept the photo\'s details';

  @override
  String get mediaReasonSignature =>
      'the upload link was refused or had expired';

  @override
  String get mediaReasonNotUploaded => 'the server did not receive the photo';

  @override
  String get mediaReasonServer => 'the server is not answering right now';

  @override
  String mediaReasonCode(String code) {
    return 'the server answered $code';
  }

  @override
  String mediaStepPresign(String reason) {
    return '$reason (getting the upload link)';
  }

  @override
  String mediaStepUpload(String reason) {
    return '$reason (sending the photo)';
  }

  @override
  String mediaStepConfirm(String reason) {
    return '$reason (confirming)';
  }

  @override
  String get attNotRequired =>
      'Your account does not give attendance. There is nothing to do here.';

  @override
  String get promiseFollowUpAction => 'New promise (follow-up)';

  @override
  String promiseFollowUpOf(String amount, String date) {
    return 'Follow-up of the broken promise of $amount for $date';
  }

  @override
  String promiseAttempt(String n) {
    return 'Attempt $n';
  }

  @override
  String get todayBrokenTitle => 'Broken promises to follow up';

  @override
  String todayBrokenRow(String amount, String date) {
    return '$amount · was due $date';
  }

  @override
  String get tagKindAbsconded => 'Runaway';

  @override
  String get tagKindLegal => 'Legal action';

  @override
  String get tagKindRefused => 'Refuses to pay';

  @override
  String get tagKindOther => 'Bad tag';

  @override
  String get tagKindFraud => 'Fraud suspected';

  @override
  String get tagKindBrokenPromise => 'Broken promises';

  @override
  String get tagKindPlanEnded => 'Long overdue';

  @override
  String tagA11y(String kind) {
    return 'Bad tag: $kind';
  }

  @override
  String tagVisitA11y(String kind) {
    return 'Last visit: $kind';
  }

  @override
  String detailRunawayVisit(String when) {
    return 'The last visit says runaway · $when';
  }

  @override
  String get homeFilterBroken => 'Broken promise';

  @override
  String get homeFilterEmpty => 'Nobody in this list';

  @override
  String get homeFilterEmptyBody => 'Pick another list above.';

  @override
  String get homeFilterShowAll => 'Show all';

  @override
  String get homeFiltersA11y => 'Work list filters';

  @override
  String get quickActionsA11y => 'Shortcuts';

  @override
  String quickBadgeA11y(String label, String count) {
    return '$label: $count waiting';
  }

  @override
  String get settingsSectionAccount => 'Account';

  @override
  String get settingsSectionWork => 'Work';

  @override
  String get settingsSectionLocation => 'Location & battery';

  @override
  String get settingsSectionDisplay => 'Display & language';

  @override
  String get settingsSectionPrivacy => 'Privacy';

  @override
  String get settingsSectionAbout => 'Help & about';

  @override
  String get roleFieldStaff => 'Field staff';

  @override
  String get roleBranchManager => 'Branch manager';

  @override
  String get roleAreaManager => 'Area manager';

  @override
  String get roleSuperAdmin => 'Super admin';

  @override
  String get roleViewer => 'Viewer';

  @override
  String get settingsLogoutHint => 'Everything must be synced first';

  @override
  String get settingsSyncHint => 'Sending status';

  @override
  String get settingsTrackingHint => 'Only while on duty';

  @override
  String get settingsTrackingOn => 'On';

  @override
  String get settingsTrackingOff => 'Off';

  @override
  String get settingsTrackingProblem => 'Needs attention';

  @override
  String get settingsBatteryGuideHint => 'Steps for your phone brand';

  @override
  String get settingsLanguageHint => 'The language of the app';

  @override
  String get settingsDigitsHint => 'Digit style';

  @override
  String get settingsThemeHint => 'Light or dark screen';

  @override
  String get settingsHighContrastTitle => 'High contrast';

  @override
  String get settingsHighContrastHint => 'Easier to read in sunlight';

  @override
  String get settingsDeviceTitle => 'Device ID';

  @override
  String get settingsDeviceHint => 'For the office, if asked';

  @override
  String get settingsServerTitle => 'Server';

  @override
  String get settingsServerHint => 'Where the app sends its work';

  @override
  String get settingsServerLive => 'Live';

  @override
  String get settingsServerDemo => 'Demo';

  @override
  String get settingsMeHint => 'Language, theme, location, privacy';

  @override
  String get settingsCalendarHint => 'Holidays and duty hours';

  @override
  String get statusReturned => 'Returned';

  @override
  String get returnedCustomerMark => 'Returned product customer';

  @override
  String get returnedCustomerOnlyA11y =>
      'Returned product customer, every invoice returned, cannot be opened';

  @override
  String get returnedInvoicesTitle => 'Returned invoices';

  @override
  String get returnedInvoicesNote =>
      'Returned by the office. Counted in no total and nothing can be collected on them.';

  @override
  String get returnedInvoiceNoPayments => 'No payments on this invoice';

  @override
  String returnedPaymentsTitle(String count) {
    return 'Payments ($count)';
  }

  @override
  String get returnedPaymentMark =>
      'Payment to a returned invoice · not counted';

  @override
  String get lateSmall => 'Small late';

  @override
  String get lateBig => 'Big late';

  @override
  String lateToday(String time) {
    return '$time late today';
  }

  @override
  String lateTodayHalf(String time) {
    return '$time late today · half duty';
  }

  @override
  String lateDay(String time) {
    return '$time late';
  }

  @override
  String lateDayHalf(String time) {
    return '$time late · half duty';
  }

  @override
  String get lateMakesAbsent => 'This late made 1 absent day';

  @override
  String get lateSummaryTitle => 'Late this month';

  @override
  String lateSmallProgress(String n, String per) {
    return 'Small late $n/$per';
  }

  @override
  String lateSmallCount(String n) {
    return 'Small late $n';
  }

  @override
  String lateBigProgress(String n, String per) {
    return 'Big late $n/$per';
  }

  @override
  String lateDeduct(String days) {
    return '$days days deducted';
  }

  @override
  String get lateNoneThisMonth => 'No late days this month';

  @override
  String lateTotals(String small, String big) {
    return 'In all: small late $small · big late $big';
  }

  @override
  String lateRuleGrace(String grace) {
    return 'Up to $grace is not late';
  }

  @override
  String lateRuleSmall(String big, String n) {
    return 'Late under $big: every $n = 1 absent day';
  }

  @override
  String lateRuleSmallOff(String big) {
    return 'Late under $big: no day deducted';
  }

  @override
  String lateRuleAll(String n) {
    return 'Late: every $n = 1 absent day';
  }

  @override
  String get lateRuleAllOff => 'Late days are not deducted';

  @override
  String lateRuleBig(String big) {
    return '$big or more late: half duty that day (½ day deducted)';
  }

  @override
  String get lateRuleReset => 'Counting starts again every month';

  @override
  String get attMonthTitle => 'My month';

  @override
  String get monthPrev => 'Previous month';

  @override
  String get monthNext => 'Next month';

  @override
  String get monthNoDays => 'No days of this month on this phone';

  @override
  String get monthEstimate =>
      'Offline: worked out from the days on this phone. The server\'s count comes when online.';

  @override
  String monthSavedAt(String time) {
    return 'Saved count · $time';
  }

  @override
  String get marksPaidEarlier => 'paid earlier, not for the current promise';

  @override
  String get marksPromiseBroken => 'Latest promise broken';

  @override
  String get marksPromisePartial => 'Latest promise partly kept';

  @override
  String promiseMarkBroken(String days) {
    return 'Promise broken · $days';
  }

  @override
  String promiseMarkBrokenTimes(String n, String days) {
    return 'Promise broken ×$n · $days';
  }

  @override
  String promiseMarkPartial(String paid, String total, String days) {
    return 'Partly kept $paid of $total · $days';
  }

  @override
  String promiseMarkPaidOpen(String date) {
    return 'Paid · promise open $date';
  }

  @override
  String get promiseMarkPaidOpenNoDate => 'Paid · promise open';

  @override
  String promiseMarkAgain(String date) {
    return 'Promised again $date';
  }

  @override
  String get promiseMarkAgainNoDate => 'Promised again';

  @override
  String promiseMarkOpen(String date) {
    return 'Promise open $date';
  }

  @override
  String get promiseMarkOpenNoDate => 'Promise open';

  @override
  String get homeKpiBroken => 'Broken promise';

  @override
  String get quickPromises => 'Promise';

  @override
  String get promiseScreenTitle => 'Promises';

  @override
  String get promiseTabBroken => 'Broken';

  @override
  String get promiseTabToday => 'Today';

  @override
  String get promiseTabUpcoming => 'Upcoming';

  @override
  String get promiseTabAll => 'All';

  @override
  String promiseTabA11y(String tab, String count) {
    return '$tab: $count';
  }

  @override
  String get promiseTabEmpty => 'No promises here';

  @override
  String get promiseBrokenEmpty => 'No broken promises';

  @override
  String get promiseBrokenEmptyBody =>
      'Everyone kept their promise or has paid since.';

  @override
  String get promiseResolvedKept => 'Promise kept';

  @override
  String get promiseResolvedPaid => 'Paid after the promise broke';

  @override
  String promiseForDate(String date) {
    return 'for $date';
  }

  @override
  String get promiseHistoryTitle => 'Promise history';

  @override
  String get promiseHistorySeeAll => 'See all';

  @override
  String get promiseHistoryEmpty => 'No promises yet';

  @override
  String promiseHistoryRow(String amount, String date) {
    return '$amount for $date';
  }

  @override
  String promiseHistoryMadeOn(String date) {
    return 'made $date';
  }

  @override
  String promiseHistoryPaidTowards(String paid, String total) {
    return 'Paid towards it $paid of $total';
  }

  @override
  String get promiseHistoryOffline =>
      'No internet: these are the promises on this phone. Pull down to load the full history.';

  @override
  String get promiseHistoryNotFound =>
      'The server does not have this customer in your list. These are the promises on this phone.';

  @override
  String get promiseHistoryFailed =>
      'Could not load the full history. These are the promises on this phone.';

  @override
  String get promiseHistoryMore => 'Show more';

  @override
  String get promiseMonthNone => 'No promises this month';

  @override
  String promiseMonthMade(String n) {
    return 'Promises this month: $n';
  }

  @override
  String promiseMonthKept(String n) {
    return '$n kept';
  }

  @override
  String promiseMonthBroken(String n) {
    return '$n broken';
  }

  @override
  String promiseMonthPartial(String n) {
    return '$n partly kept';
  }

  @override
  String get erpAgeJustNow => 'just now';

  @override
  String erpAgeMinutes(String n) {
    return '$n min ago';
  }

  @override
  String erpAgeHours(String n) {
    return '$n h ago';
  }

  @override
  String erpAgeDays(String n) {
    return '$n days ago';
  }

  @override
  String freshPullUpdated(String age) {
    return 'Updated from the server · $age';
  }

  @override
  String get freshPullPartial =>
      'Partly updated from the server; the rest comes with the next sync';

  @override
  String freshPullRecent(String age) {
    return 'Data is up to date · updated $age';
  }

  @override
  String freshPullBusy(String age) {
    return 'An update is running, last update $age';
  }

  @override
  String freshPullErpDown(String age) {
    return 'The server didn\'t answer, last update $age';
  }

  @override
  String get freshPullErpDownNoTime =>
      'The server didn\'t answer. Showing the latest data on the phone.';

  @override
  String get freshPullSynced => 'Synced with the server';

  @override
  String get freshPullOffline =>
      'No internet. Showing the data saved on this phone.';

  @override
  String freshPullFailed(String code) {
    return 'Couldn\'t sync. Showing the saved data. Code: $code';
  }

  @override
  String homeErpUpdated(String age) {
    return 'Updated $age';
  }

  @override
  String homeErpUpdatedLabel(String age) {
    return 'Last update from the server: $age';
  }

  @override
  String customerFreshErp(String age) {
    return 'From the server · $age';
  }

  @override
  String customerFreshNotInErp(String age) {
    return 'Not found on the server, last update $age';
  }

  @override
  String get locationGateDutyTitle => 'Location is needed for duty';

  @override
  String get locationGateDutyBody =>
      'Your work is recorded with your location, also while the app is closed. Do the steps below; the app opens again by itself.';

  @override
  String get locationGateStepPermission => '1. Allow location';

  @override
  String get locationGateStepPermissionHint =>
      'Press the button and choose \"While using the app\".';

  @override
  String get locationGateStepAlways => '2. Choose \"Allow all the time\"';

  @override
  String get locationGateStepAlwaysHint =>
      'On the screen that opens: Permissions → Location → \"Allow all the time\". Then come back to the app.';

  @override
  String get locationGateStepGps => '4. Turn on GPS';

  @override
  String get locationGateStepGpsHint =>
      'Press the button, then \"OK\" in the box that appears.';

  @override
  String get locationGateAllowAlways => 'Allow all the time';

  @override
  String get locationGateStepDone => 'Done';

  @override
  String get locationGateStepTodo => 'Still to do';

  @override
  String get actionLocationTitle => 'Location needed';

  @override
  String get actionLocationOff => 'GPS is off. Turn it on, then save again.';

  @override
  String get actionLocationPermission =>
      'The app may not use your location. Allow it, then save again.';

  @override
  String get actionLocationNoFix =>
      'Your location is not found yet. Stand in the open for a moment and save again.';

  @override
  String get trackingAlertGpsOffTitle => 'GPS is off — turn it on now';

  @override
  String get trackingAlertGpsOffBody =>
      'You are on duty: location is needed. Tap to turn it on.';

  @override
  String get trackingAlertLostTitle =>
      'Your location is not arriving — open the app';

  @override
  String get trackingAlertLostBody =>
      'Open the app once so your location is sent again.';

  @override
  String get trackingAlertChannel => 'Location alerts';

  @override
  String get pushChannelPromises => 'Promise reminders';

  @override
  String get pushChannelGeneral => 'Messages and notices';

  @override
  String get hrErpDown => 'The ERP is not answering right now.';

  @override
  String attOverrideStatus(String status) {
    return 'Changed by admin: $status';
  }

  @override
  String attOverrideReason(String reason) {
    return 'Reason: $reason';
  }

  @override
  String attOverrideBy(String name, String at) {
    return '$name · $at';
  }

  @override
  String get attOverridePresent => 'Present';

  @override
  String get attOverrideHalfDay => 'Half day present';

  @override
  String get attOverrideAbsent => 'Absent';

  @override
  String get attOverrideLeave => 'On leave';

  @override
  String get attOverrideHoliday => 'Holiday';

  @override
  String get attOverrideWeeklyOff => 'Weekly off';

  @override
  String get attOverrideLate => 'Late';

  @override
  String attMonthPresent(String days) {
    return 'Present: $days days';
  }

  @override
  String get syncEntityCowork => 'Joint work';

  @override
  String get syncEntityCustomers => 'Customers';

  @override
  String get syncEntityPins => 'Location proposals';

  @override
  String get syncEntityPromises => 'Promises';

  @override
  String get syncEntityVisits => 'Visits';

  @override
  String get syncEntityTasks => 'Tasks';

  @override
  String get syncProgressStarting => 'Connecting…';

  @override
  String syncProgressLoading(String what, String count) {
    return 'Loading $what: $count';
  }

  @override
  String get syncProgressDone => 'Done';

  @override
  String get showPin => 'Show PIN';

  @override
  String get hidePin => 'Hide PIN';

  @override
  String get attendanceSaving => 'Giving attendance…';

  @override
  String get attendanceSavedTick => 'Saved on the phone';

  @override
  String get attendanceSavedIn =>
      'Work started. It goes to the office when online.';

  @override
  String get attendanceSavedOut =>
      'Work ended. It goes to the office when online.';

  @override
  String get loginWithPin => 'Sign in with PIN';

  @override
  String mapNoPinShort(String count) {
    return 'No location $count';
  }

  @override
  String get loginHeroTitle => 'Sign in';

  @override
  String get adminForbidden => 'You do not have permission for this.';

  @override
  String get adminInboxResolve => 'Mark handled';

  @override
  String attOverrideSentence(
    String date,
    String status,
    String admin,
    String reason,
  ) {
    return 'Your attendance on $date was marked \"$status\" by $admin: $reason';
  }

  @override
  String get attOverrideAnAdmin => 'an admin';

  @override
  String get bootstrapFailedOffline =>
      'No internet connection. Connect and try again; it continues from what is already downloaded.';

  @override
  String get bootstrapFailedSlow =>
      'The server is answering slowly. Try again; it continues from where it stopped.';

  @override
  String get bootstrapFailedServer =>
      'The server had a problem. Try again in a moment.';

  @override
  String bootstrapFailedOther(String code) {
    return 'Could not download ($code). Try again.';
  }

  @override
  String bootstrapResumeNote(String count) {
    return '$count records are already saved on the phone.';
  }

  @override
  String snapshotRunning(String count) {
    return 'Downloading · $count so far';
  }

  @override
  String snapshotStopped(String count) {
    return 'Download paused · $count so far';
  }

  @override
  String get promiseByMe => 'Me';

  @override
  String detailInvoiceNo(String no) {
    return 'Loan $no';
  }

  @override
  String promiseOwnerIs(String name) {
    return 'customer of $name';
  }

  @override
  String promisePaidByCollection(String amount, String date, String name) {
    return 'Paid $amount on $date, collected by $name';
  }

  @override
  String promisePaidByErp(String amount, String date) {
    return 'Paid $amount on $date';
  }

  @override
  String promiseCollectedBy(String name) {
    return 'collected by $name';
  }

  @override
  String get promisePaidAtOffice => 'paid at the office';

  @override
  String promiseRegisteredBy(String name) {
    return 'recorded by $name';
  }

  @override
  String get promisePendingInErp => 'waiting to be posted';

  @override
  String attOverrideStatusErp(String status) {
    return 'Corrected by the office: $status';
  }

  @override
  String get addrErpLabel => 'Main';

  @override
  String get addrErpLabelLong => 'Main address';

  @override
  String get addrSecondaryLabel => 'Second address';

  @override
  String addrAddedBy(String who) {
    return 'Added by $who';
  }

  @override
  String addrChangedBy(String who) {
    return 'Changed by $who';
  }

  @override
  String get addrOffice => 'Office';

  @override
  String get addrWaitingSend => 'Waiting to send';

  @override
  String get addrPendingChip => 'Waiting for approval';

  @override
  String get addrRequestWaitingSend => 'Request waiting to send';

  @override
  String addrPendingEdit(String text) {
    return 'Asked to change it to: $text';
  }

  @override
  String get addrPendingRemove => 'Asked to remove it';

  @override
  String addrReasonIs(String reason) {
    return 'Reason: $reason';
  }

  @override
  String get addrOfflineConflict =>
      'Someone else added an address first, so yours was sent for approval. Nothing to retry.';

  @override
  String get addrOfflineConflictShort =>
      'Added offline while another address existed';

  @override
  String get addrRemoveDirect => 'Remove';

  @override
  String get addrHistory => 'Address history';

  @override
  String get addrReasonLabel => 'Reason';

  @override
  String get addrErrEmpty => 'Write the address';

  @override
  String get addrErrSame => 'This is the address already saved';

  @override
  String addrErrTooLong(String max) {
    return 'Keep the address within $max characters';
  }

  @override
  String addrErrReasonShort(String min) {
    return 'Write a reason of at least $min characters';
  }

  @override
  String addrErrReasonLong(String max) {
    return 'Keep the reason within $max characters';
  }

  @override
  String get addrSendRequest => 'Send request';

  @override
  String get addrAddTitle => 'Add a second address';

  @override
  String get addrAddNote =>
      'The main address stays as it is. Once added, changing or removing this address needs approval.';

  @override
  String get addrRequestEditTitle => 'Ask to change the second address';

  @override
  String get addrRequestRemoveTitle => 'Ask to remove the second address';

  @override
  String get addrRequestNote =>
      'The current address stays until a manager decides. Works without internet; it is sent when you are online.';

  @override
  String get addrEditDirectTitle => 'Change the second address';

  @override
  String get addrRemoveDirectTitle => 'Remove the second address';

  @override
  String get addrDirectNote =>
      'Applied at once for everyone, no approval needed. Works without internet; it is sent when you are online.';

  @override
  String get addrSaved => 'Address added';

  @override
  String get addrRequested => 'Request sent for approval';

  @override
  String get addrChanged => 'Address changed';

  @override
  String get addrRemoved => 'Address removed';

  @override
  String get addrHistoryEmpty => 'No changes yet';

  @override
  String get addrHistoryOffline =>
      'No internet. Address history needs internet.';

  @override
  String get addrStatusApplied => 'Applied';

  @override
  String get addrStatusPending => 'Waiting';

  @override
  String get addrStatusApproved => 'Approved';

  @override
  String get addrStatusRejected => 'Rejected';

  @override
  String get addrStatusSuperseded => 'Replaced';

  @override
  String get addrKindAdded => 'Added';

  @override
  String get addrKindSetByOffice => 'Set by the office';

  @override
  String get addrKindRemovedByOffice => 'Removed by the office';

  @override
  String get addrKindEditRequest => 'Request to change';

  @override
  String get addrKindConflictRequest => 'Added offline, sent for approval';

  @override
  String get addrKindRemoveRequest => 'Request to remove';

  @override
  String addrDecidedBy(String who) {
    return 'Decided by $who';
  }

  @override
  String addrPrevious(String text) {
    return 'Before: $text';
  }

  @override
  String get syncEntityAddress => 'Second address';

  @override
  String get payStateMaturedUnpaid => 'Matured unpaid';

  @override
  String get loansTitle => 'Loans';

  @override
  String get loanOutstanding => 'Outstanding (as per server)';

  @override
  String get loanArrears => 'Arrears';

  @override
  String get loanInstalment => 'Instalment';

  @override
  String get loanMaturity => 'Maturity date';

  @override
  String get loanStatusActive => 'Active';

  @override
  String get loanStatusPaidOff => 'Paid off';

  @override
  String get loanStatusClosed => 'Closed';

  @override
  String get loanStatusWrittenOff => 'Written off';

  @override
  String get loanStatusCancelled => 'Cancelled';

  @override
  String get loanNextInstalments => 'Next instalments';

  @override
  String get receiptOrgName =>
      'Ashar Alo Integrated Village Development Cooperative Society Ltd.';

  @override
  String get syncEntitySamities => 'Samities';

  @override
  String get samityFilterLabel => 'Samity';

  @override
  String samityFilterCount(String count) {
    return 'Samity ($count)';
  }

  @override
  String get samityFilterTitle => 'Choose samity';

  @override
  String get samityFilterAll => 'All samities';

  @override
  String get samityInactive => 'Closed';

  @override
  String samityLineLabel(String name) {
    return 'Samity: $name';
  }

  @override
  String get navKhata => 'Ledger';

  @override
  String get navMore => 'More';

  @override
  String get dockCollectA11y => 'Collect';

  @override
  String get statusSheetTitle => 'Right now';

  @override
  String get statusBranch => 'Branch';

  @override
  String get statusNetwork => 'Internet';

  @override
  String get statusGps => 'GPS';

  @override
  String get statusSync => 'Sync';

  @override
  String get statusOpenSync => 'Open sync centre';

  @override
  String statusPillA11y(String branch, String network) {
    return 'Status: $branch, $network';
  }

  @override
  String get khataTitle => 'Ledger';

  @override
  String get khataDayTotal => 'Collected today';

  @override
  String get khataCash => 'Cash';

  @override
  String get khataMobile => 'Mobile & bank';

  @override
  String get khataReceiptCount => 'Receipts';

  @override
  String get khataReceipts => 'Today\'s receipts';

  @override
  String get khataNoReceipts => 'No collection yet today';

  @override
  String get khataNoReceiptsBody =>
      'Your first collection\'s receipt will appear here.';

  @override
  String get khataOnPhone => 'On phone · not synced';

  @override
  String get khataAtOffice => 'Saved on server';

  @override
  String get khataBooks => 'More ledgers';

  @override
  String khataReceiptA11y(String name, String amount, String state) {
    return '$name, $amount, $state';
  }

  @override
  String get orgFullName => 'Ashar Alo Sarbik Gram Unnayan Samabay Samity Ltd.';

  @override
  String get khataOwnBooks => 'Collection books';

  @override
  String get khataSheet => 'Collection sheet';

  @override
  String get khataSheetHint => 'By samity: who paid today and who has not';

  @override
  String khataSheetKicker(String n) {
    return '$n samities';
  }

  @override
  String get khataSheetNoSamity => 'No samity';

  @override
  String khataSheetMembers(String n) {
    return '$n members';
  }

  @override
  String khataSheetPaidOf(String paid, String due) {
    return '$paid/$due paid';
  }

  @override
  String get khataSheetExpected => 'Due today';

  @override
  String get khataSheetCollected => 'Collected today';

  @override
  String get khataSheetArrears => 'Arrears';

  @override
  String get khataSheetRemaining => 'Left today';

  @override
  String khataSheetInstalment(String amount) {
    return 'Instalment $amount';
  }

  @override
  String get khataSheetNotDue => 'Nothing due today';

  @override
  String get khataSheetPaid => 'Paid today';

  @override
  String get khataSheetDue => 'Due today';

  @override
  String get khataSheetEmpty => 'No members in this branch';

  @override
  String get khataSheetEmptyBody => 'Members appear here after a sync.';

  @override
  String get khataSheetFromPhone =>
      'Today\'s collections are this phone\'s count; final after sync.';

  @override
  String get khataArrears => 'Arrears list';

  @override
  String get khataArrearsHint => 'How long each member is late, oldest first';

  @override
  String khataArrearsKicker(String n, String amount) {
    return '$n members · $amount in total';
  }

  @override
  String get khataArrearsNone => 'Nobody is in arrears';

  @override
  String get khataArrearsNoneBody => 'Everyone is paying on time.';

  @override
  String get khataPlanner => 'Instalment planner';

  @override
  String get khataPlannerHint =>
      'Amount and number of instalments → each instalment';

  @override
  String get khataPlannerNote =>
      'For working out only. No interest or service charge is included; nothing is saved or sent.';

  @override
  String get khataPlannerAmount => 'Total amount';

  @override
  String get khataPlannerCount => 'Number of instalments';

  @override
  String get khataPlannerFrequency => 'How often';

  @override
  String get khataPlannerWeekly => 'Weekly';

  @override
  String get khataPlannerFortnightly => 'Fortnightly';

  @override
  String get khataPlannerMonthly => 'Monthly';

  @override
  String get khataPlannerEach => 'Each instalment';

  @override
  String get khataPlannerLast => 'Last instalment';

  @override
  String get khataPlannerEnds => 'Ends on';

  @override
  String get khataPlannerEmpty =>
      'Enter an amount and the number of instalments';

  @override
  String khataPlannerLineNo(String n) {
    return 'Instalment $n';
  }

  @override
  String get khataPlannerSchedule => 'Instalment dates';

  @override
  String khataBucketRange(String from, String to) {
    return '$from–$to days';
  }

  @override
  String khataBucketOver(String n) {
    return 'More than $n days';
  }

  @override
  String col2ChipFull(String amount) {
    return 'Full $amount';
  }

  @override
  String get cust2ViewList => 'List';

  @override
  String cust2Father(String name) {
    return 'Father: $name';
  }

  @override
  String get cust2Contact => 'Contact & address';

  @override
  String get pinNoFix =>
      'Your position was not found. Check that GPS is on, step into the open and tap again.';

  @override
  String get stmtAction => 'Statement';

  @override
  String get stmtTitle => 'Statement';

  @override
  String get stmtShare => 'Share statement';

  @override
  String get stmtMember => 'Member';

  @override
  String get stmtSamity => 'Samity';

  @override
  String get stmtPaid => 'Paid';

  @override
  String get stmtOutstanding => 'Outstanding';

  @override
  String get stmtDate => 'Date';

  @override
  String get stmtDue => 'Instalment';

  @override
  String get stmtNoLoans => 'No loan of this member is on the phone';

  @override
  String get stmtOnPhone =>
      'On phone · not synced — the collections below have not reached the server and are not in the outstanding yet';

  @override
  String stmtPrinted(String time) {
    return 'Made: $time';
  }

  @override
  String get dutyBreakLocationOff => 'Break — location off';

  @override
  String get fixGradeGood => 'Good';

  @override
  String get fixGradeFair => 'Fair';

  @override
  String get fixGradePoor => 'Poor';

  @override
  String fixAccuracyMetres(String m) {
    return '±$m m';
  }

  @override
  String fixGradeSemantics(String label) {
    return 'Location quality: $label';
  }

  @override
  String get locationGateStepPrecise => '3. Turn on \"Precise location\"';

  @override
  String get locationGateStepPreciseHint =>
      'The phone now gives only an \"approximate location\", which can be 1–3 km off. Press the button, then: Settings → Apps → Ashar Alo → Permissions → Location → turn on \"Use precise location\". Then come back to the app.';

  @override
  String get locationGatePreciseOpen => 'Open app settings';

  @override
  String pinPoorFix(String m) {
    return 'Your phone\'s position is poor (±$m m). A pin placed from it may land in the wrong spot. Step into the open and try again, or move the map and place the pin yourself.';
  }

  @override
  String get pinRetryFix => 'Try again';

  @override
  String get pinPlaceOnMap => 'Place on map';

  @override
  String get pinPlaceOnMapHint =>
      'Drag the map until the pin sits on the customer\'s door, or tap that spot on the map. Then press the button below.';

  @override
  String get routeTitle => 'Today\'s route';

  @override
  String get routeFigDue => 'Due today';

  @override
  String get routeFigPinned => 'With a pin';

  @override
  String get routeFigTotal => 'Route (straight line)';

  @override
  String get routeSortedNearest => 'Nearest first from where you are';

  @override
  String get routeOffDuty => 'Start duty to sort by distance';

  @override
  String get routeOffDutyBody =>
      'Off duty the app does not read your location, so the list is in the usual order (samity, then name).';

  @override
  String get routeOnBreak =>
      'Break — location off. Sorted by distance again when the break ends';

  @override
  String get routeLocating => 'Finding your location…';

  @override
  String get routeNoFix => 'No location found';

  @override
  String get routeNoFixBody =>
      'The list is in the usual order. Step into the open and try again.';

  @override
  String get routeRelocate => 'Locate again';

  @override
  String routeStopNo(String no) {
    return 'Stop $no';
  }

  @override
  String routeFromYou(String d) {
    return '$d from you';
  }

  @override
  String routeFromPrevious(String d) {
    return '$d from the previous';
  }

  @override
  String routeNoPin(String count) {
    return 'No pin ($count)';
  }

  @override
  String get routeNoPinHint =>
      'These members have no location pin, so they are not in the route order.';

  @override
  String get routeEmpty => 'No one is due today';

  @override
  String get routeEmptyBody =>
      'Members with an instalment due today show here.';

  @override
  String get routeInstalment => 'Instalment';

  @override
  String routePaidToday(String amount) {
    return 'Collected today $amount';
  }

  @override
  String routeNavigateA11y(String name) {
    return '$name: directions';
  }

  @override
  String routeCollectA11y(String name) {
    return '$name: collect';
  }

  @override
  String get offlineMapTitle => 'Save the area map';

  @override
  String get offlineMapHint => 'See the roads without internet';

  @override
  String offlineMapBody(String days) {
    return 'The map of this area is kept on the phone, so the roads show without internet (for up to $days days).';
  }

  @override
  String get offlineAreaVisible => 'The part of the map in view';

  @override
  String get offlineAreaPins => 'Around the branch\'s member pins';

  @override
  String get offlineFigArea => 'Area';

  @override
  String get offlineFigZoom => 'Zoom';

  @override
  String get offlineFigTiles => 'Tiles';

  @override
  String offlineKm2(String n) {
    return '$n km²';
  }

  @override
  String offlineWifiHint(String mb) {
    return 'Better on Wi-Fi: it may use about $mb MB of data.';
  }

  @override
  String offlineTimeHint(String minutes) {
    return 'It takes about $minutes min; keep this page open.';
  }

  @override
  String offlineZoomCut(String cap, String zoom) {
    return 'It would be more than $cap tiles, so zoom is saved up to $zoom.';
  }

  @override
  String offlineTooLarge(String area, String max) {
    return 'The area is too large ($area). The office allows at most $max. Zoom the map in and try again.';
  }

  @override
  String offlineTooManyTiles(String cap) {
    return 'This area needs more than $cap tiles. Zoom the map in and try again.';
  }

  @override
  String get offlineNoArea =>
      'No area to save: no member of the branch has a pin.';

  @override
  String get offlineNotAllowed =>
      'The office has not allowed map downloads yet.';

  @override
  String get offlineStart => 'Start download';

  @override
  String get offlineAgain => 'Download again';

  @override
  String get offlineCancel => 'Stop';

  @override
  String get offlineStayHint =>
      'Leaving this page stops the download; what is saved stays.';

  @override
  String offlineProgress(String done, String total) {
    return '$done / $total tiles';
  }

  @override
  String get offlineDone => 'Map saved';

  @override
  String get offlineCancelled => 'Download stopped';

  @override
  String offlineResult(String fetched, String kept, String failed) {
    return 'New $fetched · already saved $kept · not received $failed';
  }

  @override
  String get offlineFailedHint =>
      'Some tiles did not arrive — check the internet and try again.';
}
