import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String webUrlKey = "saved_web_url";

  static Future<void> saveUrl(String url) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(webUrlKey, url);
  }

  static Future<String> getUrl() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(webUrlKey) ?? "https://flutter.dev";
  }
}
