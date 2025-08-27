import 'package:flutter/material.dart';
import 'ColorsManager.dart';

class AppStyles {
  static ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: ColorsManager.lightbackgroundcolor,
    appBarTheme: AppBarTheme(
      scrolledUnderElevation: 0,

      //;less repeat code and control dark mode and light mode
      backgroundColor: Colors.transparent,
      centerTitle: true,
    ), //في كل attribute اللي بتتحكم appbar
    colorScheme: ColorScheme.fromSeed(
      seedColor: ColorsManager.primarycolor,
      primary: ColorsManager.primarycolor,
      secondary: ColorsManager.blackcolor,
      onPrimary: ColorsManager.whitecolor,
      outline: ColorsManager.greycolor,
    ),

    textTheme: TextTheme(
      titleSmall: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: ColorsManager.primarycolor,
      ),
      bodySmall: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: ColorsManager.blackcolor,
      ),
      titleMedium: TextStyle(
        color: ColorsManager.greycolor,
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: ColorsManager.darkbackgroundcolor,
    appBarTheme: AppBarTheme(
      scrolledUnderElevation: 0,
      //;less repeat code and control dark mode and light mode
      backgroundColor: Colors.transparent,
      centerTitle: true,
    ),
    colorScheme: ColorScheme.fromSeed(
      seedColor: ColorsManager.primarycolor,
      primary: ColorsManager.primarycolor,
      secondary: ColorsManager.whitecolor,
      onPrimary: ColorsManager.blackcolor,
      outline: ColorsManager.primarycolor,

    ),

    textTheme: TextTheme(
      titleSmall: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: ColorsManager.primarycolor,
      ),
      bodySmall: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: ColorsManager.whitecolor,
      ),
      titleMedium: TextStyle(
        color: ColorsManager.whitegreycolor,
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
    ),
  );
}
