import 'package:calulator_net_app/utils/app_constants.dart';
import 'package:flutter/material.dart';

import 'package:calulator_net_app/widgets/common/common_card.dart';
import 'package:calulator_net_app/utils/app_colors.dart';
import 'package:calulator_net_app/utils/app_font_size.dart';
import 'package:calulator_net_app/utils/app_font_weights.dart';
import 'package:calulator_net_app/utils/app_texts.dart';
import 'package:calulator_net_app/widgets/common/common_text.dart';
import 'package:calulator_net_app/widgets/common/common_title_text.dart';
import 'package:calulator_net_app/widgets/components/spacing_widget.dart';

class BmiChartChildrenWidget extends StatelessWidget {
  const BmiChartChildrenWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CommonTitleText(
            titleText: AppTexts.bmiChartChildrenTitle,
          ),
          Spacing.height(10),
          CommonText(
            text: AppTexts.bmiChartChildrenDescription,
            fontSize: AppConstants.isWeb ? 5 : AppFontSize.fontSmall,
            fontWeight: AppFontWeights.normal,
            color: AppColors.black87,
            softWrap: true,
          ),
          Spacing.height(16),
          _chartLink(text: AppTexts.chartForBoys, onTap: () {}),
          Spacing.height(6),
          _chartLink(text: AppTexts.chartForGirls, onTap: () {}),
        ],
      ),
    );
  }

  Widget _chartLink({required String text, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: CommonText(
        text: text,
        fontSize: AppConstants.isWeb ? 4 : AppFontSize.fontSmall,
        fontWeight: AppFontWeights.medium,
        color: AppColors.textUnderLineColor,
        decoration: TextDecoration.underline,
        decorationColor: AppColors.textUnderLineColor,
      ),
    );
  }
}