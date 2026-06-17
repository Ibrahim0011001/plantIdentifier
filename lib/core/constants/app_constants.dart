/// App constants
class AppConstants {
  // Durations
  static const Duration snackBarDuration = Duration(seconds: 3);
  static const Duration navigationDuration = Duration(milliseconds: 300);
  static const Duration animationDuration = Duration(milliseconds: 500);
  static const Duration splashScreenDuration = Duration(seconds: 2);

  // Sizes
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double extraLargePadding = 32.0;

  static const double defaultBorderRadius = 12.0;
  static const double smallBorderRadius = 8.0;
  static const double largeBorderRadius = 16.0;

  static const double defaultIconSize = 24.0;
  static const double largeIconSize = 48.0;
  static const double smallIconSize = 16.0;

  static const double defaultElevation = 4.0;
  static const double smallElevation = 2.0;

  // Strings
  static const String appName = 'Plant Guard 🌱';
  static const String appTagline = 'Identify • Protect • Stay Safe';

  // Default values
  static const String defaultEmptyMessage = 'No data available';
  static const String defaultErrorMessage = 'Something went wrong';
  static const String defaultLoadingMessage = 'Loading...';

  // Validation messages
  static const String emailRequiredMessage = 'Email is required';
  static const String passwordRequiredMessage = 'Password is required';
  static const String nameRequiredMessage = 'Name is required';
  static const String confirmPasswordMessage = 'Passwords do not match';

  // API timeouts
  static const Duration apiTimeout = Duration(seconds: 30);
  static const int maxRetries = 3;
}

/// API endpoints constants
class ApiEndpoints {
  static const String baseUrl = 'https://api.example.com';
  static const String posts = '/posts';
  static const String comments = '/comments';
  static const String users = '/users';
}

/// Firestore collection names
class FirestoreCollections {
  static const String users = 'users';
  static const String posts = 'posts';
  static const String comments = 'comments';
  static const String plants = 'plants';
  static const String community = 'community';
}

/// Shared preferences keys
class SharedPrefKeys {
  static const String userId = 'user_id';
  static const String userName = 'user_name';
  static const String userEmail = 'user_email';
  static const String isLoggedIn = 'is_logged_in';
  static const String isDarkMode = 'is_dark_mode';
  static const String language = 'language';
  static const String theme = 'theme';
}
