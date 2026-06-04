import 'package:androidpractice/features/authentication/screens/login/login.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnBoardingController extends GetxController {
  static OnBoardingController get instance => Get.find();

  static const int pagesCount = 3;

  final pageController = PageController();
  final currentPage = 0.obs;

  void updatePageIndicator(int index) {
    if (index < 0 || index >= pagesCount) return;
    currentPage.value = index;
  }

  void dotNavigationClick(int index) {
    if (index < 0 || index >= pagesCount) return;
    currentPage.value = index;
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.ease,
    );
  }

// Update Current Index and jump to next page
  void nextPage() {
    if (currentPage.value == pagesCount - 1) {
      Get.offAll(const LoginScreen());
    } else {
      int page = currentPage.value + 1;
      currentPage.value = page;
      pageController.jumpToPage(page);
    }
  }

  void skipPage() {
    if (currentPage.value == pagesCount - 1) return;

    currentPage.value = pagesCount - 1;
    pageController.animateToPage(
      currentPage.value,
      duration: const Duration(milliseconds: 300),
      curve: Curves.ease,
    );
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
