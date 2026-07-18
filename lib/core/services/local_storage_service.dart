import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';

/// Local storage service using SharedPreferences
class LocalStorageService {
  static final LocalStorageService _instance = LocalStorageService._internal();
  factory LocalStorageService() => _instance;
  LocalStorageService._internal();

  late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // ─── Auth ────────────────────────────────────────────────────────────────────
  Future<void> saveAuthToken(String token) =>
      _prefs.setString(AppConstants.prefAuthToken, token);

  String? getAuthToken() => _prefs.getString(AppConstants.prefAuthToken);

  Future<void> saveUserId(String id) =>
      _prefs.setString(AppConstants.prefUserId, id);

  String? getUserId() => _prefs.getString(AppConstants.prefUserId);

  Future<void> saveUserRole(String role) =>
      _prefs.setString(AppConstants.prefUserRole, role);

  String? getUserRole() => _prefs.getString(AppConstants.prefUserRole);

  Future<void> saveFcmToken(String token) =>
      _prefs.setString(AppConstants.prefFcmToken, token);

  String? getFcmToken() => _prefs.getString(AppConstants.prefFcmToken);

  // ─── Onboarding ──────────────────────────────────────────────────────────────
  Future<void> setOnboardingDone() =>
      _prefs.setBool(AppConstants.prefOnboardingDone, true);

  bool isOnboardingDone() =>
      _prefs.getBool(AppConstants.prefOnboardingDone) ?? false;

  // ─── Theme ───────────────────────────────────────────────────────────────────
  Future<void> saveThemeMode(String mode) =>
      _prefs.setString(AppConstants.prefThemeMode, mode);

  String? getThemeMode() => _prefs.getString(AppConstants.prefThemeMode);

  // ─── Language ────────────────────────────────────────────────────────────────
  Future<void> saveLanguage(String lang) =>
      _prefs.setString(AppConstants.prefLanguage, lang);

  String getLanguage() => _prefs.getString(AppConstants.prefLanguage) ?? 'en';

  // ─── Clear ───────────────────────────────────────────────────────────────────
  Future<void> clearAuth() async {
    await _prefs.remove(AppConstants.prefAuthToken);
    await _prefs.remove(AppConstants.prefUserId);
    await _prefs.remove(AppConstants.prefUserRole);
  }

  Future<void> clearAll() => _prefs.clear();

  // ─── Generic ─────────────────────────────────────────────────────────────────
  Future<void> setString(String key, String value) =>
      _prefs.setString(key, value);

  String? getString(String key) => _prefs.getString(key);

  Future<void> setBool(String key, bool value) => _prefs.setBool(key, value);

  bool? getBool(String key) => _prefs.getBool(key);

  Future<void> setInt(String key, int value) => _prefs.setInt(key, value);

  int? getInt(String key) => _prefs.getInt(key);

  Future<void> remove(String key) => _prefs.remove(key);
}
