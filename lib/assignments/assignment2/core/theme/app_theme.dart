import 'package:flutter/material.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/managers/color_manager.dart';

class AppTheme {
  static ThemeData lightThemeData = ThemeData(
    scaffoldBackgroundColor: ColorsManager.white,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
    ),
  );
}
