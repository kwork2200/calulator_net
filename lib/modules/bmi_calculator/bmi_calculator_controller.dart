import 'package:calulator_net_app/utils/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum BmiUnitSystem { us, metric, other }

enum BmiGender { male, female }

enum BmiHeightUnit { cm, m, inch }

enum BmiWeightUnit { kg, lb, stone }

class BmiCalculatorController extends GetxController {
  final Rx<BmiUnitSystem> unitSystem = BmiUnitSystem.metric.obs;
  final Rx<BmiGender> gender = BmiGender.male.obs;

  final TextEditingController ageController = TextEditingController(text: '25');

  final TextEditingController feetController = TextEditingController(text: '5');
  final TextEditingController inchController = TextEditingController(text: '10');
  final TextEditingController lbsController = TextEditingController(text: '160');

  final TextEditingController cmController = TextEditingController(text: '180');
  final TextEditingController kgController = TextEditingController(text: '65');

  final TextEditingController otherHeightController = TextEditingController(text: '1.8');
  final Rx<BmiHeightUnit> otherHeightUnit = BmiHeightUnit.m.obs;
  final TextEditingController otherWeightController = TextEditingController(text: '65');
  final Rx<BmiWeightUnit> otherWeightUnit = BmiWeightUnit.kg.obs;

  final RxBool hasResult = false.obs;
  final RxDouble bmiValue = 0.0.obs;
  final RxString bmiCategory = ''.obs;
  final RxDouble bmiPrime = 0.0.obs;
  final RxDouble ponderalIndex = 0.0.obs;
  final RxString healthyWeightRange = ''.obs;
  final RxString healthyBmiRangeText = '18.5 kg/m² - 25 kg/m²'.obs;
  final RxString weightGainText = ''.obs;

  static const List<String> ageRangeHint = ['2', '120'];

  void changeUnitSystem(BmiUnitSystem system) {
    unitSystem.value = system;
    hasResult.value = false;
  }

  void changeGender(BmiGender value) {
    gender.value = value;
  }

  void clear() {
    ageController.clear();

    feetController.clear();
    inchController.clear();
    lbsController.clear();

    cmController.clear();
    kgController.clear();

    otherHeightController.clear();
    otherWeightController.clear();

    otherHeightUnit.value = BmiHeightUnit.m;
    otherWeightUnit.value = BmiWeightUnit.kg;
    unitSystem.value = BmiUnitSystem.metric;
    gender.value = BmiGender.male;

    bmiValue.value = 0.0;
    bmiCategory.value = '';
    bmiPrime.value = 0.0;
    ponderalIndex.value = 0.0;
    healthyWeightRange.value = '';
    healthyBmiRangeText.value = '18.5 kg/m² - 25 kg/m²';
    weightGainText.value = '';

    hasResult.value = false;
  }

  void calculate() {
    final age = int.tryParse(ageController.text);
    if (age == null || age < 2 || age > 120) {
      AppConstants.showCommonSnackBar(message: 'Please enter a valid age (2 - 120)');
      return;
    }

    double heightM;
    double weightKg;

    switch (unitSystem.value) {
      case BmiUnitSystem.us:
        final feet = double.tryParse(feetController.text) ?? 0;
        final inches = double.tryParse(inchController.text) ?? 0;
        final totalInches = (feet * 12) + inches;
        heightM = totalInches * 0.0254;
        final lbs = double.tryParse(lbsController.text) ?? 0;
        weightKg = lbs * 0.453592;
        break;

      case BmiUnitSystem.metric:
        final cm = double.tryParse(cmController.text) ?? 0;
        heightM = cm / 100;
        weightKg = double.tryParse(kgController.text) ?? 0;
        break;

      case BmiUnitSystem.other:
        final h = double.tryParse(otherHeightController.text) ?? 0;
        switch (otherHeightUnit.value) {
          case BmiHeightUnit.cm:
            heightM = h / 100;
            break;
          case BmiHeightUnit.inch:
            heightM = h * 0.0254;
            break;
          case BmiHeightUnit.m:
            heightM = h;
            break;
        }
        final w = double.tryParse(otherWeightController.text) ?? 0;
        switch (otherWeightUnit.value) {
          case BmiWeightUnit.lb:
            weightKg = w * 0.453592;
            break;
          case BmiWeightUnit.stone:
            weightKg = w * 6.35029;
            break;
          case BmiWeightUnit.kg:
            weightKg = w;
            break;
        }
        break;
    }

    if (heightM <= 0 || weightKg <= 0) {
      AppConstants.showCommonSnackBar(message: 'Please enter valid height and weight');
      return;
    }

    final bmi = weightKg / (heightM * heightM);
    bmiValue.value = bmi;
    bmiCategory.value = categoryFor(bmi);
    bmiPrime.value = bmi / 25;
    ponderalIndex.value = weightKg / (heightM * heightM * heightM);

    final minWeightKg = 18.5 * heightM * heightM;
    final maxWeightKg = 25 * heightM * heightM;

    if (unitSystem.value == BmiUnitSystem.us) {
      final minLb = minWeightKg / 0.453592;
      final maxLb = maxWeightKg / 0.453592;
      healthyWeightRange.value =
          '${minLb.toStringAsFixed(1)} lbs - ${maxLb.toStringAsFixed(1)} lbs';
    } else {
      healthyWeightRange.value =
          '${minWeightKg.toStringAsFixed(1)} kg - ${maxWeightKg.toStringAsFixed(1)} kg';
    }

    // Calculate weight gain/loss to reach BMI of 18.5
    final targetWeightKg = 18.5 * heightM * heightM;
    final weightDiffKg = targetWeightKg - weightKg;

    if (weightDiffKg > 0) {
      // Need to gain weight
      if (unitSystem.value == BmiUnitSystem.us) {
        final weightDiffLb = weightDiffKg / 0.453592;
        weightGainText.value = 'Gain ${weightDiffLb.toStringAsFixed(1)} lbs to reach a BMI of 18.5 kg/m².';
      } else {
        weightGainText.value = 'Gain ${weightDiffKg.toStringAsFixed(1)} kg to reach a BMI of 18.5 kg/m².';
      }
    } else if (weightDiffKg < 0) {
      // Need to lose weight
      if (unitSystem.value == BmiUnitSystem.us) {
        final weightDiffLb = (-weightDiffKg) / 0.453592;
        weightGainText.value = 'Lose ${weightDiffLb.toStringAsFixed(1)} lbs to reach a BMI of 18.5 kg/m².';
      } else {
        weightGainText.value = 'Lose ${(-weightDiffKg).toStringAsFixed(1)} kg to reach a BMI of 18.5 kg/m².';
      }
    } else {
      weightGainText.value = '';
    }

    hasResult.value = true;
  }

  String simplifiedCategoryFor(double bmi) {
    if (bmi < 18.5) return 'Underweight';
    if (bmi < 25) return 'Normal';
    if (bmi < 30) return 'Overweight';
    return 'Obesity';
  }

  String categoryFor(double bmi) {
    if (bmi < 16) return 'Severe Thinness';
    if (bmi < 17) return 'Moderate Thinness';
    if (bmi < 18.5) return 'Mild Thinness';
    if (bmi < 25) return 'Normal';
    if (bmi < 30) return 'Overweight';
    if (bmi < 35) return 'Obese Class I';
    if (bmi < 40) return 'Obese Class II';
    return 'Obese Class III';
  }

  @override
  void onClose() {
    ageController.dispose();
    feetController.dispose();
    inchController.dispose();
    lbsController.dispose();
    cmController.dispose();
    kgController.dispose();
    otherHeightController.dispose();
    otherWeightController.dispose();
    super.onClose();
  }
}
