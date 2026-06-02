class AppConstants {
  AppConstants._();

  // API
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  // Change baseUrl here to switch APIs ↑

  static const int connectTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000;
  static const int sendTimeout = 30000;

  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userKey = 'user_data';
  static const String isDarkModeKey = 'is_dark_mode';
  static const String isLoggedInKey = 'is_logged_in';
  static const String langKey = 'language';

  // Pagination
  static const int pageSize = 10;
  static const int firstPage = 1;

  // Animation Duration
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 400);
  static const Duration longAnimation = Duration(milliseconds: 600);

  // Sizes
  static const double borderRadius = 12.0;
  static const double cardElevation = 4.0;
  static const double inputBorderRadius = 10.0;
  static const double buttonBorderRadius = 12.0;
}

// API Endpoints — ADD ALL YOUR ENDPOINTS HERE
class ApiEndpoints {
  ApiEndpoints._();

  // Products
  static const String products = '/products';
  static String productById(int id) => '/products/$id';

  // Posts (JSONPlaceholder demo)
  static const String posts = '/posts';
  static String postById(int id) => '/posts/$id';

  // Users
  static const String users = '/users';
  static String userById(int id) => '/users/$id';

  // Auth
  static const String login = '/auth/login';
  static const String logout = '/auth/logout';
  static const String register = '/auth/register';
  static const String refreshToken = '/auth/refresh';
}
