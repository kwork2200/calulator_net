import 'package:calulator_net_app/utils/app_colors.dart';
import 'package:calulator_net_app/utils/app_dimensions.dart';
import 'package:calulator_net_app/utils/app_font_size.dart';
import 'package:calulator_net_app/utils/app_font_weights.dart';
import 'package:calulator_net_app/utils/app_images.dart';
import 'package:calulator_net_app/utils/app_texts.dart';
import 'package:calulator_net_app/widgets/common/common_text.dart';
import 'package:calulator_net_app/widgets/components/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'splash_controller.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xff0B6E4F), Color(0xff118B65)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 22.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(AppDimensions.paddingLarge),
                    decoration: BoxDecoration(
                      color: AppColors.whiteColor,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(.20),
                          blurRadius: 20,
                          offset: Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Icon(Icons.calculate_rounded, size: AppDimensions.iconXXLarge, color: AppColors.primaryColor),
                  ).animate().scale(
                    duration: 700.ms, curve: Curves.easeOutBack).fade(),
                  Spacing.height(25),
                  CommonText(
                    text: AppTexts.calculatorPro,
                    fontSize: AppFontSize.fontXLarge26,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.whiteColor,
                    letterSpacing: .5,
                  ).animate(delay: 300.ms).fade().slideY(begin: .3),
                  Spacing.height(AppDimensions.spacingSmall),
                  CommonText(
                    text: AppTexts.appTagLine,
                    fontSize: AppFontSize.font14,
                    fontWeight: AppFontWeights.normal,
                    color: AppColors.whiteColor.withValues(alpha: .9),
                    fontStyle: FontStyle.italic,
                  ).animate(delay: 500.ms).fade(),
                  Spacing.height(8),
                  CommonText(
                    text: AppTexts.appDescription,
                    fontSize: AppFontSize.fontSmall,
                    fontWeight: AppFontWeights.normal,
                    textAlign: TextAlign.center,
                    fontStyle: FontStyle.italic,
                    softWrap: true,
                    color: AppColors.whiteColor.withValues(alpha: .85),
                  ).animate(delay: 700.ms).fade(),
                  Spacing.height(10),
                  // TweenAnimationBuilder<double>(
                  //   tween: Tween(begin: -8, end: 8),
                  //   duration: const Duration(seconds: 2),
                  //   curve: Curves.easeInOut,
                  //   builder: (context, value, child) {
                  //     return Transform.translate(
                  //       offset: Offset(0, value),
                  //       child: child,
                  //     );
                  //   },
                  //   child: Container(
                  //     height: 260.h,
                  //     width: double.infinity,
                  //     decoration: BoxDecoration(
                  //       image: DecorationImage(image: AssetImage(AppImages.calculatorNetImage), fit: BoxFit.contain),
                  //     ),
                  //   ),
                  // ).animate(delay: 900.ms).slideY(begin: .5).fade(),
                  Spacing.height(25),
                  const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.whiteColor)).animate().fade(),
                  Spacing.height(20),
                  CommonText(
                    text: "Powered by Maple Tech",
                    fontSize: AppFontSize.fontSmall,
                    fontWeight: AppFontWeights.normal,
                    color: AppColors.whiteColor.withValues(alpha: .75),
                  ).animate(delay: 1200.ms).fade(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}