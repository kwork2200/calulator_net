import 'package:calulator_net_app/modules/loan_calculator/widget/loan_common_pie_chart.dart';
import 'package:calulator_net_app/modules/loan_calculator/widget/loan_common_section_card.dart';
import 'package:calulator_net_app/utils/app_colors.dart';
import 'package:calulator_net_app/utils/app_dimensions.dart';
import 'package:calulator_net_app/utils/app_font_size.dart';
import 'package:calulator_net_app/utils/app_font_weights.dart';
import 'package:calulator_net_app/utils/app_texts.dart';
import 'package:calulator_net_app/widgets/common/common_button.dart';
import 'package:calulator_net_app/widgets/common/common_dropdown.dart';
import 'package:calulator_net_app/widgets/common/common_text.dart';
import 'package:calulator_net_app/widgets/common/common_text_field.dart';
import 'package:calulator_net_app/utils/app_colors.dart';
import 'package:calulator_net_app/widgets/components/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'loan_calculator_controller.dart';

class LoanCalculatorScreen extends GetView<LoanCalculatorController> {
  const LoanCalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        elevation: 0,
        title: CommonText(
          text: AppTexts.loanCalculator,
          fontSize: AppFontSize.font18,
          fontWeight: AppFontWeights.bold,
          color: AppColors.whiteColor,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppDimensions.paddingMedium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonText(
                text: AppTexts.loanBreadcrumb,
                fontSize: AppFontSize.fontSmall,
                color: AppColors.grey600,
              ),
              Spacing.height(AppDimensions.spacingLarge),
              CommonText(
                text: AppTexts.loanCalculator,
                fontSize: AppFontSize.fontXLarge,
                fontWeight: AppFontWeights.bold,
                color: AppColors.blackColor,
                softWrap: true,
              ),
              Spacing.height(AppDimensions.spacingMedium),
              CommonText(
                text: AppTexts.loanIntro,
                fontSize: AppFontSize.font14,
                color: AppColors.grey700,
                softWrap: true,
                textHeight: 1.4,
              ),
              Spacing.height(AppDimensions.spacingMedium),
              _bulletPoint(AppTexts.loanType1),
              _bulletPoint(AppTexts.loanType2),
              _bulletPoint(AppTexts.loanType3),
              Spacing.height(AppDimensions.spacingXLarge),
              _hintBanner(),
              Spacing.height(AppDimensions.spacingXXLarge),

              // ---------------- 1) Amortized loan ----------------
              _sectionHeader(AppTexts.amortizedTitle),
              Spacing.height(AppDimensions.spacingSmall),
              CommonText(
                text: AppTexts.amortizedSubtitle,
                fontSize: AppFontSize.font14,
                color: AppColors.grey700,
                softWrap: true,
                textHeight: 1.4,
              ),
              Spacing.height(AppDimensions.spacingLarge),
              Obx(() => CommonSectionCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _fieldLabel(AppTexts.loanAmount),
                        _amountField(controller.amortizedAmountCtrl),
                        Spacing.height(AppDimensions.spacingLarge),
                        _fieldLabel(AppTexts.loanTerm),
                        _loanTermRow(
                          controller.amortizedYearsCtrl,
                          controller.amortizedMonthsCtrl,
                        ),
                        Spacing.height(AppDimensions.spacingLarge),
                        _fieldLabel("${AppTexts.interestRate} (%)"),
                        _rateField(controller.amortizedRateCtrl),
                        Spacing.height(AppDimensions.spacingLarge),
                        _fieldLabel(AppTexts.compound),
                        CommonDropdown(
                          value: controller.amortizedCompound.value,
                          items: controller.compoundOptions,
                          onChanged: (v) =>
                              controller.amortizedCompound.value = v!,
                        ),
                        Spacing.height(AppDimensions.spacingLarge),
                        _fieldLabel(AppTexts.payBack),
                        CommonDropdown(
                          value: controller.amortizedPayBack.value,
                          items: controller.payBackOptions,
                          onChanged: (v) =>
                              controller.amortizedPayBack.value = v!,
                        ),
                        Spacing.height(AppDimensions.spacingXLarge),
                        _actionRow(
                          onCalculate: controller.calculateAmortized,
                          onClear: controller.clearAmortized,
                        ),
                        if (controller.amortizedShowResult.value) ...[
                          Spacing.height(AppDimensions.spacingXLarge),
                          _resultCard(
                            rows: [
                              _ResultRow(
                                AppTexts.paymentEveryMonth,
                                _currency(controller.amortizedPayment.value),
                              ),
                              _ResultRow(
                                "${AppTexts.totalOfPayments} ${controller.amortizedNumPayments.value} ${AppTexts.paymentsLabel}",
                                _currency(controller.amortizedTotalPayments.value),
                              ),
                              _ResultRow(
                                AppTexts.totalInterest,
                                _currency(controller.amortizedTotalInterest.value),
                              ),
                            ],
                            principal: controller.amortizedPrincipal.value,
                            interest: controller.amortizedTotalInterest.value,
                          ),
                        ],
                      ],
                    ),
                  )),
              Spacing.height(AppDimensions.spacingXXLarge),

              // ---------------- 2) Deferred payment loan ----------------
              _sectionHeader(AppTexts.deferredTitle),
              Spacing.height(AppDimensions.spacingLarge),
              Obx(() => CommonSectionCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _fieldLabel(AppTexts.loanAmount),
                        _amountField(controller.deferredAmountCtrl),
                        Spacing.height(AppDimensions.spacingLarge),
                        _fieldLabel(AppTexts.loanTerm),
                        _loanTermRow(
                          controller.deferredYearsCtrl,
                          controller.deferredMonthsCtrl,
                        ),
                        Spacing.height(AppDimensions.spacingLarge),
                        _fieldLabel("${AppTexts.interestRate} (%)"),
                        _rateField(controller.deferredRateCtrl),
                        Spacing.height(AppDimensions.spacingLarge),
                        _fieldLabel(AppTexts.compound),
                        CommonDropdown(
                          value: controller.deferredCompound.value,
                          items: controller.compoundOptions,
                          onChanged: (v) =>
                              controller.deferredCompound.value = v!,
                        ),
                        Spacing.height(AppDimensions.spacingXLarge),
                        _actionRow(
                          onCalculate: controller.calculateDeferred,
                          onClear: controller.clearDeferred,
                        ),
                        if (controller.deferredShowResult.value) ...[
                          Spacing.height(AppDimensions.spacingXLarge),
                          _resultCard(
                            rows: [
                              _ResultRow(
                                AppTexts.amountDueAtMaturity,
                                _currency(controller.deferredAmountDue.value),
                              ),
                              _ResultRow(
                                AppTexts.totalInterest,
                                _currency(controller.deferredTotalInterest.value),
                              ),
                            ],
                            principal: controller.deferredPrincipal.value,
                            interest: controller.deferredTotalInterest.value,
                          ),
                        ],
                      ],
                    ),
                  )),
              Spacing.height(AppDimensions.spacingXXLarge),

              // ---------------- 3) Bond ----------------
              _sectionHeader(AppTexts.bondTitle),
              Spacing.height(AppDimensions.spacingLarge),
              Obx(() => CommonSectionCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _fieldLabel(AppTexts.predeterminedDueAmount),
                        _amountField(controller.bondAmountCtrl),
                        Spacing.height(AppDimensions.spacingLarge),
                        _fieldLabel(AppTexts.loanTerm),
                        _loanTermRow(
                          controller.bondYearsCtrl,
                          controller.bondMonthsCtrl,
                        ),
                        Spacing.height(AppDimensions.spacingLarge),
                        _fieldLabel("${AppTexts.interestRate} (%)"),
                        _rateField(controller.bondRateCtrl),
                        Spacing.height(AppDimensions.spacingLarge),
                        _fieldLabel(AppTexts.compound),
                        CommonDropdown(
                          value: controller.bondCompound.value,
                          items: controller.compoundOptions,
                          onChanged: (v) => controller.bondCompound.value = v!,
                        ),
                        Spacing.height(AppDimensions.spacingXLarge),
                        _actionRow(
                          onCalculate: controller.calculateBond,
                          onClear: controller.clearBond,
                        ),
                        if (controller.bondShowResult.value) ...[
                          Spacing.height(AppDimensions.spacingXLarge),
                          _resultCard(
                            rows: [
                              _ResultRow(
                                AppTexts.amountReceivedAtStart,
                                _currency(controller.bondAmountReceived.value),
                              ),
                              _ResultRow(
                                AppTexts.totalInterest,
                                _currency(controller.bondTotalInterest.value),
                              ),
                            ],
                            principal: controller.bondAmountReceived.value,
                            interest: controller.bondTotalInterest.value,
                          ),
                        ],
                      ],
                    ),
                  )),
              Spacing.height(AppDimensions.spacingXXLarge),

              // ---------------- Description sections ----------------
              _infoBlock(AppTexts.amortizedTitle, AppTexts.amortizedDescription),
              Spacing.height(AppDimensions.spacingXLarge),
              _infoBlock(AppTexts.deferredTitle, AppTexts.deferredDescription),
              Spacing.height(AppDimensions.spacingXLarge),
              _infoBlock(AppTexts.bondTitle, AppTexts.bondDescription),
              Spacing.height(AppDimensions.spacingXXLarge),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- Shared building blocks (common across all 3 sections) ----------------

  Widget _bulletPoint(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppDimensions.spacingSmall),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonText(
            text: "•  ",
            fontSize: AppFontSize.font14,
            color: AppColors.primaryColor,
          ),
          Expanded(
            child: CommonText(
              text: text,
              fontSize: AppFontSize.font14,
              color: AppColors.grey700,
              softWrap: true,
              textHeight: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _hintBanner() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingMedium,
        vertical: AppDimensions.spacingLarge,
      ),
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
      ),
      child: Row(
        children: [
          Icon(Icons.expand_more, color: AppColors.whiteColor, size: AppDimensions.iconMedium),
          SizedBox(width: AppDimensions.spacingMedium),
          Expanded(
            child: CommonText(
              text: AppTexts.modifyValuesHint,
              fontSize: AppFontSize.font14,
              fontWeight: AppFontWeights.medium,
              color: AppColors.whiteColor,
              softWrap: true,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return CommonText(
      text: title,
      fontSize: AppFontSize.font18,
      fontWeight: AppFontWeights.bold,
      color: AppColors.blackColor,
      softWrap: true,
      textHeight: 1.3,
    );
  }

  Widget _fieldLabel(String label) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppDimensions.spacingSmall),
      child: CommonText(
        text: label,
        fontSize: AppFontSize.font14,
        fontWeight: AppFontWeights.semiBold,
        color: AppColors.blackColor,
      ),
    );
  }

  Widget _amountField(TextEditingController ctrl) {
    return CommonTextField(
      controller: ctrl,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*'))],
      prefixIcon: const Icon(Icons.currency_rupee, size: 18),
    );
  }

  Widget _rateField(TextEditingController ctrl) {
    return CommonTextField(
      controller: ctrl,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*'))],
      suffixIcon: const Icon(Icons.percent, size: 18),
    );
  }

  Widget _loanTermRow(TextEditingController yearsCtrl, TextEditingController monthsCtrl) {
    return Row(
      children: [
        Expanded(
          child: CommonTextField(
            controller: yearsCtrl,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            hintText: AppTexts.years,
          ),
        ),
        SizedBox(width: AppDimensions.spacingMedium),
        CommonText(text: AppTexts.years, fontSize: AppFontSize.font14, color: AppColors.grey700),
        SizedBox(width: AppDimensions.spacingLarge),
        Expanded(
          child: CommonTextField(
            controller: monthsCtrl,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            hintText: AppTexts.months,
          ),
        ),
        SizedBox(width: AppDimensions.spacingMedium),
        CommonText(text: AppTexts.months, fontSize: AppFontSize.font14, color: AppColors.grey700),
      ],
    );
  }

  Widget _actionRow({required VoidCallback onCalculate, required VoidCallback onClear}) {
    return Row(
      children: [
        Expanded(
          child: CommonButton(
            text: AppTexts.calculate,
            onPressed: onCalculate,
            // leftIcon: Icons.arrow_forward,
          ),
        ),
        SizedBox(width: AppDimensions.spacingMedium),
        Expanded(
          child: CommonButton(
            text: AppTexts.clear,
            onPressed: onClear,
          ),
        ),
      ],
    );
  }

  Widget _resultCard({
    required List<_ResultRow> rows,
    required double principal,
    required double interest,
  }) {
    return CommonSectionCard(
      backgroundColor: AppColors.primaryColor.withOpacity(0.05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingSmall,
              vertical: AppDimensions.spacingSmall,
            ),
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.circular(AppDimensions.radiusSmall - 4.r),
            ),
            child: CommonText(
              text: AppTexts.results,
              fontSize: AppFontSize.font14,
              fontWeight: AppFontWeights.bold,
              color: AppColors.whiteColor,
            ),
          ),
          Spacing.height(AppDimensions.spacingLarge),
          ...rows.map(
            (r) => Padding(
              padding: EdgeInsets.only(bottom: AppDimensions.spacingSmall),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: CommonText(
                      text: r.label,
                      fontSize: AppFontSize.font14,
                      color: AppColors.grey700,
                      softWrap: true,
                    ),
                  ),
                  CommonText(
                    text: r.value,
                    fontSize: AppFontSize.font14,
                    fontWeight: AppFontWeights.semiBold,
                    color: AppColors.blackColor,
                  ),
                ],
              ),
            ),
          ),
          Spacing.height(AppDimensions.spacingMedium),
          CommonPieChart(principal: principal, interest: interest),
        ],
      ),
    );
  }

  Widget _infoBlock(String title, String description) {
    return Theme(
      data: ThemeData(dividerColor: Colors.transparent),
      child: ExpansionTile(
        tilePadding: EdgeInsets.zero,
        childrenPadding: EdgeInsets.only(bottom: AppDimensions.spacingMedium),
        title: CommonText(
          text: title,
          fontSize: AppFontSize.font16,
          fontWeight: AppFontWeights.semiBold,
          color: AppColors.blackColor,
          softWrap: true,
        ),
        children: [
          CommonText(
            text: description.trim(),
            fontSize: AppFontSize.font14,
            color: AppColors.grey700,
            softWrap: true,
            textHeight: 1.5,
          ),
        ],
      ),
    );
  }

  String _currency(double value) {
    final isNegative = value < 0;
    final v = value.abs();
    final parts = v.toStringAsFixed(2).split('.');
    final wholeDigits = parts[0];
    final buffer = StringBuffer();
    for (int i = 0; i < wholeDigits.length; i++) {
      if (i != 0 && (wholeDigits.length - i) % 3 == 0) buffer.write(',');
      buffer.write(wholeDigits[i]);
    }
    return "${isNegative ? '-' : ''}\$$buffer.${parts[1]}";
  }
}

class _ResultRow {
  final String label;
  final String value;
  _ResultRow(this.label, this.value);
}
