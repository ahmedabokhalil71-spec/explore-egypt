// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

abstract final class AppColors {
  static bool _isLightMode = false;
  static bool get isLightMode => _isLightMode;

  static const Color primary = Color(0xFFD4AF37);
  static Color get primaryLight =>
      _isLightMode ? const Color(0xFF9A7B1C) : const Color(0xFFF2D675);

  static Color get background =>
      _isLightMode ? const Color(0xFFF5F3ED) : const Color(0xFF0D0D0D);
  static Color get surface =>
      _isLightMode ? const Color(0xFFFFFFFF) : const Color(0xFF171717);
  static Color get surfaceElevated =>
      _isLightMode ? const Color(0xFFF0EEE8) : const Color(0xFF222222);

  static Color get textPrimary =>
      _isLightMode ? const Color(0xFF202020) : const Color(0xFFFFFFFF);
  static Color get textSecondary =>
      _isLightMode ? const Color(0xFF666666) : const Color(0xFFA3A3A3);

  static Color get border =>
      _isLightMode ? const Color(0xFFD8D5CC) : const Color(0xFF303030);
  static const Color error = Color(0xFFE5484D);

  static const Color white = Colors.white;
  static const Color black = Colors.black;

  static void setLightMode(bool isLight) {
    _isLightMode = isLight;
  }
}
