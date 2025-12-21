/// Uygulama sabitleri
class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'TeamConnect';
  static const String appVersion = '1.0.0';
  
  // Validation
  static const int minPasswordLength = 6;
  static const int maxNameLength = 50;
  static const int maxAboutLength = 500;
  static const int minAge = 16;
  static const int maxAge = 99;
  
  // Event limits
  static const int minEventParticipants = 2;
  static const int maxEventParticipants = 100;
  static const int maxEventDescriptionLength = 1000;
  
  // Rating
  static const int minRating = 1;
  static const int maxRating = 5;
  
  // Pagination
  static const int defaultPageSize = 20;
  
  // Date formats
  static const String dateFormat = 'dd.MM.yyyy';
  static const String timeFormat = 'HH:mm';
  static const String dateTimeFormat = 'dd.MM.yyyy HH:mm';
}
