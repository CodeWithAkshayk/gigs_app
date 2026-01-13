import 'package:ezgigs/core/constant/app_colors.dart';
import 'package:flutter/material.dart';

class AppTextStyles {
  static const TextStyle headingBold = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    fontFamily: "Jost",
    color: Colors.black,
  );
  static const TextStyle regularbodytext = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    fontFamily: "Jost",
    color: Colors.black,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 14,
    color: AppColors.textSecondary,
    fontFamily: "Jost",
  );
  static const TextStyle buttonLabel = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    fontFamily: "Jost",
    color: Colors.white,
  );
}
