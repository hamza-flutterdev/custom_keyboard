import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

class KeyboardLanguageService {
  static Map<String, dynamic>? _cachedData;

  static Future<void> load() async {
    if (_cachedData != null) return;
    final jsonString = await rootBundle.loadString('assets/keyboards.json');
    _cachedData = json.decode(jsonString);
  }

  static Map<String, dynamic> get data {
    if (_cachedData == null) {
      throw Exception(
        'Keyboard data not loaded yet. Call KeyboardLoader.load() first.',
      );
    }
    return _cachedData!;
  }
}
