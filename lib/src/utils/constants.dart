class AppConstants {
  AppConstants._();

  static const String appName = 'FinFlow';
  static const String appTagline = 'Your Personal Finance Companion';
  static const String currencySymbol = '₹';
  static const String userName = 'Arshad';

  // Hive box names
  static const String transactionsBox = 'transactions';
  static const String goalsBox = 'goals';
  static const String settingsBox = 'settings';

  // Settings keys
  static const String keyFirstLaunch = 'first_launch';
  static const String keyUserName = 'user_name';

  // Animation durations
  static const Duration animFast = Duration(milliseconds: 200);
  static const Duration animMedium = Duration(milliseconds: 400);
  static const Duration animSlow = Duration(milliseconds: 600);
  static const Duration animVerySlow = Duration(milliseconds: 1000);
}
