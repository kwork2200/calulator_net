import 'package:calulator_net_app/utils/app_constants.dart';
import 'package:calulator_net_app/widgets/common/common_card.dart';
import 'package:calulator_net_app/utils/app_colors.dart';
import 'package:calulator_net_app/utils/app_font_size.dart';
import 'package:calulator_net_app/utils/app_font_weights.dart';
import 'package:calulator_net_app/utils/app_texts.dart';
import 'package:calulator_net_app/widgets/common/common_text.dart';
import 'package:calulator_net_app/widgets/common/common_title_text.dart';
import 'package:calulator_net_app/widgets/components/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BmiPrimeWidget extends StatelessWidget {
  const BmiPrimeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final rows = <List<String>>[
      ['Severe Thinness', '< 16', '< 0.64'],
      ['Moderate Thinness', '16 - 17', '0.64 - 0.68'],
      ['Mild Thinness', '17 - 18.5', '0.68 - 0.74'],
      ['Normal', '18.5 - 25', '0.74 - 1'],
      ['Overweight', '25 - 30', '1 - 1.2'],
      ['Obese Class I', '30 - 35', '1.2 - 1.4'],
      ['Obese Class II', '35 - 40', '1.4 - 1.6'],
      ['Obese Class III', '> 40', '> 1.6'],
    ];

    return CommonCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonTitleText(titleText: AppTexts.bmiPrimeTitle),
          Spacing.height(10),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              CommonText(
                text: AppTexts.bmiPrimeDescription1,
                fontSize: AppConstants.isWeb ? 5 : AppFontSize.fontSmall,
                color: AppColors.black87,
                softWrap: true,
              ),
              Math.tex(
                r'BMI_{\mathrm{upper}}',
                textStyle: TextStyle(
                  fontSize: AppConstants.isWeb ? 26 : 14.sp,
                  color: AppColors.black87,
                ),
              ),
              CommonText(
                text: AppTexts.bmiPrimeDescription2,
                fontSize: AppConstants.isWeb ? 5 : AppFontSize.fontSmall,
                color: AppColors.black87,
              ),
            ],
          ),
          Spacing.height(15),
          CommonText(
            text: AppTexts.bmiPrimeFormulaText,
            fontSize: AppConstants.isWeb ? 5 : AppFontSize.fontSmall,
            color: AppColors.black87,
          ),
          Spacing.height(25),
          Center(
            child: Math.tex(
              r'\text{BMI Prime}=\frac{\text{BMI}}{25}',
              textStyle: TextStyle(
                fontSize: AppConstants.isWeb ? 26 : 14.sp,
                color: AppColors.black87,
              ),
            ),
          ),
          Spacing.height(16),
          CommonText(
            text: AppTexts.bmiPrimeClassificationInfo,
            fontSize: AppConstants.isWeb ? 5 : AppFontSize.fontSmall,
            fontWeight: AppFontWeights.normal,
            color: AppColors.black87,
            softWrap: true,
          ),
          Spacing.height(20),
          Table(
            border: TableBorder.all(color: AppColors.grey300),
            columnWidths: const {
              0: FlexColumnWidth(1.6),
              1: FlexColumnWidth(1),
              2: FlexColumnWidth(1),
            },
            children: [
              TableRow(
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                ),
                children: [
                  _tableCell(AppTexts.classification, isHeader: true),
                  _tableCell(AppTexts.bmi, isHeader: true),
                  _tableCell(AppTexts.bmiPrime, isHeader: true),
                ],
              ),
              for (final row in rows)
                TableRow(
                  children: [
                    _tableCell(row[0]),
                    _tableCell(row[1]),
                    _tableCell(row[2]),
                  ],
                ),
            ],
          ),
          Spacing.height(20),
          CommonText(
            text: AppTexts.bmiPrimeFooter,
            fontSize: AppConstants.isWeb ? 5 : AppFontSize.fontSmall,
            fontWeight: AppFontWeights.normal,
            color: AppColors.black87,
            softWrap: true,
          ),
        ],
      ),
    );
  }

  Widget _tableCell(String text, {bool isHeader = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
      child: CommonText(
        text: text,
        color: isHeader ? AppColors.whiteColor : AppColors.black87,
        fontWeight: isHeader ? AppFontWeights.bold : AppFontWeights.medium,
        fontSize: isHeader ? (AppConstants.isWeb ? 4 : AppFontSize.fontSmall)
            : (AppConstants.isWeb ? 4 : AppFontSize.fontNeNoSmall),
        softWrap: true,
      ),
    );
  }
}