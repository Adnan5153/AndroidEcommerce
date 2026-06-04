import 'package:androidpractice/features/authentication/controllers/onboarding_controller.dart';
import 'package:androidpractice/features/authentication/screens/onBoarding/widgets/onboard_dot_navigation.dart';
import 'package:androidpractice/features/authentication/screens/onBoarding/widgets/onboarding_page.dart';
import 'package:androidpractice/features/authentication/screens/onBoarding/widgets/onboarding_skip.dart';
import 'package:androidpractice/utils/constants/sizes.dart';
import 'package:androidpractice/utils/constants/image_strings.dart';
import 'package:androidpractice/utils/constants/text_strings.dart';
import 'package:androidpractice/utils/device/device_utility.dart';
import 'package:androidpractice/utils/helpers/helper_functions.dart';
import 'package:androidpractice/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  final OnBoardingController _controller = Get.put(OnBoardingController());

  @override
  void dispose() {
    Get.delete<OnBoardingController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          //   horizontal scrollable page
          PageView(
            controller: _controller.pageController,
            onPageChanged: _controller.updatePageIndicator,
            children: const [
              onBoardingPage(
                  image: TImages.onBoardingImage1,
                  title: TTexts.onBoardingTitle1,
                  subTitle: TTexts.onBoardingSubTitle1),
              onBoardingPage(
                  image: TImages.onBoardingImage2,
                  title: TTexts.onBoardingTitle2,
                  subTitle: TTexts.onBoardingSubTitle2),
              onBoardingPage(
                  image: TImages.onBoardingImage3,
                  title: TTexts.onBoardingTitle3,
                  subTitle: TTexts.onBoardingSubTitle3),
            ],
          ),
          // Skip Button
          OnBoardingSkip(onPressed: _controller.skipPage),

          // Dot navigation SmoothPageIndicator
          OnBoardingDotNavigation(
            controller: _controller.pageController,
            onDotClicked: _controller.dotNavigationClick,
          ),
          // Circular Button
          OnBoardingNextButton(controller: _controller)
        ],
      ),
    );
  }
}

class OnBoardingNextButton extends StatelessWidget {
  const OnBoardingNextButton({
    super.key,
    required OnBoardingController controller,
  }) : _controller = controller;

  final OnBoardingController _controller;

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Positioned(
        right: TSizes.spacingMd,
        bottom: TDeviceUtils.getBottomNavigationBarHeight(),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
              shape: const CircleBorder(),
              padding: const EdgeInsets.all(TSizes.spacingLg),
              backgroundColor: dark ? TColors.primaryColor : TColors.black),
          onPressed: _controller.nextPage,
          child: const Icon(Iconsax.arrow_right_3),
        ));
  }
}
