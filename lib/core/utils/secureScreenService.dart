import 'package:flutter/services.dart';

class SecureScreenService {
  static const MethodChannel _channel = MethodChannel('secure_screen_channel');

  /// Secure ON (screenshot + screen recording block)
  static Future<void> enableSecure() async {
    try {
      await _channel.invokeMethod('enableSecure');
    } catch (e) {
      print("enableSecure error: $e");
    }
  }

  /// Secure OFF
  static Future<void> disableSecure() async {
    try {
      await _channel.invokeMethod('disableSecure');
    } catch (e) {
      print("disableSecure error: $e");
    }
  }
}
