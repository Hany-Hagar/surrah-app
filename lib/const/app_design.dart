import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppDesign {
  // Radius & sizes
  static double get radius => 12.r;
  static double get padding => 12.r;
  static double get gapping => 10.r;
  static double get controlHeight => 52.h;

  // Shadow
  static List<BoxShadow> get boxShadow => [
    BoxShadow(
      blurRadius: 12.r,
      offset: Offset(0, 4.h),
      color: Colors.black.withAlpha(20),
    ),
  ];

  // Lotties
  static const String emptyLottie = "assets/lotties/Finance.json";
  static const String failureLottie = "assets/lotties/Questioning.json";
}
