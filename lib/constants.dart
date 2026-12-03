import 'package:flutter/material.dart';

// Values used in many places: colors and text for the app.

// ENHANCEMENT 4: the app name lives in one place, so the AppBar title,
// the MaterialApp title, and anything else all stay in sync.
class AppStrings {
  AppStrings._();

  static const String appName = 'Tambay';
}

// ENHANCEMENT 5: new color palette (violet + soft lavender).
// The NAMES are unchanged (e.g. facebookBlue) so no other file breaks;
// only the VALUES changed. Rename them later if you want.
class AppColors {
  AppColors._();

  // Main brand color (was Facebook blue). Used for the app bar title,
  // the selected nav item, and the like icon.
  static const Color facebookBlue = Color(0xFF7C3AED);
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  // Softer grey with a slight purple tint (was Colors.grey).
  static const Color grey = Color(0xFF7A7690);
  static const Color lightGrey = Color(0xFFF1ECFE);
  static const Color background = Color(0xFFF6F3FF);
}
