import 'package:calulator_net_app/modules/loan_calculator/widget/common/loan_pie_chart.dart';
import 'package:calulator_net_app/modules/loan_calculator/widget/common/loan_result_card.dart';
import 'package:calulator_net_app/modules/loan_calculator/widget/form/amortized_loan_form_widget.dart';
import 'package:calulator_net_app/modules/loan_calculator/widget/form/bond_form_widget.dart';
import 'package:calulator_net_app/modules/loan_calculator/widget/form/deferred_form_widget.dart';
import 'package:calulator_net_app/modules/loan_calculator/widget/static/loan_information_widget.dart';
import 'package:calulator_net_app/modules/loan_calculator/widget/static/loan_types_widget.dart';
import 'package:calulator_net_app/utils/app_colors.dart';
import 'package:calulator_net_app/utils/app_dimensions.dart';
import 'package:calulator_net_app/utils/app_font_size.dart';
import 'package:calulator_net_app/utils/app_font_weights.dart';
import 'package:calulator_net_app/utils/app_texts.dart';
import 'package:calulator_net_app/widgets/common/common_button.dart';
import 'package:calulator_net_app/widgets/common/common_card.dart';
import 'package:calulator_net_app/widgets/common/common_dropdown.dart';
import 'package:calulator_net_app/widgets/common/common_text.dart';
import 'package:calulator_net_app/widgets/common/common_text_field.dart';
import 'package:calulator_net_app/widgets/common/common_title_text.dart';
import 'package:calulator_net_app/widgets/components/spacing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'loan_calculator_controller.dart';

class LoanCalculatorScreen extends GetView<LoanCalculatorController> {
  const LoanCalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scrollController = ScrollController();
    final amortizedKey = GlobalKey();
    final deferredKey = GlobalKey();
    final bondKey = GlobalKey();
    final sectionKeys = [amortizedKey, deferredKey, bondKey];

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        elevation: 0,
        title: CommonText(
          text: AppTexts.loanCalculator,
          fontSize: AppFontSize.font18,
          fontWeight: AppFontWeights.bold,
          color: AppColors.whiteColor,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          controller: scrollController,
          padding: EdgeInsets.all(AppDimensions.paddingMedium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LoanTypesWidget(
                scrollController: scrollController,
                sectionKeys: sectionKeys,
              ),
              Container(key: amortizedKey),
              AmortizedFormWidget(controller: controller,),
              Spacing.height(AppDimensions.spacingXXLarge),
              Container(key: deferredKey),
              DeferredFormWidget(controller: controller),
              Spacing.height(AppDimensions.spacingXXLarge),
              Container(key: bondKey),
              BondFormWidget(controller:controller),
              Spacing.height(AppDimensions.spacingXXLarge),
              LoanInformationWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
