import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';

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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
    Locale('bn'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Ashar Alo'**
  String get appName;

  /// No description provided for @navToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get navToday;

  /// No description provided for @navCustomers.
  ///
  /// In en, this message translates to:
  /// **'Customers'**
  String get navCustomers;

  /// No description provided for @actionCollect.
  ///
  /// In en, this message translates to:
  /// **'Collect'**
  String get actionCollect;

  /// No description provided for @actionVisit.
  ///
  /// In en, this message translates to:
  /// **'Visit'**
  String get actionVisit;

  /// No description provided for @actionPromise.
  ///
  /// In en, this message translates to:
  /// **'Promise'**
  String get actionPromise;

  /// No description provided for @actionNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get actionNote;

  /// No description provided for @actionNavigate.
  ///
  /// In en, this message translates to:
  /// **'Navigate'**
  String get actionNavigate;

  /// No description provided for @actionSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get actionSave;

  /// No description provided for @actionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// No description provided for @actionContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get actionContinue;

  /// No description provided for @actionBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get actionBack;

  /// No description provided for @actionDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get actionDone;

  /// No description provided for @actionRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get actionRetry;

  /// No description provided for @actionSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get actionSyncNow;

  /// No description provided for @actionReceiptPdf.
  ///
  /// In en, this message translates to:
  /// **'Receipt as PDF (print or save)'**
  String get actionReceiptPdf;

  /// No description provided for @actionShareReceipt.
  ///
  /// In en, this message translates to:
  /// **'Share receipt'**
  String get actionShareReceipt;

  /// No description provided for @actionNewPromise.
  ///
  /// In en, this message translates to:
  /// **'New promise'**
  String get actionNewPromise;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use the phone number and password from your branch manager'**
  String get loginSubtitle;

  /// No description provided for @loginPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get loginPhone;

  /// No description provided for @loginPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get loginPassword;

  /// No description provided for @loginButton.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginButton;

  /// No description provided for @loginErrorInvalid.
  ///
  /// In en, this message translates to:
  /// **'Phone number or password is wrong'**
  String get loginErrorInvalid;

  /// No description provided for @loginErrorNetwork.
  ///
  /// In en, this message translates to:
  /// **'No internet. The first sign-in needs internet.'**
  String get loginErrorNetwork;

  /// No description provided for @loginErrorLocked.
  ///
  /// In en, this message translates to:
  /// **'Too many wrong passwords. Try again after {time}.'**
  String loginErrorLocked(String time);

  /// No description provided for @loginErrorLockedNoTime.
  ///
  /// In en, this message translates to:
  /// **'Too many wrong passwords. Try again a little later.'**
  String get loginErrorLockedNoTime;

  /// No description provided for @loginErrorLockedIp.
  ///
  /// In en, this message translates to:
  /// **'Too many wrong attempts from this network. Try again after {time}.'**
  String loginErrorLockedIp(String time);

  /// No description provided for @loginErrorLockedIpNoTime.
  ///
  /// In en, this message translates to:
  /// **'Too many wrong attempts from this network. Try again a little later.'**
  String get loginErrorLockedIpNoTime;

  /// No description provided for @loginDeviceRequestId.
  ///
  /// In en, this message translates to:
  /// **'Request number: {id}'**
  String loginDeviceRequestId(String id);

  /// No description provided for @loginDeviceNotApproved.
  ///
  /// In en, this message translates to:
  /// **'This phone is new. An approval request has been sent to the office. Sign in again once your manager approves it.'**
  String get loginDeviceNotApproved;

  /// No description provided for @loginRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get loginRetry;

  /// No description provided for @loginErrorOtherUserUnsynced.
  ///
  /// In en, this message translates to:
  /// **'This phone still has data from the previous user that hasn\'t been sent to the office. Ask that user to sign in on this phone and send everything, then sign in again.'**
  String get loginErrorOtherUserUnsynced;

  /// No description provided for @loginErrorForbidden.
  ///
  /// In en, this message translates to:
  /// **'Can\'t sign in (code: {code}). Tell your branch manager this code.'**
  String loginErrorForbidden(String code);

  /// No description provided for @loginDemoHint.
  ///
  /// In en, this message translates to:
  /// **'Demo: 01712345678 (field officer) or 01712345679 (manager) / demo1234'**
  String get loginDemoHint;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @changePasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Set a new password'**
  String get changePasswordTitle;

  /// No description provided for @changePasswordBody.
  ///
  /// In en, this message translates to:
  /// **'For your security, choose a new password before you start.'**
  String get changePasswordBody;

  /// No description provided for @changePasswordCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get changePasswordCurrent;

  /// No description provided for @changePasswordNew.
  ///
  /// In en, this message translates to:
  /// **'New password (at least 8 characters)'**
  String get changePasswordNew;

  /// No description provided for @changePasswordConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm new password'**
  String get changePasswordConfirm;

  /// No description provided for @changePasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'The two passwords do not match'**
  String get changePasswordMismatch;

  /// No description provided for @changePasswordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Use at least 8 characters'**
  String get changePasswordTooShort;

  /// No description provided for @changePasswordWrong.
  ///
  /// In en, this message translates to:
  /// **'Current password is wrong'**
  String get changePasswordWrong;

  /// No description provided for @changePasswordOnline.
  ///
  /// In en, this message translates to:
  /// **'Changing the password needs internet'**
  String get changePasswordOnline;

  /// No description provided for @pinSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Set a 4-digit PIN'**
  String get pinSetupTitle;

  /// No description provided for @pinSetupBody.
  ///
  /// In en, this message translates to:
  /// **'You will use this PIN to open the app quickly. It stays on this phone.'**
  String get pinSetupBody;

  /// No description provided for @pinConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the PIN again'**
  String get pinConfirmTitle;

  /// No description provided for @pinMismatch.
  ///
  /// In en, this message translates to:
  /// **'PINs did not match. Try again.'**
  String get pinMismatch;

  /// No description provided for @pinWeak.
  ///
  /// In en, this message translates to:
  /// **'Too easy to guess. Avoid 1234 or 1111.'**
  String get pinWeak;

  /// No description provided for @pinUnlockTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN'**
  String get pinUnlockTitle;

  /// No description provided for @pinChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking your PIN and signing you in…'**
  String get pinChecking;

  /// No description provided for @pinUnlockGreeting.
  ///
  /// In en, this message translates to:
  /// **'Welcome back, {name}'**
  String pinUnlockGreeting(String name);

  /// No description provided for @pinWrong.
  ///
  /// In en, this message translates to:
  /// **'Wrong PIN. {left} tries left.'**
  String pinWrong(int left);

  /// No description provided for @pinLockedOut.
  ///
  /// In en, this message translates to:
  /// **'Too many wrong PINs. Sign in with your password. Your saved work is safe.'**
  String get pinLockedOut;

  /// No description provided for @pinForgot.
  ///
  /// In en, this message translates to:
  /// **'Forgot PIN? Sign in with password'**
  String get pinForgot;

  /// No description provided for @keypadBackspace.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get keypadBackspace;

  /// No description provided for @keypadClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get keypadClear;

  /// No description provided for @consentTitle.
  ///
  /// In en, this message translates to:
  /// **'What this app records'**
  String get consentTitle;

  /// No description provided for @consentIntro.
  ///
  /// In en, this message translates to:
  /// **'Please read this before you start work.'**
  String get consentIntro;

  /// No description provided for @consentDutyOnly.
  ///
  /// In en, this message translates to:
  /// **'Location is recorded only while you are on duty (from work-in to work-out). Never outside duty hours.'**
  String get consentDutyOnly;

  /// No description provided for @consentWhy.
  ///
  /// In en, this message translates to:
  /// **'It is used to show visits on the map, confirm collections and plan routes.'**
  String get consentWhy;

  /// No description provided for @consentVisible.
  ///
  /// In en, this message translates to:
  /// **'When tracking is on you will always see a notification and a status chip.'**
  String get consentVisible;

  /// No description provided for @consentPhotos.
  ///
  /// In en, this message translates to:
  /// **'Photos are taken only with the camera, with date, time and place.'**
  String get consentPhotos;

  /// No description provided for @consentRetention.
  ///
  /// In en, this message translates to:
  /// **'Location points are deleted after 90 days.'**
  String get consentRetention;

  /// No description provided for @consentMembers.
  ///
  /// In en, this message translates to:
  /// **'Member NID, phone and guarantor details are personal data. Use them for your work only; never share them.'**
  String get consentMembers;

  /// No description provided for @consentAgree.
  ///
  /// In en, this message translates to:
  /// **'I understand and agree'**
  String get consentAgree;

  /// No description provided for @consentVersion.
  ///
  /// In en, this message translates to:
  /// **'Privacy notice {version}'**
  String consentVersion(String version);

  /// No description provided for @primerTitle.
  ///
  /// In en, this message translates to:
  /// **'Allow these on your phone'**
  String get primerTitle;

  /// No description provided for @primerLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get primerLocation;

  /// No description provided for @primerLocationBody.
  ///
  /// In en, this message translates to:
  /// **'To attach your position to collections and visits, and to share it while you are on duty. \"While using the app\" is enough: a visible notification keeps tracking on with the screen off.'**
  String get primerLocationBody;

  /// No description provided for @primerCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get primerCamera;

  /// No description provided for @primerCameraBody.
  ///
  /// In en, this message translates to:
  /// **'For visit and deposit-slip photos. The gallery is never used.'**
  String get primerCameraBody;

  /// No description provided for @primerNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get primerNotifications;

  /// No description provided for @primerNotificationsBody.
  ///
  /// In en, this message translates to:
  /// **'For promise reminders and messages from your manager.'**
  String get primerNotificationsBody;

  /// No description provided for @primerBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery optimisation'**
  String get primerBattery;

  /// No description provided for @primerBatteryBody.
  ///
  /// In en, this message translates to:
  /// **'Some phones stop apps in the background. We will show you how to keep this app running during duty.'**
  String get primerBatteryBody;

  /// No description provided for @primerAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get primerAllow;

  /// No description provided for @primerAllowed.
  ///
  /// In en, this message translates to:
  /// **'Allowed'**
  String get primerAllowed;

  /// No description provided for @bootstrapTitle.
  ///
  /// In en, this message translates to:
  /// **'Getting your customers'**
  String get bootstrapTitle;

  /// No description provided for @bootstrapBody.
  ///
  /// In en, this message translates to:
  /// **'Downloading your assigned customers so you can work offline.'**
  String get bootstrapBody;

  /// No description provided for @greetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning, {name}'**
  String greetingMorning(String name);

  /// No description provided for @greetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon, {name}'**
  String greetingAfternoon(String name);

  /// No description provided for @greetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening, {name}'**
  String greetingEvening(String name);

  /// No description provided for @syncSynced.
  ///
  /// In en, this message translates to:
  /// **'Synced'**
  String get syncSynced;

  /// No description provided for @syncSyncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing…'**
  String get syncSyncing;

  /// No description provided for @syncQueued.
  ///
  /// In en, this message translates to:
  /// **'{count} waiting'**
  String syncQueued(String count);

  /// No description provided for @syncProblems.
  ///
  /// In en, this message translates to:
  /// **'{count} problems'**
  String syncProblems(String count);

  /// No description provided for @syncOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get syncOffline;

  /// No description provided for @networkOnline.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get networkOnline;

  /// No description provided for @savedOnPhone.
  ///
  /// In en, this message translates to:
  /// **'Saved on phone · will sync'**
  String get savedOnPhone;

  /// No description provided for @reachedServer.
  ///
  /// In en, this message translates to:
  /// **'Reached the server'**
  String get reachedServer;

  /// No description provided for @dutyOff.
  ///
  /// In en, this message translates to:
  /// **'Off duty'**
  String get dutyOff;

  /// No description provided for @dutyOn.
  ///
  /// In en, this message translates to:
  /// **'On duty'**
  String get dutyOn;

  /// No description provided for @dutyOnSince.
  ///
  /// In en, this message translates to:
  /// **'On duty · since {time}'**
  String dutyOnSince(String time);

  /// No description provided for @dutyOnBreak.
  ///
  /// In en, this message translates to:
  /// **'On break'**
  String get dutyOnBreak;

  /// No description provided for @dutyBreakSince.
  ///
  /// In en, this message translates to:
  /// **'On break · {duration}'**
  String dutyBreakSince(String duration);

  /// No description provided for @dutyTracking.
  ///
  /// In en, this message translates to:
  /// **'Tracking on'**
  String get dutyTracking;

  /// No description provided for @dutyStartWork.
  ///
  /// In en, this message translates to:
  /// **'Start work'**
  String get dutyStartWork;

  /// No description provided for @dutyEndWork.
  ///
  /// In en, this message translates to:
  /// **'End work'**
  String get dutyEndWork;

  /// No description provided for @dutyStartBreak.
  ///
  /// In en, this message translates to:
  /// **'Start break'**
  String get dutyStartBreak;

  /// No description provided for @dutyEndBreak.
  ///
  /// In en, this message translates to:
  /// **'End break'**
  String get dutyEndBreak;

  /// No description provided for @dutyDetails.
  ///
  /// In en, this message translates to:
  /// **'Today\'s duty details'**
  String get dutyDetails;

  /// No description provided for @expandShow.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get expandShow;

  /// No description provided for @expandHide.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get expandHide;

  /// No description provided for @todayCollectedDetails.
  ///
  /// In en, this message translates to:
  /// **'Today\'s collection details'**
  String get todayCollectedDetails;

  /// No description provided for @dutyRowShift.
  ///
  /// In en, this message translates to:
  /// **'Office time'**
  String get dutyRowShift;

  /// No description provided for @dutyRowIn.
  ///
  /// In en, this message translates to:
  /// **'Attendance'**
  String get dutyRowIn;

  /// No description provided for @dutyRowBreak.
  ///
  /// In en, this message translates to:
  /// **'Break'**
  String get dutyRowBreak;

  /// No description provided for @dutyRowOut.
  ///
  /// In en, this message translates to:
  /// **'Work end'**
  String get dutyRowOut;

  /// No description provided for @dutyRowOvertime.
  ///
  /// In en, this message translates to:
  /// **'Overtime'**
  String get dutyRowOvertime;

  /// No description provided for @dutyOnTime.
  ///
  /// In en, this message translates to:
  /// **'On time'**
  String get dutyOnTime;

  /// No description provided for @dutyNotYet.
  ///
  /// In en, this message translates to:
  /// **'Not yet'**
  String get dutyNotYet;

  /// No description provided for @dutyBreakOf.
  ///
  /// In en, this message translates to:
  /// **'{taken} of {limit}'**
  String dutyBreakOf(String taken, String limit);

  /// No description provided for @dutyOfficeOver.
  ///
  /// In en, this message translates to:
  /// **'Office time is over. You can end work now.'**
  String get dutyOfficeOver;

  /// No description provided for @dutyEndBreakFirst.
  ///
  /// In en, this message translates to:
  /// **'End your break first, then you can end work.'**
  String get dutyEndBreakFirst;

  /// No description provided for @dutyNotStarted.
  ///
  /// In en, this message translates to:
  /// **'You have not started work today'**
  String get dutyNotStarted;

  /// No description provided for @dutyEnded.
  ///
  /// In en, this message translates to:
  /// **'Work ended at {time}'**
  String dutyEnded(String time);

  /// No description provided for @todayCollected.
  ///
  /// In en, this message translates to:
  /// **'Collected today'**
  String get todayCollected;

  /// No description provided for @todayOfTarget.
  ///
  /// In en, this message translates to:
  /// **'of {target}'**
  String todayOfTarget(String target);

  /// No description provided for @todayVisits.
  ///
  /// In en, this message translates to:
  /// **'Visits'**
  String get todayVisits;

  /// No description provided for @todayCashOnHand.
  ///
  /// In en, this message translates to:
  /// **'Cash on hand'**
  String get todayCashOnHand;

  /// No description provided for @todayProblemsBanner.
  ///
  /// In en, this message translates to:
  /// **'{count} problems need your attention'**
  String todayProblemsBanner(String count);

  /// No description provided for @todayPromisedSection.
  ///
  /// In en, this message translates to:
  /// **'Promised today'**
  String get todayPromisedSection;

  /// No description provided for @todayDueSection.
  ///
  /// In en, this message translates to:
  /// **'Due today'**
  String get todayDueSection;

  /// No description provided for @todayOverdueSection.
  ///
  /// In en, this message translates to:
  /// **'Overdue · nearest first'**
  String get todayOverdueSection;

  /// No description provided for @todayAllDone.
  ///
  /// In en, this message translates to:
  /// **'All caught up'**
  String get todayAllDone;

  /// No description provided for @todayAllDoneBody.
  ///
  /// In en, this message translates to:
  /// **'No promises or dues left for today.'**
  String get todayAllDoneBody;

  /// No description provided for @homeKpiPromised.
  ///
  /// In en, this message translates to:
  /// **'Promised'**
  String get homeKpiPromised;

  /// No description provided for @homeKpiDue.
  ///
  /// In en, this message translates to:
  /// **'Due today'**
  String get homeKpiDue;

  /// No description provided for @homeKpiOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get homeKpiOverdue;

  /// No description provided for @homeKpiLabel.
  ///
  /// In en, this message translates to:
  /// **'{label}: {count} customers'**
  String homeKpiLabel(String label, String count);

  /// No description provided for @homeWorkListTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s work list'**
  String get homeWorkListTitle;

  /// No description provided for @homeWorkListBody.
  ///
  /// In en, this message translates to:
  /// **'Promised, due today, then nearest overdue'**
  String get homeWorkListBody;

  /// No description provided for @homeLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get homeLoading;

  /// No description provided for @homeTargetPct.
  ///
  /// In en, this message translates to:
  /// **'{pct}% done'**
  String homeTargetPct(String pct);

  /// No description provided for @todayCashWarning.
  ///
  /// In en, this message translates to:
  /// **'Cash on hand is {pct}% of your limit. Please deposit soon.'**
  String todayCashWarning(String pct);

  /// No description provided for @customersTitle.
  ///
  /// In en, this message translates to:
  /// **'Customers'**
  String get customersTitle;

  /// No description provided for @customersSearch.
  ///
  /// In en, this message translates to:
  /// **'Name, code, mobile or loan no.'**
  String get customersSearch;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterDueToday.
  ///
  /// In en, this message translates to:
  /// **'Due today'**
  String get filterDueToday;

  /// No description provided for @filterOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get filterOverdue;

  /// No description provided for @filterPromisedToday.
  ///
  /// In en, this message translates to:
  /// **'Promised today'**
  String get filterPromisedToday;

  /// No description provided for @filterMine.
  ///
  /// In en, this message translates to:
  /// **'Mine'**
  String get filterMine;

  /// No description provided for @filterBadSuggested.
  ///
  /// In en, this message translates to:
  /// **'Possibly bad'**
  String get filterBadSuggested;

  /// No description provided for @filterTagged.
  ///
  /// In en, this message translates to:
  /// **'Tagged'**
  String get filterTagged;

  /// No description provided for @filterNoPin.
  ///
  /// In en, this message translates to:
  /// **'No pin'**
  String get filterNoPin;

  /// No description provided for @filterPaidThisMonth.
  ///
  /// In en, this message translates to:
  /// **'Paid this month'**
  String get filterPaidThisMonth;

  /// No description provided for @filterNotPaidThisMonth.
  ///
  /// In en, this message translates to:
  /// **'Not paid this month'**
  String get filterNotPaidThisMonth;

  /// No description provided for @sortDistance.
  ///
  /// In en, this message translates to:
  /// **'Nearest'**
  String get sortDistance;

  /// No description provided for @sortDaysOverdue.
  ///
  /// In en, this message translates to:
  /// **'Most overdue'**
  String get sortDaysOverdue;

  /// No description provided for @sortAmount.
  ///
  /// In en, this message translates to:
  /// **'Highest balance'**
  String get sortAmount;

  /// No description provided for @sortName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get sortName;

  /// No description provided for @customersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No customers match'**
  String get customersEmpty;

  /// No description provided for @customersEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Try another filter or search.'**
  String get customersEmptyBody;

  /// No description provided for @customersReload.
  ///
  /// In en, this message translates to:
  /// **'Reload customers'**
  String get customersReload;

  /// No description provided for @customersLoadingCount.
  ///
  /// In en, this message translates to:
  /// **'Loading customers… ({count} so far)'**
  String customersLoadingCount(String count);

  /// No description provided for @customersLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading your branch\'s customers…'**
  String get customersLoading;

  /// No description provided for @customersLoadingBody.
  ///
  /// In en, this message translates to:
  /// **'The first load can take a minute. Keep the internet on.'**
  String get customersLoadingBody;

  /// No description provided for @customersNone.
  ///
  /// In en, this message translates to:
  /// **'No customers on this phone yet'**
  String get customersNone;

  /// No description provided for @customersNoneBody.
  ///
  /// In en, this message translates to:
  /// **'Pull down or tap Reload to load your branch\'s customers.'**
  String get customersNoneBody;

  /// No description provided for @customersLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load customers'**
  String get customersLoadFailed;

  /// No description provided for @customersLoadFailedBody.
  ///
  /// In en, this message translates to:
  /// **'Check the internet, then pull down or tap Reload. Code: {code}'**
  String customersLoadFailedBody(String code);

  /// No description provided for @customersCount.
  ///
  /// In en, this message translates to:
  /// **'{count} customers'**
  String customersCount(String count);

  /// No description provided for @statusOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get statusOverdue;

  /// No description provided for @statusOverdueDays.
  ///
  /// In en, this message translates to:
  /// **'{days} overdue'**
  String statusOverdueDays(String days);

  /// No description provided for @statusDueToday.
  ///
  /// In en, this message translates to:
  /// **'Due today'**
  String get statusDueToday;

  /// No description provided for @statusPromised.
  ///
  /// In en, this message translates to:
  /// **'Promised'**
  String get statusPromised;

  /// No description provided for @statusCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get statusCurrent;

  /// No description provided for @statusPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid up'**
  String get statusPaid;

  /// No description provided for @statusBadSuggested.
  ///
  /// In en, this message translates to:
  /// **'Possibly bad'**
  String get statusBadSuggested;

  /// No description provided for @statusTagged.
  ///
  /// In en, this message translates to:
  /// **'Tagged'**
  String get statusTagged;

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get statusPending;

  /// No description provided for @statusMock.
  ///
  /// In en, this message translates to:
  /// **'Fake GPS'**
  String get statusMock;

  /// No description provided for @statusQueued.
  ///
  /// In en, this message translates to:
  /// **'On phone'**
  String get statusQueued;

  /// No description provided for @statusSent.
  ///
  /// In en, this message translates to:
  /// **'Waiting at the office'**
  String get statusSent;

  /// No description provided for @statusPosted.
  ///
  /// In en, this message translates to:
  /// **'Recorded'**
  String get statusPosted;

  /// No description provided for @statusConflict.
  ///
  /// In en, this message translates to:
  /// **'Manager is reviewing'**
  String get statusConflict;

  /// No description provided for @statusRejected.
  ///
  /// In en, this message translates to:
  /// **'Not accepted'**
  String get statusRejected;

  /// No description provided for @statusVoided.
  ///
  /// In en, this message translates to:
  /// **'Voided'**
  String get statusVoided;

  /// No description provided for @statusVoidedByOffice.
  ///
  /// In en, this message translates to:
  /// **'Voided by office'**
  String get statusVoidedByOffice;

  /// No description provided for @statusDeletedByYou.
  ///
  /// In en, this message translates to:
  /// **'Deleted by you'**
  String get statusDeletedByYou;

  /// No description provided for @collectionVoidedBy.
  ///
  /// In en, this message translates to:
  /// **'by {name}'**
  String collectionVoidedBy(String name);

  /// No description provided for @detailOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Total outstanding'**
  String get detailOutstanding;

  /// No description provided for @detailAsOfErp.
  ///
  /// In en, this message translates to:
  /// **'As per the server · {time}'**
  String detailAsOfErp(String time);

  /// No description provided for @detailPendingField.
  ///
  /// In en, this message translates to:
  /// **'Your {amount} is waiting to be posted by the office'**
  String detailPendingField(String amount);

  /// No description provided for @detailPlans.
  ///
  /// In en, this message translates to:
  /// **'Loans'**
  String get detailPlans;

  /// No description provided for @detailInstallment.
  ///
  /// In en, this message translates to:
  /// **'Installment'**
  String get detailInstallment;

  /// No description provided for @detailInstallments.
  ///
  /// In en, this message translates to:
  /// **'{paid} of {total} paid'**
  String detailInstallments(String paid, String total);

  /// No description provided for @detailFinalDue.
  ///
  /// In en, this message translates to:
  /// **'Final due {date}'**
  String detailFinalDue(String date);

  /// No description provided for @detailTimeline.
  ///
  /// In en, this message translates to:
  /// **'Timeline'**
  String get detailTimeline;

  /// No description provided for @detailGuarantor.
  ///
  /// In en, this message translates to:
  /// **'Guarantor'**
  String get detailGuarantor;

  /// No description provided for @detailBadSuggestion.
  ///
  /// In en, this message translates to:
  /// **'Possibly bad customer'**
  String get detailBadSuggestion;

  /// No description provided for @detailBadSuggestionBody.
  ///
  /// In en, this message translates to:
  /// **'Final due date passed on {date} with {amount} outstanding. This is only a suggestion.'**
  String detailBadSuggestionBody(String date, String amount);

  /// No description provided for @detailTaggedBy.
  ///
  /// In en, this message translates to:
  /// **'Tagged by {name}: {reason}'**
  String detailTaggedBy(String name, String reason);

  /// No description provided for @detailOpenPromise.
  ///
  /// In en, this message translates to:
  /// **'Promised {amount} on {date}'**
  String detailOpenPromise(String amount, String date);

  /// No description provided for @detailNothingYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get detailNothingYet;

  /// No description provided for @scheduleDue.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get scheduleDue;

  /// No description provided for @schedulePaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get schedulePaid;

  /// No description provided for @scheduleOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get scheduleOverdue;

  /// No description provided for @scheduleUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get scheduleUpcoming;

  /// No description provided for @schedulePartial.
  ///
  /// In en, this message translates to:
  /// **'Partly paid'**
  String get schedulePartial;

  /// No description provided for @timelineErpPayment.
  ///
  /// In en, this message translates to:
  /// **'Paid {amount} at {source}'**
  String timelineErpPayment(String amount, String source);

  /// No description provided for @timelineOffice.
  ///
  /// In en, this message translates to:
  /// **'office'**
  String get timelineOffice;

  /// No description provided for @timelineField.
  ///
  /// In en, this message translates to:
  /// **'field'**
  String get timelineField;

  /// No description provided for @timelineCollection.
  ///
  /// In en, this message translates to:
  /// **'Collected {amount}'**
  String timelineCollection(String amount);

  /// No description provided for @timelineVisit.
  ///
  /// In en, this message translates to:
  /// **'Visit · {outcome}'**
  String timelineVisit(String outcome);

  /// No description provided for @timelinePromise.
  ///
  /// In en, this message translates to:
  /// **'Promise {amount} for {date}'**
  String timelinePromise(String amount, String date);

  /// No description provided for @collectTitle.
  ///
  /// In en, this message translates to:
  /// **'Collect payment'**
  String get collectTitle;

  /// No description provided for @collectStepAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get collectStepAmount;

  /// No description provided for @collectStepMethod.
  ///
  /// In en, this message translates to:
  /// **'Method'**
  String get collectStepMethod;

  /// No description provided for @collectStepReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get collectStepReview;

  /// No description provided for @collectChipInstallment.
  ///
  /// In en, this message translates to:
  /// **'Installment {amount}'**
  String collectChipInstallment(String amount);

  /// No description provided for @collectChipOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue {amount}'**
  String collectChipOverdue(String amount);

  /// No description provided for @collectChipPromise.
  ///
  /// In en, this message translates to:
  /// **'Promise {amount}'**
  String collectChipPromise(String amount);

  /// No description provided for @collectOverOutstanding.
  ///
  /// In en, this message translates to:
  /// **'More than the outstanding balance. It will be flagged for review.'**
  String get collectOverOutstanding;

  /// No description provided for @collectEnterAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter amount'**
  String get collectEnterAmount;

  /// No description provided for @collectMethodCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get collectMethodCash;

  /// No description provided for @collectMethodBkash.
  ///
  /// In en, this message translates to:
  /// **'bKash'**
  String get collectMethodBkash;

  /// No description provided for @collectMethodNagad.
  ///
  /// In en, this message translates to:
  /// **'Nagad'**
  String get collectMethodNagad;

  /// No description provided for @collectMethodRocket.
  ///
  /// In en, this message translates to:
  /// **'Rocket'**
  String get collectMethodRocket;

  /// No description provided for @collectMethodBank.
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get collectMethodBank;

  /// No description provided for @collectMethodOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get collectMethodOther;

  /// No description provided for @collectTxnId.
  ///
  /// In en, this message translates to:
  /// **'Transaction ID'**
  String get collectTxnId;

  /// No description provided for @collectTxnInvalid.
  ///
  /// In en, this message translates to:
  /// **'Check the transaction ID: bKash 10, Nagad/Rocket 8–12, others 8–20 letters and numbers'**
  String get collectTxnInvalid;

  /// No description provided for @collectPhysicalReceipt.
  ///
  /// In en, this message translates to:
  /// **'Paper receipt no. (optional)'**
  String get collectPhysicalReceipt;

  /// No description provided for @collectPayerName.
  ///
  /// In en, this message translates to:
  /// **'Paid by (if not the customer)'**
  String get collectPayerName;

  /// No description provided for @collectNote.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get collectNote;

  /// No description provided for @collectReviewCustomer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get collectReviewCustomer;

  /// No description provided for @collectReviewPlan.
  ///
  /// In en, this message translates to:
  /// **'Loan'**
  String get collectReviewPlan;

  /// No description provided for @collectReviewAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get collectReviewAmount;

  /// No description provided for @collectReviewMethod.
  ///
  /// In en, this message translates to:
  /// **'Method'**
  String get collectReviewMethod;

  /// No description provided for @collectReviewReceipt.
  ///
  /// In en, this message translates to:
  /// **'Receipt no.'**
  String get collectReviewReceipt;

  /// No description provided for @collectGpsAccurate.
  ///
  /// In en, this message translates to:
  /// **'Location {meters} m accurate'**
  String collectGpsAccurate(String meters);

  /// No description provided for @collectGpsSearching.
  ///
  /// In en, this message translates to:
  /// **'Finding location…'**
  String get collectGpsSearching;

  /// No description provided for @collectGpsNone.
  ///
  /// In en, this message translates to:
  /// **'No location. It will be saved and flagged.'**
  String get collectGpsNone;

  /// No description provided for @collectGpsMock.
  ///
  /// In en, this message translates to:
  /// **'Fake location detected. It will be flagged.'**
  String get collectGpsMock;

  /// No description provided for @collectHoldToConfirm.
  ///
  /// In en, this message translates to:
  /// **'Hold to confirm'**
  String get collectHoldToConfirm;

  /// No description provided for @collectHoldHint.
  ///
  /// In en, this message translates to:
  /// **'Keep holding…'**
  String get collectHoldHint;

  /// No description provided for @collectSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Collection saved'**
  String get collectSuccessTitle;

  /// No description provided for @collectCashLimitBlocked.
  ///
  /// In en, this message translates to:
  /// **'Cash on hand is over your limit. Deposit cash before collecting more.'**
  String get collectCashLimitBlocked;

  /// No description provided for @collectOfflineReceipt.
  ///
  /// In en, this message translates to:
  /// **'Offline receipt number used. It will be reviewed.'**
  String get collectOfflineReceipt;

  /// No description provided for @receiptTitle.
  ///
  /// In en, this message translates to:
  /// **'Field receipt'**
  String get receiptTitle;

  /// No description provided for @receiptPendingErp.
  ///
  /// In en, this message translates to:
  /// **'On this phone · not synced yet'**
  String get receiptPendingErp;

  /// No description provided for @receiptCollector.
  ///
  /// In en, this message translates to:
  /// **'Collected by'**
  String get receiptCollector;

  /// No description provided for @receiptHotline.
  ///
  /// In en, this message translates to:
  /// **'Hotline'**
  String get receiptHotline;

  /// No description provided for @visitTitle.
  ///
  /// In en, this message translates to:
  /// **'Visit check-in'**
  String get visitTitle;

  /// No description provided for @visitOutcome.
  ///
  /// In en, this message translates to:
  /// **'What happened?'**
  String get visitOutcome;

  /// No description provided for @visitOutcomePaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get visitOutcomePaid;

  /// No description provided for @visitOutcomePartial.
  ///
  /// In en, this message translates to:
  /// **'Paid part'**
  String get visitOutcomePartial;

  /// No description provided for @visitOutcomePromised.
  ///
  /// In en, this message translates to:
  /// **'Promised'**
  String get visitOutcomePromised;

  /// No description provided for @visitOutcomeNotHome.
  ///
  /// In en, this message translates to:
  /// **'Not at home'**
  String get visitOutcomeNotHome;

  /// No description provided for @visitOutcomeRefused.
  ///
  /// In en, this message translates to:
  /// **'Refused'**
  String get visitOutcomeRefused;

  /// No description provided for @visitOutcomeShifted.
  ///
  /// In en, this message translates to:
  /// **'Moved address'**
  String get visitOutcomeShifted;

  /// No description provided for @visitOutcomeDead.
  ///
  /// In en, this message translates to:
  /// **'Customer died'**
  String get visitOutcomeDead;

  /// No description provided for @visitOutcomeRunaway.
  ///
  /// In en, this message translates to:
  /// **'Runaway'**
  String get visitOutcomeRunaway;

  /// No description provided for @visitOutcomeReturn.
  ///
  /// In en, this message translates to:
  /// **'Wants to return product'**
  String get visitOutcomeReturn;

  /// No description provided for @visitOutcomeOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get visitOutcomeOther;

  /// No description provided for @visitTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get visitTakePhoto;

  /// No description provided for @visitRetake.
  ///
  /// In en, this message translates to:
  /// **'Retake'**
  String get visitRetake;

  /// No description provided for @visitCameraOnly.
  ///
  /// In en, this message translates to:
  /// **'Camera only. The gallery cannot be used.'**
  String get visitCameraOnly;

  /// No description provided for @visitSaved.
  ///
  /// In en, this message translates to:
  /// **'Visit saved'**
  String get visitSaved;

  /// No description provided for @visitFar.
  ///
  /// In en, this message translates to:
  /// **'You are {distance} from the customer pin'**
  String visitFar(String distance);

  /// No description provided for @promiseTitle.
  ///
  /// In en, this message translates to:
  /// **'Promise to pay'**
  String get promiseTitle;

  /// No description provided for @promiseDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get promiseDate;

  /// No description provided for @promiseAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get promiseAmount;

  /// No description provided for @promiseToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get promiseToday;

  /// No description provided for @promiseTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get promiseTomorrow;

  /// No description provided for @promiseIn3.
  ///
  /// In en, this message translates to:
  /// **'In 3 days'**
  String get promiseIn3;

  /// No description provided for @promiseIn7.
  ///
  /// In en, this message translates to:
  /// **'In 7 days'**
  String get promiseIn7;

  /// No description provided for @promisePickDate.
  ///
  /// In en, this message translates to:
  /// **'Pick date'**
  String get promisePickDate;

  /// No description provided for @promiseReminder.
  ///
  /// In en, this message translates to:
  /// **'You will get a reminder at 9:00 AM that day.'**
  String get promiseReminder;

  /// No description provided for @promiseSaved.
  ///
  /// In en, this message translates to:
  /// **'Promise saved'**
  String get promiseSaved;

  /// No description provided for @noteTitle.
  ///
  /// In en, this message translates to:
  /// **'Add note'**
  String get noteTitle;

  /// No description provided for @noteHint.
  ///
  /// In en, this message translates to:
  /// **'Write what happened…'**
  String get noteHint;

  /// No description provided for @noteCatGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get noteCatGeneral;

  /// No description provided for @noteCatAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get noteCatAddress;

  /// No description provided for @noteCatFamily.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get noteCatFamily;

  /// No description provided for @noteCatPayment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get noteCatPayment;

  /// No description provided for @noteSaved.
  ///
  /// In en, this message translates to:
  /// **'Note saved'**
  String get noteSaved;

  /// No description provided for @tagReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get tagReason;

  /// No description provided for @meAttendance.
  ///
  /// In en, this message translates to:
  /// **'Attendance'**
  String get meAttendance;

  /// No description provided for @meSyncCentre.
  ///
  /// In en, this message translates to:
  /// **'Sync centre'**
  String get meSyncCentre;

  /// No description provided for @meSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get meSettings;

  /// No description provided for @meLogout.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get meLogout;

  /// No description provided for @meInToday.
  ///
  /// In en, this message translates to:
  /// **'In {time}'**
  String meInToday(String time);

  /// No description provided for @meBreakTotal.
  ///
  /// In en, this message translates to:
  /// **'Break {duration}'**
  String meBreakTotal(String duration);

  /// No description provided for @cashOnHand.
  ///
  /// In en, this message translates to:
  /// **'On hand'**
  String get cashOnHand;

  /// No description provided for @cashTodayCash.
  ///
  /// In en, this message translates to:
  /// **'Cash today'**
  String get cashTodayCash;

  /// No description provided for @cashTodayMobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile today'**
  String get cashTodayMobile;

  /// No description provided for @syncCentreTitle.
  ///
  /// In en, this message translates to:
  /// **'Sync centre'**
  String get syncCentreTitle;

  /// No description provided for @syncLastSuccess.
  ///
  /// In en, this message translates to:
  /// **'Last synced {time}'**
  String syncLastSuccess(String time);

  /// No description provided for @syncNever.
  ///
  /// In en, this message translates to:
  /// **'Not synced yet'**
  String get syncNever;

  /// No description provided for @syncOldest.
  ///
  /// In en, this message translates to:
  /// **'Oldest waiting item: {time}'**
  String syncOldest(String time);

  /// No description provided for @syncWaitingTitle.
  ///
  /// In en, this message translates to:
  /// **'Waiting to upload'**
  String get syncWaitingTitle;

  /// No description provided for @syncNothingWaiting.
  ///
  /// In en, this message translates to:
  /// **'Everything is uploaded'**
  String get syncNothingWaiting;

  /// No description provided for @syncProblemsTitle.
  ///
  /// In en, this message translates to:
  /// **'Problems'**
  String get syncProblemsTitle;

  /// No description provided for @syncNoProblems.
  ///
  /// In en, this message translates to:
  /// **'No problems'**
  String get syncNoProblems;

  /// No description provided for @syncProblemManager.
  ///
  /// In en, this message translates to:
  /// **'Your manager has been notified.'**
  String get syncProblemManager;

  /// No description provided for @syncProblemMoneyHint.
  ///
  /// In en, this message translates to:
  /// **'Money items are never deleted. Contact your manager.'**
  String get syncProblemMoneyHint;

  /// No description provided for @syncEntityCollection.
  ///
  /// In en, this message translates to:
  /// **'Collections'**
  String get syncEntityCollection;

  /// No description provided for @syncEntityVisit.
  ///
  /// In en, this message translates to:
  /// **'Visits'**
  String get syncEntityVisit;

  /// No description provided for @syncEntityNote.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get syncEntityNote;

  /// No description provided for @syncEntityPromise.
  ///
  /// In en, this message translates to:
  /// **'Promises'**
  String get syncEntityPromise;

  /// No description provided for @syncEntityDeposit.
  ///
  /// In en, this message translates to:
  /// **'Deposits'**
  String get syncEntityDeposit;

  /// No description provided for @syncEntityAttendance.
  ///
  /// In en, this message translates to:
  /// **'Attendance'**
  String get syncEntityAttendance;

  /// No description provided for @syncEntityTag.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get syncEntityTag;

  /// No description provided for @syncEntityLoans.
  ///
  /// In en, this message translates to:
  /// **'Loans'**
  String get syncEntityLoans;

  /// No description provided for @syncEntityCollections.
  ///
  /// In en, this message translates to:
  /// **'Collections'**
  String get syncEntityCollections;

  /// No description provided for @syncEntityNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get syncEntityNotes;

  /// No description provided for @syncEntityNotices.
  ///
  /// In en, this message translates to:
  /// **'Notices'**
  String get syncEntityNotices;

  /// No description provided for @syncEntityBranches.
  ///
  /// In en, this message translates to:
  /// **'Branches'**
  String get syncEntityBranches;

  /// No description provided for @syncEntityStaff.
  ///
  /// In en, this message translates to:
  /// **'Staff'**
  String get syncEntityStaff;

  /// No description provided for @syncEntityShifts.
  ///
  /// In en, this message translates to:
  /// **'Shifts'**
  String get syncEntityShifts;

  /// No description provided for @syncEntityHolidays.
  ///
  /// In en, this message translates to:
  /// **'Holidays'**
  String get syncEntityHolidays;

  /// No description provided for @syncEntityOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get syncEntityOther;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsDigits.
  ///
  /// In en, this message translates to:
  /// **'Numbers'**
  String get settingsDigits;

  /// No description provided for @settingsDigitsBn.
  ///
  /// In en, this message translates to:
  /// **'বাংলা ১২৩'**
  String get settingsDigitsBn;

  /// No description provided for @settingsDigitsEn.
  ///
  /// In en, this message translates to:
  /// **'English 123'**
  String get settingsDigitsEn;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// No description provided for @settingsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy notice'**
  String get settingsPrivacy;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// No description provided for @logoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get logoutTitle;

  /// No description provided for @logoutBlocked.
  ///
  /// In en, this message translates to:
  /// **'{count} items are not uploaded yet. Connect to the internet and sync first. Nothing will be deleted.'**
  String logoutBlocked(String count);

  /// No description provided for @logoutConfirm.
  ///
  /// In en, this message translates to:
  /// **'All data on this phone will be removed.'**
  String get logoutConfirm;

  /// No description provided for @workInTitle.
  ///
  /// In en, this message translates to:
  /// **'Start your day'**
  String get workInTitle;

  /// No description provided for @workOutTitle.
  ///
  /// In en, this message translates to:
  /// **'End of day'**
  String get workOutTitle;

  /// No description provided for @workOutUnsynced.
  ///
  /// In en, this message translates to:
  /// **'{count} items not uploaded yet. They are safe on your phone and will upload when online.'**
  String workOutUnsynced(String count);

  /// No description provided for @workOutCollections.
  ///
  /// In en, this message translates to:
  /// **'Collections'**
  String get workOutCollections;

  /// No description provided for @workOutCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get workOutCash;

  /// No description provided for @workOutMobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile'**
  String get workOutMobile;

  /// No description provided for @attHubTitle.
  ///
  /// In en, this message translates to:
  /// **'Attendance'**
  String get attHubTitle;

  /// No description provided for @attHubHistory.
  ///
  /// In en, this message translates to:
  /// **'Attendance history'**
  String get attHubHistory;

  /// No description provided for @attHubWorkTime.
  ///
  /// In en, this message translates to:
  /// **'Work time'**
  String get attHubWorkTime;

  /// No description provided for @attHubOverBreak.
  ///
  /// In en, this message translates to:
  /// **'Break over by {minutes}'**
  String attHubOverBreak(String minutes);

  /// No description provided for @attHubOvertime.
  ///
  /// In en, this message translates to:
  /// **'Overtime {minutes}'**
  String attHubOvertime(String minutes);

  /// No description provided for @attHubOffDayWork.
  ///
  /// In en, this message translates to:
  /// **'Worked on a day off: {minutes}'**
  String attHubOffDayWork(String minutes);

  /// No description provided for @attHubNoHistory.
  ///
  /// In en, this message translates to:
  /// **'No attendance history yet'**
  String get attHubNoHistory;

  /// No description provided for @attHubStatusOnDuty.
  ///
  /// In en, this message translates to:
  /// **'On duty'**
  String get attHubStatusOnDuty;

  /// No description provided for @attHubStatusOnBreak.
  ///
  /// In en, this message translates to:
  /// **'On break'**
  String get attHubStatusOnBreak;

  /// No description provided for @attHubStatusOffDuty.
  ///
  /// In en, this message translates to:
  /// **'Clocked out'**
  String get attHubStatusOffDuty;

  /// No description provided for @attHubStatusNotStarted.
  ///
  /// In en, this message translates to:
  /// **'Not started'**
  String get attHubStatusNotStarted;

  /// No description provided for @attHubOut.
  ///
  /// In en, this message translates to:
  /// **'Out at {time}'**
  String attHubOut(String time);

  /// No description provided for @todayWorkBtn.
  ///
  /// In en, this message translates to:
  /// **'Today\'s work'**
  String get todayWorkBtn;

  /// No description provided for @performanceBtn.
  ///
  /// In en, this message translates to:
  /// **'Performance'**
  String get performanceBtn;

  /// No description provided for @attendanceBtn.
  ///
  /// In en, this message translates to:
  /// **'Attendance'**
  String get attendanceBtn;

  /// No description provided for @updateTitle.
  ///
  /// In en, this message translates to:
  /// **'Update required'**
  String get updateTitle;

  /// No description provided for @updateBody.
  ///
  /// In en, this message translates to:
  /// **'A newer version is needed. Your saved work stays on the phone and will upload after the update.'**
  String get updateBody;

  /// No description provided for @updateButton.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get updateButton;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get errorGeneric;

  /// No description provided for @demoBanner.
  ///
  /// In en, this message translates to:
  /// **'Demo mode · sample data'**
  String get demoBanner;

  /// No description provided for @required.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get required;

  /// No description provided for @tagSeverity.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get tagSeverity;

  /// No description provided for @tagSeverityBad.
  ///
  /// In en, this message translates to:
  /// **'Bad'**
  String get tagSeverityBad;

  /// No description provided for @tagSeverityLegal.
  ///
  /// In en, this message translates to:
  /// **'Legal action'**
  String get tagSeverityLegal;

  /// No description provided for @promiseNote.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get promiseNote;

  /// No description provided for @promiseNoActiveLoan.
  ///
  /// In en, this message translates to:
  /// **'This member has no active loan, so a promise cannot be taken.'**
  String get promiseNoActiveLoan;

  /// No description provided for @promiseReplaces.
  ///
  /// In en, this message translates to:
  /// **'This replaces the current promise of {amount} on {date}.'**
  String promiseReplaces(String amount, String date);

  /// No description provided for @promiseStatusOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get promiseStatusOpen;

  /// No description provided for @promiseStatusKept.
  ///
  /// In en, this message translates to:
  /// **'Kept'**
  String get promiseStatusKept;

  /// No description provided for @promiseStatusPartial.
  ///
  /// In en, this message translates to:
  /// **'Partly kept'**
  String get promiseStatusPartial;

  /// No description provided for @promiseStatusBroken.
  ///
  /// In en, this message translates to:
  /// **'Broken'**
  String get promiseStatusBroken;

  /// No description provided for @promiseStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get promiseStatusCancelled;

  /// No description provided for @promiseStatusSuperseded.
  ///
  /// In en, this message translates to:
  /// **'Replaced'**
  String get promiseStatusSuperseded;

  /// No description provided for @reminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Promise today: {name}'**
  String reminderTitle(String name);

  /// No description provided for @reminderBody.
  ///
  /// In en, this message translates to:
  /// **'{amount} promised for today.'**
  String reminderBody(String amount);

  /// No description provided for @syncProblemRejected.
  ///
  /// In en, this message translates to:
  /// **'Not accepted: {reason}'**
  String syncProblemRejected(String reason);

  /// No description provided for @syncProblemConflict.
  ///
  /// In en, this message translates to:
  /// **'Needs office check: {reason}'**
  String syncProblemConflict(String reason);

  /// No description provided for @syncMediaTitle.
  ///
  /// In en, this message translates to:
  /// **'Photos waiting'**
  String get syncMediaTitle;

  /// No description provided for @syncMediaCount.
  ///
  /// In en, this message translates to:
  /// **'{count} photos'**
  String syncMediaCount(String count);

  /// No description provided for @syncBlockedUpgrade.
  ///
  /// In en, this message translates to:
  /// **'Update the app to continue syncing'**
  String get syncBlockedUpgrade;

  /// No description provided for @settingsLanguageBn.
  ///
  /// In en, this message translates to:
  /// **'বাংলা'**
  String get settingsLanguageBn;

  /// No description provided for @settingsLanguageEn.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get settingsLanguageEn;

  /// No description provided for @meStaffCode.
  ///
  /// In en, this message translates to:
  /// **'Staff code {code}'**
  String meStaffCode(String code);

  /// No description provided for @logoutButton.
  ///
  /// In en, this message translates to:
  /// **'Sign out and remove data'**
  String get logoutButton;

  /// No description provided for @mapNoPins.
  ///
  /// In en, this message translates to:
  /// **'No customers with a map pin'**
  String get mapNoPins;

  /// No description provided for @mapMyLocation.
  ///
  /// In en, this message translates to:
  /// **'My location'**
  String get mapMyLocation;

  /// No description provided for @mapPinsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} on map'**
  String mapPinsCount(String count);

  /// No description provided for @todayNoTarget.
  ///
  /// In en, this message translates to:
  /// **'No target set'**
  String get todayNoTarget;

  /// No description provided for @todayMore.
  ///
  /// In en, this message translates to:
  /// **'{count} more'**
  String todayMore(String count);

  /// No description provided for @todayReceiptsLow.
  ///
  /// In en, this message translates to:
  /// **'Only {count} receipt numbers left. Connect to get more.'**
  String todayReceiptsLow(String count);

  /// No description provided for @actionMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get actionMore;

  /// No description provided for @callHowWasIt.
  ///
  /// In en, this message translates to:
  /// **'How did the call go?'**
  String get callHowWasIt;

  /// No description provided for @callConnected.
  ///
  /// In en, this message translates to:
  /// **'Talked'**
  String get callConnected;

  /// No description provided for @callNoAnswer.
  ///
  /// In en, this message translates to:
  /// **'No answer'**
  String get callNoAnswer;

  /// No description provided for @callBusy.
  ///
  /// In en, this message translates to:
  /// **'Busy'**
  String get callBusy;

  /// No description provided for @callSwitchedOff.
  ///
  /// In en, this message translates to:
  /// **'Phone off'**
  String get callSwitchedOff;

  /// No description provided for @callWrongNumber.
  ///
  /// In en, this message translates to:
  /// **'Wrong number'**
  String get callWrongNumber;

  /// No description provided for @callUnknown.
  ///
  /// In en, this message translates to:
  /// **'Called'**
  String get callUnknown;

  /// No description provided for @callSaved.
  ///
  /// In en, this message translates to:
  /// **'Call saved'**
  String get callSaved;

  /// No description provided for @timelineCall.
  ///
  /// In en, this message translates to:
  /// **'Call · {outcome}'**
  String timelineCall(String outcome);

  /// No description provided for @trackingNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'On duty · location shared'**
  String get trackingNotificationTitle;

  /// No description provided for @trackingNotificationText.
  ///
  /// In en, this message translates to:
  /// **'Stops when you end work.'**
  String get trackingNotificationText;

  /// No description provided for @trackingTitle.
  ///
  /// In en, this message translates to:
  /// **'Location tracking'**
  String get trackingTitle;

  /// No description provided for @trackingOn.
  ///
  /// In en, this message translates to:
  /// **'On · {provider}'**
  String trackingOn(String provider);

  /// No description provided for @trackingOff.
  ///
  /// In en, this message translates to:
  /// **'Off (only while on duty)'**
  String get trackingOff;

  /// No description provided for @trackingProviderFree.
  ///
  /// In en, this message translates to:
  /// **'standard'**
  String get trackingProviderFree;

  /// No description provided for @trackingProviderPaid.
  ///
  /// In en, this message translates to:
  /// **'premium'**
  String get trackingProviderPaid;

  /// No description provided for @trackingFallback.
  ///
  /// In en, this message translates to:
  /// **'Premium tracking is not in this app version; using standard.'**
  String get trackingFallback;

  /// No description provided for @trackingLastPoint.
  ///
  /// In en, this message translates to:
  /// **'Last point {time}'**
  String trackingLastPoint(String time);

  /// No description provided for @trackingPending.
  ///
  /// In en, this message translates to:
  /// **'{count} points waiting'**
  String trackingPending(String count);

  /// No description provided for @oemGuideTitle.
  ///
  /// In en, this message translates to:
  /// **'Battery & Background Settings'**
  String get oemGuideTitle;

  /// No description provided for @oemGuideSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Some phones stop GPS when the screen turns off. Follow the steps for your phone brand to keep tracking on while on duty.'**
  String get oemGuideSubtitle;

  /// No description provided for @oemGuideDone.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get oemGuideDone;

  /// No description provided for @trackNotifReauth.
  ///
  /// In en, this message translates to:
  /// **'Live location can\'t be sent. Please open the app once.'**
  String get trackNotifReauth;

  /// No description provided for @trackHealthOff.
  ///
  /// In en, this message translates to:
  /// **'You are on duty, but live location is not running. Tap to fix.'**
  String get trackHealthOff;

  /// No description provided for @trackHealthAuth.
  ///
  /// In en, this message translates to:
  /// **'Live location was paused and is reconnecting. Keep the internet on.'**
  String get trackHealthAuth;

  /// No description provided for @trackHealthBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery saver may stop live location. Tap to allow.'**
  String get trackHealthBattery;

  /// No description provided for @trackSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Background location'**
  String get trackSetupTitle;

  /// No description provided for @trackSetupEntry.
  ///
  /// In en, this message translates to:
  /// **'Background setup'**
  String get trackSetupEntry;

  /// No description provided for @trackSetupWhy.
  ///
  /// In en, this message translates to:
  /// **'On duty, the office sees your live location even when the app is closed. Many phones stop apps to save battery, so please allow the settings below. Location is never collected off duty.'**
  String get trackSetupWhy;

  /// No description provided for @trackSetupBatteryTitle.
  ///
  /// In en, this message translates to:
  /// **'1. Turn off battery optimisation'**
  String get trackSetupBatteryTitle;

  /// No description provided for @trackSetupBatteryBody.
  ///
  /// In en, this message translates to:
  /// **'Let the app run in the background so the phone does not stop it. On the next screen tap “Allow”.'**
  String get trackSetupBatteryBody;

  /// No description provided for @trackSetupAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get trackSetupAllow;

  /// No description provided for @trackSetupAllowed.
  ///
  /// In en, this message translates to:
  /// **'Allowed'**
  String get trackSetupAllowed;

  /// No description provided for @trackSetupNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Not allowed'**
  String get trackSetupNotAllowed;

  /// No description provided for @trackSetupUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get trackSetupUnknown;

  /// No description provided for @trackSetupAutostartTitle.
  ///
  /// In en, this message translates to:
  /// **'2. Allow autostart and background running'**
  String get trackSetupAutostartTitle;

  /// No description provided for @trackSetupAutostartBody.
  ///
  /// In en, this message translates to:
  /// **'Your phone: {brand}. Follow the steps below; “Open settings” goes straight to that screen where possible.'**
  String trackSetupAutostartBody(String brand);

  /// No description provided for @trackSetupOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get trackSetupOpenSettings;

  /// No description provided for @trackSetupOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the settings. Please follow the steps by hand.'**
  String get trackSetupOpenFailed;

  /// No description provided for @trackSetupAllBrands.
  ///
  /// In en, this message translates to:
  /// **'Steps for other phones'**
  String get trackSetupAllBrands;

  /// No description provided for @trackSetupStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'3. Right now'**
  String get trackSetupStatusTitle;

  /// No description provided for @trackSetupRunning.
  ///
  /// In en, this message translates to:
  /// **'Live location is running'**
  String get trackSetupRunning;

  /// No description provided for @trackSetupNotRunning.
  ///
  /// In en, this message translates to:
  /// **'On duty, but live location is not running'**
  String get trackSetupNotRunning;

  /// No description provided for @trackSetupOffDuty.
  ///
  /// In en, this message translates to:
  /// **'Off duty — location is not collected'**
  String get trackSetupOffDuty;

  /// No description provided for @trackSetupAuthFailed.
  ///
  /// In en, this message translates to:
  /// **'The server is not taking location; it fixes itself while the app is open'**
  String get trackSetupAuthFailed;

  /// No description provided for @oemGuideXiaomiName.
  ///
  /// In en, this message translates to:
  /// **'Xiaomi / Redmi / POCO (MIUI)'**
  String get oemGuideXiaomiName;

  /// No description provided for @oemGuideXiaomiStep1.
  ///
  /// In en, this message translates to:
  /// **'Settings → Apps → Manage apps → [this app] → Battery saver → No restrictions'**
  String get oemGuideXiaomiStep1;

  /// No description provided for @oemGuideXiaomiStep2.
  ///
  /// In en, this message translates to:
  /// **'Settings → Apps → Manage apps → [this app] → Autostart → turn ON'**
  String get oemGuideXiaomiStep2;

  /// No description provided for @oemGuideXiaomiStep3.
  ///
  /// In en, this message translates to:
  /// **'Settings → Battery & performance → App battery saver → find this app → No restrictions'**
  String get oemGuideXiaomiStep3;

  /// No description provided for @oemGuideSamsungName.
  ///
  /// In en, this message translates to:
  /// **'Samsung (One UI)'**
  String get oemGuideSamsungName;

  /// No description provided for @oemGuideSamsungStep1.
  ///
  /// In en, this message translates to:
  /// **'Settings → Apps → [this app] → Battery → Unrestricted'**
  String get oemGuideSamsungStep1;

  /// No description provided for @oemGuideSamsungStep2.
  ///
  /// In en, this message translates to:
  /// **'Settings → Device care → Battery → App power management → Sleeping apps → remove this app'**
  String get oemGuideSamsungStep2;

  /// No description provided for @oemGuideSamsungStep3.
  ///
  /// In en, this message translates to:
  /// **'Settings → Apps → [this app] → Mobile data → Allow background data usage'**
  String get oemGuideSamsungStep3;

  /// No description provided for @oemGuideOppoName.
  ///
  /// In en, this message translates to:
  /// **'Oppo / Realme (ColorOS)'**
  String get oemGuideOppoName;

  /// No description provided for @oemGuideOppoStep1.
  ///
  /// In en, this message translates to:
  /// **'Settings → Battery → App power saving → find this app → turn OFF'**
  String get oemGuideOppoStep1;

  /// No description provided for @oemGuideOppoStep2.
  ///
  /// In en, this message translates to:
  /// **'Settings → Apps → [this app] → Battery usage → Allow background activity'**
  String get oemGuideOppoStep2;

  /// No description provided for @oemGuideOppoStep3.
  ///
  /// In en, this message translates to:
  /// **'Settings → Battery → More → App quick freeze → exclude this app'**
  String get oemGuideOppoStep3;

  /// No description provided for @oemGuideVivoName.
  ///
  /// In en, this message translates to:
  /// **'Vivo (Funtouch OS)'**
  String get oemGuideVivoName;

  /// No description provided for @oemGuideVivoStep1.
  ///
  /// In en, this message translates to:
  /// **'Settings → Battery → Background app power management → turn OFF for this app'**
  String get oemGuideVivoStep1;

  /// No description provided for @oemGuideVivoStep2.
  ///
  /// In en, this message translates to:
  /// **'iManager → App Management → [this app] → Background run → Allow'**
  String get oemGuideVivoStep2;

  /// No description provided for @oemGuideVivoStep3.
  ///
  /// In en, this message translates to:
  /// **'Settings → Apps → [this app] → Battery → Unrestricted'**
  String get oemGuideVivoStep3;

  /// No description provided for @oemGuideHuaweiName.
  ///
  /// In en, this message translates to:
  /// **'Huawei / Honor (EMUI / MagicUI)'**
  String get oemGuideHuaweiName;

  /// No description provided for @oemGuideHuaweiStep1.
  ///
  /// In en, this message translates to:
  /// **'Phone Manager → Launch manager → find this app → Manage manually'**
  String get oemGuideHuaweiStep1;

  /// No description provided for @oemGuideHuaweiStep2.
  ///
  /// In en, this message translates to:
  /// **'Turn on Auto-launch, Secondary launch, and Run in background'**
  String get oemGuideHuaweiStep2;

  /// No description provided for @oemGuideHuaweiStep3.
  ///
  /// In en, this message translates to:
  /// **'Settings → Battery → App launch → find this app → Manage manually → allow all three'**
  String get oemGuideHuaweiStep3;

  /// No description provided for @oemGuideOneplusName.
  ///
  /// In en, this message translates to:
  /// **'OnePlus / Nothing (OxygenOS)'**
  String get oemGuideOneplusName;

  /// No description provided for @oemGuideOneplusStep1.
  ///
  /// In en, this message translates to:
  /// **'Settings → Apps → [this app] → Battery → Allow background activity'**
  String get oemGuideOneplusStep1;

  /// No description provided for @oemGuideOneplusStep2.
  ///
  /// In en, this message translates to:
  /// **'Settings → Battery → Battery optimization → All apps → [this app] → Don\'t optimize'**
  String get oemGuideOneplusStep2;

  /// No description provided for @oemGuideOtherName.
  ///
  /// In en, this message translates to:
  /// **'Other Android phones'**
  String get oemGuideOtherName;

  /// No description provided for @oemGuideOtherStep1.
  ///
  /// In en, this message translates to:
  /// **'Settings → Apps → [this app] → Battery → Unrestricted (or Don\'t optimize)'**
  String get oemGuideOtherStep1;

  /// No description provided for @oemGuideOtherStep2.
  ///
  /// In en, this message translates to:
  /// **'Settings → Battery → Battery optimization → find this app → Don\'t optimize'**
  String get oemGuideOtherStep2;

  /// No description provided for @visitSuggestTitle.
  ///
  /// In en, this message translates to:
  /// **'Near {name}?'**
  String visitSuggestTitle(String name);

  /// No description provided for @visitSuggestBody.
  ///
  /// In en, this message translates to:
  /// **'You have been here {minutes}. Record a visit?'**
  String visitSuggestBody(String minutes);

  /// No description provided for @visitSuggestNo.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get visitSuggestNo;

  /// No description provided for @visitSuggestYes.
  ///
  /// In en, this message translates to:
  /// **'Record visit'**
  String get visitSuggestYes;

  /// No description provided for @actionSetLocation.
  ///
  /// In en, this message translates to:
  /// **'Set location'**
  String get actionSetLocation;

  /// No description provided for @actionCorrectLocation.
  ///
  /// In en, this message translates to:
  /// **'Correct location'**
  String get actionCorrectLocation;

  /// No description provided for @pinIntro.
  ///
  /// In en, this message translates to:
  /// **'Move the map until the pin sits on the customer\'s door. Tap a spot to bring it under the pin.'**
  String get pinIntro;

  /// No description provided for @pinOutside.
  ///
  /// In en, this message translates to:
  /// **'This position is outside Bangladesh.'**
  String get pinOutside;

  /// No description provided for @pinNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Landmark, gate colour, floor…'**
  String get pinNoteHint;

  /// No description provided for @pinSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send for approval'**
  String get pinSubmit;

  /// No description provided for @pinSent.
  ///
  /// In en, this message translates to:
  /// **'Sent. The pin changes after a manager approves it.'**
  String get pinSent;

  /// No description provided for @pinPending.
  ///
  /// In en, this message translates to:
  /// **'New location sent · waiting for manager approval'**
  String get pinPending;

  /// No description provided for @pinFailed.
  ///
  /// In en, this message translates to:
  /// **'The server refused this location. Open the map and send it again.'**
  String get pinFailed;

  /// No description provided for @pinDistanceFromOld.
  ///
  /// In en, this message translates to:
  /// **'{distance} from the current pin'**
  String pinDistanceFromOld(String distance);

  /// No description provided for @pinMapLabel.
  ///
  /// In en, this message translates to:
  /// **'Map. Drag it to put the pin on the customer\'s door.'**
  String get pinMapLabel;

  /// No description provided for @pinAt.
  ///
  /// In en, this message translates to:
  /// **'Pin at'**
  String get pinAt;

  /// No description provided for @pinPhoneDistance.
  ///
  /// In en, this message translates to:
  /// **'You are {distance} from the pin'**
  String pinPhoneDistance(String distance);

  /// No description provided for @pinPhoneFar.
  ///
  /// In en, this message translates to:
  /// **'You are {distance} from the pin. Check it is the right house: the manager sees this distance.'**
  String pinPhoneFar(String distance);

  /// No description provided for @pinPhoneUnknown.
  ///
  /// In en, this message translates to:
  /// **'Your own location is not known yet.'**
  String get pinPhoneUnknown;

  /// No description provided for @pinPhoneMock.
  ///
  /// In en, this message translates to:
  /// **'Your phone reports a fake location, so a manager checks this pin.'**
  String get pinPhoneMock;

  /// No description provided for @pinWillApply.
  ///
  /// In en, this message translates to:
  /// **'This customer has no location yet: the pin is set as soon as it is sent.'**
  String get pinWillApply;

  /// No description provided for @pinWillApplyApprover.
  ///
  /// In en, this message translates to:
  /// **'You can approve pins: the pin is set as soon as it is sent.'**
  String get pinWillApplyApprover;

  /// No description provided for @pinNeedsManager.
  ///
  /// In en, this message translates to:
  /// **'A manager checks the new pin before it changes.'**
  String get pinNeedsManager;

  /// No description provided for @pinPhotoOptional.
  ///
  /// In en, this message translates to:
  /// **'Photo of the house or shop (optional)'**
  String get pinPhotoOptional;

  /// No description provided for @pinSubmitApply.
  ///
  /// In en, this message translates to:
  /// **'Set pin'**
  String get pinSubmitApply;

  /// No description provided for @pinSentApplied.
  ///
  /// In en, this message translates to:
  /// **'Saved. The pin is set as soon as it is sent.'**
  String get pinSentApplied;

  /// No description provided for @pinApplyWhenSent.
  ///
  /// In en, this message translates to:
  /// **'New location saved · it is set as soon as it is sent'**
  String get pinApplyWhenSent;

  /// No description provided for @pinTypeCoords.
  ///
  /// In en, this message translates to:
  /// **'Type or paste coordinates'**
  String get pinTypeCoords;

  /// No description provided for @pinTypeCoordsHelp.
  ///
  /// In en, this message translates to:
  /// **'For example 22.70123, 90.37011, or a map link'**
  String get pinTypeCoordsHelp;

  /// No description provided for @pinTypeCoordsError.
  ///
  /// In en, this message translates to:
  /// **'Could not read these coordinates.'**
  String get pinTypeCoordsError;

  /// No description provided for @pinGo.
  ///
  /// In en, this message translates to:
  /// **'Go'**
  String get pinGo;

  /// No description provided for @mapNoPinCount.
  ///
  /// In en, this message translates to:
  /// **'{count} without location'**
  String mapNoPinCount(String count);

  /// No description provided for @mapNoPinTitle.
  ///
  /// In en, this message translates to:
  /// **'Customers without location'**
  String get mapNoPinTitle;

  /// No description provided for @pinRejected.
  ///
  /// In en, this message translates to:
  /// **'Location not approved: {reason}. Tap to send a new one.'**
  String pinRejected(String reason);

  /// No description provided for @attendanceSelfieNeeded.
  ///
  /// In en, this message translates to:
  /// **'Attendance needs a photo of you. Tap again and take the photo.'**
  String get attendanceSelfieNeeded;

  /// No description provided for @attendanceSelfieHint.
  ///
  /// In en, this message translates to:
  /// **'The front camera opens to take your photo. Camera only.'**
  String get attendanceSelfieHint;

  /// No description provided for @mapViewMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get mapViewMap;

  /// No description provided for @mapViewList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get mapViewList;

  /// No description provided for @mapFilterClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get mapFilterClear;

  /// No description provided for @mapListEmpty.
  ///
  /// In en, this message translates to:
  /// **'No customers match these filters'**
  String get mapListEmpty;

  /// No description provided for @mapListNoFix.
  ///
  /// In en, this message translates to:
  /// **'No GPS yet · distances appear when the phone finds you'**
  String get mapListNoFix;

  /// No description provided for @coworkInviteFrom.
  ///
  /// In en, this message translates to:
  /// **'{name} wants to work with you today'**
  String coworkInviteFrom(String name);

  /// No description provided for @todayVisitsJoint.
  ///
  /// In en, this message translates to:
  /// **'{n} co-work'**
  String todayVisitsJoint(String n);

  /// No description provided for @todayTargetMet.
  ///
  /// In en, this message translates to:
  /// **'Target met'**
  String get todayTargetMet;

  /// No description provided for @todayTargetPersonal.
  ///
  /// In en, this message translates to:
  /// **'My target'**
  String get todayTargetPersonal;

  /// No description provided for @todayOffDay.
  ///
  /// In en, this message translates to:
  /// **'Day off, no target today'**
  String get todayOffDay;

  /// No description provided for @todayVisitTarget.
  ///
  /// In en, this message translates to:
  /// **'Visit target'**
  String get todayVisitTarget;

  /// No description provided for @todayVisitTargetOf.
  ///
  /// In en, this message translates to:
  /// **'{done} / {target}'**
  String todayVisitTargetOf(String done, String target);

  /// No description provided for @notifTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifTitle;

  /// No description provided for @notifMeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Messages from the office and the system'**
  String get notifMeSubtitle;

  /// No description provided for @notifEmpty.
  ///
  /// In en, this message translates to:
  /// **'No notifications'**
  String get notifEmpty;

  /// No description provided for @notifEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'New ones appear here and stay for 90 days.'**
  String get notifEmptyBody;

  /// No description provided for @notifMarkAll.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get notifMarkAll;

  /// No description provided for @officeTitle.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get officeTitle;

  /// No description provided for @officeCollectedToday.
  ///
  /// In en, this message translates to:
  /// **'Collected today'**
  String get officeCollectedToday;

  /// No description provided for @officeOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get officeOutstanding;

  /// No description provided for @officeBrokenPromises.
  ///
  /// In en, this message translates to:
  /// **'Broken promises'**
  String get officeBrokenPromises;

  /// No description provided for @officePinsWaiting.
  ///
  /// In en, this message translates to:
  /// **'Pins waiting'**
  String get officePinsWaiting;

  /// No description provided for @officeConflicts.
  ///
  /// In en, this message translates to:
  /// **'Collection conflicts'**
  String get officeConflicts;

  /// No description provided for @officeActiveLoans.
  ///
  /// In en, this message translates to:
  /// **'Active loans'**
  String get officeActiveLoans;

  /// No description provided for @officeAsOf.
  ///
  /// In en, this message translates to:
  /// **'As of {date}'**
  String officeAsOf(String date);

  /// No description provided for @officeInbox.
  ///
  /// In en, this message translates to:
  /// **'Inbox'**
  String get officeInbox;

  /// No description provided for @officeInboxEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing needs attention'**
  String get officeInboxEmpty;

  /// No description provided for @officeResolve.
  ///
  /// In en, this message translates to:
  /// **'Resolve'**
  String get officeResolve;

  /// No description provided for @officeOnDuty.
  ///
  /// In en, this message translates to:
  /// **'Staff on duty'**
  String get officeOnDuty;

  /// No description provided for @officeOnDutyEmpty.
  ///
  /// In en, this message translates to:
  /// **'No one is on duty now'**
  String get officeOnDutyEmpty;

  /// No description provided for @officeNoFix.
  ///
  /// In en, this message translates to:
  /// **'No location yet'**
  String get officeNoFix;

  /// No description provided for @officeSeenAgo.
  ///
  /// In en, this message translates to:
  /// **'Seen {minutes} min ago'**
  String officeSeenAgo(String minutes);

  /// No description provided for @officeBrokenEmpty.
  ///
  /// In en, this message translates to:
  /// **'No broken promise is waiting for a follow-up'**
  String get officeBrokenEmpty;

  /// No description provided for @officePins.
  ///
  /// In en, this message translates to:
  /// **'Pin approvals'**
  String get officePins;

  /// No description provided for @officePinsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No pin move is waiting'**
  String get officePinsEmpty;

  /// No description provided for @officePinDistance.
  ///
  /// In en, this message translates to:
  /// **'Moved {metres} m from the old pin'**
  String officePinDistance(String metres);

  /// No description provided for @officeApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get officeApprove;

  /// No description provided for @officeReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get officeReject;

  /// No description provided for @officeOpenCustomer.
  ///
  /// In en, this message translates to:
  /// **'Open customer'**
  String get officeOpenCustomer;

  /// No description provided for @officePinRejectReason.
  ///
  /// In en, this message translates to:
  /// **'Rejected from the app'**
  String get officePinRejectReason;

  /// No description provided for @officeNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'You are not allowed to see or do this.'**
  String get officeNotAllowed;

  /// No description provided for @officeGone.
  ///
  /// In en, this message translates to:
  /// **'This is no longer there. It may already be settled, or it is outside your branch.'**
  String get officeGone;

  /// No description provided for @officeResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get officeResolved;

  /// No description provided for @officePinApproved.
  ///
  /// In en, this message translates to:
  /// **'Pin approved'**
  String get officePinApproved;

  /// No description provided for @officePinRejected.
  ///
  /// In en, this message translates to:
  /// **'Pin rejected'**
  String get officePinRejected;

  /// No description provided for @officeBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery {percent}'**
  String officeBattery(String percent);

  /// No description provided for @officeNothingYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing here for your permissions.'**
  String get officeNothingYet;

  /// No description provided for @officeConflictsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No collection is waiting for a decision'**
  String get officeConflictsEmpty;

  /// No description provided for @officeConflictsNote.
  ///
  /// In en, this message translates to:
  /// **'Only to look at. The office decides each one in admin-web: apply to another loan, apply anyway, refund or void, always with a note.'**
  String get officeConflictsNote;

  /// No description provided for @officeConflictLoanClosed.
  ///
  /// In en, this message translates to:
  /// **'Loan was already closed'**
  String get officeConflictLoanClosed;

  /// No description provided for @officeConflictLoanNotFound.
  ///
  /// In en, this message translates to:
  /// **'Loan not found'**
  String get officeConflictLoanNotFound;

  /// No description provided for @officeConflictCustomerClosed.
  ///
  /// In en, this message translates to:
  /// **'Customer was already closed'**
  String get officeConflictCustomerClosed;

  /// No description provided for @officeConflictOutOfScope.
  ///
  /// In en, this message translates to:
  /// **'Outside the staff member\'s branches when taken'**
  String get officeConflictOutOfScope;

  /// No description provided for @officeConflictOther.
  ///
  /// In en, this message translates to:
  /// **'Held for the office'**
  String get officeConflictOther;

  /// No description provided for @officeOnDutyMap.
  ///
  /// In en, this message translates to:
  /// **'Show on map'**
  String get officeOnDutyMap;

  /// No description provided for @officeOnDutyMapTitle.
  ///
  /// In en, this message translates to:
  /// **'Staff on duty · map'**
  String get officeOnDutyMapTitle;

  /// No description provided for @officeMapNoFix.
  ///
  /// In en, this message translates to:
  /// **'{count} without a location yet'**
  String officeMapNoFix(String count);

  /// No description provided for @officeFixAt.
  ///
  /// In en, this message translates to:
  /// **'Last location {time} · {minutes} min ago'**
  String officeFixAt(String time, String minutes);

  /// No description provided for @officeOnBreak.
  ///
  /// In en, this message translates to:
  /// **'On a break'**
  String get officeOnBreak;

  /// No description provided for @officeFresh.
  ///
  /// In en, this message translates to:
  /// **'Up to date'**
  String get officeFresh;

  /// No description provided for @officeStale.
  ///
  /// In en, this message translates to:
  /// **'Old location'**
  String get officeStale;

  /// No description provided for @officeLost.
  ///
  /// In en, this message translates to:
  /// **'Location lost'**
  String get officeLost;

  /// No description provided for @officeMock.
  ///
  /// In en, this message translates to:
  /// **'A fake-location app was on'**
  String get officeMock;

  /// No description provided for @officeMapStaffA11y.
  ///
  /// In en, this message translates to:
  /// **'{name}, {state}'**
  String officeMapStaffA11y(String name, String state);

  /// No description provided for @officeCollectionsToday.
  ///
  /// In en, this message translates to:
  /// **'Today\'s collections'**
  String get officeCollectionsToday;

  /// No description provided for @officeCollectionsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No collection has reached the office today'**
  String get officeCollectionsEmpty;

  /// No description provided for @officeCollectionsNote.
  ///
  /// In en, this message translates to:
  /// **'Only collections that have reached the office. Collections still on phones come here after they sync. Each group has its own total; there is no single total.'**
  String get officeCollectionsNote;

  /// No description provided for @officeColPosted.
  ///
  /// In en, this message translates to:
  /// **'Posted'**
  String get officeColPosted;

  /// No description provided for @officeColWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for check'**
  String get officeColWaiting;

  /// No description provided for @officeColProblem.
  ///
  /// In en, this message translates to:
  /// **'Problem'**
  String get officeColProblem;

  /// No description provided for @officeColVoided.
  ///
  /// In en, this message translates to:
  /// **'Voided or refunded · not counted'**
  String get officeColVoided;

  /// No description provided for @officeColSum.
  ///
  /// In en, this message translates to:
  /// **'{amount} · {count}'**
  String officeColSum(String amount, String count);

  /// No description provided for @officeColMeta.
  ///
  /// In en, this message translates to:
  /// **'{time} · {who} · receipt {receipt}'**
  String officeColMeta(String time, String who, String receipt);

  /// No description provided for @officeColVoidReason.
  ///
  /// In en, this message translates to:
  /// **'Void reason: {reason}'**
  String officeColVoidReason(String reason);

  /// No description provided for @pageNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Page not found'**
  String get pageNotFoundTitle;

  /// No description provided for @pageNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'This link does not open any page in the app.'**
  String get pageNotFoundBody;

  /// No description provided for @pageNotFoundHome.
  ///
  /// In en, this message translates to:
  /// **'Back to Today'**
  String get pageNotFoundHome;

  /// No description provided for @navOffice.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get navOffice;

  /// No description provided for @perfTitle.
  ///
  /// In en, this message translates to:
  /// **'My performance'**
  String get perfTitle;

  /// No description provided for @perfMeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'This month\'s collections, visits, promises'**
  String get perfMeSubtitle;

  /// No description provided for @perfPrevMonth.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get perfPrevMonth;

  /// No description provided for @perfNextMonth.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get perfNextMonth;

  /// No description provided for @perfCachedAt.
  ///
  /// In en, this message translates to:
  /// **'No internet. Showing figures from {time}.'**
  String perfCachedAt(String time);

  /// No description provided for @perfCollected.
  ///
  /// In en, this message translates to:
  /// **'Collected this month'**
  String get perfCollected;

  /// No description provided for @perfPendingErp.
  ///
  /// In en, this message translates to:
  /// **'Pending at the office'**
  String get perfPendingErp;

  /// No description provided for @perfPromisesKept.
  ///
  /// In en, this message translates to:
  /// **'Promises kept'**
  String get perfPromisesKept;

  /// No description provided for @perfReceipts.
  ///
  /// In en, this message translates to:
  /// **'{count} receipts'**
  String perfReceipts(String count);

  /// No description provided for @perfVisitsTotal.
  ///
  /// In en, this message translates to:
  /// **'Visits'**
  String get perfVisitsTotal;

  /// No description provided for @perfPromisesMade.
  ///
  /// In en, this message translates to:
  /// **'Promises made'**
  String get perfPromisesMade;

  /// No description provided for @reportNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'You are not allowed to see this report.'**
  String get reportNotAllowed;

  /// No description provided for @perfPresentDays.
  ///
  /// In en, this message translates to:
  /// **'Days present'**
  String get perfPresentDays;

  /// No description provided for @perfLateDays.
  ///
  /// In en, this message translates to:
  /// **'Late days'**
  String get perfLateDays;

  /// No description provided for @reportOffline.
  ///
  /// In en, this message translates to:
  /// **'Needs internet. Try again when connected.'**
  String get reportOffline;

  /// No description provided for @noticesTitle.
  ///
  /// In en, this message translates to:
  /// **'Notices'**
  String get noticesTitle;

  /// No description provided for @noticeTitle.
  ///
  /// In en, this message translates to:
  /// **'Notice'**
  String get noticeTitle;

  /// No description provided for @noticesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No notices'**
  String get noticesEmpty;

  /// No description provided for @noticesEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Notices from the office show here'**
  String get noticesEmptyBody;

  /// No description provided for @noticeRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get noticeRead;

  /// No description provided for @noticeMustRead.
  ///
  /// In en, this message translates to:
  /// **'Confirm reading'**
  String get noticeMustRead;

  /// No description provided for @noticeUnread.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get noticeUnread;

  /// No description provided for @noticeFrom.
  ///
  /// In en, this message translates to:
  /// **'From {name}'**
  String noticeFrom(String name);

  /// No description provided for @noticeMarkRead.
  ///
  /// In en, this message translates to:
  /// **'I have read it'**
  String get noticeMarkRead;

  /// No description provided for @noticeThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks, the office will see it'**
  String get noticeThanks;

  /// No description provided for @noticeReadAt.
  ///
  /// In en, this message translates to:
  /// **'Read at {time}'**
  String noticeReadAt(String time);

  /// No description provided for @noticeReadQueued.
  ///
  /// In en, this message translates to:
  /// **'Read at {time} · reaches the office when online'**
  String noticeReadQueued(String time);

  /// No description provided for @noticeReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not be sent to the office. See the sync centre.'**
  String get noticeReadFailed;

  /// No description provided for @todayNoticeOne.
  ///
  /// In en, this message translates to:
  /// **'New notice: {title}'**
  String todayNoticeOne(String title);

  /// No description provided for @todayNoticeMany.
  ///
  /// In en, this message translates to:
  /// **'{n} notices to read and confirm'**
  String todayNoticeMany(String n);

  /// No description provided for @noticesUnreadCount.
  ///
  /// In en, this message translates to:
  /// **'{n} new'**
  String noticesUnreadCount(String n);

  /// No description provided for @noticesAllRead.
  ///
  /// In en, this message translates to:
  /// **'All read'**
  String get noticesAllRead;

  /// No description provided for @leaveTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get leaveTitle;

  /// No description provided for @leaveMeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ask for leave and see the answer'**
  String get leaveMeSubtitle;

  /// No description provided for @leaveNew.
  ///
  /// In en, this message translates to:
  /// **'Ask for leave'**
  String get leaveNew;

  /// No description provided for @leaveTypeCasual.
  ///
  /// In en, this message translates to:
  /// **'Casual'**
  String get leaveTypeCasual;

  /// No description provided for @leaveTypeSick.
  ///
  /// In en, this message translates to:
  /// **'Sick'**
  String get leaveTypeSick;

  /// No description provided for @leaveTypeOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get leaveTypeOther;

  /// No description provided for @leavePending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get leavePending;

  /// No description provided for @leaveApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get leaveApproved;

  /// No description provided for @leaveRejected.
  ///
  /// In en, this message translates to:
  /// **'Not approved'**
  String get leaveRejected;

  /// No description provided for @leaveCancelled.
  ///
  /// In en, this message translates to:
  /// **'Withdrawn'**
  String get leaveCancelled;

  /// No description provided for @leaveCancelDone.
  ///
  /// In en, this message translates to:
  /// **'Request withdrawn'**
  String get leaveCancelDone;

  /// No description provided for @leaveDays.
  ///
  /// In en, this message translates to:
  /// **'{n} days'**
  String leaveDays(String n);

  /// No description provided for @leaveTotalDays.
  ///
  /// In en, this message translates to:
  /// **'{n} days in total'**
  String leaveTotalDays(String n);

  /// No description provided for @leaveAskedAt.
  ///
  /// In en, this message translates to:
  /// **'Asked {time}'**
  String leaveAskedAt(String time);

  /// No description provided for @leaveManagerSaid.
  ///
  /// In en, this message translates to:
  /// **'Manager: {reason}'**
  String leaveManagerSaid(String reason);

  /// No description provided for @leaveCancelAction.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get leaveCancelAction;

  /// No description provided for @leaveCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdraw this request?'**
  String get leaveCancelTitle;

  /// No description provided for @leaveCancelBody.
  ///
  /// In en, this message translates to:
  /// **'The request for {from} – {to} will be withdrawn. You can ask again if needed.'**
  String leaveCancelBody(String from, String to);

  /// No description provided for @leaveCancelConfirm.
  ///
  /// In en, this message translates to:
  /// **'Yes, withdraw'**
  String get leaveCancelConfirm;

  /// No description provided for @leaveEmpty.
  ///
  /// In en, this message translates to:
  /// **'No leave requests'**
  String get leaveEmpty;

  /// No description provided for @leaveEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Tap the button below to ask'**
  String get leaveEmptyBody;

  /// No description provided for @leaveCachedAt.
  ///
  /// In en, this message translates to:
  /// **'Offline · showing what the phone had at {time}'**
  String leaveCachedAt(String time);

  /// No description provided for @leaveNeedsInternet.
  ///
  /// In en, this message translates to:
  /// **'Needs internet. Try again when connected.'**
  String get leaveNeedsInternet;

  /// No description provided for @leaveType.
  ///
  /// In en, this message translates to:
  /// **'Type of leave'**
  String get leaveType;

  /// No description provided for @leaveFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get leaveFrom;

  /// No description provided for @leaveTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get leaveTo;

  /// No description provided for @leaveReason.
  ///
  /// In en, this message translates to:
  /// **'Reason (optional)'**
  String get leaveReason;

  /// No description provided for @leaveReasonHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. sister\'s wedding'**
  String get leaveReasonHint;

  /// No description provided for @leaveOnlineNote.
  ///
  /// In en, this message translates to:
  /// **'Sending needs internet. The manager\'s answer shows here.'**
  String get leaveOnlineNote;

  /// No description provided for @leaveSend.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get leaveSend;

  /// No description provided for @leaveSent.
  ///
  /// In en, this message translates to:
  /// **'Request sent'**
  String get leaveSent;

  /// No description provided for @leaveErrToBeforeFrom.
  ///
  /// In en, this message translates to:
  /// **'The end date cannot be before the start'**
  String get leaveErrToBeforeFrom;

  /// No description provided for @leaveErrTooLong.
  ///
  /// In en, this message translates to:
  /// **'At most 31 days in one request'**
  String get leaveErrTooLong;

  /// No description provided for @leaveErrOverlaps.
  ///
  /// In en, this message translates to:
  /// **'You already have a request for some of these days'**
  String get leaveErrOverlaps;

  /// No description provided for @leaveErrDecided.
  ///
  /// In en, this message translates to:
  /// **'The manager has already decided'**
  String get leaveErrDecided;

  /// No description provided for @calendarTitle.
  ///
  /// In en, this message translates to:
  /// **'Holidays and shift'**
  String get calendarTitle;

  /// No description provided for @calendarMeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Holidays, weekly off and duty hours'**
  String get calendarMeSubtitle;

  /// No description provided for @calendarMyShift.
  ///
  /// In en, this message translates to:
  /// **'My shift'**
  String get calendarMyShift;

  /// No description provided for @calendarDefaultShift.
  ///
  /// In en, this message translates to:
  /// **'Branch default shift'**
  String get calendarDefaultShift;

  /// No description provided for @calendarShiftHours.
  ///
  /// In en, this message translates to:
  /// **'{start} – {end}'**
  String calendarShiftHours(String start, String end);

  /// No description provided for @calendarWeeklyOff.
  ///
  /// In en, this message translates to:
  /// **'Weekly off: {days}'**
  String calendarWeeklyOff(String days);

  /// No description provided for @calendarNoWeeklyOff.
  ///
  /// In en, this message translates to:
  /// **'No weekly off'**
  String get calendarNoWeeklyOff;

  /// No description provided for @calendarLateGrace.
  ///
  /// In en, this message translates to:
  /// **'Late after {grace} · break {brk}'**
  String calendarLateGrace(String grace, String brk);

  /// No description provided for @calendarMyLeave.
  ///
  /// In en, this message translates to:
  /// **'My approved leave'**
  String get calendarMyLeave;

  /// No description provided for @calendarHolidays.
  ///
  /// In en, this message translates to:
  /// **'Holidays'**
  String get calendarHolidays;

  /// No description provided for @calendarNoHolidays.
  ///
  /// In en, this message translates to:
  /// **'No holidays entered for this year'**
  String get calendarNoHolidays;

  /// No description provided for @calendarNoHolidaysBody.
  ///
  /// In en, this message translates to:
  /// **'They show here once the office adds them'**
  String get calendarNoHolidaysBody;

  /// No description provided for @calendarNational.
  ///
  /// In en, this message translates to:
  /// **'National'**
  String get calendarNational;

  /// No description provided for @calendarBranch.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get calendarBranch;

  /// No description provided for @weekdaySun.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get weekdaySun;

  /// No description provided for @weekdayMon.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get weekdayMon;

  /// No description provided for @weekdayTue.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get weekdayTue;

  /// No description provided for @weekdayWed.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get weekdayWed;

  /// No description provided for @weekdayThu.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get weekdayThu;

  /// No description provided for @weekdayFri.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get weekdayFri;

  /// No description provided for @weekdaySat.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get weekdaySat;

  /// No description provided for @timelineGuarantorCall.
  ///
  /// In en, this message translates to:
  /// **'Guarantor call · {outcome}'**
  String timelineGuarantorCall(String outcome);

  /// No description provided for @guarantorNoName.
  ///
  /// In en, this message translates to:
  /// **'No name'**
  String get guarantorNoName;

  /// No description provided for @guarantorCall.
  ///
  /// In en, this message translates to:
  /// **'Call the guarantor'**
  String get guarantorCall;

  /// No description provided for @guarantorCallShort.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get guarantorCallShort;

  /// No description provided for @guarantorNoPhone.
  ///
  /// In en, this message translates to:
  /// **'No phone number'**
  String get guarantorNoPhone;

  /// No description provided for @planCreditSale.
  ///
  /// In en, this message translates to:
  /// **'Credit sale'**
  String get planCreditSale;

  /// No description provided for @planPayBy.
  ///
  /// In en, this message translates to:
  /// **'Pay by {date}'**
  String planPayBy(String date);

  /// No description provided for @planReturned.
  ///
  /// In en, this message translates to:
  /// **'Returned by the office · not collectable'**
  String get planReturned;

  /// No description provided for @planCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled by the office · not collectable'**
  String get planCancelled;

  /// No description provided for @planFreqMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get planFreqMonthly;

  /// No description provided for @planFreqWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get planFreqWeekly;

  /// No description provided for @planFreqDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get planFreqDaily;

  /// No description provided for @planFreqEveryNDays.
  ///
  /// In en, this message translates to:
  /// **'Every {n} days'**
  String planFreqEveryNDays(String n);

  /// No description provided for @planFreqCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom dates'**
  String get planFreqCustom;

  /// No description provided for @planProducts.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get planProducts;

  /// No description provided for @planSerials.
  ///
  /// In en, this message translates to:
  /// **'Serial: {list}'**
  String planSerials(String list);

  /// No description provided for @planGuarantor.
  ///
  /// In en, this message translates to:
  /// **'Guarantor for this plan'**
  String get planGuarantor;

  /// No description provided for @planWrittenOff.
  ///
  /// In en, this message translates to:
  /// **'Written off {amount}'**
  String planWrittenOff(String amount);

  /// No description provided for @scheduleLateFee.
  ///
  /// In en, this message translates to:
  /// **'incl. late fee {amount}'**
  String scheduleLateFee(String amount);

  /// No description provided for @scheduleLinePaidOn.
  ///
  /// In en, this message translates to:
  /// **'Paid on {date}'**
  String scheduleLinePaidOn(String date);

  /// No description provided for @scheduleDaysLate.
  ///
  /// In en, this message translates to:
  /// **'{days} days late'**
  String scheduleDaysLate(String days);

  /// No description provided for @scheduleMissed.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get scheduleMissed;

  /// No description provided for @scheduleLinePayments.
  ///
  /// In en, this message translates to:
  /// **'Payments for installment {seq}'**
  String scheduleLinePayments(String seq);

  /// No description provided for @scheduleReceiptNo.
  ///
  /// In en, this message translates to:
  /// **'Receipt {no}'**
  String scheduleReceiptNo(String no);

  /// No description provided for @schedulePaidOf.
  ///
  /// In en, this message translates to:
  /// **'Paid {paid} · left {left}'**
  String schedulePaidOf(String paid, String left);

  /// No description provided for @planTotal.
  ///
  /// In en, this message translates to:
  /// **'Loan total'**
  String get planTotal;

  /// No description provided for @planPaidSoFar.
  ///
  /// In en, this message translates to:
  /// **'Paid so far'**
  String get planPaidSoFar;

  /// No description provided for @planLeft.
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get planLeft;

  /// No description provided for @planRemainingInstallments.
  ///
  /// In en, this message translates to:
  /// **'{n} remaining'**
  String planRemainingInstallments(String n);

  /// No description provided for @phoneErpPrimary.
  ///
  /// In en, this message translates to:
  /// **'Office'**
  String get phoneErpPrimary;

  /// No description provided for @phoneAdded.
  ///
  /// In en, this message translates to:
  /// **'Added'**
  String get phoneAdded;

  /// No description provided for @phoneAddNumber.
  ///
  /// In en, this message translates to:
  /// **'Add number'**
  String get phoneAddNumber;

  /// No description provided for @phoneAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add phone numbers'**
  String get phoneAddTitle;

  /// No description provided for @phoneAddHint.
  ///
  /// In en, this message translates to:
  /// **'You can add several numbers at once. The office\'s number stays as it is.'**
  String get phoneAddHint;

  /// No description provided for @phoneNumberN.
  ///
  /// In en, this message translates to:
  /// **'Number {n}'**
  String phoneNumberN(String n);

  /// No description provided for @phoneWhose.
  ///
  /// In en, this message translates to:
  /// **'Whose number'**
  String get phoneWhose;

  /// No description provided for @phoneWhoseHint.
  ///
  /// In en, this message translates to:
  /// **'wife, shop, son'**
  String get phoneWhoseHint;

  /// No description provided for @phoneDropRow.
  ///
  /// In en, this message translates to:
  /// **'Drop number {n}'**
  String phoneDropRow(String n);

  /// No description provided for @phoneAnother.
  ///
  /// In en, this message translates to:
  /// **'Another number'**
  String get phoneAnother;

  /// No description provided for @phoneErrInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a Bangladesh mobile number (01XXXXXXXXX)'**
  String get phoneErrInvalid;

  /// No description provided for @phoneErrDuplicate.
  ///
  /// In en, this message translates to:
  /// **'The customer already has this number'**
  String get phoneErrDuplicate;

  /// No description provided for @phoneErrRepeated.
  ///
  /// In en, this message translates to:
  /// **'This number is typed twice'**
  String get phoneErrRepeated;

  /// No description provided for @phoneErrEmpty.
  ///
  /// In en, this message translates to:
  /// **'Type at least one number'**
  String get phoneErrEmpty;

  /// No description provided for @phoneKeptHere.
  ///
  /// In en, this message translates to:
  /// **'These numbers are for field work only; they do not change the member\'s main record.'**
  String get phoneKeptHere;

  /// No description provided for @phoneSave.
  ///
  /// In en, this message translates to:
  /// **'Save numbers'**
  String get phoneSave;

  /// No description provided for @phoneSavedN.
  ///
  /// In en, this message translates to:
  /// **'Numbers added: {n}'**
  String phoneSavedN(String n);

  /// No description provided for @phonePending.
  ///
  /// In en, this message translates to:
  /// **'Waiting to be sent to the server'**
  String get phonePending;

  /// No description provided for @phoneRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove number'**
  String get phoneRemove;

  /// No description provided for @phoneRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove this number?'**
  String get phoneRemoveTitle;

  /// No description provided for @phoneRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'{number} will be removed from the customer. Only numbers added in the field can be removed; the office\'s numbers stay.'**
  String phoneRemoveBody(String number);

  /// No description provided for @phoneRemoved.
  ///
  /// In en, this message translates to:
  /// **'Number removed'**
  String get phoneRemoved;

  /// No description provided for @phoneRemoveOffline.
  ///
  /// In en, this message translates to:
  /// **'Internet is needed to remove a number. Try again when online.'**
  String get phoneRemoveOffline;

  /// No description provided for @phoneRemoveNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'This number cannot be removed.'**
  String get phoneRemoveNotAllowed;

  /// No description provided for @receiptView.
  ///
  /// In en, this message translates to:
  /// **'Receipt'**
  String get receiptView;

  /// No description provided for @receiptOpenCustomer.
  ///
  /// In en, this message translates to:
  /// **'Open customer'**
  String get receiptOpenCustomer;

  /// No description provided for @receiptNotOnPhone.
  ///
  /// In en, this message translates to:
  /// **'This receipt is not on this phone'**
  String get receiptNotOnPhone;

  /// No description provided for @collectionEditedWas.
  ///
  /// In en, this message translates to:
  /// **'edited · was {amount}'**
  String collectionEditedWas(String amount);

  /// No description provided for @collectionDeletedTag.
  ///
  /// In en, this message translates to:
  /// **'deleted'**
  String get collectionDeletedTag;

  /// No description provided for @alertsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get alertsTitle;

  /// No description provided for @alertsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing is waiting for you'**
  String get alertsEmptyTitle;

  /// No description provided for @alertsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Promises due today, new tasks, co-work requests and notices from the office show here.'**
  String get alertsEmptyBody;

  /// No description provided for @alertPromiseToday.
  ///
  /// In en, this message translates to:
  /// **'Promised {amount} for today'**
  String alertPromiseToday(String amount);

  /// No description provided for @alertNoticeUnread.
  ///
  /// In en, this message translates to:
  /// **'Notice from the office, not read yet'**
  String get alertNoticeUnread;

  /// No description provided for @alertNoticeMustRead.
  ///
  /// In en, this message translates to:
  /// **'Notice from the office: please confirm you read it'**
  String get alertNoticeMustRead;

  /// No description provided for @filterAllBranches.
  ///
  /// In en, this message translates to:
  /// **'All branches'**
  String get filterAllBranches;

  /// No description provided for @farTitle.
  ///
  /// In en, this message translates to:
  /// **'Far from the customer\'s pin'**
  String get farTitle;

  /// No description provided for @farBody.
  ///
  /// In en, this message translates to:
  /// **'You are {distance} from the customer\'s pin. You can still record it; the office will see the distance.'**
  String farBody(String distance);

  /// No description provided for @farConfirm.
  ///
  /// In en, this message translates to:
  /// **'Record anyway'**
  String get farConfirm;

  /// No description provided for @attTilePending.
  ///
  /// In en, this message translates to:
  /// **'Not given yet'**
  String get attTilePending;

  /// No description provided for @attTileDone.
  ///
  /// In en, this message translates to:
  /// **'Given'**
  String get attTileDone;

  /// No description provided for @workPosted.
  ///
  /// In en, this message translates to:
  /// **'Posted by the office'**
  String get workPosted;

  /// No description provided for @workPromises.
  ///
  /// In en, this message translates to:
  /// **'Promises'**
  String get workPromises;

  /// No description provided for @workEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No work recorded on this day'**
  String get workEmptyTitle;

  /// No description provided for @workTabMine.
  ///
  /// In en, this message translates to:
  /// **'My work'**
  String get workTabMine;

  /// No description provided for @workTabTeam.
  ///
  /// In en, this message translates to:
  /// **'Other staff'**
  String get workTabTeam;

  /// No description provided for @teamEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No work by other staff on this day'**
  String get teamEmptyTitle;

  /// No description provided for @teamEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Visits, promises, collections and pins of your branch colleagues show here with their names.'**
  String get teamEmptyBody;

  /// No description provided for @alertsTeamSection.
  ///
  /// In en, this message translates to:
  /// **'Other staff today'**
  String get alertsTeamSection;

  /// No description provided for @alertsTeamMore.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get alertsTeamMore;

  /// No description provided for @workEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Visits, collections, promises, notes, pins, calls and finished tasks show here.'**
  String get workEmptyBody;

  /// No description provided for @workPrevDay.
  ///
  /// In en, this message translates to:
  /// **'Previous day'**
  String get workPrevDay;

  /// No description provided for @workNextDay.
  ///
  /// In en, this message translates to:
  /// **'Next day'**
  String get workNextDay;

  /// No description provided for @workPin.
  ///
  /// In en, this message translates to:
  /// **'Map pin sent'**
  String get workPin;

  /// No description provided for @marksVisitToday.
  ///
  /// In en, this message translates to:
  /// **'Visited today'**
  String get marksVisitToday;

  /// No description provided for @marksVisitMonth.
  ///
  /// In en, this message translates to:
  /// **'Visited this month'**
  String get marksVisitMonth;

  /// No description provided for @marksVisitNone.
  ///
  /// In en, this message translates to:
  /// **'Not visited this month'**
  String get marksVisitNone;

  /// No description provided for @marksPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid this month'**
  String get marksPaid;

  /// No description provided for @marksPending.
  ///
  /// In en, this message translates to:
  /// **'Collected, waiting to sync'**
  String get marksPending;

  /// No description provided for @marksPaidNone.
  ///
  /// In en, this message translates to:
  /// **'Nothing paid this month'**
  String get marksPaidNone;

  /// No description provided for @marksPromiseOpen.
  ///
  /// In en, this message translates to:
  /// **'Has an open promise'**
  String get marksPromiseOpen;

  /// No description provided for @marksPromiseNone.
  ///
  /// In en, this message translates to:
  /// **'No open promise'**
  String get marksPromiseNone;

  /// No description provided for @marksPinSet.
  ///
  /// In en, this message translates to:
  /// **'Map pin set'**
  String get marksPinSet;

  /// No description provided for @marksPinMissing.
  ///
  /// In en, this message translates to:
  /// **'No map pin'**
  String get marksPinMissing;

  /// No description provided for @monthTitle.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get monthTitle;

  /// No description provided for @monthLastVisit.
  ///
  /// In en, this message translates to:
  /// **'Last visit {date}'**
  String monthLastVisit(String date);

  /// No description provided for @monthPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting to sync: {amount}'**
  String monthPending(String amount);

  /// No description provided for @monthPromise.
  ///
  /// In en, this message translates to:
  /// **'Promise on {date}'**
  String monthPromise(String date);

  /// No description provided for @monthInvoices.
  ///
  /// In en, this message translates to:
  /// **'Loans: {total} · with a balance: {open}'**
  String monthInvoices(String total, String open);

  /// No description provided for @planRolledHidden.
  ///
  /// In en, this message translates to:
  /// **'{n} unpaid instalments were moved to a later one and are hidden'**
  String planRolledHidden(String n);

  /// No description provided for @detailDirections.
  ///
  /// In en, this message translates to:
  /// **'Directions'**
  String get detailDirections;

  /// No description provided for @detailNoAddress.
  ///
  /// In en, this message translates to:
  /// **'No address'**
  String get detailNoAddress;

  /// No description provided for @erpRiskBadge.
  ///
  /// In en, this message translates to:
  /// **'Risk grade {grade}'**
  String erpRiskBadge(String grade);

  /// No description provided for @erpRiskLow.
  ///
  /// In en, this message translates to:
  /// **'low risk'**
  String get erpRiskLow;

  /// No description provided for @erpRiskMedium.
  ///
  /// In en, this message translates to:
  /// **'medium risk'**
  String get erpRiskMedium;

  /// No description provided for @erpRiskHigh.
  ///
  /// In en, this message translates to:
  /// **'high risk'**
  String get erpRiskHigh;

  /// No description provided for @timelineCollector.
  ///
  /// In en, this message translates to:
  /// **'by {name}'**
  String timelineCollector(String name);

  /// No description provided for @timelineVisitBy.
  ///
  /// In en, this message translates to:
  /// **'visited by {name}'**
  String timelineVisitBy(String name);

  /// No description provided for @timelinePromiseBy.
  ///
  /// In en, this message translates to:
  /// **'promise taken by {name}'**
  String timelinePromiseBy(String name);

  /// No description provided for @timelinePinBy.
  ///
  /// In en, this message translates to:
  /// **'pin set by {name}'**
  String timelinePinBy(String name);

  /// No description provided for @timelinePinSet.
  ///
  /// In en, this message translates to:
  /// **'Customer pin set'**
  String get timelinePinSet;

  /// No description provided for @timelinePinPending.
  ///
  /// In en, this message translates to:
  /// **'Customer pin proposed · waiting for approval'**
  String get timelinePinPending;

  /// No description provided for @timelinePinRejected.
  ///
  /// In en, this message translates to:
  /// **'Customer pin not approved'**
  String get timelinePinRejected;

  /// No description provided for @timelineAdvance.
  ///
  /// In en, this message translates to:
  /// **'advance'**
  String get timelineAdvance;

  /// No description provided for @timelineRemoved.
  ///
  /// In en, this message translates to:
  /// **'removed by the office'**
  String get timelineRemoved;

  /// No description provided for @collectSameDayWarning.
  ///
  /// In en, this message translates to:
  /// **'This loan already has a collection today. The office may need to decide on this one.'**
  String get collectSameDayWarning;

  /// No description provided for @customerAssignedToMe.
  ///
  /// In en, this message translates to:
  /// **'Your customer'**
  String get customerAssignedToMe;

  /// No description provided for @customerUnassigned.
  ///
  /// In en, this message translates to:
  /// **'Not assigned to anyone'**
  String get customerUnassigned;

  /// No description provided for @customerAssignedTo.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s customer'**
  String customerAssignedTo(String name);

  /// No description provided for @customerBranch.
  ///
  /// In en, this message translates to:
  /// **'{branch} branch'**
  String customerBranch(String branch);

  /// No description provided for @exitAppTitle.
  ///
  /// In en, this message translates to:
  /// **'Close the app?'**
  String get exitAppTitle;

  /// No description provided for @exitAppBody.
  ///
  /// In en, this message translates to:
  /// **'Work that is not sent yet stays safe on this phone.'**
  String get exitAppBody;

  /// No description provided for @exitAppStay.
  ///
  /// In en, this message translates to:
  /// **'Stay'**
  String get exitAppStay;

  /// No description provided for @exitAppConfirm.
  ///
  /// In en, this message translates to:
  /// **'Close the app'**
  String get exitAppConfirm;

  /// No description provided for @visitAlreadyToday.
  ///
  /// In en, this message translates to:
  /// **'This customer was already visited {count} time(s) today (last at {time}). You can still record another visit.'**
  String visitAlreadyToday(String time, String count);

  /// No description provided for @primerRequired.
  ///
  /// In en, this message translates to:
  /// **'All permissions are needed to use this app'**
  String get primerRequired;

  /// No description provided for @primerDeniedLocation.
  ///
  /// In en, this message translates to:
  /// **'Location is required so your manager can track your field work. Tap to allow.'**
  String get primerDeniedLocation;

  /// No description provided for @primerDeniedCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera is required for visit photos and selfies. Tap to allow.'**
  String get primerDeniedCamera;

  /// No description provided for @primerDeniedNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications are needed for reminders and messages. Tap to allow.'**
  String get primerDeniedNotifications;

  /// No description provided for @primerDeniedBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery optimisation must be turned off so tracking keeps running. Tap to allow.'**
  String get primerDeniedBattery;

  /// No description provided for @primerOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get primerOpenSettings;

  /// No description provided for @primerDeniedForever.
  ///
  /// In en, this message translates to:
  /// **'You blocked this permission. Open phone settings to allow it.'**
  String get primerDeniedForever;

  /// No description provided for @locationGatePermission.
  ///
  /// In en, this message translates to:
  /// **'Allow location permission'**
  String get locationGatePermission;

  /// No description provided for @locationGateRetry.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get locationGateRetry;

  /// No description provided for @attendanceNeedsLocation.
  ///
  /// In en, this message translates to:
  /// **'Location is required to record attendance. Turn on GPS and try again.'**
  String get attendanceNeedsLocation;

  /// No description provided for @gpsStatusOn.
  ///
  /// In en, this message translates to:
  /// **'GPS is on'**
  String get gpsStatusOn;

  /// No description provided for @gpsStatusOff.
  ///
  /// In en, this message translates to:
  /// **'GPS is off'**
  String get gpsStatusOff;

  /// No description provided for @gpsTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on GPS'**
  String get gpsTurnOn;

  /// No description provided for @gpsMockWarning.
  ///
  /// In en, this message translates to:
  /// **'Fake/mock location is not allowed. Disable mock locations to continue.'**
  String get gpsMockWarning;

  /// No description provided for @statusDeposited.
  ///
  /// In en, this message translates to:
  /// **'Deposited'**
  String get statusDeposited;

  /// No description provided for @collectWhichInvoice.
  ///
  /// In en, this message translates to:
  /// **'Which loan'**
  String get collectWhichInvoice;

  /// No description provided for @collectInvoiceCount.
  ///
  /// In en, this message translates to:
  /// **'{count} active loans for this member — pick the right one'**
  String collectInvoiceCount(String count);

  /// No description provided for @customerRefresh.
  ///
  /// In en, this message translates to:
  /// **'Reload from server'**
  String get customerRefresh;

  /// No description provided for @customerRefreshDone.
  ///
  /// In en, this message translates to:
  /// **'Updated from the server'**
  String get customerRefreshDone;

  /// No description provided for @customerRefreshOffline.
  ///
  /// In en, this message translates to:
  /// **'Needs internet. Showing the data saved on this phone.'**
  String get customerRefreshOffline;

  /// No description provided for @customerRefreshBusy.
  ///
  /// In en, this message translates to:
  /// **'The server is busy. Try again in a minute.'**
  String get customerRefreshBusy;

  /// No description provided for @customerRefreshNotFound.
  ///
  /// In en, this message translates to:
  /// **'The server no longer has this customer for you. The data on this phone is kept.'**
  String get customerRefreshNotFound;

  /// No description provided for @customerRefreshDenied.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to reload this customer.'**
  String get customerRefreshDenied;

  /// No description provided for @customerRefreshFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reload. Showing the saved data. Code: {code}'**
  String customerRefreshFailed(String code);

  /// No description provided for @placeIconShop.
  ///
  /// In en, this message translates to:
  /// **'Shop'**
  String get placeIconShop;

  /// No description provided for @placeIconMarket.
  ///
  /// In en, this message translates to:
  /// **'Market'**
  String get placeIconMarket;

  /// No description provided for @placeIconMosque.
  ///
  /// In en, this message translates to:
  /// **'Mosque'**
  String get placeIconMosque;

  /// No description provided for @placeIconSchool.
  ///
  /// In en, this message translates to:
  /// **'School'**
  String get placeIconSchool;

  /// No description provided for @placeIconBank.
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get placeIconBank;

  /// No description provided for @placeIconHospital.
  ///
  /// In en, this message translates to:
  /// **'Hospital'**
  String get placeIconHospital;

  /// No description provided for @placeIconBusStop.
  ///
  /// In en, this message translates to:
  /// **'Bus stop'**
  String get placeIconBusStop;

  /// No description provided for @placeIconOffice.
  ///
  /// In en, this message translates to:
  /// **'Office'**
  String get placeIconOffice;

  /// No description provided for @placeIconLandmark.
  ///
  /// In en, this message translates to:
  /// **'Landmark'**
  String get placeIconLandmark;

  /// No description provided for @placeIconOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get placeIconOther;

  /// No description provided for @placeNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New place on the map'**
  String get placeNewTitle;

  /// No description provided for @placeEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Change this place'**
  String get placeEditTitle;

  /// No description provided for @placeNewHint.
  ///
  /// In en, this message translates to:
  /// **'Everyone in your branch sees the name next to the marker.'**
  String get placeNewHint;

  /// No description provided for @placeName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get placeName;

  /// No description provided for @placeNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Karim Store'**
  String get placeNameHint;

  /// No description provided for @placeNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Write a name'**
  String get placeNameRequired;

  /// No description provided for @placeKind.
  ///
  /// In en, this message translates to:
  /// **'Kind of place'**
  String get placeKind;

  /// No description provided for @placeNote.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get placeNote;

  /// No description provided for @placeNoteHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Blue gate, next to the tea stall'**
  String get placeNoteHint;

  /// No description provided for @placeAdd.
  ///
  /// In en, this message translates to:
  /// **'Add to the map'**
  String get placeAdd;

  /// No description provided for @placeSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get placeSave;

  /// No description provided for @placeSavedNew.
  ///
  /// In en, this message translates to:
  /// **'{name} is on the map'**
  String placeSavedNew(String name);

  /// No description provided for @placeSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get placeSaved;

  /// No description provided for @placeGone.
  ///
  /// In en, this message translates to:
  /// **'This place is no longer on the map.'**
  String get placeGone;

  /// No description provided for @placeAddedByMe.
  ///
  /// In en, this message translates to:
  /// **'You added this place'**
  String get placeAddedByMe;

  /// No description provided for @placeAddedBy.
  ///
  /// In en, this message translates to:
  /// **'Added by {name}'**
  String placeAddedBy(String name);

  /// No description provided for @placeWaitingToSend.
  ///
  /// In en, this message translates to:
  /// **'Saved on the phone; it is sent when there is internet.'**
  String get placeWaitingToSend;

  /// No description provided for @placeMoveQueued.
  ///
  /// In en, this message translates to:
  /// **'Your move request is saved and is sent when there is internet. The marker stays until the office approves.'**
  String get placeMoveQueued;

  /// No description provided for @placeMovePending.
  ///
  /// In en, this message translates to:
  /// **'{name} asked to move it; waiting for the office.'**
  String placeMovePending(String name);

  /// No description provided for @placeMoveApproved.
  ///
  /// In en, this message translates to:
  /// **'The office moved it as asked.'**
  String get placeMoveApproved;

  /// No description provided for @placeMoveRejected.
  ///
  /// In en, this message translates to:
  /// **'The office did not move it: {reason}'**
  String placeMoveRejected(String reason);

  /// No description provided for @placeEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get placeEdit;

  /// No description provided for @placeRequestMove.
  ///
  /// In en, this message translates to:
  /// **'Ask to move'**
  String get placeRequestMove;

  /// No description provided for @placeUpdatedAt.
  ///
  /// In en, this message translates to:
  /// **'Last change {at}'**
  String placeUpdatedAt(String at);

  /// No description provided for @placeErrMovePending.
  ///
  /// In en, this message translates to:
  /// **'Someone else already asked to move it.'**
  String get placeErrMovePending;

  /// No description provided for @placeErrMoveTooShort.
  ///
  /// In en, this message translates to:
  /// **'The new point is almost the same as the old one.'**
  String get placeErrMoveTooShort;

  /// No description provided for @placeErrOutside.
  ///
  /// In en, this message translates to:
  /// **'This point is outside Bangladesh.'**
  String get placeErrOutside;

  /// No description provided for @placeErrNotOwner.
  ///
  /// In en, this message translates to:
  /// **'Only the person who added it or the office can change it.'**
  String get placeErrNotOwner;

  /// No description provided for @placeErrGeneric.
  ///
  /// In en, this message translates to:
  /// **'The server did not accept this change.'**
  String get placeErrGeneric;

  /// No description provided for @placeMoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Move {name}'**
  String placeMoveTitle(String name);

  /// No description provided for @placeMoveHint.
  ///
  /// In en, this message translates to:
  /// **'Move the map until the pin sits on the right spot.'**
  String get placeMoveHint;

  /// No description provided for @placeMoveDistance.
  ///
  /// In en, this message translates to:
  /// **'{n} m from where it is now'**
  String placeMoveDistance(String n);

  /// No description provided for @placeMoveReason.
  ///
  /// In en, this message translates to:
  /// **'Why? (optional)'**
  String get placeMoveReason;

  /// No description provided for @placeMoveDragFirst.
  ///
  /// In en, this message translates to:
  /// **'Move the map first'**
  String get placeMoveDragFirst;

  /// No description provided for @placeMoveSend.
  ///
  /// In en, this message translates to:
  /// **'Send to the office'**
  String get placeMoveSend;

  /// No description provided for @placeMoveNow.
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get placeMoveNow;

  /// No description provided for @placeMoveNowHint.
  ///
  /// In en, this message translates to:
  /// **'Move the map until the pin sits on the right spot. The marker moves as soon as you save, even without internet.'**
  String get placeMoveNowHint;

  /// No description provided for @placeMoveNowSave.
  ///
  /// In en, this message translates to:
  /// **'Move here'**
  String get placeMoveNowSave;

  /// No description provided for @placeMovedNow.
  ///
  /// In en, this message translates to:
  /// **'Moved. It is sent to the server when there is internet.'**
  String get placeMovedNow;

  /// No description provided for @syncEntityPlace.
  ///
  /// In en, this message translates to:
  /// **'Map place'**
  String get syncEntityPlace;

  /// No description provided for @placeErrMoveNeedsManage.
  ///
  /// In en, this message translates to:
  /// **'Only the office can move a place directly.'**
  String get placeErrMoveNeedsManage;

  /// No description provided for @filterInstallment.
  ///
  /// In en, this message translates to:
  /// **'Installment'**
  String get filterInstallment;

  /// No description provided for @filterCredit.
  ///
  /// In en, this message translates to:
  /// **'Credit sale'**
  String get filterCredit;

  /// No description provided for @kindInstallment.
  ///
  /// In en, this message translates to:
  /// **'Installment'**
  String get kindInstallment;

  /// No description provided for @kindCredit.
  ///
  /// In en, this message translates to:
  /// **'Credit'**
  String get kindCredit;

  /// No description provided for @kindInstallmentCount.
  ///
  /// In en, this message translates to:
  /// **'{n} installment'**
  String kindInstallmentCount(String n);

  /// No description provided for @kindCreditCount.
  ///
  /// In en, this message translates to:
  /// **'{n} credit'**
  String kindCreditCount(String n);

  /// No description provided for @kindLabelA11y.
  ///
  /// In en, this message translates to:
  /// **'Active loans: {kinds}'**
  String kindLabelA11y(String kinds);

  /// No description provided for @monthVisitWho.
  ///
  /// In en, this message translates to:
  /// **'Visit: {name}'**
  String monthVisitWho(String name);

  /// No description provided for @monthToday.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get monthToday;

  /// No description provided for @monthPaidAmount.
  ///
  /// In en, this message translates to:
  /// **'Paid: {amount}'**
  String monthPaidAmount(String amount);

  /// No description provided for @monthPromiseAmount.
  ///
  /// In en, this message translates to:
  /// **'Promise: {amount}'**
  String monthPromiseAmount(String amount);

  /// No description provided for @promisedBy.
  ///
  /// In en, this message translates to:
  /// **'Promised by {name}'**
  String promisedBy(String name);

  /// No description provided for @kindCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get kindCash;

  /// No description provided for @kindCashCount.
  ///
  /// In en, this message translates to:
  /// **'{n} cash'**
  String kindCashCount(String n);

  /// No description provided for @planCashSale.
  ///
  /// In en, this message translates to:
  /// **'Cash sale'**
  String get planCashSale;

  /// No description provided for @monthOffice.
  ///
  /// In en, this message translates to:
  /// **'office'**
  String get monthOffice;

  /// No description provided for @monthMore.
  ///
  /// In en, this message translates to:
  /// **'+{n}'**
  String monthMore(String n);

  /// No description provided for @mediaQueueHint.
  ///
  /// In en, this message translates to:
  /// **'Photos go to the server on their own, separately from the other work. Nothing is deleted from this phone until the server has the photo.'**
  String get mediaQueueHint;

  /// No description provided for @mediaStuckHint.
  ///
  /// In en, this message translates to:
  /// **'These photos keep failing. The phone still tries them on its own; tap Retry to try now. Nothing is deleted from this phone until the server has the photo.'**
  String get mediaStuckHint;

  /// No description provided for @mediaKindSelfie.
  ///
  /// In en, this message translates to:
  /// **'Attendance photo'**
  String get mediaKindSelfie;

  /// No description provided for @mediaKindVisit.
  ///
  /// In en, this message translates to:
  /// **'Visit photo'**
  String get mediaKindVisit;

  /// No description provided for @mediaKindSlip.
  ///
  /// In en, this message translates to:
  /// **'Deposit slip'**
  String get mediaKindSlip;

  /// No description provided for @mediaKindPin.
  ///
  /// In en, this message translates to:
  /// **'Map pin photo'**
  String get mediaKindPin;

  /// No description provided for @mediaKindOther.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get mediaKindOther;

  /// No description provided for @mediaStateWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting to upload'**
  String get mediaStateWaiting;

  /// No description provided for @mediaStateFailed.
  ///
  /// In en, this message translates to:
  /// **'Not uploaded yet: {reason}'**
  String mediaStateFailed(String reason);

  /// No description provided for @mediaNextTry.
  ///
  /// In en, this message translates to:
  /// **'Tried {tries} times · tries again at {time}'**
  String mediaNextTry(String tries, String time);

  /// No description provided for @mediaRetryAll.
  ///
  /// In en, this message translates to:
  /// **'Upload all now'**
  String get mediaRetryAll;

  /// No description provided for @mediaReasonNetwork.
  ///
  /// In en, this message translates to:
  /// **'no connection to the server'**
  String get mediaReasonNetwork;

  /// No description provided for @mediaReasonTimeout.
  ///
  /// In en, this message translates to:
  /// **'the network was too slow'**
  String get mediaReasonTimeout;

  /// No description provided for @mediaReasonMissing.
  ///
  /// In en, this message translates to:
  /// **'the photo file is no longer on this phone'**
  String get mediaReasonMissing;

  /// No description provided for @mediaReasonDeleted.
  ///
  /// In en, this message translates to:
  /// **'the office deleted this photo on the server'**
  String get mediaReasonDeleted;

  /// No description provided for @mediaReasonInvalid.
  ///
  /// In en, this message translates to:
  /// **'the server did not accept the photo\'s details'**
  String get mediaReasonInvalid;

  /// No description provided for @mediaReasonSignature.
  ///
  /// In en, this message translates to:
  /// **'the upload link was refused or had expired'**
  String get mediaReasonSignature;

  /// No description provided for @mediaReasonNotUploaded.
  ///
  /// In en, this message translates to:
  /// **'the server did not receive the photo'**
  String get mediaReasonNotUploaded;

  /// No description provided for @mediaReasonServer.
  ///
  /// In en, this message translates to:
  /// **'the server is not answering right now'**
  String get mediaReasonServer;

  /// No description provided for @mediaReasonCode.
  ///
  /// In en, this message translates to:
  /// **'the server answered {code}'**
  String mediaReasonCode(String code);

  /// No description provided for @mediaStepPresign.
  ///
  /// In en, this message translates to:
  /// **'{reason} (getting the upload link)'**
  String mediaStepPresign(String reason);

  /// No description provided for @mediaStepUpload.
  ///
  /// In en, this message translates to:
  /// **'{reason} (sending the photo)'**
  String mediaStepUpload(String reason);

  /// No description provided for @mediaStepConfirm.
  ///
  /// In en, this message translates to:
  /// **'{reason} (confirming)'**
  String mediaStepConfirm(String reason);

  /// No description provided for @attNotRequired.
  ///
  /// In en, this message translates to:
  /// **'Your account does not give attendance. There is nothing to do here.'**
  String get attNotRequired;

  /// No description provided for @promiseFollowUpAction.
  ///
  /// In en, this message translates to:
  /// **'New promise (follow-up)'**
  String get promiseFollowUpAction;

  /// No description provided for @promiseFollowUpOf.
  ///
  /// In en, this message translates to:
  /// **'Follow-up of the broken promise of {amount} for {date}'**
  String promiseFollowUpOf(String amount, String date);

  /// No description provided for @promiseAttempt.
  ///
  /// In en, this message translates to:
  /// **'Attempt {n}'**
  String promiseAttempt(String n);

  /// No description provided for @todayBrokenTitle.
  ///
  /// In en, this message translates to:
  /// **'Broken promises to follow up'**
  String get todayBrokenTitle;

  /// No description provided for @todayBrokenRow.
  ///
  /// In en, this message translates to:
  /// **'{amount} · was due {date}'**
  String todayBrokenRow(String amount, String date);

  /// No description provided for @tagKindAbsconded.
  ///
  /// In en, this message translates to:
  /// **'Runaway'**
  String get tagKindAbsconded;

  /// No description provided for @tagKindLegal.
  ///
  /// In en, this message translates to:
  /// **'Legal action'**
  String get tagKindLegal;

  /// No description provided for @tagKindRefused.
  ///
  /// In en, this message translates to:
  /// **'Refuses to pay'**
  String get tagKindRefused;

  /// No description provided for @tagKindOther.
  ///
  /// In en, this message translates to:
  /// **'Bad tag'**
  String get tagKindOther;

  /// No description provided for @tagKindFraud.
  ///
  /// In en, this message translates to:
  /// **'Fraud suspected'**
  String get tagKindFraud;

  /// No description provided for @tagKindBrokenPromise.
  ///
  /// In en, this message translates to:
  /// **'Broken promises'**
  String get tagKindBrokenPromise;

  /// No description provided for @tagKindPlanEnded.
  ///
  /// In en, this message translates to:
  /// **'Long overdue'**
  String get tagKindPlanEnded;

  /// No description provided for @tagA11y.
  ///
  /// In en, this message translates to:
  /// **'Bad tag: {kind}'**
  String tagA11y(String kind);

  /// No description provided for @tagVisitA11y.
  ///
  /// In en, this message translates to:
  /// **'Last visit: {kind}'**
  String tagVisitA11y(String kind);

  /// No description provided for @detailRunawayVisit.
  ///
  /// In en, this message translates to:
  /// **'The last visit says runaway · {when}'**
  String detailRunawayVisit(String when);

  /// No description provided for @homeFilterBroken.
  ///
  /// In en, this message translates to:
  /// **'Broken promise'**
  String get homeFilterBroken;

  /// No description provided for @homeFilterEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nobody in this list'**
  String get homeFilterEmpty;

  /// No description provided for @homeFilterEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Pick another list above.'**
  String get homeFilterEmptyBody;

  /// No description provided for @homeFilterShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all'**
  String get homeFilterShowAll;

  /// No description provided for @homeFiltersA11y.
  ///
  /// In en, this message translates to:
  /// **'Work list filters'**
  String get homeFiltersA11y;

  /// No description provided for @quickActionsA11y.
  ///
  /// In en, this message translates to:
  /// **'Shortcuts'**
  String get quickActionsA11y;

  /// No description provided for @quickBadgeA11y.
  ///
  /// In en, this message translates to:
  /// **'{label}: {count} waiting'**
  String quickBadgeA11y(String label, String count);

  /// No description provided for @settingsSectionAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get settingsSectionAccount;

  /// No description provided for @settingsSectionWork.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get settingsSectionWork;

  /// No description provided for @settingsSectionLocation.
  ///
  /// In en, this message translates to:
  /// **'Location & battery'**
  String get settingsSectionLocation;

  /// No description provided for @settingsSectionDisplay.
  ///
  /// In en, this message translates to:
  /// **'Display & language'**
  String get settingsSectionDisplay;

  /// No description provided for @settingsSectionPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get settingsSectionPrivacy;

  /// No description provided for @settingsSectionAbout.
  ///
  /// In en, this message translates to:
  /// **'Help & about'**
  String get settingsSectionAbout;

  /// No description provided for @roleFieldStaff.
  ///
  /// In en, this message translates to:
  /// **'Field staff'**
  String get roleFieldStaff;

  /// No description provided for @roleBranchManager.
  ///
  /// In en, this message translates to:
  /// **'Branch manager'**
  String get roleBranchManager;

  /// No description provided for @roleAreaManager.
  ///
  /// In en, this message translates to:
  /// **'Area manager'**
  String get roleAreaManager;

  /// No description provided for @roleSuperAdmin.
  ///
  /// In en, this message translates to:
  /// **'Super admin'**
  String get roleSuperAdmin;

  /// No description provided for @roleViewer.
  ///
  /// In en, this message translates to:
  /// **'Viewer'**
  String get roleViewer;

  /// No description provided for @settingsLogoutHint.
  ///
  /// In en, this message translates to:
  /// **'Everything must be synced first'**
  String get settingsLogoutHint;

  /// No description provided for @settingsSyncHint.
  ///
  /// In en, this message translates to:
  /// **'Sending status'**
  String get settingsSyncHint;

  /// No description provided for @settingsTrackingHint.
  ///
  /// In en, this message translates to:
  /// **'Only while on duty'**
  String get settingsTrackingHint;

  /// No description provided for @settingsTrackingOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get settingsTrackingOn;

  /// No description provided for @settingsTrackingOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get settingsTrackingOff;

  /// No description provided for @settingsTrackingProblem.
  ///
  /// In en, this message translates to:
  /// **'Needs attention'**
  String get settingsTrackingProblem;

  /// No description provided for @settingsBatteryGuideHint.
  ///
  /// In en, this message translates to:
  /// **'Steps for your phone brand'**
  String get settingsBatteryGuideHint;

  /// No description provided for @settingsLanguageHint.
  ///
  /// In en, this message translates to:
  /// **'The language of the app'**
  String get settingsLanguageHint;

  /// No description provided for @settingsDigitsHint.
  ///
  /// In en, this message translates to:
  /// **'Digit style'**
  String get settingsDigitsHint;

  /// No description provided for @settingsThemeHint.
  ///
  /// In en, this message translates to:
  /// **'Light or dark screen'**
  String get settingsThemeHint;

  /// No description provided for @settingsHighContrastTitle.
  ///
  /// In en, this message translates to:
  /// **'High contrast'**
  String get settingsHighContrastTitle;

  /// No description provided for @settingsHighContrastHint.
  ///
  /// In en, this message translates to:
  /// **'Easier to read in sunlight'**
  String get settingsHighContrastHint;

  /// No description provided for @settingsDeviceTitle.
  ///
  /// In en, this message translates to:
  /// **'Device ID'**
  String get settingsDeviceTitle;

  /// No description provided for @settingsDeviceHint.
  ///
  /// In en, this message translates to:
  /// **'For the office, if asked'**
  String get settingsDeviceHint;

  /// No description provided for @settingsServerTitle.
  ///
  /// In en, this message translates to:
  /// **'Server'**
  String get settingsServerTitle;

  /// No description provided for @settingsServerHint.
  ///
  /// In en, this message translates to:
  /// **'Where the app sends its work'**
  String get settingsServerHint;

  /// No description provided for @settingsServerLive.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get settingsServerLive;

  /// No description provided for @settingsServerDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo'**
  String get settingsServerDemo;

  /// No description provided for @settingsMeHint.
  ///
  /// In en, this message translates to:
  /// **'Language, theme, location, privacy'**
  String get settingsMeHint;

  /// No description provided for @settingsCalendarHint.
  ///
  /// In en, this message translates to:
  /// **'Holidays and duty hours'**
  String get settingsCalendarHint;

  /// No description provided for @statusReturned.
  ///
  /// In en, this message translates to:
  /// **'Returned'**
  String get statusReturned;

  /// No description provided for @returnedCustomerMark.
  ///
  /// In en, this message translates to:
  /// **'Returned product customer'**
  String get returnedCustomerMark;

  /// No description provided for @returnedCustomerOnlyA11y.
  ///
  /// In en, this message translates to:
  /// **'Returned product customer, every invoice returned, cannot be opened'**
  String get returnedCustomerOnlyA11y;

  /// No description provided for @returnedInvoicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Returned invoices'**
  String get returnedInvoicesTitle;

  /// No description provided for @returnedInvoicesNote.
  ///
  /// In en, this message translates to:
  /// **'Returned by the office. Counted in no total and nothing can be collected on them.'**
  String get returnedInvoicesNote;

  /// No description provided for @returnedInvoiceNoPayments.
  ///
  /// In en, this message translates to:
  /// **'No payments on this invoice'**
  String get returnedInvoiceNoPayments;

  /// No description provided for @returnedPaymentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Payments ({count})'**
  String returnedPaymentsTitle(String count);

  /// No description provided for @returnedPaymentMark.
  ///
  /// In en, this message translates to:
  /// **'Payment to a returned invoice · not counted'**
  String get returnedPaymentMark;

  /// No description provided for @lateSmall.
  ///
  /// In en, this message translates to:
  /// **'Small late'**
  String get lateSmall;

  /// No description provided for @lateBig.
  ///
  /// In en, this message translates to:
  /// **'Big late'**
  String get lateBig;

  /// No description provided for @lateToday.
  ///
  /// In en, this message translates to:
  /// **'{time} late today'**
  String lateToday(String time);

  /// No description provided for @lateTodayHalf.
  ///
  /// In en, this message translates to:
  /// **'{time} late today · half duty'**
  String lateTodayHalf(String time);

  /// No description provided for @lateDay.
  ///
  /// In en, this message translates to:
  /// **'{time} late'**
  String lateDay(String time);

  /// No description provided for @lateDayHalf.
  ///
  /// In en, this message translates to:
  /// **'{time} late · half duty'**
  String lateDayHalf(String time);

  /// No description provided for @lateMakesAbsent.
  ///
  /// In en, this message translates to:
  /// **'This late made 1 absent day'**
  String get lateMakesAbsent;

  /// No description provided for @lateSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Late this month'**
  String get lateSummaryTitle;

  /// No description provided for @lateSmallProgress.
  ///
  /// In en, this message translates to:
  /// **'Small late {n}/{per}'**
  String lateSmallProgress(String n, String per);

  /// No description provided for @lateSmallCount.
  ///
  /// In en, this message translates to:
  /// **'Small late {n}'**
  String lateSmallCount(String n);

  /// No description provided for @lateBigProgress.
  ///
  /// In en, this message translates to:
  /// **'Big late {n}/{per}'**
  String lateBigProgress(String n, String per);

  /// No description provided for @lateDeduct.
  ///
  /// In en, this message translates to:
  /// **'{days} days deducted'**
  String lateDeduct(String days);

  /// No description provided for @lateNoneThisMonth.
  ///
  /// In en, this message translates to:
  /// **'No late days this month'**
  String get lateNoneThisMonth;

  /// No description provided for @lateTotals.
  ///
  /// In en, this message translates to:
  /// **'In all: small late {small} · big late {big}'**
  String lateTotals(String small, String big);

  /// No description provided for @lateRuleGrace.
  ///
  /// In en, this message translates to:
  /// **'Up to {grace} is not late'**
  String lateRuleGrace(String grace);

  /// No description provided for @lateRuleSmall.
  ///
  /// In en, this message translates to:
  /// **'Late under {big}: every {n} = 1 absent day'**
  String lateRuleSmall(String big, String n);

  /// No description provided for @lateRuleSmallOff.
  ///
  /// In en, this message translates to:
  /// **'Late under {big}: no day deducted'**
  String lateRuleSmallOff(String big);

  /// No description provided for @lateRuleAll.
  ///
  /// In en, this message translates to:
  /// **'Late: every {n} = 1 absent day'**
  String lateRuleAll(String n);

  /// No description provided for @lateRuleAllOff.
  ///
  /// In en, this message translates to:
  /// **'Late days are not deducted'**
  String get lateRuleAllOff;

  /// No description provided for @lateRuleBig.
  ///
  /// In en, this message translates to:
  /// **'{big} or more late: half duty that day (½ day deducted)'**
  String lateRuleBig(String big);

  /// No description provided for @lateRuleReset.
  ///
  /// In en, this message translates to:
  /// **'Counting starts again every month'**
  String get lateRuleReset;

  /// No description provided for @attMonthTitle.
  ///
  /// In en, this message translates to:
  /// **'My month'**
  String get attMonthTitle;

  /// No description provided for @monthPrev.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get monthPrev;

  /// No description provided for @monthNext.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get monthNext;

  /// No description provided for @monthNoDays.
  ///
  /// In en, this message translates to:
  /// **'No days of this month on this phone'**
  String get monthNoDays;

  /// No description provided for @monthEstimate.
  ///
  /// In en, this message translates to:
  /// **'Offline: worked out from the days on this phone. The server\'s count comes when online.'**
  String get monthEstimate;

  /// No description provided for @monthSavedAt.
  ///
  /// In en, this message translates to:
  /// **'Saved count · {time}'**
  String monthSavedAt(String time);

  /// No description provided for @marksPaidEarlier.
  ///
  /// In en, this message translates to:
  /// **'paid earlier, not for the current promise'**
  String get marksPaidEarlier;

  /// No description provided for @marksPromiseBroken.
  ///
  /// In en, this message translates to:
  /// **'Latest promise broken'**
  String get marksPromiseBroken;

  /// No description provided for @marksPromisePartial.
  ///
  /// In en, this message translates to:
  /// **'Latest promise partly kept'**
  String get marksPromisePartial;

  /// No description provided for @promiseMarkBroken.
  ///
  /// In en, this message translates to:
  /// **'Promise broken · {days}'**
  String promiseMarkBroken(String days);

  /// No description provided for @promiseMarkBrokenTimes.
  ///
  /// In en, this message translates to:
  /// **'Promise broken ×{n} · {days}'**
  String promiseMarkBrokenTimes(String n, String days);

  /// No description provided for @promiseMarkPartial.
  ///
  /// In en, this message translates to:
  /// **'Partly kept {paid} of {total} · {days}'**
  String promiseMarkPartial(String paid, String total, String days);

  /// No description provided for @promiseMarkPaidOpen.
  ///
  /// In en, this message translates to:
  /// **'Paid · promise open {date}'**
  String promiseMarkPaidOpen(String date);

  /// No description provided for @promiseMarkPaidOpenNoDate.
  ///
  /// In en, this message translates to:
  /// **'Paid · promise open'**
  String get promiseMarkPaidOpenNoDate;

  /// No description provided for @promiseMarkAgain.
  ///
  /// In en, this message translates to:
  /// **'Promised again {date}'**
  String promiseMarkAgain(String date);

  /// No description provided for @promiseMarkAgainNoDate.
  ///
  /// In en, this message translates to:
  /// **'Promised again'**
  String get promiseMarkAgainNoDate;

  /// No description provided for @promiseMarkOpen.
  ///
  /// In en, this message translates to:
  /// **'Promise open {date}'**
  String promiseMarkOpen(String date);

  /// No description provided for @promiseMarkOpenNoDate.
  ///
  /// In en, this message translates to:
  /// **'Promise open'**
  String get promiseMarkOpenNoDate;

  /// No description provided for @homeKpiBroken.
  ///
  /// In en, this message translates to:
  /// **'Broken promise'**
  String get homeKpiBroken;

  /// No description provided for @quickPromises.
  ///
  /// In en, this message translates to:
  /// **'Promise'**
  String get quickPromises;

  /// No description provided for @promiseScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Promises'**
  String get promiseScreenTitle;

  /// No description provided for @promiseTabBroken.
  ///
  /// In en, this message translates to:
  /// **'Broken'**
  String get promiseTabBroken;

  /// No description provided for @promiseTabToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get promiseTabToday;

  /// No description provided for @promiseTabUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get promiseTabUpcoming;

  /// No description provided for @promiseTabAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get promiseTabAll;

  /// No description provided for @promiseTabA11y.
  ///
  /// In en, this message translates to:
  /// **'{tab}: {count}'**
  String promiseTabA11y(String tab, String count);

  /// No description provided for @promiseTabEmpty.
  ///
  /// In en, this message translates to:
  /// **'No promises here'**
  String get promiseTabEmpty;

  /// No description provided for @promiseBrokenEmpty.
  ///
  /// In en, this message translates to:
  /// **'No broken promises'**
  String get promiseBrokenEmpty;

  /// No description provided for @promiseBrokenEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Everyone kept their promise or has paid since.'**
  String get promiseBrokenEmptyBody;

  /// No description provided for @promiseResolvedKept.
  ///
  /// In en, this message translates to:
  /// **'Promise kept'**
  String get promiseResolvedKept;

  /// No description provided for @promiseResolvedPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid after the promise broke'**
  String get promiseResolvedPaid;

  /// No description provided for @promiseForDate.
  ///
  /// In en, this message translates to:
  /// **'for {date}'**
  String promiseForDate(String date);

  /// No description provided for @promiseHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Promise history'**
  String get promiseHistoryTitle;

  /// No description provided for @promiseHistorySeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get promiseHistorySeeAll;

  /// No description provided for @promiseHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No promises yet'**
  String get promiseHistoryEmpty;

  /// No description provided for @promiseHistoryRow.
  ///
  /// In en, this message translates to:
  /// **'{amount} for {date}'**
  String promiseHistoryRow(String amount, String date);

  /// No description provided for @promiseHistoryMadeOn.
  ///
  /// In en, this message translates to:
  /// **'made {date}'**
  String promiseHistoryMadeOn(String date);

  /// No description provided for @promiseHistoryPaidTowards.
  ///
  /// In en, this message translates to:
  /// **'Paid towards it {paid} of {total}'**
  String promiseHistoryPaidTowards(String paid, String total);

  /// No description provided for @promiseHistoryOffline.
  ///
  /// In en, this message translates to:
  /// **'No internet: these are the promises on this phone. Pull down to load the full history.'**
  String get promiseHistoryOffline;

  /// No description provided for @promiseHistoryNotFound.
  ///
  /// In en, this message translates to:
  /// **'The server does not have this customer in your list. These are the promises on this phone.'**
  String get promiseHistoryNotFound;

  /// No description provided for @promiseHistoryFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load the full history. These are the promises on this phone.'**
  String get promiseHistoryFailed;

  /// No description provided for @promiseHistoryMore.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get promiseHistoryMore;

  /// No description provided for @promiseMonthNone.
  ///
  /// In en, this message translates to:
  /// **'No promises this month'**
  String get promiseMonthNone;

  /// No description provided for @promiseMonthMade.
  ///
  /// In en, this message translates to:
  /// **'Promises this month: {n}'**
  String promiseMonthMade(String n);

  /// No description provided for @promiseMonthKept.
  ///
  /// In en, this message translates to:
  /// **'{n} kept'**
  String promiseMonthKept(String n);

  /// No description provided for @promiseMonthBroken.
  ///
  /// In en, this message translates to:
  /// **'{n} broken'**
  String promiseMonthBroken(String n);

  /// No description provided for @promiseMonthPartial.
  ///
  /// In en, this message translates to:
  /// **'{n} partly kept'**
  String promiseMonthPartial(String n);

  /// No description provided for @erpAgeJustNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get erpAgeJustNow;

  /// No description provided for @erpAgeMinutes.
  ///
  /// In en, this message translates to:
  /// **'{n} min ago'**
  String erpAgeMinutes(String n);

  /// No description provided for @erpAgeHours.
  ///
  /// In en, this message translates to:
  /// **'{n} h ago'**
  String erpAgeHours(String n);

  /// No description provided for @erpAgeDays.
  ///
  /// In en, this message translates to:
  /// **'{n} days ago'**
  String erpAgeDays(String n);

  /// No description provided for @freshPullUpdated.
  ///
  /// In en, this message translates to:
  /// **'Updated from the server · {age}'**
  String freshPullUpdated(String age);

  /// No description provided for @freshPullPartial.
  ///
  /// In en, this message translates to:
  /// **'Partly updated from the server; the rest comes with the next sync'**
  String get freshPullPartial;

  /// No description provided for @freshPullRecent.
  ///
  /// In en, this message translates to:
  /// **'Data is up to date · updated {age}'**
  String freshPullRecent(String age);

  /// No description provided for @freshPullBusy.
  ///
  /// In en, this message translates to:
  /// **'An update is running, last update {age}'**
  String freshPullBusy(String age);

  /// No description provided for @freshPullErpDown.
  ///
  /// In en, this message translates to:
  /// **'The server didn\'t answer, last update {age}'**
  String freshPullErpDown(String age);

  /// No description provided for @freshPullErpDownNoTime.
  ///
  /// In en, this message translates to:
  /// **'The server didn\'t answer. Showing the latest data on the phone.'**
  String get freshPullErpDownNoTime;

  /// No description provided for @freshPullSynced.
  ///
  /// In en, this message translates to:
  /// **'Synced with the server'**
  String get freshPullSynced;

  /// No description provided for @freshPullOffline.
  ///
  /// In en, this message translates to:
  /// **'No internet. Showing the data saved on this phone.'**
  String get freshPullOffline;

  /// No description provided for @freshPullFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t sync. Showing the saved data. Code: {code}'**
  String freshPullFailed(String code);

  /// No description provided for @homeErpUpdated.
  ///
  /// In en, this message translates to:
  /// **'Updated {age}'**
  String homeErpUpdated(String age);

  /// No description provided for @homeErpUpdatedLabel.
  ///
  /// In en, this message translates to:
  /// **'Last update from the server: {age}'**
  String homeErpUpdatedLabel(String age);

  /// No description provided for @customerFreshErp.
  ///
  /// In en, this message translates to:
  /// **'From the server · {age}'**
  String customerFreshErp(String age);

  /// No description provided for @customerFreshNotInErp.
  ///
  /// In en, this message translates to:
  /// **'Not found on the server, last update {age}'**
  String customerFreshNotInErp(String age);

  /// No description provided for @locationGateDutyTitle.
  ///
  /// In en, this message translates to:
  /// **'Location is needed for duty'**
  String get locationGateDutyTitle;

  /// No description provided for @locationGateDutyBody.
  ///
  /// In en, this message translates to:
  /// **'Your work is recorded with your location, also while the app is closed. Do the steps below; the app opens again by itself.'**
  String get locationGateDutyBody;

  /// No description provided for @locationGateStepPermission.
  ///
  /// In en, this message translates to:
  /// **'1. Allow location'**
  String get locationGateStepPermission;

  /// No description provided for @locationGateStepPermissionHint.
  ///
  /// In en, this message translates to:
  /// **'Press the button and choose \"While using the app\".'**
  String get locationGateStepPermissionHint;

  /// No description provided for @locationGateStepAlways.
  ///
  /// In en, this message translates to:
  /// **'2. Choose \"Allow all the time\"'**
  String get locationGateStepAlways;

  /// No description provided for @locationGateStepAlwaysHint.
  ///
  /// In en, this message translates to:
  /// **'On the screen that opens: Permissions → Location → \"Allow all the time\". Then come back to the app.'**
  String get locationGateStepAlwaysHint;

  /// No description provided for @locationGateStepGps.
  ///
  /// In en, this message translates to:
  /// **'4. Turn on GPS'**
  String get locationGateStepGps;

  /// No description provided for @locationGateStepGpsHint.
  ///
  /// In en, this message translates to:
  /// **'Press the button, then \"OK\" in the box that appears.'**
  String get locationGateStepGpsHint;

  /// No description provided for @locationGateAllowAlways.
  ///
  /// In en, this message translates to:
  /// **'Allow all the time'**
  String get locationGateAllowAlways;

  /// No description provided for @locationGateStepDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get locationGateStepDone;

  /// No description provided for @locationGateStepTodo.
  ///
  /// In en, this message translates to:
  /// **'Still to do'**
  String get locationGateStepTodo;

  /// No description provided for @actionLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Location needed'**
  String get actionLocationTitle;

  /// No description provided for @actionLocationOff.
  ///
  /// In en, this message translates to:
  /// **'GPS is off. Turn it on, then save again.'**
  String get actionLocationOff;

  /// No description provided for @actionLocationPermission.
  ///
  /// In en, this message translates to:
  /// **'The app may not use your location. Allow it, then save again.'**
  String get actionLocationPermission;

  /// No description provided for @actionLocationNoFix.
  ///
  /// In en, this message translates to:
  /// **'Your location is not found yet. Stand in the open for a moment and save again.'**
  String get actionLocationNoFix;

  /// No description provided for @trackingAlertGpsOffTitle.
  ///
  /// In en, this message translates to:
  /// **'GPS is off — turn it on now'**
  String get trackingAlertGpsOffTitle;

  /// No description provided for @trackingAlertGpsOffBody.
  ///
  /// In en, this message translates to:
  /// **'You are on duty: location is needed. Tap to turn it on.'**
  String get trackingAlertGpsOffBody;

  /// No description provided for @trackingAlertLostTitle.
  ///
  /// In en, this message translates to:
  /// **'Your location is not arriving — open the app'**
  String get trackingAlertLostTitle;

  /// No description provided for @trackingAlertLostBody.
  ///
  /// In en, this message translates to:
  /// **'Open the app once so your location is sent again.'**
  String get trackingAlertLostBody;

  /// No description provided for @trackingAlertChannel.
  ///
  /// In en, this message translates to:
  /// **'Location alerts'**
  String get trackingAlertChannel;

  /// No description provided for @pushChannelPromises.
  ///
  /// In en, this message translates to:
  /// **'Promise reminders'**
  String get pushChannelPromises;

  /// No description provided for @pushChannelGeneral.
  ///
  /// In en, this message translates to:
  /// **'Messages and notices'**
  String get pushChannelGeneral;

  /// No description provided for @hrErpDown.
  ///
  /// In en, this message translates to:
  /// **'The ERP is not answering right now.'**
  String get hrErpDown;

  /// No description provided for @attOverrideStatus.
  ///
  /// In en, this message translates to:
  /// **'Changed by admin: {status}'**
  String attOverrideStatus(String status);

  /// No description provided for @attOverrideReason.
  ///
  /// In en, this message translates to:
  /// **'Reason: {reason}'**
  String attOverrideReason(String reason);

  /// No description provided for @attOverrideBy.
  ///
  /// In en, this message translates to:
  /// **'{name} · {at}'**
  String attOverrideBy(String name, String at);

  /// No description provided for @attOverridePresent.
  ///
  /// In en, this message translates to:
  /// **'Present'**
  String get attOverridePresent;

  /// No description provided for @attOverrideHalfDay.
  ///
  /// In en, this message translates to:
  /// **'Half day present'**
  String get attOverrideHalfDay;

  /// No description provided for @attOverrideAbsent.
  ///
  /// In en, this message translates to:
  /// **'Absent'**
  String get attOverrideAbsent;

  /// No description provided for @attOverrideLeave.
  ///
  /// In en, this message translates to:
  /// **'On leave'**
  String get attOverrideLeave;

  /// No description provided for @attOverrideHoliday.
  ///
  /// In en, this message translates to:
  /// **'Holiday'**
  String get attOverrideHoliday;

  /// No description provided for @attOverrideWeeklyOff.
  ///
  /// In en, this message translates to:
  /// **'Weekly off'**
  String get attOverrideWeeklyOff;

  /// No description provided for @attOverrideLate.
  ///
  /// In en, this message translates to:
  /// **'Late'**
  String get attOverrideLate;

  /// No description provided for @attMonthPresent.
  ///
  /// In en, this message translates to:
  /// **'Present: {days} days'**
  String attMonthPresent(String days);

  /// No description provided for @syncEntityCowork.
  ///
  /// In en, this message translates to:
  /// **'Joint work'**
  String get syncEntityCowork;

  /// No description provided for @syncEntityCustomers.
  ///
  /// In en, this message translates to:
  /// **'Customers'**
  String get syncEntityCustomers;

  /// No description provided for @syncEntityPins.
  ///
  /// In en, this message translates to:
  /// **'Location proposals'**
  String get syncEntityPins;

  /// No description provided for @syncEntityPromises.
  ///
  /// In en, this message translates to:
  /// **'Promises'**
  String get syncEntityPromises;

  /// No description provided for @syncEntityVisits.
  ///
  /// In en, this message translates to:
  /// **'Visits'**
  String get syncEntityVisits;

  /// No description provided for @syncEntityTasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get syncEntityTasks;

  /// No description provided for @syncProgressStarting.
  ///
  /// In en, this message translates to:
  /// **'Connecting…'**
  String get syncProgressStarting;

  /// No description provided for @syncProgressLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading {what}: {count}'**
  String syncProgressLoading(String what, String count);

  /// No description provided for @syncProgressDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get syncProgressDone;

  /// No description provided for @showPin.
  ///
  /// In en, this message translates to:
  /// **'Show PIN'**
  String get showPin;

  /// No description provided for @hidePin.
  ///
  /// In en, this message translates to:
  /// **'Hide PIN'**
  String get hidePin;

  /// No description provided for @attendanceSaving.
  ///
  /// In en, this message translates to:
  /// **'Giving attendance…'**
  String get attendanceSaving;

  /// No description provided for @attendanceSavedTick.
  ///
  /// In en, this message translates to:
  /// **'Saved on the phone'**
  String get attendanceSavedTick;

  /// No description provided for @attendanceSavedIn.
  ///
  /// In en, this message translates to:
  /// **'Work started. It goes to the office when online.'**
  String get attendanceSavedIn;

  /// No description provided for @attendanceSavedOut.
  ///
  /// In en, this message translates to:
  /// **'Work ended. It goes to the office when online.'**
  String get attendanceSavedOut;

  /// No description provided for @loginWithPin.
  ///
  /// In en, this message translates to:
  /// **'Sign in with PIN'**
  String get loginWithPin;

  /// No description provided for @mapNoPinShort.
  ///
  /// In en, this message translates to:
  /// **'No location {count}'**
  String mapNoPinShort(String count);

  /// No description provided for @loginHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginHeroTitle;

  /// No description provided for @adminForbidden.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission for this.'**
  String get adminForbidden;

  /// No description provided for @adminInboxResolve.
  ///
  /// In en, this message translates to:
  /// **'Mark handled'**
  String get adminInboxResolve;

  /// No description provided for @attOverrideSentence.
  ///
  /// In en, this message translates to:
  /// **'Your attendance on {date} was marked \"{status}\" by {admin}: {reason}'**
  String attOverrideSentence(
    String date,
    String status,
    String admin,
    String reason,
  );

  /// No description provided for @attOverrideAnAdmin.
  ///
  /// In en, this message translates to:
  /// **'an admin'**
  String get attOverrideAnAdmin;

  /// No description provided for @bootstrapFailedOffline.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Connect and try again; it continues from what is already downloaded.'**
  String get bootstrapFailedOffline;

  /// No description provided for @bootstrapFailedSlow.
  ///
  /// In en, this message translates to:
  /// **'The server is answering slowly. Try again; it continues from where it stopped.'**
  String get bootstrapFailedSlow;

  /// No description provided for @bootstrapFailedServer.
  ///
  /// In en, this message translates to:
  /// **'The server had a problem. Try again in a moment.'**
  String get bootstrapFailedServer;

  /// No description provided for @bootstrapFailedOther.
  ///
  /// In en, this message translates to:
  /// **'Could not download ({code}). Try again.'**
  String bootstrapFailedOther(String code);

  /// No description provided for @bootstrapResumeNote.
  ///
  /// In en, this message translates to:
  /// **'{count} records are already saved on the phone.'**
  String bootstrapResumeNote(String count);

  /// No description provided for @snapshotRunning.
  ///
  /// In en, this message translates to:
  /// **'Downloading · {count} so far'**
  String snapshotRunning(String count);

  /// No description provided for @snapshotStopped.
  ///
  /// In en, this message translates to:
  /// **'Download paused · {count} so far'**
  String snapshotStopped(String count);

  /// No description provided for @promiseByMe.
  ///
  /// In en, this message translates to:
  /// **'Me'**
  String get promiseByMe;

  /// No description provided for @detailInvoiceNo.
  ///
  /// In en, this message translates to:
  /// **'Loan {no}'**
  String detailInvoiceNo(String no);

  /// No description provided for @promiseOwnerIs.
  ///
  /// In en, this message translates to:
  /// **'customer of {name}'**
  String promiseOwnerIs(String name);

  /// No description provided for @promisePaidByCollection.
  ///
  /// In en, this message translates to:
  /// **'Paid {amount} on {date}, collected by {name}'**
  String promisePaidByCollection(String amount, String date, String name);

  /// No description provided for @promisePaidByErp.
  ///
  /// In en, this message translates to:
  /// **'Paid {amount} on {date}'**
  String promisePaidByErp(String amount, String date);

  /// No description provided for @promiseCollectedBy.
  ///
  /// In en, this message translates to:
  /// **'collected by {name}'**
  String promiseCollectedBy(String name);

  /// No description provided for @promisePaidAtOffice.
  ///
  /// In en, this message translates to:
  /// **'paid at the office'**
  String get promisePaidAtOffice;

  /// No description provided for @promiseRegisteredBy.
  ///
  /// In en, this message translates to:
  /// **'recorded by {name}'**
  String promiseRegisteredBy(String name);

  /// No description provided for @promisePendingInErp.
  ///
  /// In en, this message translates to:
  /// **'waiting to be posted'**
  String get promisePendingInErp;

  /// No description provided for @attOverrideStatusErp.
  ///
  /// In en, this message translates to:
  /// **'Corrected by the office: {status}'**
  String attOverrideStatusErp(String status);

  /// No description provided for @addrErpLabel.
  ///
  /// In en, this message translates to:
  /// **'Main'**
  String get addrErpLabel;

  /// No description provided for @addrErpLabelLong.
  ///
  /// In en, this message translates to:
  /// **'Main address'**
  String get addrErpLabelLong;

  /// No description provided for @addrSecondaryLabel.
  ///
  /// In en, this message translates to:
  /// **'Second address'**
  String get addrSecondaryLabel;

  /// No description provided for @addrAddedBy.
  ///
  /// In en, this message translates to:
  /// **'Added by {who}'**
  String addrAddedBy(String who);

  /// No description provided for @addrChangedBy.
  ///
  /// In en, this message translates to:
  /// **'Changed by {who}'**
  String addrChangedBy(String who);

  /// No description provided for @addrOffice.
  ///
  /// In en, this message translates to:
  /// **'Office'**
  String get addrOffice;

  /// No description provided for @addrWaitingSend.
  ///
  /// In en, this message translates to:
  /// **'Waiting to send'**
  String get addrWaitingSend;

  /// No description provided for @addrPendingChip.
  ///
  /// In en, this message translates to:
  /// **'Waiting for approval'**
  String get addrPendingChip;

  /// No description provided for @addrRequestWaitingSend.
  ///
  /// In en, this message translates to:
  /// **'Request waiting to send'**
  String get addrRequestWaitingSend;

  /// No description provided for @addrPendingEdit.
  ///
  /// In en, this message translates to:
  /// **'Asked to change it to: {text}'**
  String addrPendingEdit(String text);

  /// No description provided for @addrPendingRemove.
  ///
  /// In en, this message translates to:
  /// **'Asked to remove it'**
  String get addrPendingRemove;

  /// No description provided for @addrReasonIs.
  ///
  /// In en, this message translates to:
  /// **'Reason: {reason}'**
  String addrReasonIs(String reason);

  /// No description provided for @addrOfflineConflict.
  ///
  /// In en, this message translates to:
  /// **'Someone else added an address first, so yours was sent for approval. Nothing to retry.'**
  String get addrOfflineConflict;

  /// No description provided for @addrOfflineConflictShort.
  ///
  /// In en, this message translates to:
  /// **'Added offline while another address existed'**
  String get addrOfflineConflictShort;

  /// No description provided for @addrRemoveDirect.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get addrRemoveDirect;

  /// No description provided for @addrHistory.
  ///
  /// In en, this message translates to:
  /// **'Address history'**
  String get addrHistory;

  /// No description provided for @addrReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get addrReasonLabel;

  /// No description provided for @addrErrEmpty.
  ///
  /// In en, this message translates to:
  /// **'Write the address'**
  String get addrErrEmpty;

  /// No description provided for @addrErrSame.
  ///
  /// In en, this message translates to:
  /// **'This is the address already saved'**
  String get addrErrSame;

  /// No description provided for @addrErrTooLong.
  ///
  /// In en, this message translates to:
  /// **'Keep the address within {max} characters'**
  String addrErrTooLong(String max);

  /// No description provided for @addrErrReasonShort.
  ///
  /// In en, this message translates to:
  /// **'Write a reason of at least {min} characters'**
  String addrErrReasonShort(String min);

  /// No description provided for @addrErrReasonLong.
  ///
  /// In en, this message translates to:
  /// **'Keep the reason within {max} characters'**
  String addrErrReasonLong(String max);

  /// No description provided for @addrSendRequest.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get addrSendRequest;

  /// No description provided for @addrAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a second address'**
  String get addrAddTitle;

  /// No description provided for @addrAddNote.
  ///
  /// In en, this message translates to:
  /// **'The main address stays as it is. Once added, changing or removing this address needs approval.'**
  String get addrAddNote;

  /// No description provided for @addrRequestEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask to change the second address'**
  String get addrRequestEditTitle;

  /// No description provided for @addrRequestRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask to remove the second address'**
  String get addrRequestRemoveTitle;

  /// No description provided for @addrRequestNote.
  ///
  /// In en, this message translates to:
  /// **'The current address stays until a manager decides. Works without internet; it is sent when you are online.'**
  String get addrRequestNote;

  /// No description provided for @addrEditDirectTitle.
  ///
  /// In en, this message translates to:
  /// **'Change the second address'**
  String get addrEditDirectTitle;

  /// No description provided for @addrRemoveDirectTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove the second address'**
  String get addrRemoveDirectTitle;

  /// No description provided for @addrDirectNote.
  ///
  /// In en, this message translates to:
  /// **'Applied at once for everyone, no approval needed. Works without internet; it is sent when you are online.'**
  String get addrDirectNote;

  /// No description provided for @addrSaved.
  ///
  /// In en, this message translates to:
  /// **'Address added'**
  String get addrSaved;

  /// No description provided for @addrRequested.
  ///
  /// In en, this message translates to:
  /// **'Request sent for approval'**
  String get addrRequested;

  /// No description provided for @addrChanged.
  ///
  /// In en, this message translates to:
  /// **'Address changed'**
  String get addrChanged;

  /// No description provided for @addrRemoved.
  ///
  /// In en, this message translates to:
  /// **'Address removed'**
  String get addrRemoved;

  /// No description provided for @addrHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No changes yet'**
  String get addrHistoryEmpty;

  /// No description provided for @addrHistoryOffline.
  ///
  /// In en, this message translates to:
  /// **'No internet. Address history needs internet.'**
  String get addrHistoryOffline;

  /// No description provided for @addrStatusApplied.
  ///
  /// In en, this message translates to:
  /// **'Applied'**
  String get addrStatusApplied;

  /// No description provided for @addrStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get addrStatusPending;

  /// No description provided for @addrStatusApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get addrStatusApproved;

  /// No description provided for @addrStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get addrStatusRejected;

  /// No description provided for @addrStatusSuperseded.
  ///
  /// In en, this message translates to:
  /// **'Replaced'**
  String get addrStatusSuperseded;

  /// No description provided for @addrKindAdded.
  ///
  /// In en, this message translates to:
  /// **'Added'**
  String get addrKindAdded;

  /// No description provided for @addrKindSetByOffice.
  ///
  /// In en, this message translates to:
  /// **'Set by the office'**
  String get addrKindSetByOffice;

  /// No description provided for @addrKindRemovedByOffice.
  ///
  /// In en, this message translates to:
  /// **'Removed by the office'**
  String get addrKindRemovedByOffice;

  /// No description provided for @addrKindEditRequest.
  ///
  /// In en, this message translates to:
  /// **'Request to change'**
  String get addrKindEditRequest;

  /// No description provided for @addrKindConflictRequest.
  ///
  /// In en, this message translates to:
  /// **'Added offline, sent for approval'**
  String get addrKindConflictRequest;

  /// No description provided for @addrKindRemoveRequest.
  ///
  /// In en, this message translates to:
  /// **'Request to remove'**
  String get addrKindRemoveRequest;

  /// No description provided for @addrDecidedBy.
  ///
  /// In en, this message translates to:
  /// **'Decided by {who}'**
  String addrDecidedBy(String who);

  /// No description provided for @addrPrevious.
  ///
  /// In en, this message translates to:
  /// **'Before: {text}'**
  String addrPrevious(String text);

  /// No description provided for @syncEntityAddress.
  ///
  /// In en, this message translates to:
  /// **'Second address'**
  String get syncEntityAddress;

  /// No description provided for @payStateMaturedUnpaid.
  ///
  /// In en, this message translates to:
  /// **'Matured unpaid'**
  String get payStateMaturedUnpaid;

  /// No description provided for @loansTitle.
  ///
  /// In en, this message translates to:
  /// **'Loans'**
  String get loansTitle;

  /// No description provided for @loanOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Outstanding (as per server)'**
  String get loanOutstanding;

  /// No description provided for @loanArrears.
  ///
  /// In en, this message translates to:
  /// **'Arrears'**
  String get loanArrears;

  /// No description provided for @loanInstalment.
  ///
  /// In en, this message translates to:
  /// **'Instalment'**
  String get loanInstalment;

  /// No description provided for @loanMaturity.
  ///
  /// In en, this message translates to:
  /// **'Maturity date'**
  String get loanMaturity;

  /// No description provided for @loanStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get loanStatusActive;

  /// No description provided for @loanStatusPaidOff.
  ///
  /// In en, this message translates to:
  /// **'Paid off'**
  String get loanStatusPaidOff;

  /// No description provided for @loanStatusClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get loanStatusClosed;

  /// No description provided for @loanStatusWrittenOff.
  ///
  /// In en, this message translates to:
  /// **'Written off'**
  String get loanStatusWrittenOff;

  /// No description provided for @loanStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get loanStatusCancelled;

  /// No description provided for @loanNextInstalments.
  ///
  /// In en, this message translates to:
  /// **'Next instalments'**
  String get loanNextInstalments;

  /// No description provided for @receiptOrgName.
  ///
  /// In en, this message translates to:
  /// **'Ashar Alo Integrated Village Development Cooperative Society Ltd.'**
  String get receiptOrgName;

  /// No description provided for @syncEntitySamities.
  ///
  /// In en, this message translates to:
  /// **'Samities'**
  String get syncEntitySamities;

  /// No description provided for @samityFilterLabel.
  ///
  /// In en, this message translates to:
  /// **'Samity'**
  String get samityFilterLabel;

  /// No description provided for @samityFilterCount.
  ///
  /// In en, this message translates to:
  /// **'Samity ({count})'**
  String samityFilterCount(String count);

  /// No description provided for @samityFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose samity'**
  String get samityFilterTitle;

  /// No description provided for @samityFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All samities'**
  String get samityFilterAll;

  /// No description provided for @samityInactive.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get samityInactive;

  /// No description provided for @samityLineLabel.
  ///
  /// In en, this message translates to:
  /// **'Samity: {name}'**
  String samityLineLabel(String name);

  /// No description provided for @navKhata.
  ///
  /// In en, this message translates to:
  /// **'Ledger'**
  String get navKhata;

  /// No description provided for @navMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get navMore;

  /// No description provided for @dockCollectA11y.
  ///
  /// In en, this message translates to:
  /// **'Collect'**
  String get dockCollectA11y;

  /// No description provided for @statusSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Right now'**
  String get statusSheetTitle;

  /// No description provided for @statusBranch.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get statusBranch;

  /// No description provided for @statusNetwork.
  ///
  /// In en, this message translates to:
  /// **'Internet'**
  String get statusNetwork;

  /// No description provided for @statusGps.
  ///
  /// In en, this message translates to:
  /// **'GPS'**
  String get statusGps;

  /// No description provided for @statusSync.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get statusSync;

  /// No description provided for @statusOpenSync.
  ///
  /// In en, this message translates to:
  /// **'Open sync centre'**
  String get statusOpenSync;

  /// No description provided for @statusPillA11y.
  ///
  /// In en, this message translates to:
  /// **'Status: {branch}, {network}'**
  String statusPillA11y(String branch, String network);

  /// No description provided for @khataTitle.
  ///
  /// In en, this message translates to:
  /// **'Ledger'**
  String get khataTitle;

  /// No description provided for @khataDayTotal.
  ///
  /// In en, this message translates to:
  /// **'Collected today'**
  String get khataDayTotal;

  /// No description provided for @khataCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get khataCash;

  /// No description provided for @khataMobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile & bank'**
  String get khataMobile;

  /// No description provided for @khataReceiptCount.
  ///
  /// In en, this message translates to:
  /// **'Receipts'**
  String get khataReceiptCount;

  /// No description provided for @khataReceipts.
  ///
  /// In en, this message translates to:
  /// **'Today\'s receipts'**
  String get khataReceipts;

  /// No description provided for @khataNoReceipts.
  ///
  /// In en, this message translates to:
  /// **'No collection yet today'**
  String get khataNoReceipts;

  /// No description provided for @khataNoReceiptsBody.
  ///
  /// In en, this message translates to:
  /// **'Your first collection\'s receipt will appear here.'**
  String get khataNoReceiptsBody;

  /// No description provided for @khataOnPhone.
  ///
  /// In en, this message translates to:
  /// **'On phone · not synced'**
  String get khataOnPhone;

  /// No description provided for @khataAtOffice.
  ///
  /// In en, this message translates to:
  /// **'Saved on server'**
  String get khataAtOffice;

  /// No description provided for @khataBooks.
  ///
  /// In en, this message translates to:
  /// **'More ledgers'**
  String get khataBooks;

  /// No description provided for @khataReceiptA11y.
  ///
  /// In en, this message translates to:
  /// **'{name}, {amount}, {state}'**
  String khataReceiptA11y(String name, String amount, String state);

  /// No description provided for @orgFullName.
  ///
  /// In en, this message translates to:
  /// **'Ashar Alo Sarbik Gram Unnayan Samabay Samity Ltd.'**
  String get orgFullName;

  /// No description provided for @khataOwnBooks.
  ///
  /// In en, this message translates to:
  /// **'Collection books'**
  String get khataOwnBooks;

  /// No description provided for @khataSheet.
  ///
  /// In en, this message translates to:
  /// **'Collection sheet'**
  String get khataSheet;

  /// No description provided for @khataSheetHint.
  ///
  /// In en, this message translates to:
  /// **'By samity: who paid today and who has not'**
  String get khataSheetHint;

  /// No description provided for @khataSheetKicker.
  ///
  /// In en, this message translates to:
  /// **'{n} samities'**
  String khataSheetKicker(String n);

  /// No description provided for @khataSheetNoSamity.
  ///
  /// In en, this message translates to:
  /// **'No samity'**
  String get khataSheetNoSamity;

  /// No description provided for @khataSheetMembers.
  ///
  /// In en, this message translates to:
  /// **'{n} members'**
  String khataSheetMembers(String n);

  /// No description provided for @khataSheetPaidOf.
  ///
  /// In en, this message translates to:
  /// **'{paid}/{due} paid'**
  String khataSheetPaidOf(String paid, String due);

  /// No description provided for @khataSheetExpected.
  ///
  /// In en, this message translates to:
  /// **'Due today'**
  String get khataSheetExpected;

  /// No description provided for @khataSheetCollected.
  ///
  /// In en, this message translates to:
  /// **'Collected today'**
  String get khataSheetCollected;

  /// No description provided for @khataSheetArrears.
  ///
  /// In en, this message translates to:
  /// **'Arrears'**
  String get khataSheetArrears;

  /// No description provided for @khataSheetRemaining.
  ///
  /// In en, this message translates to:
  /// **'Left today'**
  String get khataSheetRemaining;

  /// No description provided for @khataSheetInstalment.
  ///
  /// In en, this message translates to:
  /// **'Instalment {amount}'**
  String khataSheetInstalment(String amount);

  /// No description provided for @khataSheetNotDue.
  ///
  /// In en, this message translates to:
  /// **'Nothing due today'**
  String get khataSheetNotDue;

  /// No description provided for @khataSheetPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid today'**
  String get khataSheetPaid;

  /// No description provided for @khataSheetDue.
  ///
  /// In en, this message translates to:
  /// **'Due today'**
  String get khataSheetDue;

  /// No description provided for @khataSheetEmpty.
  ///
  /// In en, this message translates to:
  /// **'No members in this branch'**
  String get khataSheetEmpty;

  /// No description provided for @khataSheetEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Members appear here after a sync.'**
  String get khataSheetEmptyBody;

  /// No description provided for @khataSheetFromPhone.
  ///
  /// In en, this message translates to:
  /// **'Today\'s collections are this phone\'s count; final after sync.'**
  String get khataSheetFromPhone;

  /// No description provided for @khataArrears.
  ///
  /// In en, this message translates to:
  /// **'Arrears list'**
  String get khataArrears;

  /// No description provided for @khataArrearsHint.
  ///
  /// In en, this message translates to:
  /// **'How long each member is late, oldest first'**
  String get khataArrearsHint;

  /// No description provided for @khataArrearsKicker.
  ///
  /// In en, this message translates to:
  /// **'{n} members · {amount} in total'**
  String khataArrearsKicker(String n, String amount);

  /// No description provided for @khataArrearsNone.
  ///
  /// In en, this message translates to:
  /// **'Nobody is in arrears'**
  String get khataArrearsNone;

  /// No description provided for @khataArrearsNoneBody.
  ///
  /// In en, this message translates to:
  /// **'Everyone is paying on time.'**
  String get khataArrearsNoneBody;

  /// No description provided for @khataPlanner.
  ///
  /// In en, this message translates to:
  /// **'Instalment planner'**
  String get khataPlanner;

  /// No description provided for @khataPlannerHint.
  ///
  /// In en, this message translates to:
  /// **'Amount and number of instalments → each instalment'**
  String get khataPlannerHint;

  /// No description provided for @khataPlannerNote.
  ///
  /// In en, this message translates to:
  /// **'For working out only. No interest or service charge is included; nothing is saved or sent.'**
  String get khataPlannerNote;

  /// No description provided for @khataPlannerAmount.
  ///
  /// In en, this message translates to:
  /// **'Total amount'**
  String get khataPlannerAmount;

  /// No description provided for @khataPlannerCount.
  ///
  /// In en, this message translates to:
  /// **'Number of instalments'**
  String get khataPlannerCount;

  /// No description provided for @khataPlannerFrequency.
  ///
  /// In en, this message translates to:
  /// **'How often'**
  String get khataPlannerFrequency;

  /// No description provided for @khataPlannerWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get khataPlannerWeekly;

  /// No description provided for @khataPlannerFortnightly.
  ///
  /// In en, this message translates to:
  /// **'Fortnightly'**
  String get khataPlannerFortnightly;

  /// No description provided for @khataPlannerMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get khataPlannerMonthly;

  /// No description provided for @khataPlannerEach.
  ///
  /// In en, this message translates to:
  /// **'Each instalment'**
  String get khataPlannerEach;

  /// No description provided for @khataPlannerLast.
  ///
  /// In en, this message translates to:
  /// **'Last instalment'**
  String get khataPlannerLast;

  /// No description provided for @khataPlannerEnds.
  ///
  /// In en, this message translates to:
  /// **'Ends on'**
  String get khataPlannerEnds;

  /// No description provided for @khataPlannerEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount and the number of instalments'**
  String get khataPlannerEmpty;

  /// No description provided for @khataPlannerLineNo.
  ///
  /// In en, this message translates to:
  /// **'Instalment {n}'**
  String khataPlannerLineNo(String n);

  /// No description provided for @khataPlannerSchedule.
  ///
  /// In en, this message translates to:
  /// **'Instalment dates'**
  String get khataPlannerSchedule;

  /// No description provided for @khataBucketRange.
  ///
  /// In en, this message translates to:
  /// **'{from}–{to} days'**
  String khataBucketRange(String from, String to);

  /// No description provided for @khataBucketOver.
  ///
  /// In en, this message translates to:
  /// **'More than {n} days'**
  String khataBucketOver(String n);

  /// No description provided for @col2ChipFull.
  ///
  /// In en, this message translates to:
  /// **'Full {amount}'**
  String col2ChipFull(String amount);

  /// No description provided for @cust2ViewList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get cust2ViewList;

  /// No description provided for @cust2Father.
  ///
  /// In en, this message translates to:
  /// **'Father: {name}'**
  String cust2Father(String name);

  /// No description provided for @cust2Contact.
  ///
  /// In en, this message translates to:
  /// **'Contact & address'**
  String get cust2Contact;

  /// No description provided for @pinNoFix.
  ///
  /// In en, this message translates to:
  /// **'Your position was not found. Check that GPS is on, step into the open and tap again.'**
  String get pinNoFix;

  /// No description provided for @stmtAction.
  ///
  /// In en, this message translates to:
  /// **'Statement'**
  String get stmtAction;

  /// No description provided for @stmtTitle.
  ///
  /// In en, this message translates to:
  /// **'Statement'**
  String get stmtTitle;

  /// No description provided for @stmtShare.
  ///
  /// In en, this message translates to:
  /// **'Share statement'**
  String get stmtShare;

  /// No description provided for @stmtMember.
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get stmtMember;

  /// No description provided for @stmtSamity.
  ///
  /// In en, this message translates to:
  /// **'Samity'**
  String get stmtSamity;

  /// No description provided for @stmtPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get stmtPaid;

  /// No description provided for @stmtOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get stmtOutstanding;

  /// No description provided for @stmtDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get stmtDate;

  /// No description provided for @stmtDue.
  ///
  /// In en, this message translates to:
  /// **'Instalment'**
  String get stmtDue;

  /// No description provided for @stmtNoLoans.
  ///
  /// In en, this message translates to:
  /// **'No loan of this member is on the phone'**
  String get stmtNoLoans;

  /// No description provided for @stmtOnPhone.
  ///
  /// In en, this message translates to:
  /// **'On phone · not synced — the collections below have not reached the server and are not in the outstanding yet'**
  String get stmtOnPhone;

  /// No description provided for @stmtPrinted.
  ///
  /// In en, this message translates to:
  /// **'Made: {time}'**
  String stmtPrinted(String time);

  /// No description provided for @dutyBreakLocationOff.
  ///
  /// In en, this message translates to:
  /// **'Break — location off'**
  String get dutyBreakLocationOff;

  /// No description provided for @fixGradeGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get fixGradeGood;

  /// No description provided for @fixGradeFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get fixGradeFair;

  /// No description provided for @fixGradePoor.
  ///
  /// In en, this message translates to:
  /// **'Poor'**
  String get fixGradePoor;

  /// No description provided for @fixAccuracyMetres.
  ///
  /// In en, this message translates to:
  /// **'±{m} m'**
  String fixAccuracyMetres(String m);

  /// No description provided for @fixGradeSemantics.
  ///
  /// In en, this message translates to:
  /// **'Location quality: {label}'**
  String fixGradeSemantics(String label);

  /// No description provided for @locationGateStepPrecise.
  ///
  /// In en, this message translates to:
  /// **'3. Turn on \"Precise location\"'**
  String get locationGateStepPrecise;

  /// No description provided for @locationGateStepPreciseHint.
  ///
  /// In en, this message translates to:
  /// **'The phone now gives only an \"approximate location\", which can be 1–3 km off. Press the button, then: Settings → Apps → Ashar Alo → Permissions → Location → turn on \"Use precise location\". Then come back to the app.'**
  String get locationGateStepPreciseHint;

  /// No description provided for @locationGatePreciseOpen.
  ///
  /// In en, this message translates to:
  /// **'Open app settings'**
  String get locationGatePreciseOpen;

  /// No description provided for @pinPoorFix.
  ///
  /// In en, this message translates to:
  /// **'Your phone\'s position is poor (±{m} m). A pin placed from it may land in the wrong spot. Step into the open and try again, or move the map and place the pin yourself.'**
  String pinPoorFix(String m);

  /// No description provided for @pinRetryFix.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get pinRetryFix;

  /// No description provided for @pinPlaceOnMap.
  ///
  /// In en, this message translates to:
  /// **'Place on map'**
  String get pinPlaceOnMap;

  /// No description provided for @pinPlaceOnMapHint.
  ///
  /// In en, this message translates to:
  /// **'Drag the map until the pin sits on the customer\'s door, or tap that spot on the map. Then press the button below.'**
  String get pinPlaceOnMapHint;

  /// No description provided for @routeTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s route'**
  String get routeTitle;

  /// No description provided for @routeFigDue.
  ///
  /// In en, this message translates to:
  /// **'Due today'**
  String get routeFigDue;

  /// No description provided for @routeFigPinned.
  ///
  /// In en, this message translates to:
  /// **'With a pin'**
  String get routeFigPinned;

  /// No description provided for @routeFigTotal.
  ///
  /// In en, this message translates to:
  /// **'Route (straight line)'**
  String get routeFigTotal;

  /// No description provided for @routeSortedNearest.
  ///
  /// In en, this message translates to:
  /// **'Nearest first from where you are'**
  String get routeSortedNearest;

  /// No description provided for @routeOffDuty.
  ///
  /// In en, this message translates to:
  /// **'Start duty to sort by distance'**
  String get routeOffDuty;

  /// No description provided for @routeOffDutyBody.
  ///
  /// In en, this message translates to:
  /// **'Off duty the app does not read your location, so the list is in the usual order (samity, then name).'**
  String get routeOffDutyBody;

  /// No description provided for @routeOnBreak.
  ///
  /// In en, this message translates to:
  /// **'Break — location off. Sorted by distance again when the break ends'**
  String get routeOnBreak;

  /// No description provided for @routeLocating.
  ///
  /// In en, this message translates to:
  /// **'Finding your location…'**
  String get routeLocating;

  /// No description provided for @routeNoFix.
  ///
  /// In en, this message translates to:
  /// **'No location found'**
  String get routeNoFix;

  /// No description provided for @routeNoFixBody.
  ///
  /// In en, this message translates to:
  /// **'The list is in the usual order. Step into the open and try again.'**
  String get routeNoFixBody;

  /// No description provided for @routeRelocate.
  ///
  /// In en, this message translates to:
  /// **'Locate again'**
  String get routeRelocate;

  /// No description provided for @routeStopNo.
  ///
  /// In en, this message translates to:
  /// **'Stop {no}'**
  String routeStopNo(String no);

  /// No description provided for @routeFromYou.
  ///
  /// In en, this message translates to:
  /// **'{d} from you'**
  String routeFromYou(String d);

  /// No description provided for @routeFromPrevious.
  ///
  /// In en, this message translates to:
  /// **'{d} from the previous'**
  String routeFromPrevious(String d);

  /// No description provided for @routeNoPin.
  ///
  /// In en, this message translates to:
  /// **'No pin ({count})'**
  String routeNoPin(String count);

  /// No description provided for @routeNoPinHint.
  ///
  /// In en, this message translates to:
  /// **'These members have no location pin, so they are not in the route order.'**
  String get routeNoPinHint;

  /// No description provided for @routeEmpty.
  ///
  /// In en, this message translates to:
  /// **'No one is due today'**
  String get routeEmpty;

  /// No description provided for @routeEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Members with an instalment due today show here.'**
  String get routeEmptyBody;

  /// No description provided for @routeInstalment.
  ///
  /// In en, this message translates to:
  /// **'Instalment'**
  String get routeInstalment;

  /// No description provided for @routePaidToday.
  ///
  /// In en, this message translates to:
  /// **'Collected today {amount}'**
  String routePaidToday(String amount);

  /// No description provided for @routeNavigateA11y.
  ///
  /// In en, this message translates to:
  /// **'{name}: directions'**
  String routeNavigateA11y(String name);

  /// No description provided for @routeCollectA11y.
  ///
  /// In en, this message translates to:
  /// **'{name}: collect'**
  String routeCollectA11y(String name);

  /// No description provided for @offlineMapTitle.
  ///
  /// In en, this message translates to:
  /// **'Save the area map'**
  String get offlineMapTitle;

  /// No description provided for @offlineMapHint.
  ///
  /// In en, this message translates to:
  /// **'See the roads without internet'**
  String get offlineMapHint;

  /// No description provided for @offlineMapBody.
  ///
  /// In en, this message translates to:
  /// **'The map of this area is kept on the phone, so the roads show without internet (for up to {days} days).'**
  String offlineMapBody(String days);

  /// No description provided for @offlineAreaVisible.
  ///
  /// In en, this message translates to:
  /// **'The part of the map in view'**
  String get offlineAreaVisible;

  /// No description provided for @offlineAreaPins.
  ///
  /// In en, this message translates to:
  /// **'Around the branch\'s member pins'**
  String get offlineAreaPins;

  /// No description provided for @offlineFigArea.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get offlineFigArea;

  /// No description provided for @offlineFigZoom.
  ///
  /// In en, this message translates to:
  /// **'Zoom'**
  String get offlineFigZoom;

  /// No description provided for @offlineFigTiles.
  ///
  /// In en, this message translates to:
  /// **'Tiles'**
  String get offlineFigTiles;

  /// No description provided for @offlineKm2.
  ///
  /// In en, this message translates to:
  /// **'{n} km²'**
  String offlineKm2(String n);

  /// No description provided for @offlineWifiHint.
  ///
  /// In en, this message translates to:
  /// **'Better on Wi-Fi: it may use about {mb} MB of data.'**
  String offlineWifiHint(String mb);

  /// No description provided for @offlineTimeHint.
  ///
  /// In en, this message translates to:
  /// **'It takes about {minutes} min; keep this page open.'**
  String offlineTimeHint(String minutes);

  /// No description provided for @offlineZoomCut.
  ///
  /// In en, this message translates to:
  /// **'It would be more than {cap} tiles, so zoom is saved up to {zoom}.'**
  String offlineZoomCut(String cap, String zoom);

  /// No description provided for @offlineTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The area is too large ({area}). The office allows at most {max}. Zoom the map in and try again.'**
  String offlineTooLarge(String area, String max);

  /// No description provided for @offlineTooManyTiles.
  ///
  /// In en, this message translates to:
  /// **'This area needs more than {cap} tiles. Zoom the map in and try again.'**
  String offlineTooManyTiles(String cap);

  /// No description provided for @offlineNoArea.
  ///
  /// In en, this message translates to:
  /// **'No area to save: no member of the branch has a pin.'**
  String get offlineNoArea;

  /// No description provided for @offlineNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'The office has not allowed map downloads yet.'**
  String get offlineNotAllowed;

  /// No description provided for @offlineStart.
  ///
  /// In en, this message translates to:
  /// **'Start download'**
  String get offlineStart;

  /// No description provided for @offlineAgain.
  ///
  /// In en, this message translates to:
  /// **'Download again'**
  String get offlineAgain;

  /// No description provided for @offlineCancel.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get offlineCancel;

  /// No description provided for @offlineStayHint.
  ///
  /// In en, this message translates to:
  /// **'Leaving this page stops the download; what is saved stays.'**
  String get offlineStayHint;

  /// No description provided for @offlineProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} / {total} tiles'**
  String offlineProgress(String done, String total);

  /// No description provided for @offlineDone.
  ///
  /// In en, this message translates to:
  /// **'Map saved'**
  String get offlineDone;

  /// No description provided for @offlineCancelled.
  ///
  /// In en, this message translates to:
  /// **'Download stopped'**
  String get offlineCancelled;

  /// No description provided for @offlineResult.
  ///
  /// In en, this message translates to:
  /// **'New {fetched} · already saved {kept} · not received {failed}'**
  String offlineResult(String fetched, String kept, String failed);

  /// No description provided for @offlineFailedHint.
  ///
  /// In en, this message translates to:
  /// **'Some tiles did not arrive — check the internet and try again.'**
  String get offlineFailedHint;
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
      <String>['bn', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
