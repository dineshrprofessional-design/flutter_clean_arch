import 'package:flutter/material.dart';
import 'package:flutter_application_1/utils/color_helper.dart';

class AppTheme {
  static ThemeData lightTheme() {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: ColorHelper.primaryLight,
      scaffoldBackgroundColor: ColorHelper.primaryLight,
      appBarTheme: AppBarTheme(
        backgroundColor: ColorHelper.primaryLight,
      ),
      textTheme: TextTheme(
        bodyLarge: TextStyle(
          color: ColorHelper.primaryDark,
        ),
      ),
      buttonTheme: ButtonThemeData(
        buttonColor: ColorHelper.primaryButtonColor,
      ),
    );

  }
  static ThemeData darkTheme(){
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: ColorHelper.primaryDark,
      scaffoldBackgroundColor: ColorHelper.primaryDark,
      appBarTheme: AppBarTheme(
        backgroundColor: ColorHelper.primaryDark,
      ),
      textTheme: TextTheme(
        bodyLarge: TextStyle(
          color: ColorHelper.primaryLight,
        ),
      ),
    );
  }

}
