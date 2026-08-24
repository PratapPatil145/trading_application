import 'package:shared_preferences/shared_preferences.dart';

class TradingStore {
  TradingStore._();
  static final TradingStore instance = TradingStore._();

  static late SharedPreferences _preferences;

  static Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  String? getString(String key) => _preferences.getString(key);

  Future<void> putString(String key, String value) async {
    await _preferences.setString(key, value);
  }

  int? getInt(String key) => _preferences.getInt(key);

  Future<void> putInt(String key, int value) async {
    await _preferences.setInt(key, value);
  }
}
