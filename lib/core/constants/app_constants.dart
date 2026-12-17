class AppConstants {
  AppConstants._();

  static const String appName = 'FieldServ Pro';
  static const String appVersion = '1.0.0';
  static const String appTagline = 'Field Service Management';
  
  // Storage keys
  static const String storageKeyThemeMode = 'theme_mode';
  static const String storageKeyIsLoggedIn = 'is_logged_in';
  static const String storageKeyUserId = 'user_id';
  static const String storageKeyOnboardingDone = 'onboarding_done';
  static const String storageKeyUserProfile = 'user_profile';
  
  // Animation durations
  static const int animDurationFast = 200;
  static const int animDurationNormal = 300;
  static const int animDurationSlow = 500;
  
  // Pagination
  static const int defaultPageSize = 20;
  
  // Validation
  static const int minPasswordLength = 6;
  static const int maxNameLength = 50;
  static const int maxNotesLength = 500;
}
