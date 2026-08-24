import 'package:hive_flutter/hive_flutter.dart';

class TradingStore {
  TradingStore._();
  static final TradingStore instance = TradingStore._();

  static const boxName = 'trading_v1';

  Box<dynamic> get _box => Hive.box<dynamic>(boxName);

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox<dynamic>(boxName);
  }

  String? getString(String key) {
    final value = _box.get(key);
    return value is String ? value : null;
  }

  Future<void> putString(String key, String value) => _box.put(key, value);

  int? getInt(String key) {
    final value = _box.get(key);
    if (value is int) return value;
    if (value is num) return value.toInt();
    return null;
  }

  Future<void> putInt(String key, int value) => _box.put(key, value);
}
