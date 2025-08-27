
import 'package:evently_project/core/remote/local/PrefsManager.dart';
import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier{
  late ThemeMode themeMode;

  initTheme(){
    themeMode=PrefsManager.getThemeMode();
  }
  changeTheme(ThemeMode newtheme) {
    if (newtheme == themeMode) return;
    themeMode=newtheme;
    PrefsManager.saveThemeMode(themeMode);//كدا بعتلوا قيمه thememode الجديده
    notifyListeners();
  }
}