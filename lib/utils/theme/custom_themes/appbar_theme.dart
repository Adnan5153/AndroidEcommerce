import 'package:flutter/material.dart';

class TAppBarTheme {
  TAppBarTheme._();

  // Customizable light app bar theme
  static const AppBarTheme lightAppBarTheme = AppBarTheme(
    centerTitle: false,
    scrolledUnderElevation: 0,
    backgroundColor: Colors.transparent,
    surfaceTintColor: Colors.transparent,
    iconTheme: IconThemeData(color: Colors.black, size: 24),
    actionsIconTheme: IconThemeData(color: Colors.black, size: 24),
    titleTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.black),
    elevation: 0,
  );

  // Customizable dark app bar theme
  static const AppBarTheme darkAppBarTheme = AppBarTheme(
    scrolledUnderElevation: 0,
    centerTitle: false,
    backgroundColor: Colors.transparent,
    surfaceTintColor: Colors.transparent,
    iconTheme: IconThemeData(color: Colors.white, size: 24),
    actionsIconTheme: IconThemeData(color: Colors.black, size: 24),
    titleTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.white),
    elevation: 0,
  );
}