import 'package:calulator_net_app/modules/home/model/calculator_item_model.dart';
import 'package:calulator_net_app/modules/home/widget/custome_calculator_card.dart';
import 'package:calulator_net_app/utils/app_colors.dart';
import 'package:calulator_net_app/utils/app_constants.dart';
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
import 'home_controller.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  static const double _webBreakpoint = 700;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppConstants.isWeb ? null : AppBar(
        backgroundColor: AppColors.primaryColor,
        elevation: 0,
        centerTitle: true,
        title: CommonText(
          text: AppTexts.calculators,
          fontSize: AppFontSize.font20,
          fontWeight: AppFontWeights.semiBold,
          color: AppColors.whiteColor,
        ).animate().fade().slideY(begin: -.3),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final bool isWebLayout =
              AppConstants.isWeb && constraints.maxWidth >= _webBreakpoint;

          return Obx(() {
            return isWebLayout
                ? _buildWebContent(context)
                : _buildMobileContent(context);
          });
        },
      ),
    );
  }

  Widget _buildMobileContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildBanner(height: 200.h),
        Spacing.height(25),
        _buildHeader(),
        Spacing.height(25),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium),
            itemCount: controller.calculatorList.length,
            separatorBuilder: (_, __) => SizedBox(height: AppDimensions.spacingLarge),
            itemBuilder: (context, index) {
              final item = controller.calculatorList[index];

              return CustomCalculatorCard(item: item, onTap: () => controller.onCalculatorTap(item),).animate(delay: (150 * index).ms).fade().slideX(begin: .3);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildWebContent(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 10.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            Spacing.height(10),
            _buildBanner(height: 330),
            Spacing.height(40),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.calculatorList.length,
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 35,
                mainAxisSpacing: 36,
                childAspectRatio: 7,
              ),
              itemBuilder: (context, index) {
                final item = controller.calculatorList[index];

                return CustomCalculatorCard(item: item, onTap: () => controller.onCalculatorTap(item));
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBanner({required double height}) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: -8, end: 8),
      duration: const Duration(seconds: 2),
      curve: Curves.easeInOut,
      builder: (context, value, child) {
        return Transform.translate(offset: Offset(0, value), child: child);
      },
      child: Container(
        height: height,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(
            image: AssetImage(AppImages.calculatorNetImage),
            fit: AppConstants.isWeb ? BoxFit.fill : BoxFit.cover,
          ),
        ),
      ),
    ).animate(delay: 900.ms).slideY(begin: .5).fade();
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppConstants.isWeb ? 0 : AppDimensions.paddingMedium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonText(
            text: AppTexts.chooseCalculator,
            fontSize: AppConstants.isWeb ? 10 : AppFontSize.font20,
            fontWeight: AppFontWeights.bold,
            color: AppColors.primaryColor,
          ),
          CommonText(
            text: AppTexts.fastAccurateCalculations,
            fontSize: AppConstants.isWeb ? 6 : AppFontSize.font14,
            fontWeight: AppFontWeights.semiBold,
            color: Colors.grey,
          ),
        ],
      ).animate().fade().slideY(begin: -.3),
    );
  }
}
