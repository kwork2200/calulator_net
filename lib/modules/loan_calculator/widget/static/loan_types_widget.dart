import 'package:calulator_net_app/modules/bmi_calculator/widget/static/instruction_banner.dart';
import 'package:calulator_net_app/utils/app_colors.dart';
import 'package:calulator_net_app/utils/app_dimensions.dart';
import 'package:calulator_net_app/utils/app_font_size.dart';
import 'package:calulator_net_app/utils/app_font_weights.dart';
import 'package:calulator_net_app/widgets/common/common_text.dart';
import 'package:calulator_net_app/widgets/common/common_title_text.dart';
import 'package:calulator_net_app/widgets/components/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:calulator_net_app/utils/app_texts.dart';

class LoanTypesWidget extends StatelessWidget {
  const LoanTypesWidget({super.key});

  static const List<String> _loanTypes = [
    AppTexts.loanType1,
    AppTexts.loanType2,
    AppTexts.loanType3,
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonTitleText(titleText: AppTexts.loanCalculator),
        Spacing.height(AppDimensions.spacingMedium),
        CommonText(
          text: AppTexts.loanIntro,
          fontSize: AppFontSize.fontSmall,
          color: AppColors.blackColor,
          fontWeight: AppFontWeights.medium,
          softWrap: true,
        ),
        Spacing.height(AppDimensions.spacingLarge),
        ...List.generate(
          _loanTypes.length,
              (index) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonText(
                  text: "${index + 1}. ",
                  fontSize: AppFontSize.font14,
                  color: AppColors.blackColor,
                  fontWeight: AppFontWeights.extraBold,
                ),
                Expanded(child: LoanTypeList(text: _loanTypes[index])),
              ],
            ),
          ),
        ),
        Spacing.height(AppDimensions.spacingMedium),
        InstructionBanner(),
        Spacing.height(20),
      ],
    );
  }
}

class LoanTypeList extends StatelessWidget {
  final String text;

  const LoanTypeList({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    final parts = text.split(':');
    final title = parts.first;
    final description = parts.skip(1).join(':').trim();

    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontSize: AppFontSize.font14,
          color: AppColors.primaryColor,
          decoration: TextDecoration.underline,
          fontWeight: AppFontWeights.heavy,
          decorationColor: AppColors.primaryColor,
        ),
        children: [
          TextSpan(
            text: "$title: ",
            style: TextStyle(fontWeight: AppFontWeights.extraBold,color: AppColors.primaryColor),
          ),
          TextSpan(
            text: description,
            style: TextStyle(fontWeight: FontWeight.normal,color: AppColors.primaryColor.withOpacity(0.9)),
          ),
        ],
      ),
    );
  }
}
