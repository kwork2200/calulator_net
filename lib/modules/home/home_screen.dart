import 'package:calulator_net_app/modules/home/model/calculator_item_model.dart';
import 'package:calulator_net_app/modules/home/widget/custome_calculator_card.dart';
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
import 'home_controller.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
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
      body: Obx(() => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(begin: -8, end: 8),
              duration: const Duration(seconds: 2),
              curve: Curves.easeInOut,
              builder: (context, value, child) {
                return Transform.translate(
                  offset: Offset(0, value),
                  child: child,
                );
              },
              child: Container(
                height: 200.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage(AppImages.calculatorNetImage), fit: BoxFit.fill),
                ),
              ),
            ).animate(delay: 900.ms).slideY(begin: .5).fade(),
            Spacing.height(25),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonText(
                    text: AppTexts.chooseCalculator,
                    fontSize: AppFontSize.font20,
                    fontWeight: AppFontWeights.bold,
                    color: AppColors.primaryColor,
                  ),
                  CommonText(
                    text: AppTexts.fastAccurateCalculations,
                    fontSize: AppFontSize.font14,
                    fontWeight: AppFontWeights.semiBold,
                    color: Colors.grey,
                  ),
                ],).animate().fade().slideY(begin: -.3),
            ),
            Spacing.height(25),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium),
                itemCount: controller.calculatorList.length,
                separatorBuilder: (_, __) => SizedBox(height: AppDimensions.spacingLarge),
                itemBuilder: (context, index) {

                  final CalculatorItemModel item = controller.calculatorList[index];

                  return CustomCalculatorCard(item: item, onTap: () => controller.onCalculatorTap(item),).animate(delay: (150 * index).ms).fade().slideX(begin: .3);

                },
              ),
            ),

          ],
        ),
      ),
    );
  }
}

