import 'package:calulator_net_app/modules/bmi_calculator/widget/common/bmi_common_card.dart';
import 'package:calulator_net_app/utils/app_font_size.dart';
import 'package:calulator_net_app/utils/app_font_weights.dart';
import 'package:calulator_net_app/utils/app_texts.dart';
import 'package:calulator_net_app/widgets/common/common_text.dart';
import 'package:calulator_net_app/widgets/components/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:calulator_net_app/modules/bmi_calculator/bmi_calculator_controller.dart';
import 'package:calulator_net_app/modules/bmi_calculator/bmi_gauge_painter.dart';
import 'package:calulator_net_app/utils/app_colors.dart';

class BmiResultCardWidget extends GetView<BmiCalculatorController> {
  const BmiResultCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final bmi = controller.bmiValue.value;
      final category = controller.bmiCategory.value;

      return BMICommonContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 12.w),
              decoration: BoxDecoration(
                color: AppColors.primaryColor,
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: CommonText(
                text : AppTexts.result,
                  color: AppColors.whiteColor,
                  fontWeight: AppFontWeights.bold,
                  fontSize: AppFontSize.font16,
              ),
            ),
            Spacing.height(12),
            RichText(
              text: TextSpan(
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: AppFontSize.font16,
                  fontWeight: AppFontWeights.heavy,
                ),
                children: [
                  TextSpan(text: 'BMI = ${bmi.toStringAsFixed(1)} kg/m²   '),
                  TextSpan(
                    text: '($category)',
                    style: TextStyle(
                      color: _isThinnessCategory(category) ? Colors.red : AppColors.primaryColor,
                      fontWeight: AppFontWeights.extraBold,
                      fontSize: AppFontSize.font16,
                    ),
                  ),
                ],
              ),
            ),
            Spacing.height(16),
            Center(
              child: SizedBox(
                width: 260.w,
                height: 130.h,
                child: CustomPaint(painter: BmiGaugePainter(bmi: bmi)),
              ),
            ),
            Center(
              child: CommonText(
                text : 'BMI = ${bmi.toStringAsFixed(1)}',
                  fontWeight: FontWeight.w700,
                fontSize: AppFontSize.font16,
                color: AppColors.blackColor,
              ),
            ),
            Spacing.height(18),
            _statRow('Healthy BMI range', controller.healthyBmiRangeText.value),
            _statRow(
              'Healthy weight for the height',
              controller.healthyWeightRange.value,
            ),
            if (controller.weightGainText.value.isNotEmpty)
              _statRow('', controller.weightGainText.value),
            _statRow('BMI Prime', _formatValue(controller.bmiPrime.value, 2)),
            _statRow(
              'Ponderal Index',
              '${_formatValue(controller.ponderalIndex.value, 1)} kg/m³',
            ),
          ],
        ),
      );
    });
  }

  Widget _statRow(String label, String value) {
    return Padding(
      padding:EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonText(text : '•  ', fontSize: AppFontSize.fontSmall,fontWeight: AppFontWeights.medium,color: AppColors.blackColor),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: TextStyle(color: AppColors.black87, fontSize: AppFontSize.fontSmall),
                children: [
                  TextSpan(text: '$label: '),
                  TextSpan(
                    text: value,
                    style: TextStyle(color: AppColors.blackColor, fontSize: AppFontSize.font14,fontWeight: AppFontWeights.bold),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  bool _isThinnessCategory(String category) {
    return category == 'Severe Thinness' ||
        category == 'Moderate Thinness' ||
        category == 'Mild Thinness';
  }

  String _formatValue(double value, int decimalPlaces) {
    if (value == 0) return '0';
    // Check if value is a whole number
    if (value == value.truncateToDouble()) {
      return value.toStringAsFixed(0);
    }
    return value.toStringAsFixed(decimalPlaces);
  }
}
