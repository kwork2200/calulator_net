import 'package:calulator_net_app/modules/loan_calculator/widget/common/loan_pie_chart.dart';
import 'package:calulator_net_app/utils/app_colors.dart';
import 'package:calulator_net_app/utils/app_dimensions.dart';
import 'package:calulator_net_app/utils/app_font_size.dart';
import 'package:calulator_net_app/utils/app_font_weights.dart';
import 'package:calulator_net_app/utils/app_texts.dart';
import 'package:calulator_net_app/widgets/common/common_card.dart';
import 'package:calulator_net_app/widgets/common/common_text.dart';
import 'package:calulator_net_app/widgets/components/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CommonResultCard extends StatelessWidget {
  final List<ResultRow> rows;
  final double principal;
  final double interest;
  final Widget? bottomWidget;

  const CommonResultCard({
    super.key,
    required this.rows,
    required this.principal,
    required this.interest,
    this.bottomWidget,
  });

  @override
  Widget build(BuildContext context) {
    return CommonCard(
      color: AppColors.primaryColor.withOpacity(0.1),
      hasShadow: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingMedium, vertical: AppDimensions.spacingLarge),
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
          ...rows.map((row) => Padding(padding: EdgeInsets.only(bottom: AppDimensions.spacingSmall),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: CommonText(
                      text: row.label,
                      fontSize: AppFontSize.fontSmall,
                      color: AppColors.black87,
                      fontWeight: AppFontWeights.medium,
                      overflow: TextOverflow.ellipsis,
                      softWrap: false,
                    ),
                  ),
                  CommonText(
                    text: row.value,
                    fontSize: AppFontSize.font14,
                    fontWeight: AppFontWeights.extraBold,
                    color: AppColors.blackColor,
                  ),
                ],
              ),
            ),
          ),
          if (bottomWidget != null) ...[
            Spacing.height(AppDimensions.spacingMedium),
            bottomWidget!,
          ] else ...[
            Spacing.height(AppDimensions.spacingMedium),
            CommonPieChart(principal: principal, interest: interest),
          ],
        ],
      ),
    );
  }
}

class ResultRow {
  final String label;
  final String value;

  const ResultRow({
    required this.label,
    required this.value,
  });
}