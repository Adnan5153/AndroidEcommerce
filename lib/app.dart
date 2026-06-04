import 'package:androidpractice/features/authentication/screens/onBoarding/onboarding.dart';
import 'package:flutter/material.dart';
import 'package:androidpractice/utils/theme/theme.dart';
import 'package:get/get.dart';

class AndroidPractice extends StatelessWidget {
  const AndroidPractice({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      themeMode: ThemeMode.system,
      theme: TAppTheme.lightTheme,
      darkTheme: TAppTheme.darkTheme,
      home: const Onboarding(),
    );
  }
}