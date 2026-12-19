import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';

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
    Locale('hi')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'BioShield AI'**
  String get appTitle;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get homeTitle;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @workerId.
  ///
  /// In en, this message translates to:
  /// **'Worker ID'**
  String get workerId;

  /// No description provided for @vetId.
  ///
  /// In en, this message translates to:
  /// **'Vet ID'**
  String get vetId;

  /// No description provided for @managerId.
  ///
  /// In en, this message translates to:
  /// **'Manager ID'**
  String get managerId;

  /// No description provided for @pin.
  ///
  /// In en, this message translates to:
  /// **'PIN'**
  String get pin;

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

  /// No description provided for @invalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid credentials. Please try again.'**
  String get invalidCredentials;

  /// No description provided for @roleWorker.
  ///
  /// In en, this message translates to:
  /// **'Farm Worker'**
  String get roleWorker;

  /// No description provided for @roleVet.
  ///
  /// In en, this message translates to:
  /// **'Veterinarian'**
  String get roleVet;

  /// No description provided for @roleManager.
  ///
  /// In en, this message translates to:
  /// **'Farm Manager'**
  String get roleManager;

  /// No description provided for @savedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Saved successfully'**
  String get savedSuccessfully;

  /// No description provided for @speechNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Speech recognition not available'**
  String get speechNotAvailable;

  /// No description provided for @enterDescription.
  ///
  /// In en, this message translates to:
  /// **'Please enter a description'**
  String get enterDescription;

  /// No description provided for @selectShed.
  ///
  /// In en, this message translates to:
  /// **'Please select a shed'**
  String get selectShed;

  /// No description provided for @recentEntries.
  ///
  /// In en, this message translates to:
  /// **'Recent Entries'**
  String get recentEntries;

  /// No description provided for @recentAlerts.
  ///
  /// In en, this message translates to:
  /// **'Recent Alerts'**
  String get recentAlerts;

  /// No description provided for @helloUser.
  ///
  /// In en, this message translates to:
  /// **'Hello'**
  String get helloUser;

  /// No description provided for @syncStatus.
  ///
  /// In en, this message translates to:
  /// **'Sync Status'**
  String get syncStatus;

  /// No description provided for @synced.
  ///
  /// In en, this message translates to:
  /// **'Synced'**
  String get synced;

  /// No description provided for @syncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing...'**
  String get syncing;

  /// No description provided for @pendingSync.
  ///
  /// In en, this message translates to:
  /// **'Pending Sync'**
  String get pendingSync;

  /// No description provided for @offline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get offline;

  /// No description provided for @online.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get online;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @hindi.
  ///
  /// In en, this message translates to:
  /// **'Hindi'**
  String get hindi;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @voiceLog.
  ///
  /// In en, this message translates to:
  /// **'Voice Log'**
  String get voiceLog;

  /// No description provided for @qrScan.
  ///
  /// In en, this message translates to:
  /// **'QR Scan'**
  String get qrScan;

  /// No description provided for @manualEntry.
  ///
  /// In en, this message translates to:
  /// **'Manual Entry'**
  String get manualEntry;

  /// No description provided for @myLogs.
  ///
  /// In en, this message translates to:
  /// **'My Logs'**
  String get myLogs;

  /// No description provided for @alerts.
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get alerts;

  /// No description provided for @reports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reports;

  /// No description provided for @addReport.
  ///
  /// In en, this message translates to:
  /// **'Add Report'**
  String get addReport;

  /// No description provided for @farmOverview.
  ///
  /// In en, this message translates to:
  /// **'Farm Overview'**
  String get farmOverview;

  /// No description provided for @exposureCheck.
  ///
  /// In en, this message translates to:
  /// **'Exposure Check'**
  String get exposureCheck;

  /// No description provided for @healthHistory.
  ///
  /// In en, this message translates to:
  /// **'Health History'**
  String get healthHistory;

  /// No description provided for @farmHealthAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Farm Health Analytics'**
  String get farmHealthAnalytics;

  /// No description provided for @advisories.
  ///
  /// In en, this message translates to:
  /// **'Advisories'**
  String get advisories;

  /// No description provided for @carcassDisposal.
  ///
  /// In en, this message translates to:
  /// **'Carcass Disposal'**
  String get carcassDisposal;

  /// No description provided for @disinfection.
  ///
  /// In en, this message translates to:
  /// **'Disinfection'**
  String get disinfection;

  /// No description provided for @feedIntake.
  ///
  /// In en, this message translates to:
  /// **'Feed Intake'**
  String get feedIntake;

  /// No description provided for @mortality.
  ///
  /// In en, this message translates to:
  /// **'Mortality'**
  String get mortality;

  /// No description provided for @visitorEntry.
  ///
  /// In en, this message translates to:
  /// **'Visitor Entry'**
  String get visitorEntry;

  /// No description provided for @sampleCollection.
  ///
  /// In en, this message translates to:
  /// **'Sample Collection'**
  String get sampleCollection;

  /// No description provided for @labReferral.
  ///
  /// In en, this message translates to:
  /// **'Lab Referral'**
  String get labReferral;

  /// No description provided for @escalation.
  ///
  /// In en, this message translates to:
  /// **'Escalation'**
  String get escalation;

  /// No description provided for @animalSelection.
  ///
  /// In en, this message translates to:
  /// **'Animal Selection'**
  String get animalSelection;

  /// No description provided for @treatment.
  ///
  /// In en, this message translates to:
  /// **'Treatment'**
  String get treatment;

  /// No description provided for @vaccination.
  ///
  /// In en, this message translates to:
  /// **'Vaccination'**
  String get vaccination;

  /// No description provided for @weather.
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get weather;

  /// No description provided for @diseaseTree.
  ///
  /// In en, this message translates to:
  /// **'Disease Tree'**
  String get diseaseTree;

  /// No description provided for @map.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get map;

  /// No description provided for @farmMap.
  ///
  /// In en, this message translates to:
  /// **'Farm Map'**
  String get farmMap;

  /// No description provided for @quarantineZones.
  ///
  /// In en, this message translates to:
  /// **'Quarantine Zones'**
  String get quarantineZones;

  /// No description provided for @contactTracing.
  ///
  /// In en, this message translates to:
  /// **'Contact Tracing'**
  String get contactTracing;

  /// No description provided for @riskScore.
  ///
  /// In en, this message translates to:
  /// **'Risk Score'**
  String get riskScore;

  /// No description provided for @contributingFactors.
  ///
  /// In en, this message translates to:
  /// **'Contributing Factors'**
  String get contributingFactors;

  /// No description provided for @highRisk.
  ///
  /// In en, this message translates to:
  /// **'High Risk'**
  String get highRisk;

  /// No description provided for @mediumRisk.
  ///
  /// In en, this message translates to:
  /// **'Medium Risk'**
  String get mediumRisk;

  /// No description provided for @lowRisk.
  ///
  /// In en, this message translates to:
  /// **'Low Risk'**
  String get lowRisk;

  /// No description provided for @noData.
  ///
  /// In en, this message translates to:
  /// **'No data available'**
  String get noData;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @voiceLogging.
  ///
  /// In en, this message translates to:
  /// **'Voice Logging'**
  String get voiceLogging;

  /// No description provided for @qrScanning.
  ///
  /// In en, this message translates to:
  /// **'QR Scanning'**
  String get qrScanning;

  /// No description provided for @realTimeAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Real-time Analytics'**
  String get realTimeAnalytics;

  /// No description provided for @offlineFirst.
  ///
  /// In en, this message translates to:
  /// **'Works Offline'**
  String get offlineFirst;

  /// No description provided for @secureData.
  ///
  /// In en, this message translates to:
  /// **'Secure Data'**
  String get secureData;

  /// No description provided for @mapView.
  ///
  /// In en, this message translates to:
  /// **'Map View'**
  String get mapView;

  /// No description provided for @listView.
  ///
  /// In en, this message translates to:
  /// **'List View'**
  String get listView;

  /// No description provided for @changeRoleMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to change your role?'**
  String get changeRoleMessage;

  /// No description provided for @changeRole.
  ///
  /// In en, this message translates to:
  /// **'Change Role'**
  String get changeRole;

  /// No description provided for @addButton.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addButton;

  /// No description provided for @addLog.
  ///
  /// In en, this message translates to:
  /// **'Add Log'**
  String get addLog;

  /// No description provided for @addVetAlert.
  ///
  /// In en, this message translates to:
  /// **'Add Vet Alert'**
  String get addVetAlert;

  /// No description provided for @animals.
  ///
  /// In en, this message translates to:
  /// **'Animals'**
  String get animals;

  /// No description provided for @attachPhoto.
  ///
  /// In en, this message translates to:
  /// **'Attach Photo'**
  String get attachPhoto;

  /// No description provided for @alertAddedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Alert added successfully'**
  String get alertAddedSuccess;

  /// No description provided for @carcassLog.
  ///
  /// In en, this message translates to:
  /// **'Carcass Log'**
  String get carcassLog;

  /// No description provided for @carcassRecord.
  ///
  /// In en, this message translates to:
  /// **'Carcass Record'**
  String get carcassRecord;

  /// No description provided for @categoryCleaning.
  ///
  /// In en, this message translates to:
  /// **'Cleaning'**
  String get categoryCleaning;

  /// No description provided for @categoryFeeding.
  ///
  /// In en, this message translates to:
  /// **'Feeding'**
  String get categoryFeeding;

  /// No description provided for @categoryMedication.
  ///
  /// In en, this message translates to:
  /// **'Medication'**
  String get categoryMedication;

  /// No description provided for @categoryVaccination.
  ///
  /// In en, this message translates to:
  /// **'Vaccination'**
  String get categoryVaccination;

  /// No description provided for @categoryWatering.
  ///
  /// In en, this message translates to:
  /// **'Watering'**
  String get categoryWatering;

  /// No description provided for @collectSample.
  ///
  /// In en, this message translates to:
  /// **'Collect Sample'**
  String get collectSample;

  /// No description provided for @confirmLog.
  ///
  /// In en, this message translates to:
  /// **'Confirm Log'**
  String get confirmLog;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @disinfectionLog.
  ///
  /// In en, this message translates to:
  /// **'Disinfection Log'**
  String get disinfectionLog;

  /// No description provided for @disinfectionRecord.
  ///
  /// In en, this message translates to:
  /// **'Disinfection Record'**
  String get disinfectionRecord;

  /// No description provided for @disinfectionRecorded.
  ///
  /// In en, this message translates to:
  /// **'Disinfection Recorded'**
  String get disinfectionRecorded;

  /// No description provided for @emergencyAlert.
  ///
  /// In en, this message translates to:
  /// **'Emergency Alert'**
  String get emergencyAlert;

  /// No description provided for @emergencyMessage.
  ///
  /// In en, this message translates to:
  /// **'Emergency Message'**
  String get emergencyMessage;

  /// No description provided for @escalateToVet.
  ///
  /// In en, this message translates to:
  /// **'Escalate to Vet'**
  String get escalateToVet;

  /// No description provided for @eventDate.
  ///
  /// In en, this message translates to:
  /// **'Event Date'**
  String get eventDate;

  /// No description provided for @farmName.
  ///
  /// In en, this message translates to:
  /// **'Farm Name'**
  String get farmName;

  /// No description provided for @feedGiven.
  ///
  /// In en, this message translates to:
  /// **'Feed Given'**
  String get feedGiven;

  /// No description provided for @feedLogAdded.
  ///
  /// In en, this message translates to:
  /// **'Feed Log Added'**
  String get feedLogAdded;

  /// No description provided for @gujarati.
  ///
  /// In en, this message translates to:
  /// **'Gujarati'**
  String get gujarati;

  /// No description provided for @hello.
  ///
  /// In en, this message translates to:
  /// **'Hello'**
  String get hello;

  /// No description provided for @herdProfile.
  ///
  /// In en, this message translates to:
  /// **'Herd Profile'**
  String get herdProfile;

  /// No description provided for @kannada.
  ///
  /// In en, this message translates to:
  /// **'Kannada'**
  String get kannada;

  /// No description provided for @kashmiri.
  ///
  /// In en, this message translates to:
  /// **'Kashmiri'**
  String get kashmiri;

  /// No description provided for @listening.
  ///
  /// In en, this message translates to:
  /// **'Listening...'**
  String get listening;

  /// No description provided for @malayalam.
  ///
  /// In en, this message translates to:
  /// **'Malayalam'**
  String get malayalam;

  /// No description provided for @managerDescription.
  ///
  /// In en, this message translates to:
  /// **'Manager Description'**
  String get managerDescription;

  /// No description provided for @manualLogTitle.
  ///
  /// In en, this message translates to:
  /// **'Manual Log'**
  String get manualLogTitle;

  /// No description provided for @marathi.
  ///
  /// In en, this message translates to:
  /// **'Marathi'**
  String get marathi;

  /// No description provided for @mortalityWarning.
  ///
  /// In en, this message translates to:
  /// **'Mortality Warning'**
  String get mortalityWarning;

  /// No description provided for @noEntries.
  ///
  /// In en, this message translates to:
  /// **'No Entries'**
  String get noEntries;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @odia.
  ///
  /// In en, this message translates to:
  /// **'Odia'**
  String get odia;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @pointCamera.
  ///
  /// In en, this message translates to:
  /// **'Point Camera'**
  String get pointCamera;

  /// No description provided for @punjabi.
  ///
  /// In en, this message translates to:
  /// **'Punjabi'**
  String get punjabi;

  /// No description provided for @quickAccess.
  ///
  /// In en, this message translates to:
  /// **'Quick Access'**
  String get quickAccess;

  /// No description provided for @quickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickActions;

  /// No description provided for @receivedByLab.
  ///
  /// In en, this message translates to:
  /// **'Received by Lab'**
  String get receivedByLab;

  /// No description provided for @recentActivity.
  ///
  /// In en, this message translates to:
  /// **'Recent Activity'**
  String get recentActivity;

  /// No description provided for @resultsPending.
  ///
  /// In en, this message translates to:
  /// **'Results Pending'**
  String get resultsPending;

  /// No description provided for @resultsReceived.
  ///
  /// In en, this message translates to:
  /// **'Results Received'**
  String get resultsReceived;

  /// No description provided for @sampleCollected.
  ///
  /// In en, this message translates to:
  /// **'Sample Collected'**
  String get sampleCollected;

  /// No description provided for @sampleType.
  ///
  /// In en, this message translates to:
  /// **'Sample Type'**
  String get sampleType;

  /// No description provided for @scanQR.
  ///
  /// In en, this message translates to:
  /// **'Scan QR'**
  String get scanQR;

  /// No description provided for @scanTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan QR Code'**
  String get scanTitle;

  /// No description provided for @searchByTag.
  ///
  /// In en, this message translates to:
  /// **'Search by Tag'**
  String get searchByTag;

  /// No description provided for @selectCategory.
  ///
  /// In en, this message translates to:
  /// **'Select Category'**
  String get selectCategory;

  /// No description provided for @selectLab.
  ///
  /// In en, this message translates to:
  /// **'Select Lab'**
  String get selectLab;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @sendEscalation.
  ///
  /// In en, this message translates to:
  /// **'Send Escalation'**
  String get sendEscalation;

  /// No description provided for @sendReportToVet.
  ///
  /// In en, this message translates to:
  /// **'Send Report to Vet'**
  String get sendReportToVet;

  /// No description provided for @sendToLab.
  ///
  /// In en, this message translates to:
  /// **'Send to Lab'**
  String get sendToLab;

  /// No description provided for @sentToLab.
  ///
  /// In en, this message translates to:
  /// **'Sent to Lab'**
  String get sentToLab;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @smartBiosecurity.
  ///
  /// In en, this message translates to:
  /// **'Smart Biosecurity'**
  String get smartBiosecurity;

  /// No description provided for @startListening.
  ///
  /// In en, this message translates to:
  /// **'Start Listening'**
  String get startListening;

  /// No description provided for @stopListening.
  ///
  /// In en, this message translates to:
  /// **'Stop Listening'**
  String get stopListening;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @tamil.
  ///
  /// In en, this message translates to:
  /// **'Tamil'**
  String get tamil;

  /// No description provided for @telugu.
  ///
  /// In en, this message translates to:
  /// **'Telugu'**
  String get telugu;

  /// No description provided for @todayCases.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Cases'**
  String get todayCases;

  /// No description provided for @todayEntries.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Entries'**
  String get todayEntries;

  /// No description provided for @todaysOverview.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Overview'**
  String get todaysOverview;

  /// No description provided for @totalSheds.
  ///
  /// In en, this message translates to:
  /// **'Total Sheds'**
  String get totalSheds;

  /// No description provided for @transcriptPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Transcript will appear here'**
  String get transcriptPlaceholder;

  /// No description provided for @underObservation.
  ///
  /// In en, this message translates to:
  /// **'Under Observation'**
  String get underObservation;

  /// No description provided for @urgency.
  ///
  /// In en, this message translates to:
  /// **'Urgency'**
  String get urgency;

  /// No description provided for @vetCenter.
  ///
  /// In en, this message translates to:
  /// **'Vet Center'**
  String get vetCenter;

  /// No description provided for @vetDescription.
  ///
  /// In en, this message translates to:
  /// **'Vet Description'**
  String get vetDescription;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// No description provided for @voiceLogTitle.
  ///
  /// In en, this message translates to:
  /// **'Voice Log'**
  String get voiceLogTitle;

  /// No description provided for @voiceTranscript.
  ///
  /// In en, this message translates to:
  /// **'Voice Transcript'**
  String get voiceTranscript;

  /// No description provided for @workerDescription.
  ///
  /// In en, this message translates to:
  /// **'Worker Description'**
  String get workerDescription;

  /// No description provided for @zoonoticRisk.
  ///
  /// In en, this message translates to:
  /// **'Zoonotic Risk'**
  String get zoonoticRisk;

  /// No description provided for @assamese.
  ///
  /// In en, this message translates to:
  /// **'Assamese'**
  String get assamese;

  /// No description provided for @bengali.
  ///
  /// In en, this message translates to:
  /// **'Bengali'**
  String get bengali;

  /// No description provided for @logTypeMortality.
  ///
  /// In en, this message translates to:
  /// **'Mortality Log'**
  String get logTypeMortality;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @logs.
  ///
  /// In en, this message translates to:
  /// **'Logs'**
  String get logs;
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
      <String>['en', 'hi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
