import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:habit_garden/core/constants/app_constants.dart';
import 'package:habit_garden/core/services/prefs_service.dart';

class StorageService {
  static late final FlutterSecureStorage _secure;

  static Future<void> initialize() async {
    _secure = const FlutterSecureStorage(
      aOptions: AndroidOptions(encryptedSharedPreferences: true),
      iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
    );
  }

  // ── Secure storage (auth tokens only) ─────────────────────────────────────

  static Future<String?> getAuthToken() async {
    return await _secure.read(key: AppConstants.keyAuthToken);
  }

  static Future<void> setAuthToken(String token) async {
    await _secure.write(key: AppConstants.keyAuthToken, value: token);
  }

  static Future<void> deleteAuthToken() async {
    await _secure.delete(key: AppConstants.keyAuthToken);
  }

  // ── SharedPreferences (non-sensitive) ─────────────────────────────────────

  static Future<void> write(String key, String value) async {
    await PrefsService.setString(key, value);
  }

  static Future<String?> read(String key) async {
    return PrefsService.getString(key);
  }

  static Future<void> delete(String key) async {
    await PrefsService.remove(key);
  }

  static Future<bool> isOnboardingComplete() async {
    return PrefsService.getBool(AppConstants.keyOnboardingComplete) ?? false;
  }

  static Future<void> setOnboardingComplete() async {
    await PrefsService.setBool(AppConstants.keyOnboardingComplete, true);
  }
}
