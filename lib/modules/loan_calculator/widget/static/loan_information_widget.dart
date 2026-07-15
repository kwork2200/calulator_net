import 'package:calulator_net_app/utils/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:calulator_net_app/widgets/common/common_card.dart';
import 'package:calulator_net_app/widgets/common/common_text.dart';
import 'package:calulator_net_app/widgets/common/common_title_text.dart';
import 'package:calulator_net_app/widgets/components/spacing_widget.dart';
import 'package:calulator_net_app/utils/app_colors.dart';
import 'package:calulator_net_app/utils/app_font_size.dart';
import 'package:calulator_net_app/utils/app_font_weights.dart';

class LoanInformationWidget extends StatelessWidget {
  const LoanInformationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonCard(
          child: _sectionWidget(
            title: AppTexts.amortizedLoanFixedAmountPaidPeriodically,
            description: AppTexts.amortizedDescriptionExpanded,
          ),
        ),
        Spacing.height(25),
        CommonCard(
          child: _sectionWidget(
            title: AppTexts.deferredPaymentTitle,
            description: AppTexts.deferredDescriptionUpdated,
          ),
        ),
        Spacing.height(25),
        CommonCard(
          child: _sectionWidget(title: AppTexts.bondTitleUpdated, description: AppTexts.bondDescriptionUpdated),
        ),
        Spacing.height(25),

        CommonCard(
          child: _sectionWidget(title: AppTexts.loanBasicsForBorrowers, description: AppTexts.loanBasicsDescription),
        ),
        Spacing.height(25),
        CommonCard(
          child: _sectionWidget(title: AppTexts.consumerLoans, description: AppTexts.consumerLoansDescription),
        ),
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
          fontSize: AppFontSize.fontSmall,
          fontWeight: AppFontWeights.normal,
          color: AppColors.black87,
          softWrap: true,
        ),
        Spacing.height(20),
      ],
    );
  }
}
