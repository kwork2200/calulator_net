import 'package:calulator_net_app/utils/app_colors.dart';
import 'package:calulator_net_app/utils/app_dimensions.dart';
import 'package:calulator_net_app/utils/app_font_size.dart';
import 'package:calulator_net_app/utils/app_texts.dart';
import 'package:calulator_net_app/widgets/common/common_text.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AppConstants {
  static bool get isWeb => kIsWeb;

  static void showCommonSnackBar({required String message, bool isError = false}) {
    Get.snackbar(
      AppTexts.appTitle,
      message, titleText: CommonText(
        text: AppTexts.appTitle,
        color: AppColors.whiteColor,
        fontWeight: FontWeight.bold,
        fontSize: AppFontSize.font16,
        fontStyle: FontStyle.italic,
      ),
      messageText: CommonText(
        text: message,
        color: AppColors.whiteColor,
        fontSize: AppFontSize.font14,
      ),
      backgroundColor: isError ? AppColors.redAccentColor : AppColors.primaryColor,
      snackPosition: SnackPosition.BOTTOM,
      margin: EdgeInsets.only(bottom: 30.h, left: 16.w, right: 16.w),
      duration: const Duration(seconds: 2),
      borderRadius: AppDimensions.radiusSmall - 4.r,
      animationDuration: const Duration(milliseconds: 500),
      forwardAnimationCurve: Curves.easeOutBack,
      reverseAnimationCurve: Curves.easeInBack,
    );
  }

  static String currency(double value, {String symbol = '\$'}) {
    final isNegative = value < 0;
    final v = value.abs();
    final parts = v.toStringAsFixed(2).split('.');
    final wholeDigits = parts[0];

    final buffer = StringBuffer();
    for (int i = 0; i < wholeDigits.length; i++) {
      if (i != 0 && (wholeDigits.length - i) % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(wholeDigits[i]);
    }

    return "${isNegative ? '-' : ''}$symbol$buffer.${parts[1]}";
  }

  static const String _calculatorBaseUrl = "https://www.calculator.net/";

  static String getCalculatorUrl(String calculatorPath) {
    return "$_calculatorBaseUrl$calculatorPath";
  }
}
