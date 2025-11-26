import 'dart:math';

import 'package:flutter/material.dart';

class SizeUtils {
  static double horizontalPadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return max(16, width * 0.05);
  }

  static double verticalPadding(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return max(12, height * 0.02);
  }

  static Widget vSpaceSmall() => const SizedBox(height: 8);
  static Widget vSpaceMedium() => const SizedBox(height: 16);
  static Widget vSpaceLarge() => const SizedBox(height: 24);
}
