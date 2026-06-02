import 'dart:convert';
import 'package:get_storage/get_storage.dart';
import '../../config/constants/app_constants.dart';

/// Centralized local storage using GetStorage
class LocalStorage {
  final _box = GetStorage();

  // ─── Auth Token ──────────────────────────────────────────────
  String? get token => _box.read<String>(AppConstants.tokenKey);
  Future<void> saveToken(String token) =>
      _box.write(AppConstants.tokenKey, token);

  String? get refreshToken => _box.read<String>(AppConstants.refreshTokenKey);
  Future<void> saveRefreshToken(String token) =>
      _box.write(AppConstants.refreshTokenKey, token);

  // ─── User Data ───────────────────────────────────────────────
  Map<String, dynamic>? get userData {
    final data = _box.read<String>(AppConstants.userKey);
    if (data == null) return null;
    return jsonDecode(data) as Map<String, dynamic>;
  }

  Future<void> saveUserData(Map<String, dynamic> data) =>
      _box.write(AppConstants.userKey, jsonEncode(data));

  // ─── Auth State ──────────────────────────────────────────────
  bool get isLoggedIn => _box.read<bool>(AppConstants.isLoggedInKey) ?? false;
  Future<void> setLoggedIn(bool value) =>
      _box.write(AppConstants.isLoggedInKey, value);

  // ─── Theme ───────────────────────────────────────────────────
  bool get isDarkMode => _box.read<bool>(AppConstants.isDarkModeKey) ?? false;
  Future<void> setDarkMode(bool value) =>
      _box.write(AppConstants.isDarkModeKey, value);

  // ─── Language ────────────────────────────────────────────────
  String get language => _box.read<String>(AppConstants.langKey) ?? 'en';
  Future<void> setLanguage(String lang) =>
      _box.write(AppConstants.langKey, lang);

  // ─── Generic Read/Write ──────────────────────────────────────
  T? read<T>(String key) => _box.read<T>(key);
  Future<void> write(String key, dynamic value) => _box.write(key, value);
  Future<void> remove(String key) => _box.remove(key);
  bool hasData(String key) => _box.hasData(key);

  // ─── Clear Session ───────────────────────────────────────────
  Future<void> clearSession() async {
    await _box.remove(AppConstants.tokenKey);
    await _box.remove(AppConstants.refreshTokenKey);
    await _box.remove(AppConstants.userKey);
    await _box.write(AppConstants.isLoggedInKey, false);
  }

  // ─── Clear All ───────────────────────────────────────────────
  Future<void> clearAll() => _box.erase();
}
