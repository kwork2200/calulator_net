import 'package:calulator_net_app/routes/app_routes.dart';
import 'package:calulator_net_app/utils/app_constants.dart';
import 'package:calulator_net_app/utils/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'model/calculator_item_model.dart';

class HomeController extends GetxController {
  final RxList<CalculatorItemModel> calculatorList = <CalculatorItemModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadCalculators();
  }

  void _loadCalculators() {
    calculatorList.value = [
      CalculatorItemModel(
        title: AppTexts.bmiCalculator,
        icon: Icons.monitor_weight_rounded,
        routeName: AppRoutes.bmiCalculator,
      ),
      CalculatorItemModel(
        title: AppTexts.loanCalculator,
        icon: Icons.account_balance_rounded,
        routeName: AppRoutes.loanCalculator,
      ),

    ];
  }

  void onCalculatorTap(CalculatorItemModel item) {
    if (item.routeName == AppRoutes.bmiCalculator) {
      // AppConstants.showCommonSnackBar(message: "Let's calculate your Body Mass Index.");
      Get.toNamed(AppRoutes.bmiCalculator);
    } else {
      Get.toNamed(AppRoutes.loanCalculator);
      // AppConstants.showCommonSnackBar(message: '${item.title} is coming soon!');

    }
  }
}
