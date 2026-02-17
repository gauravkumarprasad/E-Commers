import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static const String key = "cart_data";

  Future<void> saveCart(Map<int, int> cart) async {
    final prefs = await SharedPreferences.getInstance();

    final converted = cart.map(
          (k, v) => MapEntry(k.toString(), v),
    );

    await prefs.setString(key, jsonEncode(converted));
  }

  Future<Map<int, int>> loadCart() async {
    final prefs = await SharedPreferences.getInstance();

    final jsonString = prefs.getString(key);
    if (jsonString == null) return {};

    final Map<String, dynamic> decoded =
    jsonDecode(jsonString);

    return decoded.map(
          (k, v) => MapEntry(int.parse(k), v as int),
    );
  }
}
