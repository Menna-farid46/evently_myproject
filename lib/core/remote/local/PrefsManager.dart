import 'package:evently_project/core/resources/constants.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefsManager {
  static late SharedPreferences preferences;

  static Future<void> init() async {
    preferences = await SharedPreferences.getInstance();
  }

  static saveThemeMode(ThemeMode themeMode) {
    preferences.setString(
      "theme",
      themeMode == ThemeMode.dark ? "dark" : "light",
    );
    //light thememode.light_dark thememode.dark
  }

  static ThemeMode getThemeMode() {
    String themeMode =
        preferences.getString("theme") ??
        "light"; //لو null نحوله ب default light
    if (themeMode == "dark") {
      return ThemeMode.dark;
    } else {
      return ThemeMode.light;
    }
  }
}
