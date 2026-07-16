import 'package:calulator_net_app/utils/app_constants.dart';
import 'package:calulator_net_app/widgets/common/common_card.dart';
import 'package:calulator_net_app/modules/bmi_calculator/widget/static/bmi_prime_widget.dart';
import 'package:calulator_net_app/modules/bmi_calculator/widget/static/ponderal_index_widget.dart';
import 'package:calulator_net_app/utils/app_colors.dart';
import 'package:calulator_net_app/utils/app_font_size.dart';
import 'package:calulator_net_app/utils/app_font_weights.dart';
import 'package:calulator_net_app/utils/app_texts.dart';
import 'package:calulator_net_app/widgets/common/common_text.dart';
import 'package:calulator_net_app/widgets/common/common_title_text.dart';
import 'package:calulator_net_app/widgets/components/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';

class BmiInformationWidget extends StatelessWidget {
  const BmiInformationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonCard(
              child: _sectionWidget(
                title: AppTexts.risksOverweightTitle,
                description: AppTexts.overweightRiskDescription,
              ),
            ),
            Spacing.height(25),
            CommonCard(
              child: _sectionWidget(
                title: AppTexts.risksUnderweightTitle,
                description: AppTexts.underweightRiskDescription,
              ),
            ),
            Spacing.height(25),
            CommonCard(
              child: _sectionWidget(
                title: AppTexts.limitationsTitle,
                description: AppTexts.bmiLimitationsDescription,
              ),
            ),
            Spacing.height(25),
            CommonCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionWidget(
                    title: AppTexts.bmiFormulaTitle,
                    description: AppTexts.bmiFormulaInfo,
                  ),
                  _formulaWidget(
                    title: AppTexts.uscText,
                    formula: AppTexts.uscFormula,
                  ),
                  _formulaWidget(
                    title: AppTexts.siText,
                    formula: AppTexts.siFormula,
                  ),
                ],
              ),
            ),
          ],
        ),
        Spacing.height(25),
        const BmiPrimeWidget(),
        Spacing.height(25),
        const PonderalIndexWidget(),
        Spacing.height(25),
      ],
    );
  }

  Widget _sectionWidget({required String title, required String description}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonTitleText(titleText: title),
        Spacing.height(10),
        CommonText(
          text: description,
          fontSize: AppConstants.isWeb ? 5  : AppFontSize.fontSmall,
          fontWeight: AppFontWeights.normal,
          color: AppColors.black87,
          softWrap: true,
        ),
        Spacing.height(20),
      ],
    );
  }

  Widget _formulaWidget({required String title, required String formula}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonText(
          text: title,
          fontWeight: AppFontWeights.bold,
          color: AppColors.black87,
          fontSize: AppConstants.isWeb ? 6 : AppFontSize.font16,
          softWrap: true,
        ),
        Spacing.height(15),
        Math.tex(
          formula,
          textStyle: TextStyle(
            fontSize: AppConstants.isWeb ? 16  : AppFontSize.fontSmall,
            color: AppColors.black87,
            fontWeight: AppFontWeights.medium
          ),
        ),
        Spacing.height(25),
      ],
    );
  }
}
