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

class DeferredFormWidget extends StatelessWidget {
  const DeferredFormWidget({super.key, required this.controller});

  final LoanCalculatorController controller;

  @override
  Widget build(BuildContext context) {
    return CommonCard(
      child: Obx(() => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonTitleText(titleText: AppTexts.deferredTitle),
            Spacing.height(AppDimensions.spacingLarge),
            _buildLabel(AppTexts.loanAmount),
            CommonTextField(
              controller: controller.deferredAmountCtrl,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
              ],
              prefixIcon: const Icon(Icons.currency_rupee, size: 18),
            ),
            Spacing.height(AppDimensions.spacingLarge),
            _buildLabel(AppTexts.loanTerm),
            Row(
              children: [
                Expanded(
                  child: CommonTextField(
                    controller: controller.deferredYearsCtrl,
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
                    controller: controller.deferredMonthsCtrl,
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
              controller: controller.deferredRateCtrl,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
              ],
              suffixIcon: Icon(Icons.percent, size: 18.sp),
            ),
            Spacing.height(AppDimensions.spacingLarge),
            _buildLabel(AppTexts.compound),
            CommonDropdown(
              value: controller.deferredCompound.value,
              items: controller.compoundOptions,
              onChanged: (value) =>
              controller.deferredCompound.value = value!,
            ),
            Spacing.height(AppDimensions.spacingXLarge),
            Row(
              children: [
                Expanded(
                  child: CommonButton(
                    text: AppTexts.calculate,
                    onPressed: controller.calculateDeferred,
                  ),
                ),
                SizedBox(width: AppDimensions.spacingMedium),
                Expanded(
                  child: CommonButton(
                    text: AppTexts.clear,
                    onPressed: controller.clearDeferred,
                    backgroundColor: Colors.transparent,
                    borderColor: AppColors.primaryColor,
                    textColor: AppColors.primaryColor,
                  ),
                ),
              ],
            ),
            if (controller.deferredShowResult.value) ...[
              Spacing.height(AppDimensions.spacingXLarge),
              CommonResultCard(
                principal: controller.deferredPrincipal.value,
                interest: controller.deferredTotalInterest.value,
                rows: [
                  ResultRow(
                    label: AppTexts.amountDueAtMaturity,
                    value: AppConstants.currency(controller.deferredAmountDue.value),
                  ),
                  ResultRow(
                    label: AppTexts.totalInterest,
                    value: AppConstants.currency(controller.deferredTotalInterest.value),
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