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
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BmiTableForAdultsWidget extends StatelessWidget {
  const BmiTableForAdultsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final rows = <List<String>>[
      ['Severe Thinness', '< 16'],
      ['Moderate Thinness', '16 - 17'],
      ['Mild Thinness', '17 - 18.5'],
      ['Normal', '18.5 - 25'],
      ['Overweight', '25 - 30'],
      ['Obese Class I', '30 - 35'],
      ['Obese Class II', '35 - 40'],
      ['Obese Class III', '> 40'],
    ];

    return CommonCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonTitleText(titleText: AppTexts.bmiTableForAdults),
          Spacing.height(10),
          CommonText(
            text: AppTexts.bmiTableFOrAdultsInfo,
            fontSize: AppConstants.isWeb ? 5 : AppFontSize.fontSmall,
            fontWeight: AppFontWeights.normal,
            color: AppColors.black87,
            softWrap: true,
          ),
          Spacing.height(25),
          Table(
            border: TableBorder.all(color: AppColors.grey300),
            columnWidths: {0: FlexColumnWidth(1.1), 1: FlexColumnWidth(1.2)},
            children: [
              TableRow(
                decoration: BoxDecoration(color: AppColors.primaryColor),
                children: [
                  _buildClassificationTable(AppTexts.classification, isHeader: true),
                  _buildClassificationTable(AppTexts.bmiRange, isHeader: true),
                ],
              ),
              for (final row in rows) TableRow(children: [_buildClassificationTable(row[0]), _buildClassificationTable(row[1])]),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildClassificationTable(String text, {bool isHeader = false,}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h,),
      child: CommonText(
        text: text,
        color: isHeader ? AppColors.whiteColor : AppColors.black87,
        fontWeight: isHeader ? AppFontWeights.bold : AppFontWeights.medium,
        fontSize: AppConstants.isWeb ? 4 : AppFontSize.fontSmall,
      ),
    );
  }
}