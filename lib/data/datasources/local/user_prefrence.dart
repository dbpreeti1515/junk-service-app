import 'package:shared_preferences/shared_preferences.dart';

class UserPreferenceStorage {
  static const String _isFirstTime = 'isFirstTime';

  // Use getBool to retrieve the boolean value
  static Future<bool?> getIsFirstTime() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isFirstTime);
  }

  // Saving the boolean value
  static Future<void> saveIsFirstTime(bool value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isFirstTime, value);
  }

  // Removing the value
  static Future<void> removeIsFirstTime() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(_isFirstTime);
  }
}
