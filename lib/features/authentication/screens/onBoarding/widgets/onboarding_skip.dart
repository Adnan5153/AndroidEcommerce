import 'package:flutter/material.dart';

import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/device/device_utility.dart';

class OnBoardingSkip extends StatelessWidget {
  const OnBoardingSkip({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: TDeviceUtils.getStatusBarHeight() + TSizes.spacingSm,
      right: TSizes.spacingMd,
      child: TextButton(
        onPressed: onPressed,
        child: const Text('Skip'),
      ),
    );
  }
}
