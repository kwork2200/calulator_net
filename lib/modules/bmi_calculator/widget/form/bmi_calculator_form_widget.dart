import 'package:calulator_net_app/modules/bmi_calculator/bmi_calculator_controller.dart';
import 'package:calulator_net_app/modules/bmi_calculator/widget/form/bmi_result_card_widget.dart';
import 'package:calulator_net_app/utils/app_constants.dart';
import 'package:calulator_net_app/widgets/common/common_card.dart';
import 'package:calulator_net_app/utils/app_colors.dart';
import 'package:calulator_net_app/utils/app_dimensions.dart';
import 'package:calulator_net_app/utils/app_font_size.dart';
import 'package:calulator_net_app/utils/app_font_weights.dart';
import 'package:calulator_net_app/utils/app_texts.dart';
import 'package:calulator_net_app/widgets/common/common_button.dart';
import 'package:calulator_net_app/widgets/common/common_text.dart';
import 'package:calulator_net_app/widgets/common/common_text_field.dart';
import 'package:calulator_net_app/widgets/components/spacing_widget.dart';
import 'package:calulator_net_app/widgets/components/suffix_label_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BmiCalculatorFormWidget extends GetView<BmiCalculatorController> {
  const BmiCalculatorFormWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Spacing.height(10),
              _buildUnitTabs(),
              Spacing.height(AppConstants.isWeb ? 22 : 16),
              _labeledWithTextField(
                label: AppTexts.age,
                trailing:AppTexts.ageRange,
                child: CommonTextField(
                  controller: controller.ageController,
                  keyboardType: TextInputType.number,
                  hintText:AppTexts.selectAge,
                  filled: false,
                ),
              ),
              Spacing.height(AppConstants.isWeb ? 18 : 14),
              _buildGenderSelector(),
              Spacing.height(AppConstants.isWeb ? 18 : 8),
              Obx(() {
                switch (controller.unitSystem.value) {
                  case BmiUnitSystem.us:
                    return _buildUsUnitsFields();
                  case BmiUnitSystem.metric:
                    return _buildMetricUnitsFields();
                  case BmiUnitSystem.other:
                    return _buildOtherFields();
                }
              }),
              Spacing.height(18),
              _buildActionButtons(),
            ],
          ),
        ),
        Spacing.height(AppDimensions.spacingLarge),
        Obx(
          () => controller.hasResult.value
              ? const BmiResultCardWidget()
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  Widget _buildUnitTabs() {
    return Obx(() {
      final selected = controller.unitSystem.value;

      Widget tab(String label, BmiUnitSystem system) {
        final isSelected = selected == system;
        return Expanded(
          child: GestureDetector(
            onTap: () => controller.changeUnitSystem(system),
            child: Container(
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(vertical: 8.h),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primaryColor : AppColors.grey300,
                borderRadius: BorderRadius.circular(4.r),
              ),
              child: CommonText(
                text: label,
                textAlign: TextAlign.center,
                color: isSelected ? AppColors.whiteColor : AppColors.grey700,
                fontWeight: FontWeight.w600,
                fontSize: AppConstants.isWeb ? 6 : AppFontSize.fontSmall,
              ),
            ),
          ),
        );
      }

      return Row(
        children: [
          tab(AppTexts.usUnits, BmiUnitSystem.us),
          Spacing.width(8),
          tab(AppTexts.metricUnits, BmiUnitSystem.metric),
          Spacing.width(8),
          tab(AppTexts.otherUnits, BmiUnitSystem.other),        ],
      );
    });
  }

  Widget _buildGenderSelector() {
    return Obx(
      () => Row(
        children: [
          SizedBox(
            width: 90.w,
            child: CommonText(
              text: AppTexts.gender,
              fontWeight: AppFontWeights.extraBold,
              color: AppColors.primaryColor,
              fontSize: AppConstants.isWeb ? 5 : AppFontSize.font14,
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Radio<BmiGender>(
                  value: BmiGender.male,
                  groupValue: controller.gender.value,
                  activeColor: AppColors.primaryColor,
                  onChanged: (v) => controller.changeGender(v!),
                ),
                CommonText(
                  text: AppTexts.male,
                  fontWeight: AppFontWeights.normal,
                  color: AppColors.blackColor,
                  fontSize: AppConstants.isWeb ? 5 : AppFontSize.font14,
                ),
                Spacing.width(12),
                Radio<BmiGender>(
                  value: BmiGender.female,
                  groupValue: controller.gender.value,
                  activeColor: AppColors.primaryColor,
                  onChanged: (v) => controller.changeGender(v!),
                ),
                CommonText(
                  text: AppTexts.female,
                  fontWeight: AppFontWeights.normal,
                  color: AppColors.blackColor,
                  fontSize: AppConstants.isWeb ? 5 : AppFontSize.font14,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: CommonButton(
            text:AppTexts.calculate,
            onPressed: controller.calculate,
            height: AppConstants.isWeb ? 45 :40.h,
            backgroundColor: AppColors.primaryColor,
            textColor: AppColors.whiteColor,
            leftIcon: Icon(
              Icons.arrow_drop_down_circle,
              color: AppColors.whiteColor,
              size: AppConstants.isWeb ? 24 :AppDimensions.iconMedium,
            ),
          ),
        ),
        Spacing.width(AppConstants.isWeb ? 5 : 12),
        Expanded(
          child: CommonButton(
            text: AppTexts.clear,
            onPressed: controller.clear,
            height: AppConstants.isWeb ? 45 : 40.h,
            backgroundColor: AppColors.whiteColor,
            borderColor: AppColors.primaryColor,
            textColor: AppColors.primaryColor,
          ),
        ),
      ],
    );
  }

  Widget _buildUsUnitsFields() {
    return Column(
      children: [
        _labeledWithTextField(
          label: AppTexts.height,
          child: Row(
            children: [
              Expanded(
                child: CommonTextField(
                  controller: controller.feetController,
                  keyboardType: TextInputType.number,
                  hintText: AppTexts.heightHint,
                  filled: false,
                  suffixIcon: SuffixLabelWidget(text: AppTexts.feet),
                ),
              ),
              Spacing.width(8),
              Expanded(
                child: CommonTextField(
                  controller: controller.inchController,
                  keyboardType: TextInputType.number,
                  filled: false,
                  hintText: AppTexts.inchHint,
                  suffixIcon: SuffixLabelWidget(text: AppTexts.inches),
                ),
              ),
            ],
          ),
        ),
        Spacing.height(14),
        _labeledWithTextField(
          label:AppTexts.weight,
          child: CommonTextField(
            controller: controller.lbsController,
            keyboardType: TextInputType.number,
            hintText:AppTexts.weightHint,
            filled: false,
            suffixIcon: SuffixLabelWidget(text: AppTexts.pounds),
          ),
        ),
      ],
    );
  }

  Widget _buildMetricUnitsFields() {
    return Column(
      children: [
        _labeledWithTextField(
          label: AppTexts.height,
          child: CommonTextField(
            controller: controller.cmController,
            keyboardType: TextInputType.number,
            hintText: AppTexts.heightHint,
            filled: false,
            suffixIcon: SuffixLabelWidget(text: AppTexts.cm),
          ),
        ),
        Spacing.height(14),
        _labeledWithTextField(
          label: AppTexts.weight,
          child: CommonTextField(
            controller: controller.kgController,
            keyboardType: TextInputType.number,
            filled: false,
            hintText: AppTexts.weightHint,
            suffixIcon: SuffixLabelWidget(text: AppTexts.kg),
          ),
        ),
      ],
    );
  }

  Widget _buildOtherFields() {
    return Column(
      children: [
        _labeledWithTextField(
          label: AppTexts.height,
          child: CommonTextField(
            controller: controller.otherHeightController,
            keyboardType: TextInputType.number,
            hintText: AppTexts.heightHint,
            filled: false,
            suffixIcon: SuffixLabelWidget(text: AppTexts.cm),
          ),
        ),
        Spacing.height(14),
        _labeledWithTextField(
          label: AppTexts.weight,
          child: CommonTextField(
            controller: controller.otherWeightController,
            keyboardType: TextInputType.number,
            hintText: AppTexts.weightHint,
            filled: false,
            suffixIcon: SuffixLabelWidget(text: AppTexts.kg),
          ),
        ),
      ],
    );
  }

  Widget _labeledWithTextField({
    required String label,
    required Widget child,
    String? trailing,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CommonText(
              text: label,
              fontWeight: AppFontWeights.extraBold,
              color: AppColors.primaryColor,
              fontSize: AppConstants.isWeb ? 5 : AppFontSize.font14,
            ),
            if (trailing != null) ...[
              Spacing.width(AppConstants.isWeb ? 3 : 8),
              CommonText(
                text: "($trailing)",
                fontSize: AppConstants.isWeb ? 4 : AppFontSize.fontSmall,
                color: AppColors.black87,
                fontWeight: AppFontWeights.medium,
              ),
            ],
          ],
        ),
        Spacing.height(AppConstants.isWeb ? 8 : 6),
        child,
      ],
    );
  }
}
