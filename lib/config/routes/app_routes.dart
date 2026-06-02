part of 'app_pages.dart';

abstract class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String home = '/home';
  static const String login = '/login';
  static const String register = '/register';
  static const String productList = '/products';
  static const String productDetail = '/products/detail';
  static const String addProduct = '/products/add';
  static const String editProduct = '/products/edit';
  static const String profile = '/profile';
  static const String settings = '/settings';
}
