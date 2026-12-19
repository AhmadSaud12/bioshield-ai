class AppConstants {
  static const String appName = 'BioShield-AI';
  static const String appVersion = '1.0.0';
  
  static const int syncPriorityAlert = 1;
  static const int syncPriorityMortality = 2;
  static const int syncPriorityRoutine = 3;
  static const int syncPriorityMedia = 4;
  
  static const double mortalityWarningThreshold = 0.05;
  static const double mortalityCriticalThreshold = 0.10;
  
  static const String languageEnglish = 'en';
  static const String languageHindi = 'hi';
  
  static const Duration syncRetryInterval = Duration(minutes: 5);
  static const Duration connectivityCheckInterval = Duration(seconds: 30);
}
