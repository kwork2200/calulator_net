import 'package:calulator_net_app/modules/bmi_calculator/widget/form/bmi_calculator_form_widget.dart';
import 'package:calulator_net_app/modules/bmi_calculator/widget/static/bmi_chart_for_adults_widget.dart';
import 'package:calulator_net_app/modules/bmi_calculator/widget/static/bmi_chart_children_widget.dart';
import 'package:calulator_net_app/modules/bmi_calculator/widget/static/bmi_information_widget.dart';
import 'package:calulator_net_app/modules/bmi_calculator/widget/static/bmi_table_children_teens_widget.dart';
import 'package:calulator_net_app/modules/bmi_calculator/widget/static/bmi_table_for_adults_widget.dart';
import 'package:calulator_net_app/modules/bmi_calculator/widget/static/instruction_banner.dart';
import 'package:calulator_net_app/utils/app_colors.dart';
import 'package:calulator_net_app/utils/app_dimensions.dart';
import 'package:calulator_net_app/utils/app_font_size.dart';
import 'package:calulator_net_app/utils/app_font_weights.dart';
import 'package:calulator_net_app/utils/app_texts.dart';
import 'package:calulator_net_app/widgets/common/common_text.dart';
import 'package:calulator_net_app/widgets/common/common_title_text.dart';
import 'package:calulator_net_app/widgets/components/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'bmi_calculator_controller.dart';

class BmiCalculatorScreen extends GetView<BmiCalculatorController> {
  const BmiCalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        elevation: 0,
        centerTitle: true,
        title: CommonText(
          text: 'BMI Calculator',
          fontSize: AppFontSize.font20,
          fontWeight: AppFontWeights.semiBold,
          color: AppColors.whiteColor,
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppDimensions.paddingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InstructionBanner(),
            Spacing.height(20),
            BmiCalculatorFormWidget(),
            Spacing.height(20),
            CommonText(
              text: AppTexts.theBodyMassIndex,
              fontSize: AppFontSize.fontSmall,
              fontWeight: AppFontWeights.normal,
              color: AppColors.black87,
              softWrap: true,
            ),
            Spacing.height(20),
            CommonTitleText(titleText: AppTexts.bmiIntroduction),
            Spacing.height(10),
            CommonText(
              text: AppTexts.bmiIntroductionInFo,
              fontSize: AppFontSize.fontSmall,
              fontWeight: AppFontWeights.normal,
              color: AppColors.black87,
              softWrap: true,
            ),
            Spacing.height(25),
            BmiTableForAdultsWidget(),
            Spacing.height(25),
            BmiChartForAdultsWidget(),
            Spacing.height(25),
            BmiTableChildrenTeensWidget(),
            Spacing.height(25),
            BmiChartChildrenWidget(),
            Spacing.height(25),
            BmiInformationWidget(),
          ],
        ),
      ),
    );
  }

}
