class ApiConstants {
  // Update this to your backend URL
  static const String baseUrl = 'https://localhost:7173/api'; // Android emulator
  // static const String baseUrl = 'http://localhost:7001/api'; // iOS simulator
  // static const String baseUrl = 'http://your-api-url.com/api'; // Production

  // Auth endpoints
  static const String register = '/auth/register';
  static const String login = '/auth/login';
  static const String refreshToken = '/auth/refresh-token';
  static const String profile = '/auth/profile';
  static const String updateProfile = '/auth/profile';
  static const String revokeToken = '/auth/revoke-token';

  // Task endpoints
  static const String tasks = '/tasks';
  static String taskById(int id) => '/tasks/$id';

  // Admin endpoints
  static const String users = '/users';
  static String userById(String id) => '/users/$id';
}

class StorageKeys {
  static const String accessToken = 'access_token';
  static const String refreshToken = 'refresh_token';
  static const String user = 'user';
  static const String theme = 'theme';
}

class AppConstants {
  static const double borderRadius = 12.0;
  static const double padding = 16.0;
  static const double cardElevation = 4.0;

  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration toastDuration = Duration(seconds: 3);
}
