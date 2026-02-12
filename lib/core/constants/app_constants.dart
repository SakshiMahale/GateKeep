class AppConstants {
  // App Info
  static const String appName = 'GATEKEEP';
  static const String appVersion = '1.0.0';
  static const String appTagline = 'Smart Visitor Management';

  // Spacing
  static const double spacingXS = 4.0;
  static const double spacingS = 8.0;
  static const double spacingM = 16.0;
  static const double spacingL = 24.0;
  static const double spacingXL = 32.0;
  static const double spacingXXL = 48.0;

  // Border Radius
  static const double radiusS = 4.0;
  static const double radiusM = 8.0;
  static const double radiusL = 12.0;
  static const double radiusXL = 16.0;
  static const double radiusRound = 100.0;

  // Icon Sizes
  static const double iconS = 16.0;
  static const double iconM = 24.0;
  static const double iconL = 32.0;
  static const double iconXL = 48.0;

  // Animation Durations
  static const Duration animationFast = Duration(milliseconds: 200);
  static const Duration animationNormal = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);

  // User Roles
  static const String roleGuard = 'guard';
  static const String roleResident = 'resident';
  static const String roleAdmin = 'admin';

  // Visit Status
  static const String statusPending = 'pending';
  static const String statusApproved = 'approved';
  static const String statusRejected = 'rejected';
  static const String statusCheckedIn = 'checked_in';
  static const String statusCheckedOut = 'checked_out';

  // Validation
  static const int phoneNumberLength = 10;
  static const int otpLength = 6;

  // Firebase Collections (for future use)
  static const String usersCollection = 'users';
  static const String visitsCollection = 'visits';
  static const String flatsCollection = 'flats';
  static const String settingsCollection = 'settings';
}
