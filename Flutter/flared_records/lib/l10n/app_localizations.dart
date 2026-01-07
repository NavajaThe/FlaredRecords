import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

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
    Locale('es'),
  ];

  /// The main name of the application
  ///
  /// In en, this message translates to:
  /// **'Flared Records'**
  String get appTitle;

  /// Title for the main overview dashboard
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboard;

  /// Navigation label for the DNS records section
  ///
  /// In en, this message translates to:
  /// **'Records'**
  String get records;

  /// Navigation label for the DNS account providers section
  ///
  /// In en, this message translates to:
  /// **'Providers'**
  String get providers;

  /// Navigation label for the system logs section
  ///
  /// In en, this message translates to:
  /// **'Logs'**
  String get logs;

  /// Navigation label for the user management section
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get users;

  /// Action text to edit the user profile
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// Dropdown or menu label to change the app theme
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get selectTheme;

  /// Dropdown or menu label to change the app language
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get selectLanguage;

  /// Label for the light visual theme
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get lightTheme;

  /// Label for the dark visual theme
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get darkTheme;

  /// Title for the theme selection dialog
  ///
  /// In en, this message translates to:
  /// **'Select Theme Mode'**
  String get selectThemeMode;

  /// Title for the DNS providers section
  ///
  /// In en, this message translates to:
  /// **'DNS Providers'**
  String get dnsProviders;

  /// Button text to add a new DNS provider
  ///
  /// In en, this message translates to:
  /// **'Add Provider'**
  String get addProvider;

  /// Title for the dialog when editing an existing provider
  ///
  /// In en, this message translates to:
  /// **'Edit Provider'**
  String get editProvider;

  /// Label for the provider name field/column
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// Standard label for email address fields
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// Label indicating if a record is behind a proxy
  ///
  /// In en, this message translates to:
  /// **'Proxied'**
  String get proxied;

  /// Column header for creation timestamps
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get created;

  /// Header for table columns containing action buttons like edit/delete
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get actions;

  /// Generic save button text
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// Generic cancel button text
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Button text to confirm a deletion
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get confirmDelete;

  /// Confirmation message before deleting an item
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{name}\"?'**
  String deleteConfirmationQuery(String name);

  /// Empty state message for the providers list
  ///
  /// In en, this message translates to:
  /// **'No providers found.'**
  String get noProvidersFound;

  /// Generic error message format
  ///
  /// In en, this message translates to:
  /// **'Error: {message}'**
  String error(String message);

  /// Placeholder text for the provider name input
  ///
  /// In en, this message translates to:
  /// **'Provider Name (e.g. Cloudflare)'**
  String get providerNameHint;

  /// Label for Cloudflare login email
  ///
  /// In en, this message translates to:
  /// **'Cloudflare Email'**
  String get cloudflareEmail;

  /// Label for the Cloudflare global API key
  ///
  /// In en, this message translates to:
  /// **'Global API Key'**
  String get globalApiKey;

  /// Setting label for Cloudflare proxy status
  ///
  /// In en, this message translates to:
  /// **'Cloudflare Proxied'**
  String get cloudflareProxied;

  /// Toggle description for Cloudflare proxying
  ///
  /// In en, this message translates to:
  /// **'Orange Cloud ON/OFF'**
  String get orangeCloudStatus;

  /// Title for the system logs section
  ///
  /// In en, this message translates to:
  /// **'System Logs'**
  String get logsTitle;

  /// Subtitle explaining the logs section
  ///
  /// In en, this message translates to:
  /// **'Recent system activities and events'**
  String get logsSubtitle;

  /// Hint text in the log search bar
  ///
  /// In en, this message translates to:
  /// **'Search logs...'**
  String get searchLogsHint;

  /// Message shown when no logs match filters
  ///
  /// In en, this message translates to:
  /// **'No logs found.'**
  String get noLogsFound;

  /// Label for the current server or system time
  ///
  /// In en, this message translates to:
  /// **'System Time'**
  String get systemTime;

  /// Label indicating system is currently monitoring changes
  ///
  /// In en, this message translates to:
  /// **'Active Monitoring'**
  String get activeMonitoring;

  /// Status badge text for an active service
  ///
  /// In en, this message translates to:
  /// **'SERVICE ACTIVE'**
  String get serviceActive;

  /// Status badge text for a paused service
  ///
  /// In en, this message translates to:
  /// **'SERVICE PAUSED'**
  String get servicePaused;

  /// Indicator that a service or record is reachable
  ///
  /// In en, this message translates to:
  /// **'ONLINE'**
  String get online;

  /// Indicator that a service has been manually halted
  ///
  /// In en, this message translates to:
  /// **'STOPPED'**
  String get stopped;

  /// Button text to add a new DNS record
  ///
  /// In en, this message translates to:
  /// **'Add Record'**
  String get addRecord;

  /// Label for the internet connectivity check process
  ///
  /// In en, this message translates to:
  /// **'Internet Check'**
  String get internetCheck;

  /// Label for the API synchronization process
  ///
  /// In en, this message translates to:
  /// **'API Push Sync'**
  String get apiPushSync;

  /// Empty state message for the DNS records list
  ///
  /// In en, this message translates to:
  /// **'No DNS records found.'**
  String get noRecordsFound;

  /// Shown when an IP address cannot be resolved
  ///
  /// In en, this message translates to:
  /// **'No IP'**
  String get noIp;

  /// Generic label for missing or unresolved data
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// Setting label for the time between sync checks
  ///
  /// In en, this message translates to:
  /// **'Update Check Interval'**
  String get updateInterval;

  /// Unit label for time in minutes
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get minutes;

  /// Generic update action button text
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// Displays the frequency of updates
  ///
  /// In en, this message translates to:
  /// **'Every {count} min'**
  String everyMinutes(String count);

  /// Action text to synchronize all records at once
  ///
  /// In en, this message translates to:
  /// **'Sync All'**
  String get syncAll;

  /// Generic sync action text
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get sync;

  /// Standard footer copyright text
  ///
  /// In en, this message translates to:
  /// **'All rights reserved'**
  String get allrightsreserved;

  /// Main title for the records panel
  ///
  /// In en, this message translates to:
  /// **'DNS Records'**
  String get dnsRecordsTitle;

  /// Subtitle for the records panel
  ///
  /// In en, this message translates to:
  /// **'Manage hostnames grouped by Zone and Provider'**
  String get dnsRecordsSubtitle;

  /// Button text to open zone management dialog
  ///
  /// In en, this message translates to:
  /// **'Manage Zones'**
  String get manageZones;

  /// Tooltip text for the add record button
  ///
  /// In en, this message translates to:
  /// **'Add new DNS record'**
  String get addRecordTooltip;

  /// Tooltip text for the add zone button
  ///
  /// In en, this message translates to:
  /// **'Add new Zone'**
  String get addZoneTooltip;

  /// Name of the Cloudflare provider
  ///
  /// In en, this message translates to:
  /// **'Cloudflare'**
  String get cloudflare;

  /// Name of the Namecheap provider
  ///
  /// In en, this message translates to:
  /// **'Namecheap'**
  String get namecheap;

  /// Label indicating a feature is coming in the future
  ///
  /// In en, this message translates to:
  /// **'Soon'**
  String get soon;

  /// Label for records not linked to a specific domain zone
  ///
  /// In en, this message translates to:
  /// **'Unassigned Zone'**
  String get unassignedZone;

  /// Title for the zone CRUD dialog
  ///
  /// In en, this message translates to:
  /// **'Cloudflare Zones Management'**
  String get cloudflareZonesManagement;

  /// Text to trigger the add zone flow
  ///
  /// In en, this message translates to:
  /// **'Add New Zone'**
  String get addNewZone;

  /// Standard close button text
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// Button text to save a new zone
  ///
  /// In en, this message translates to:
  /// **'Add Zone'**
  String get addZone;

  /// Title for editing an existing zone
  ///
  /// In en, this message translates to:
  /// **'Edit Zone'**
  String get editZone;

  /// Label for the domain name input
  ///
  /// In en, this message translates to:
  /// **'Domain Name'**
  String get domainNameLabel;

  /// Label for the Cloudflare Zone ID input
  ///
  /// In en, this message translates to:
  /// **'Cloudflare Zone ID'**
  String get cloudflareZoneIdLabel;

  /// Pluralized count of hostnames within a zone
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hostname linked to this zone} other{{count} hostnames linked to this zone}}'**
  String hostnamesLinked(int count);

  /// Abbreviated label for Cloudflare ID
  ///
  /// In en, this message translates to:
  /// **'CF ID'**
  String get cfIdLabel;

  /// Label for the provider account linked to a record
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountLabel;

  /// Title for the add Cloudflare record dialog
  ///
  /// In en, this message translates to:
  /// **'Add Cloudflare Record'**
  String get addCloudflareRecord;

  /// Title for editing a Cloudflare record
  ///
  /// In en, this message translates to:
  /// **'Edit Cloudflare Record'**
  String get editCloudflareRecord;

  /// General label for a service provider
  ///
  /// In en, this message translates to:
  /// **'Provider'**
  String get providerLabel;

  /// General label for a domain zone
  ///
  /// In en, this message translates to:
  /// **'Zone'**
  String get zoneLabel;

  /// Label for the hostname/subdomain input
  ///
  /// In en, this message translates to:
  /// **'Hostname'**
  String get hostnameLabel;

  /// Label for the specific DNS record ID
  ///
  /// In en, this message translates to:
  /// **'DNS Record ID'**
  String get dnsRecordIdLabel;

  /// Confirmation question before deleting a DNS record
  ///
  /// In en, this message translates to:
  /// **'Delete record {hostname}?'**
  String deleteRecordConfirmation(String hostname);

  /// Subtitle for the providers management panel
  ///
  /// In en, this message translates to:
  /// **'Manage your connected DNS accounts by provider type'**
  String get dnsProvidersSubtitle;

  /// Short label for proxy status
  ///
  /// In en, this message translates to:
  /// **'Proxy'**
  String get proxyLabel;

  /// Generic label for active/on status
  ///
  /// In en, this message translates to:
  /// **'ON'**
  String get onLabel;

  /// Generic label for inactive/off status
  ///
  /// In en, this message translates to:
  /// **'OFF'**
  String get offLabel;

  /// Standard edit action text
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// Standard delete action text
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// Label for the type of DNS provider (e.g. Cloudflare)
  ///
  /// In en, this message translates to:
  /// **'Provider Type'**
  String get providerTypeLabel;

  /// Label for the user's custom name for an account
  ///
  /// In en, this message translates to:
  /// **'Account Name'**
  String get accountNameLabel;

  /// Label for the API authentication email
  ///
  /// In en, this message translates to:
  /// **'API Email / Login'**
  String get apiEmailLabel;

  /// Label for the API authentication token
  ///
  /// In en, this message translates to:
  /// **'API Key / Token'**
  String get apiKeyLabel;

  /// Label for the default proxy toggle
  ///
  /// In en, this message translates to:
  /// **'Default Proxy'**
  String get defaultProxyLabel;

  /// Confirmation message before deleting a provider account
  ///
  /// In en, this message translates to:
  /// **'Delete account {name}?'**
  String deleteProviderConfirmation(String name);

  /// Action text to copy selected logs to clipboard
  ///
  /// In en, this message translates to:
  /// **'Copy Selected'**
  String get copySelected;

  /// Message showing how many logs are currently selected
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 log entry selected} other{{count} log entries selected}}'**
  String logsSelectedCount(int count);

  /// Success message when logs are copied
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 log entry copied to clipboard} other{{count} log entries copied to clipboard}}'**
  String logsCopiedToClipboard(int count);

  /// Status text when no user is authenticated
  ///
  /// In en, this message translates to:
  /// **'Not logged in'**
  String get notLoggedIn;

  /// Standard logout action text
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// Standard login action text
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// Label for following the operating system theme or language
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get systemDefault;

  /// Placeholder text for language search
  ///
  /// In en, this message translates to:
  /// **'Search language...'**
  String get searchLanguageHint;

  /// Empty state for language search results
  ///
  /// In en, this message translates to:
  /// **'No languages found'**
  String get noLanguagesFound;

  /// Title for the user profile settings page
  ///
  /// In en, this message translates to:
  /// **'Account Settings'**
  String get accountSettings;

  /// Label for the user display name field
  ///
  /// In en, this message translates to:
  /// **'Nickname'**
  String get nicknameLabel;

  /// Error message when nickname field is empty
  ///
  /// In en, this message translates to:
  /// **'Nickname is required'**
  String get nicknameRequired;

  /// Label for the user email field in profile
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailLabel;

  /// Button text to save profile modifications
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// Success message after saving profile changes
  ///
  /// In en, this message translates to:
  /// **'Profile updated successfully!'**
  String get profileUpdated;

  /// Title for the security and password section
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get security;

  /// Action text to initiate password update
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePassword;

  /// Label for verifying current password
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get currentPasswordLabel;

  /// Label for the new password input
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPasswordLabel;

  /// Label to re-enter new password
  ///
  /// In en, this message translates to:
  /// **'Confirm New Password'**
  String get confirmNewPasswordLabel;

  /// Error message when password confirmation fails
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// Requirement text for the password field
  ///
  /// In en, this message translates to:
  /// **'Please enter your current password to make changes'**
  String get passwordRequired;

  /// Notice that the user has been logged out after password update
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully. For your security, please log in again.'**
  String get passwordChangedLogout;

  /// Generic title for error alerts
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get errorTitle;

  /// Main title for the admin users panel
  ///
  /// In en, this message translates to:
  /// **'Users Management'**
  String get usersManagementTitle;

  /// Subtitle for the admin users panel
  ///
  /// In en, this message translates to:
  /// **'All registered users currently have full administrative access'**
  String get usersManagementSubtitle;

  /// Button text to register a new system admin
  ///
  /// In en, this message translates to:
  /// **'Register User'**
  String get registerUser;

  /// Empty state for the users list
  ///
  /// In en, this message translates to:
  /// **'No users registered.'**
  String get noUsersRegistered;

  /// Title for the re-authentication dialog
  ///
  /// In en, this message translates to:
  /// **'Verify Identity'**
  String get verifyIdentity;

  /// Instructions for the re-auth dialog
  ///
  /// In en, this message translates to:
  /// **'Please enter your administrator password to proceed with this sensitive action.'**
  String get adminPasswordRequired;

  /// Error message when re-authentication fails
  ///
  /// In en, this message translates to:
  /// **'Invalid credentials. Action aborted.'**
  String get invalidCredentials;

  /// Button text to submit identity verification
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// Title for the user registration dialog
  ///
  /// In en, this message translates to:
  /// **'Register New User'**
  String get registerNewUser;

  /// Label for the user's full name
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullNameLabel;

  /// Label for setting the password of a new user
  ///
  /// In en, this message translates to:
  /// **'Initial Password'**
  String get initialPasswordLabel;

  /// Disclaimer text in user registration dialog
  ///
  /// In en, this message translates to:
  /// **'Note: New users will be able to log in immediately with admin rights.'**
  String get newUserNote;

  /// Action text to finalize registration
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// Security error preventing the deletion of the only admin
  ///
  /// In en, this message translates to:
  /// **'Cannot delete the last remaining user. Access must be maintained.'**
  String get cannotDeleteLastUser;

  /// Confirmation question before deleting a user
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove access for {name}?'**
  String confirmRemoveUser(String name);

  /// Fallback text when email is missing
  ///
  /// In en, this message translates to:
  /// **'No email provided'**
  String get noEmail;

  /// Generic label for password fields
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// Fallback text when user name is missing
  ///
  /// In en, this message translates to:
  /// **'No name provided'**
  String get noName;

  /// Title for the first-time setup registration screen
  ///
  /// In en, this message translates to:
  /// **'Setup Superuser'**
  String get setupSuperuser;

  /// Subtitle for the first-time setup screen
  ///
  /// In en, this message translates to:
  /// **'Create your first account to manage DNS.'**
  String get firstAccountSubtitle;

  /// Success snackbar message after first-time setup
  ///
  /// In en, this message translates to:
  /// **'Administrative account created!'**
  String get adminAccountCreated;

  /// Error message for invalid user registration data
  ///
  /// In en, this message translates to:
  /// **'Invalid data. Ensure username and email are unique.'**
  String get invalidDataRegistration;

  /// Generic label for errors originating on the server
  ///
  /// In en, this message translates to:
  /// **'Server error'**
  String get serverError;

  /// Validation error for short passwords
  ///
  /// In en, this message translates to:
  /// **'Minimum 8 characters'**
  String get passwordTooShort;

  /// Final button text on the setup screen
  ///
  /// In en, this message translates to:
  /// **'Finish Setup'**
  String get finishSetup;

  /// Standard validation error for empty required fields
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get fieldRequired;

  /// Label for the login identity input
  ///
  /// In en, this message translates to:
  /// **'Username or Email'**
  String get identityLabel;

  /// Error message when the PocketBase server cannot be contacted
  ///
  /// In en, this message translates to:
  /// **'Server unreachable. Check your connection.'**
  String get serverUnreachable;

  /// Main heading for the full-screen API error state
  ///
  /// In en, this message translates to:
  /// **'Failed to connect to Flared Records API.'**
  String get apiErrorTitle;

  /// Detailed explanation for the API error state
  ///
  /// In en, this message translates to:
  /// **'We\'re having trouble reaching the server. Please ensure you\'re connected to the internet and the API server is running correctly.'**
  String get apiErrorSubtitle;

  /// Button text to retry a failed operation or reload the app
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgain;

  /// Heading for the 404 error page
  ///
  /// In en, this message translates to:
  /// **'404 - Page Not Found'**
  String get notFoundTitle;

  /// Explanation text for the 404 error page
  ///
  /// In en, this message translates to:
  /// **'Oops! The page you are looking for does not exist or has been moved.'**
  String get notFoundSubtitle;

  /// Action text to return to the dashboard root
  ///
  /// In en, this message translates to:
  /// **'Go to Home'**
  String get goToHome;

  /// Action text to return to the previous screen
  ///
  /// In en, this message translates to:
  /// **'Go Back'**
  String get goBack;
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
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
