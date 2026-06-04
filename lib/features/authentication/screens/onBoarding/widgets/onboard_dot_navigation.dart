import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/device/device_utility.dart';
import '../../../../../utils/helpers/helper_functions.dart';
import '../../../controllers/onboarding_controller.dart';

class OnBoardingDotNavigation extends StatelessWidget {
  const OnBoardingDotNavigation({
    super.key,
    required this.controller,
    required this.onDotClicked,
  });

  final PageController controller;
  final ValueChanged<int> onDotClicked;

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);

    return Positioned(
      bottom: TDeviceUtils.getBottomNavigationBarHeight() + 25,
      left: TSizes.spacingMd,
      child: SmoothPageIndicator(
        controller: controller,
        count: OnBoardingController.pagesCount,
        effect: ExpandingDotsEffect(
          activeDotColor: dark ? TColors.errorColor : TColors.textPrimary,
          dotHeight: 6,
        ),
        onDotClicked: onDotClicked,
      ),
    );
  }
}