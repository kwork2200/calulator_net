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

class PonderalIndexWidget extends StatelessWidget {
  const PonderalIndexWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonTitleText(titleText: AppTexts.ponderalIndexTitle),
          Spacing.height(10),
          CommonText(
            text: AppTexts.ponderalIndexDescription,
            fontSize: AppConstants.isWeb ? 5 : AppFontSize.fontSmall,
            fontWeight: AppFontWeights.normal,
            color: AppColors.black87,
            softWrap: true,
          ),
          Spacing.height(20),
          CommonText(
            text: AppTexts.piUscText,
            fontWeight: AppFontWeights.bold,
            fontSize: AppConstants.isWeb ? 6 : AppFontSize.font16,
            color: AppColors.black87,
          ),
          Spacing.height(20),
          Math.tex(
            AppTexts.piUscFormula,
            textStyle: TextStyle(
              fontSize: AppConstants.isWeb ? 16  : AppFontSize.fontSmall,
              color: AppColors.black87,
            ),
          ),
          Spacing.height(25),
          CommonText(
            text: AppTexts.piMetricText,
            fontWeight: AppFontWeights.bold,
            fontSize: AppConstants.isWeb ? 6 : AppFontSize.font16,
            color: AppColors.black87,
          ),
          Spacing.height(20),
          Math.tex(
            AppTexts.piMetricFormula,
            textStyle: TextStyle(
              fontSize: AppConstants.isWeb ? 16  : AppFontSize.fontSmall,
              color: AppColors.black87,
            ),
          ),
          Spacing.height(16),
        ],
      ),
    );
  }
}