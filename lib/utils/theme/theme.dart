import 'package:androidpractice/utils/theme/custom_themes/text_theme.dart';
import 'package:androidpractice/utils/theme/custom_themes/checkbox_theme.dart';
import 'package:androidpractice/utils/theme/custom_themes/bottom_sheet_theme.dart';
import 'package:androidpractice/utils/theme/custom_themes/text_field_theme.dart';
import 'package:androidpractice/utils/theme/custom_themes/chip_theme.dart';
import 'package:androidpractice/utils/theme/custom_themes/appbar_theme.dart';
import 'package:androidpractice/utils/theme/custom_themes/elevated_button_theme.dart';
import 'package:androidpractice/utils/theme/custom_themes/outlined_button_theme.dart';
import 'package:flutter/material.dart';

class TAppTheme {
  TAppTheme._();

//  For Light Mode
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Schyler',
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
      brightness: Brightness.light,
    ),
    primaryColor: Colors.blue,
    scaffoldBackgroundColor: Colors.white,
    textTheme: TTextTheme.lightTextTheme,
    chipTheme: TChipTheme.lightChipTheme,
    checkboxTheme: TCheckboxTheme.lightCheckboxTheme,
    bottomSheetTheme: TBottomSheetTheme.lightBottomSheetTheme,
    appBarTheme: TAppBarTheme.lightAppBarTheme,
    inputDecorationTheme: TTextFormFieldTheme.lightInputDecorationTheme,
    elevatedButtonTheme: TElevatedButtonTheme.lightElevatedButtonTheme,
    outlinedButtonTheme: TOutlinedButtonTheme.lightOutlinedButtonTheme,
  );
  // For Dark Mode
  static ThemeData darkTheme = ThemeData(
      useMaterial3: true,
      fontFamily: 'Schyler',
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.blue,
        brightness: Brightness.dark,
      ),
      primaryColor: Colors.black,
      scaffoldBackgroundColor: Colors.black,
      textTheme: TTextTheme.darkTextTheme,
      chipTheme: TChipTheme.darkChipTheme,
      checkboxTheme: TCheckboxTheme.darkCheckboxTheme,
      bottomSheetTheme: TBottomSheetTheme.darkBottomSheetTheme,
      appBarTheme: TAppBarTheme.darkAppBarTheme,
      inputDecorationTheme: TTextFormFieldTheme.darkInputDecorationTheme,
      elevatedButtonTheme: TElevatedButtonTheme.darkElevatedButtonTheme,
      outlinedButtonTheme: TOutlinedButtonTheme.darkOutlinedButtonTheme);
}
