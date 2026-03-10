import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService {
  static SharedPreferencesService? _instance;
  static late SharedPreferences _prefs;

  SharedPreferencesService._();

  static SharedPreferencesService get instance {
    if (_instance == null) {
      throw Exception('SharedPreferencesService not initialized. Call init() first.');
    }
    return _instance!;
  }

  static Future<SharedPreferencesService> init() async {
    _prefs = await SharedPreferences.getInstance();
    _instance = SharedPreferencesService._();
    return _instance!;
  }

  bool get isDarkMode => _prefs.getBool('isDarkMode') ?? false;

  Future<void> setDarkMode(bool value) async {
    await _prefs.setBool('isDarkMode', value);
  }
}