// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Flared Records';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get records => 'Records';

  @override
  String get providers => 'Providers';

  @override
  String get logs => 'Logs';

  @override
  String get users => 'Users';

  @override
  String get editProfile => 'Edit Profile';

  @override
  String get selectTheme => 'Theme';

  @override
  String get selectLanguage => 'Language';

  @override
  String get lightTheme => 'Light';

  @override
  String get darkTheme => 'Dark';

  @override
  String get selectThemeMode => 'Select Theme Mode';

  @override
  String get dnsProviders => 'DNS Providers';

  @override
  String get addProvider => 'Add Provider';

  @override
  String get editProvider => 'Edit Provider';

  @override
  String get name => 'Name';

  @override
  String get email => 'Email';

  @override
  String get proxied => 'Proxied';

  @override
  String get created => 'Created';

  @override
  String get actions => 'Actions';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirmDelete => 'Delete';

  @override
  String deleteConfirmationQuery(String name) {
    return 'Are you sure you want to delete \"$name\"?';
  }

  @override
  String get noProvidersFound => 'No providers found.';

  @override
  String error(String message) {
    return 'Error: $message';
  }

  @override
  String get providerNameHint => 'Provider Name (e.g. Cloudflare)';

  @override
  String get cloudflareEmail => 'Cloudflare Email';

  @override
  String get globalApiKey => 'Global API Key';

  @override
  String get cloudflareProxied => 'Cloudflare Proxied';

  @override
  String get orangeCloudStatus => 'Orange Cloud ON/OFF';

  @override
  String get logsTitle => 'System Logs';

  @override
  String get logsSubtitle => 'Recent system activities and events';

  @override
  String get searchLogsHint => 'Search logs...';

  @override
  String get noLogsFound => 'No logs found.';

  @override
  String get systemTime => 'System Time';

  @override
  String get activeMonitoring => 'Active Monitoring';

  @override
  String get serviceActive => 'SERVICE ACTIVE';

  @override
  String get servicePaused => 'SERVICE PAUSED';

  @override
  String get online => 'ONLINE';

  @override
  String get stopped => 'STOPPED';

  @override
  String get addRecord => 'Add Record';

  @override
  String get internetCheck => 'Internet Check';

  @override
  String get apiPushSync => 'API Push Sync';

  @override
  String get noRecordsFound => 'No DNS records found.';

  @override
  String get noIp => 'No IP';

  @override
  String get unknown => 'Unknown';

  @override
  String get updateInterval => 'Update Check Interval';

  @override
  String get minutes => 'Minutes';

  @override
  String get update => 'Update';

  @override
  String everyMinutes(String count) {
    return 'Every $count min';
  }

  @override
  String get syncAll => 'Sync All';

  @override
  String get sync => 'Sync';

  @override
  String get allrightsreserved => 'All rights reserved';

  @override
  String get dnsRecordsTitle => 'DNS Records';

  @override
  String get dnsRecordsSubtitle =>
      'Manage hostnames grouped by Zone and Provider';

  @override
  String get manageZones => 'Manage Zones';

  @override
  String get addRecordTooltip => 'Add new DNS record';

  @override
  String get addZoneTooltip => 'Add new Zone';

  @override
  String get cloudflare => 'Cloudflare';

  @override
  String get namecheap => 'Namecheap';

  @override
  String get soon => 'Soon';

  @override
  String get unassignedZone => 'Unassigned Zone';

  @override
  String get cloudflareZonesManagement => 'Cloudflare Zones Management';

  @override
  String get addNewZone => 'Add New Zone';

  @override
  String get close => 'Close';

  @override
  String get addZone => 'Add Zone';

  @override
  String get editZone => 'Edit Zone';

  @override
  String get domainNameLabel => 'Domain Name';

  @override
  String get cloudflareZoneIdLabel => 'Cloudflare Zone ID';

  @override
  String hostnamesLinked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hostnames linked to this zone',
      one: '1 hostname linked to this zone',
    );
    return '$_temp0';
  }

  @override
  String get cfIdLabel => 'CF ID';

  @override
  String get accountLabel => 'Account';

  @override
  String get addCloudflareRecord => 'Add Cloudflare Record';

  @override
  String get editCloudflareRecord => 'Edit Cloudflare Record';

  @override
  String get providerLabel => 'Provider';

  @override
  String get zoneLabel => 'Zone';

  @override
  String get hostnameLabel => 'Hostname';

  @override
  String get dnsRecordIdLabel => 'DNS Record ID';

  @override
  String deleteRecordConfirmation(String hostname) {
    return 'Delete record $hostname?';
  }

  @override
  String get dnsProvidersSubtitle =>
      'Manage your connected DNS accounts by provider type';

  @override
  String get proxyLabel => 'Proxy';

  @override
  String get onLabel => 'ON';

  @override
  String get offLabel => 'OFF';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get providerTypeLabel => 'Provider Type';

  @override
  String get accountNameLabel => 'Account Name';

  @override
  String get apiEmailLabel => 'API Email / Login';

  @override
  String get apiKeyLabel => 'API Key / Token';

  @override
  String get defaultProxyLabel => 'Default Proxy';

  @override
  String deleteProviderConfirmation(String name) {
    return 'Delete account $name?';
  }

  @override
  String get copySelected => 'Copy Selected';

  @override
  String logsSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count log entries selected',
      one: '1 log entry selected',
    );
    return '$_temp0';
  }

  @override
  String logsCopiedToClipboard(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count log entries copied to clipboard',
      one: '1 log entry copied to clipboard',
    );
    return '$_temp0';
  }

  @override
  String get notLoggedIn => 'Not logged in';

  @override
  String get logout => 'Logout';

  @override
  String get login => 'Login';

  @override
  String get systemDefault => 'System Default';

  @override
  String get searchLanguageHint => 'Search language...';

  @override
  String get noLanguagesFound => 'No languages found';

  @override
  String get accountSettings => 'Account Settings';

  @override
  String get nicknameLabel => 'Nickname';

  @override
  String get nicknameRequired => 'Nickname is required';

  @override
  String get emailLabel => 'Email Address';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get profileUpdated => 'Profile updated successfully!';

  @override
  String get security => 'Security';

  @override
  String get changePassword => 'Change Password';

  @override
  String get currentPasswordLabel => 'Current Password';

  @override
  String get newPasswordLabel => 'New Password';

  @override
  String get confirmNewPasswordLabel => 'Confirm New Password';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get passwordRequired =>
      'Please enter your current password to make changes';

  @override
  String get passwordChangedLogout =>
      'Password changed successfully. For your security, please log in again.';

  @override
  String get errorTitle => 'Error';

  @override
  String get usersManagementTitle => 'Users Management';

  @override
  String get usersManagementSubtitle =>
      'All registered users currently have full administrative access';

  @override
  String get registerUser => 'Register User';

  @override
  String get noUsersRegistered => 'No users registered.';

  @override
  String get verifyIdentity => 'Verify Identity';

  @override
  String get adminPasswordRequired =>
      'Please enter your administrator password to proceed with this sensitive action.';

  @override
  String get invalidCredentials => 'Invalid credentials. Action aborted.';

  @override
  String get verify => 'Verify';

  @override
  String get registerNewUser => 'Register New User';

  @override
  String get fullNameLabel => 'Full Name';

  @override
  String get initialPasswordLabel => 'Initial Password';

  @override
  String get newUserNote =>
      'Note: New users will be able to log in immediately with admin rights.';

  @override
  String get register => 'Register';

  @override
  String get cannotDeleteLastUser =>
      'Cannot delete the last remaining user. Access must be maintained.';

  @override
  String confirmRemoveUser(String name) {
    return 'Are you sure you want to remove access for $name?';
  }

  @override
  String get noEmail => 'No email provided';

  @override
  String get passwordLabel => 'Password';

  @override
  String get noName => 'No name provided';

  @override
  String get setupSuperuser => 'Setup Superuser';

  @override
  String get firstAccountSubtitle => 'Create your first account to manage DNS.';

  @override
  String get adminAccountCreated => 'Administrative account created!';

  @override
  String get invalidDataRegistration =>
      'Invalid data. Ensure username and email are unique.';

  @override
  String get serverError => 'Server error';

  @override
  String get passwordTooShort => 'Minimum 8 characters';

  @override
  String get finishSetup => 'Finish Setup';

  @override
  String get fieldRequired => 'This field is required';

  @override
  String get identityLabel => 'Username or Email';

  @override
  String get serverUnreachable => 'Server unreachable. Check your connection.';

  @override
  String get apiErrorTitle => 'Failed to connect to Flared Records API.';

  @override
  String get apiErrorSubtitle =>
      'We\'re having trouble reaching the server. Please ensure you\'re connected to the internet and the API server is running correctly.';

  @override
  String get tryAgain => 'Try Again';

  @override
  String get notFoundTitle => '404 - Page Not Found';

  @override
  String get notFoundSubtitle =>
      'Oops! The page you are looking for does not exist or has been moved.';

  @override
  String get goToHome => 'Go to Home';

  @override
  String get goBack => 'Go Back';
}
