import 'package:calulator_net_app/utils/app_texts.dart';
import 'package:calulator_net_app/utils/app_constants.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:calulator_net_app/widgets/common/common_card.dart';
import 'package:calulator_net_app/widgets/common/common_text.dart';
import 'package:calulator_net_app/widgets/common/common_title_text.dart';
import 'package:calulator_net_app/widgets/components/spacing_widget.dart';
import 'package:calulator_net_app/utils/app_colors.dart';
import 'package:calulator_net_app/utils/app_font_size.dart';
import 'package:calulator_net_app/utils/app_font_weights.dart';
import 'package:url_launcher/url_launcher.dart';

class LoanInformationWidget extends StatelessWidget {
  const LoanInformationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _sectionWidget(
                title: AppTexts.amortizedLoanFixedAmountPaidPeriodically,
                description: AppTexts.amortizedDescriptionExpanded,
 hasClickableLinks: true,
              ),
              _calculatorLinksGrid(context),
            ],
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

  Widget _sectionWidget({required String title, required String description, bool hasClickableLinks = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonTitleText(titleText: title),
        Spacing.height(10),
        if (hasClickableLinks)
          _buildClickableDescription(description)
        else
          CommonText(
            text: description,
            fontSize: AppFontSize.fontSmall,
            fontWeight: AppFontWeights.normal,
            color: AppColors.black87,
            softWrap: true,
          ),
      ],
    );
  }

  Widget _buildClickableDescription(String description) {
    final loanLinks = {
      'mortgages': 'mortgage-calculator.html',
      'auto loans': 'auto-loan-calculator.html',
      'student loans': 'student-loan-calculator.html',
      'personal loans': 'personal-loan-calculator.html',
    };

    final regex = RegExp(r'(mortgages|auto loans|student loans|personal loans)');
    final matches = regex.allMatches(description);

    if (matches.isEmpty) {
      return CommonText(
        text: description,
        fontSize: AppFontSize.fontSmall,
        fontWeight: AppFontWeights.normal,
        color: AppColors.black87,
        softWrap: true,
      );
    }

    final spans = <TextSpan>[];
    int lastIndex = 0;

    for (final match in matches) {
      // Add text before the match
      if (match.start > lastIndex) {
        spans.add(TextSpan(
          text: description.substring(lastIndex, match.start),
          style: TextStyle(
            fontSize: AppFontSize.fontSmall,
            fontWeight: AppFontWeights.normal,
            color: AppColors.black87,
          ),
        ));
      }

      // Add clickable link
      final matchedText = match.group(0)!;
      final path = loanLinks[matchedText.toLowerCase()];
      spans.add(TextSpan(
        text: matchedText,
        style: TextStyle(
          fontSize: AppFontSize.fontSmall,
          fontWeight: AppFontWeights.medium,
          color: AppColors.primaryColor,
          decoration: TextDecoration.underline,
          decorationColor: AppColors.primaryColor,
        ),
        recognizer: TapGestureRecognizer()
          ..onTap = () async {
            if (path != null) {
              final url = AppConstants.getCalculatorUrl(path);
              final uri = Uri.parse(url);
              if (await canLaunchUrl(uri)) {
                await launchUrl(uri, mode: LaunchMode.externalApplication);
              }
            }
          },
      ));

      lastIndex = match.end;
    }

    // Add remaining text after last match
    if (lastIndex < description.length) {
      spans.add(TextSpan(
        text: description.substring(lastIndex),
        style: TextStyle(
          fontSize: AppFontSize.fontSmall,
          fontWeight: AppFontWeights.normal,
          color: AppColors.black87,
        ),
      ));
    }

    return SelectableText.rich(
      TextSpan(children: spans),
    );
  }

  Widget _calculatorLinksGrid(BuildContext context) {
    final calculators = [
      {'name': 'Mortgage Calculator', 'path': 'mortgage-calculator.html'},
      {'name': 'Auto Loan Calculator', 'path': 'auto-loan-calculator.html'},
      {'name': 'Student Loan Calculator', 'path': 'student-loan-calculator.html'},
      {'name': 'FHA Loan Calculator', 'path': 'fha-loan-calculator.html'},
      {'name': 'VA Mortgage Calculator', 'path': 'va-mortgage-calculator.html'},
      {'name': 'Investment Calculator', 'path': 'investment-calculator.html'},
      {'name': 'Business Loan Calculator', 'path': 'business-loan-calculator.html'},
      {'name': 'Personal Loan Calculator', 'path': 'personal-loan-calculator.html'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 8,
            crossAxisSpacing: 20,
            mainAxisSpacing: 12,
          ),
          itemCount: calculators.length,
          itemBuilder: (context, index) {
            final calculator = calculators[index];
            return InkWell(
              onTap: () async {
                print("Tapped on calculator: ${calculator['name']}");
                final url = AppConstants.getCalculatorUrl(calculator['path']!);
                print("Generated URL: $url");
                final uri = Uri.parse(url);
                print("Parsed URI: $uri");
                final canLaunch = await canLaunchUrl(uri);
                print("Can launch URL: $canLaunch");
                if (canLaunch) {
                  final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
                  print("URL launched: $launched");
                } else {
                  print("Cannot launch URL");
                }
              },
              child: CommonText(
                text: calculator['name']!,
                fontSize: AppFontSize.fontSmall,
                color: AppColors.primaryColor,
                fontWeight: AppFontWeights.medium,
                decoration: TextDecoration.underline,
                decorationColor: AppColors.primaryColor,
                overflow: TextOverflow.ellipsis
              ),
            );
          },
        ),
      ],
    );
  }
}
