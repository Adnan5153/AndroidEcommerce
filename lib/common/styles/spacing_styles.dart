import 'package:flutter/material.dart';

import '../../utils/constants/sizes.dart';

class TSpacingStyle{
  static const EdgeInsetsGeometry paddingWithAppBarHeight = EdgeInsets.only(
    top: TSizes.appBarHeight,
    left: TSizes.spacingMd,
    bottom: TSizes.spacingMd,
    right: TSizes.spacingMd,
  );
}