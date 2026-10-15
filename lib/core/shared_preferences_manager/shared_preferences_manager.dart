import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class SharedPreferencesManager {
  SharedPreferencesManager._();

  static SharedPreferences? _prefs;

  // Initialize SharedPreferences instance
  static Future<void> initSharedPreferences() async =>
      _prefs ??= await SharedPreferences.getInstance();

  // Clear all stored data
  static Future<void> clear() async => await _prefs?.clear();

  // Add data of various types - NOW RETURNS FUTURE
  static Future<bool> addString(String key, String value) async =>
      await _prefs?.setString(key, value) ?? false;

  static Future<bool> addInt(String key, int value) async =>
      await _prefs?.setInt(key, value) ?? false;

  static Future<bool> addDouble(String key, double value) async =>
      await _prefs?.setDouble(key, value) ?? false;

  static Future<bool> addBoolean(String key, bool value) async =>
      await _prefs?.setBool(key, value) ?? false;

  // Get data of various types
  static String? getString(String key) => _prefs?.getString(key);

  static bool? getBool(String key) => _prefs?.getBool(key);

  static int? getInt(String key) => _prefs?.getInt(key);

  static double? getDouble(String key) => _prefs?.getDouble(key);

  static bool containsKey(String key) => _prefs?.containsKey(key) ?? false;

  // Remove a value from SharedPreferences
  static Future<void> removeValue(String key) async {
    if (_prefs!.containsKey(key)) await _prefs?.remove(key);
  }

  // Reload SharedPreferences instance
  static Future<void> reload() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Add JSON data to SharedPreferences (stores as String)
  static Future<bool> addJson(String key, dynamic jsonData) async {
    String jsonString = jsonEncode(jsonData);
    return await _prefs?.setString(key, jsonString) ?? false;
  }

  // Get JSON data from SharedPreferences (returns decoded JSON)
  static dynamic getJson(String key) {
    String? jsonString = _prefs?.getString(key);
    if (jsonString != null) {
      return jsonDecode(jsonString);
    }
    return null;
  }
}
