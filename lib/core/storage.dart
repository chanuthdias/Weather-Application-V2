import 'package:shared_preferences/shared_preferences.dart';

class AppStorageServiceProvider {
  static AppStorageServiceProvider? _instance;

  AppStorageServiceProvider._(prefs) : _prefs = prefs;

  static AppStorageServiceProvider get instance {
    if (_instance == null) {
      throw Exception("AppStorage Service Provider not initialized");
    }
    return _instance!;
  }

  static Future<void> initialize() async {
    if (_instance == null) {
      final prefs = await SharedPreferences.getInstance();
      _instance = AppStorageServiceProvider._(prefs);
    } else {
      throw Exception("AppStorage Service provider already initialized");
    }
  }

  final SharedPreferences _prefs;

  bool getBool(String key) {
    return _prefs.getBool(key) ?? false;
  }

  String? getString(String key) {
    return _prefs.getString(key);
  }

  Future<bool> setBool(String key, bool value) async {
    return await _prefs.setBool(key, value);
  }

  Future<bool> setString(String key, String value) async {
    return await _prefs.setString(key, value);
  }

  Future<bool> remove(String key) async {
    return await _prefs.remove(key);
  }

  Future<bool> isKeyExists(String key) async {
    return _prefs.containsKey(key);
  }
}
