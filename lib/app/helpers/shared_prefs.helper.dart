import 'dart:convert';
import 'package:flutter/foundation.dart' show kDebugMode, debugPrint;
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsHelper {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    try {
      _prefs = await SharedPreferences.getInstance();
      if (kDebugMode) {
        debugPrint('SharedPreferences instance created');
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error initializing SharedPreferences: $e');
      }
      rethrow; // Rethrow to allow caller to handle
    }
  }

  static Future<bool> saveString(String key, String value) async {
    if (_prefs == null) await init();
    return await _prefs!.setString(key, value);
  }

  static Future<bool> saveInt(String key, int value) async {
    if (_prefs == null) await init();
    return await _prefs!.setInt(key, value);
  }

  static Future<bool> saveBool(String key, bool value) async {
    if (_prefs == null) await init();
    return await _prefs!.setBool(key, value);
  }

  static Future<bool> saveObject(String key, Map<String, dynamic> value) async {
    if (_prefs == null) await init();
    return await _prefs!.setString(key, json.encode(value));
  }

  static Future<String?> getString(String key) async {
    if (_prefs == null) await init();
    return _prefs!.getString(key);
  }

  static Future<int?> getInt(String key) async {
    if (_prefs == null) await init();
    return _prefs!.getInt(key);
  }

  static Future<bool?> getBool(String key) async {
    if (_prefs == null) await init();
    return _prefs!.getBool(key);
  }

  static Future<Map<String, dynamic>?> getObject(String key) async {
    if (_prefs == null) await init();
    String? jsonString = _prefs!.getString(key);
    return jsonString != null
        ? json.decode(jsonString) as Map<String, dynamic>
        : null;
  }

  static Future<bool> remove(String key) async {
    if (_prefs == null) await init();
    return await _prefs!.remove(key);
  }

  static Future<bool> clear() async {
    if (_prefs == null) await init();
    bool success = await _prefs!.clear();
    if (kDebugMode) {
      debugPrint('SharedPreferences cleared: $success');
      debugPrint('Keys after clear: ${_prefs!.getKeys()}');
    }
    return success;
  }
}
