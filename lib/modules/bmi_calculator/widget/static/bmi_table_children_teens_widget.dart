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

class BmiTableChildrenTeensWidget extends StatelessWidget {
  const BmiTableChildrenTeensWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final rows = <List<String>>[
      ['Underweight', '<5%'],
      ['Healthy weight', '5% - 85%'],
      ['At risk of overweight', '85% - 95%'],
      ['Overweight', '>95%'],
    ];

    return CommonCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonTitleText(titleText: AppTexts.bmiTableForChildrenAndTeens),
          Spacing.height(10),
          CommonText(
            text: AppTexts.bmiTableForChildrenAndTeensInfo,
            fontSize: AppConstants.isWeb ? 5 : AppFontSize.fontSmall,
            fontWeight: AppFontWeights.normal,
            color: AppColors.black87,
            softWrap: true,
          ),
          Spacing.height(20),
          Table(
            border: TableBorder.all(color: AppColors.grey300),
            columnWidths: {0: FlexColumnWidth(AppConstants.isWeb ? 0.9 : 1.4), 1: FlexColumnWidth(1)},
            children: [
              TableRow(
                decoration: BoxDecoration(color: AppColors.primaryColor),
                children: [
                  _tableCell(AppTexts.category, isHeader: true),
                  _tableCell(AppTexts.percentileRange, isHeader: true),
                ],
              ),
              for (final row in rows)TableRow(children: [_tableCell(row[0]), _tableCell(row[1])]),
            ],
          ),
        ],
      ),
    );
  }

  Widget _tableCell(String text, {bool isHeader = false,}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
      child: CommonText(
        text: text,
        color: isHeader ? AppColors.whiteColor : AppColors.black87,
        fontWeight: isHeader ? AppFontWeights.bold : AppFontWeights.medium,
        fontSize: AppConstants.isWeb ? 4 : AppFontSize.fontSmall,
        softWrap: true,
      ),
    );
  }
}