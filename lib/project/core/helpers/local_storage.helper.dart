import 'package:flip/app/helpers/shared_prefs.helper.dart';
import 'package:flutter/foundation.dart' show debugPrint, kDebugMode;

class LocalStorageHelper {
  Future<void> clear() async {
    try {
      // Explicitly remove known keys
      await Future.wait([
        SharedPrefsHelper.remove('auth_token'),
        SharedPrefsHelper.remove('user'),
        SharedPrefsHelper.remove('listing'),
        SharedPrefsHelper.remove('conversations'),
        SharedPrefsHelper.remove('inspection_calendar'),
        // Remove all direct messages (if you know the chat IDs)
        // Alternatively, clear all SharedPreferences keys
      ]);

      // Clear all SharedPreferences data
      bool success = await SharedPrefsHelper.clear();
      if (kDebugMode) {
        debugPrint('SharedPreferences cleared: $success');
      }

      // If using other storage mechanisms (e.g., flutter_secure_storage, hive), clear them here
      // Example:
      // await SecureStorageHelper.clear();
      // await Hive.box('myBox').clear();
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error clearing local storage: $e');
      }
      rethrow; // Rethrow to allow caller to handle the error
    }
  }

  Future<void> saveToken(String token) async {
    await SharedPrefsHelper.saveString('auth_token', token);
  }

  Future<String?> getToken() async {
    return await SharedPrefsHelper.getString('auth_token');
  }

  Future<void> deleteToken() async {
    await SharedPrefsHelper.remove('auth_token');
  }
}
