import 'package:calulator_net_app/modules/loan_calculator/loan_calculator_controller.dart';
import 'package:calulator_net_app/utils/app_constants.dart';
import 'package:calulator_net_app/widgets/components/suffix_label_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:calulator_net_app/modules/loan_calculator/widget/common/loan_result_card.dart';
import 'package:calulator_net_app/utils/app_colors.dart';
import 'package:calulator_net_app/utils/app_dimensions.dart';
import 'package:calulator_net_app/utils/app_font_size.dart';
import 'package:calulator_net_app/utils/app_font_weights.dart';
import 'package:calulator_net_app/utils/app_texts.dart';
import 'package:calulator_net_app/widgets/common/common_button.dart';
import 'package:calulator_net_app/widgets/common/common_card.dart';
import 'package:calulator_net_app/widgets/common/common_dropdown.dart';
import 'package:calulator_net_app/widgets/common/common_text.dart';
import 'package:calulator_net_app/widgets/common/common_text_field.dart';
import 'package:calulator_net_app/widgets/common/common_title_text.dart';
import 'package:calulator_net_app/widgets/components/spacing_widget.dart';

class BondFormWidget extends StatelessWidget {
  const BondFormWidget({super.key, required this.controller});

  final LoanCalculatorController controller;

  @override
  Widget build(BuildContext context) {
    return CommonCard(
      child: Obx(
            () => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonTitleText(titleText: AppTexts.bondTitle),
            Spacing.height(AppDimensions.spacingLarge),
            _buildLabel(AppTexts.predeterminedDueAmount),
            CommonTextField(
              controller: controller.bondAmountCtrl,
              keyboardType:
              const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
              ],
              prefixIcon:Icon(Icons.currency_rupee, size: 18.sp),
            ),
            Spacing.height(AppDimensions.spacingLarge),
            _buildLabel(AppTexts.loanTerm),
            Row(
              children: [
                Expanded(
                  child: CommonTextField(
                    controller: controller.bondYearsCtrl,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                    hintText: AppTexts.yearsHint,
                    suffixIcon:
                    SuffixLabelWidget(text: AppTexts.yearsHint),
                  ),
                ),
                Spacing.width(16),
                Expanded(
                  child: CommonTextField(
                    controller: controller.bondMonthsCtrl,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                    hintText: AppTexts.monthsHint,
                    suffixIcon:
                    SuffixLabelWidget(text: AppTexts.monthsHint),
                  ),
                ),
              ],
            ),
            Spacing.height(AppDimensions.spacingLarge),
            _buildLabel("${AppTexts.interestRate} (%)"),
            CommonTextField(
              controller: controller.bondRateCtrl,
              keyboardType:
              const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
              ],
              suffixIcon: Icon(Icons.percent, size: 18.sp),
            ),
            Spacing.height(AppDimensions.spacingLarge),
            _buildLabel(AppTexts.compound),
            CommonDropdown(
              value: controller.bondCompound.value,
              items: controller.compoundOptions,
              onChanged: (value) =>
              controller.bondCompound.value = value!,
            ),
            Spacing.height(AppDimensions.spacingXLarge),
            Row(
              children: [
                Expanded(
                  child: CommonButton(
                    text: AppTexts.calculate,
                    onPressed: controller.calculateBond,
                  ),
                ),
                SizedBox(width: AppDimensions.spacingMedium),
                Expanded(
                  child: CommonButton(
                    text: AppTexts.clear,
                    onPressed: controller.clearBond,
                    backgroundColor: Colors.transparent,
                    borderColor: AppColors.primaryColor,
                    textColor: AppColors.primaryColor,
                  ),
                ),
              ],
            ),
            if (controller.bondShowResult.value) ...[
              Spacing.height(AppDimensions.spacingXLarge),
              CommonResultCard(
                principal: controller.bondAmountReceived.value,
                interest: controller.bondTotalInterest.value,
                rows: [
                  ResultRow(
                    label: AppTexts.amountReceivedAtStart,
                    value: AppConstants.currency(controller.bondAmountReceived.value),
                  ),
                  ResultRow(
                    label: AppTexts.totalInterest,
                    value: AppConstants.currency(controller.bondTotalInterest.value),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: CommonText(
        text: text,
        fontSize: AppFontSize.font14,
        fontWeight: AppFontWeights.semiBold,
        color: AppColors.blackColor,
      ),
    );
  }
}