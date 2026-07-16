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
import '../../utils/app_constants.dart'; // AppConstants.isWeb ke liye
import 'splash_controller.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  static const double _webBreakpoint = 700;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xff0B6E4F), Color(0xff118B65)],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final bool isWebLayout = AppConstants.isWeb && constraints.maxWidth >= _webBreakpoint;

              return Center(
                child: isWebLayout ? _buildWebContent(context) : _buildMobileContent(context),
              );
            },
          ),
        ),
      ),
    );
  }
  Widget _buildMobileContent(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 22.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildLogo(iconSize: AppDimensions.iconXXLarge, padding: AppDimensions.paddingLarge),
          Spacing.height(25),
          _buildTitle(fontSize: AppFontSize.fontXLarge26),
          Spacing.height(AppDimensions.spacingSmall),
          _buildTagLine(fontSize: AppFontSize.font14),
          Spacing.height(8),
          _buildDescription(textAlign: TextAlign.center,fontSize:AppFontSize.fontSmall),
          Spacing.height(10),
          Spacing.height(25),
          _buildLoader(),
          Spacing.height(20),
          _buildFooter(fontSize: AppFontSize.fontSmall),
        ],
      ),
    );
  }

  Widget _buildWebContent(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 60.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildLogo(iconSize: 90, padding: 20),
          Spacing.height(28),
          _buildTitle(fontSize: 16),
          _buildTagLine(fontSize: 12),
          Spacing.height(10),
          _buildDescription(textAlign: TextAlign.center,fontSize: 6),
          Spacing.height(28),
          _buildLoader(),
          Spacing.height(25),
          _buildFooter(fontSize: 6),
        ],
      ),
    );
  }

  Widget _buildLogo({required double iconSize, required double padding}) {
    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.20),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Icon(Icons.calculate_rounded, size: iconSize, color: AppColors.primaryColor),
    ).animate().scale(duration: 700.ms, curve: Curves.easeOutBack).fade();
  }

  Widget _buildTitle({required double fontSize}) {
    return CommonText(
      text: AppTexts.calculatorPro,
      fontSize: fontSize,
      fontWeight: AppFontWeights.bold,
      color: AppColors.whiteColor,
      letterSpacing: .5,
    ).animate(delay: 300.ms).fade().slideY(begin: .3);
  }

  Widget _buildTagLine({required double fontSize}) {
    return CommonText(
      text: AppTexts.appTagLine,
      fontSize: fontSize,
      fontWeight: AppFontWeights.normal,
      color: AppColors.whiteColor.withValues(alpha: .9),
      fontStyle: FontStyle.italic,
    ).animate(delay: 500.ms).fade();
  }

  Widget _buildDescription({required TextAlign textAlign, double? maxWidth,required double fontSize}) {
    final text = CommonText(
      text: AppTexts.appDescription,
      fontSize: fontSize,
      fontWeight: AppFontWeights.normal,
      textAlign: textAlign,
      fontStyle: FontStyle.italic,
      softWrap: true,
      color: AppColors.whiteColor.withValues(alpha: .85),
    ).animate(delay: 700.ms).fade();

    if (maxWidth == null) return text;
    return ConstrainedBox(constraints: BoxConstraints(maxWidth: maxWidth), child: text);
  }

  Widget _buildLoader() {
    return SizedBox(
      width: 26,
      height: 24,
      child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.whiteColor),
    ).animate().fade();
  }

  Widget _buildFooter({required double fontSize}) {
    return CommonText(
      text: "Powered by Maple Tech",
      fontSize: fontSize,
      fontWeight: AppFontWeights.normal,
      color: AppColors.whiteColor.withValues(alpha: .75),
    ).animate(delay: 1200.ms).fade();
  }
}