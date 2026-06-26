class AppConstants {
  // App Info
  static const String appName = 'SymptomCheck AI';
  static const String appVersion = '1.0.0';

  // Database
  static const String dbName = 'symptom_checker.db';
  static const int dbVersion = 1;

  // Tables
  static const String usersTable = 'users';
  static const String symptomsTable = 'symptoms';
  static const String conditionsTable = 'conditions';
  static const String recordsTable = 'symptom_records';

  // ML Model
  static const String mlModelPath = 'assets/ml_model/symptom_model.tflite';
  static const int numSymptoms = 450;
  static const int numConditions = 120;

  // Storage Keys
  static const String keyUserId = 'user_id';
  static const String keyIsLoggedIn = 'is_logged_in';
  static const String keyUserEmail = 'user_email';

  // Urgency Levels
  static const String urgencyHigh = 'HIGH';
  static const String urgencyMedium = 'MEDIUM';
  static const String urgencyLow = 'LOW';

  // Validation
  static const int minPasswordLength = 6;
  static const int maxSymptomSelection = 10;

  // Disclaimer
  static const String disclaimerText =
      'This app provides preliminary health information only. '
      'It is not a substitute for professional medical advice, diagnosis, or treatment. '
      'Always seek the advice of your physician or other qualified health provider '
      'with any questions you may have regarding a medical condition.';
}
