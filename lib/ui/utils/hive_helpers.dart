import 'package:hive/hive.dart';

class HiveHelper {
  static const boxName = 'authBox';
  static const accessKey = 'access_token';
  static const refreshKey = 'refresh_token';

  static Future<void> saveAccessToken(String token) async {
    final box = await Hive.openBox(boxName);
    await box.put(accessKey, token);
  }

  static Future<void> saveRefreshToken(String token) async {
    final box = await Hive.openBox(boxName);
    await box.put(refreshKey, token);
  }

  static Future<String?> getAccessToken() async {
    final box = await Hive.openBox(boxName);
    return box.get(accessKey);
  }

  static Future<String?> getRefreshToken() async {
    final box = await Hive.openBox(boxName);
    return box.get(refreshKey);
  }

  static Future<void> clearTokens() async {

    final box = await Hive.openBox(boxName);
    await box.delete(accessKey);
    await box.delete(refreshKey);
  }
}