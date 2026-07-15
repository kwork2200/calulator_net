import 'dart:math' as math;
import 'package:calulator_net_app/utils/app_constants.dart';
import 'package:calulator_net_app/utils/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoanCalculatorController extends GetxController {
  final List<String> compoundOptions = [
    AppTexts.compoundAnnually,
    AppTexts.compoundSemiannually,
    AppTexts.compoundQuarterly,
    AppTexts.compoundMonthly,
    AppTexts.compoundSemiMonthly,
    AppTexts.compoundBiweekly,
    AppTexts.compoundWeekly,
    AppTexts.compoundDaily,
    AppTexts.compoundContinuously,
  ];

  final List<String> payBackOptions = [
    AppTexts.everyDay,
    AppTexts.everyWeek,
    AppTexts.every2Weeks,
    AppTexts.everyHalfMonth,
    AppTexts.everyMonth,
    AppTexts.everyQuarter,
    AppTexts.every6Months,
    AppTexts.everyYear,
  ];

  int _periodsPerYear(String label) {
    switch (label) {
      case AppTexts.compoundAnnually:
        return 1;
      case AppTexts.compoundSemiannually:
        return 2;
      case AppTexts.compoundQuarterly:
        return 4;
      case AppTexts.compoundMonthly:
        return 12;
      case AppTexts.compoundSemiMonthly:
        return 24;
      case AppTexts.compoundBiweekly:
        return 26;
      case AppTexts.compoundWeekly:
        return 52;
      case AppTexts.compoundDaily:
        return 365;
      default:
        return 12;
    }
  }

  int _paymentsPerYear(String label) {
    switch (label) {
      case AppTexts.everyDay:
        return 365;
      case AppTexts.everyWeek:
        return 52;
      case AppTexts.every2Weeks:
        return 26;
      case AppTexts.everyHalfMonth:
        return 24;
      case AppTexts.everyMonth:
        return 12;
      case AppTexts.everyQuarter:
        return 4;
      case AppTexts.every6Months:
        return 2;
      case AppTexts.everyYear:
        return 1;
      default:
        return 12;
    }
  }

  final amortizedAmountCtrl = TextEditingController(text: "100000");
  final amortizedYearsCtrl = TextEditingController(text: "10");
  final amortizedMonthsCtrl = TextEditingController(text: "0");
  final amortizedRateCtrl = TextEditingController(text: "6");
  final Rx<String> amortizedCompound = AppTexts.compoundMonthly.obs;
  final Rx<String> amortizedPayBack = AppTexts.everyMonth.obs;

  final RxBool amortizedShowResult = false.obs;
  final RxDouble amortizedPayment = 0.0.obs;
  final RxDouble amortizedTotalPayments = 0.0.obs;
  final RxDouble amortizedTotalInterest = 0.0.obs;
  final RxInt amortizedNumPayments = 0.obs;
  final RxDouble amortizedPrincipal = 0.0.obs;

  void calculateAmortized() {
    final amount = double.tryParse(amortizedAmountCtrl.text.trim());
    final years = int.tryParse(amortizedYearsCtrl.text.trim()) ?? 0;
    final months = int.tryParse(amortizedMonthsCtrl.text.trim()) ?? 0;
    final rate = double.tryParse(amortizedRateCtrl.text.trim());

    if (amount == null || amount <= 0) {
      AppConstants.showCommonSnackBar(
          message: AppTexts.pleaseEnterValidAmount, isError: true);
      return;
    }
    if (rate == null || rate < 0) {
      AppConstants.showCommonSnackBar(
          message: AppTexts.pleaseEnterValidRate, isError: true);
      return;
    }
    if (years == 0 && months == 0) {
      AppConstants.showCommonSnackBar(message: AppTexts.pleaseEnterValidAmount, isError: true);
      return;
    }

    final totalYears = years + (months / 12);
    final paymentsPerYear = _paymentsPerYear(amortizedPayBack.value);
    final n = (paymentsPerYear * totalYears).round();

    final periodsPerYear = _periodsPerYear(amortizedCompound.value);
    final annualRate = rate / 100;

    double periodicRate;
    if (amortizedCompound.value == AppTexts.compoundContinuously) {
      periodicRate = math.exp(annualRate / paymentsPerYear) - 1;
    } else {
      periodicRate =
          math.pow(1 + annualRate / periodsPerYear, periodsPerYear / paymentsPerYear) - 1;
    }

    double payment;
    if (periodicRate == 0) {
      payment = amount / n;
    } else {
      final factor = math.pow(1 + periodicRate, n);
      payment = amount * periodicRate * factor / (factor - 1);
    }

    amortizedPayment.value = payment;
    amortizedNumPayments.value = n;
    amortizedTotalPayments.value = payment * n;
    amortizedTotalInterest.value = amortizedTotalPayments.value - amount;
    amortizedPrincipal.value = amount;
    amortizedShowResult.value = true;
  }

  void clearAmortized() {
    amortizedAmountCtrl.text = "100000";
    amortizedYearsCtrl.text = "10";
    amortizedMonthsCtrl.text = "0";
    amortizedRateCtrl.text = "6";
    amortizedCompound.value = AppTexts.compoundMonthly;
    amortizedPayBack.value = AppTexts.everyMonth;
    amortizedShowResult.value = false;
  }

  final deferredAmountCtrl = TextEditingController(text: "100000");
  final deferredYearsCtrl = TextEditingController(text: "10");
  final deferredMonthsCtrl = TextEditingController(text: "0");
  final deferredRateCtrl = TextEditingController(text: "6");
  final Rx<String> deferredCompound = AppTexts.compoundAnnually.obs;

  final RxBool deferredShowResult = false.obs;
  final RxDouble deferredAmountDue = 0.0.obs;
  final RxDouble deferredTotalInterest = 0.0.obs;
  final RxDouble deferredPrincipal = 0.0.obs;

  void calculateDeferred() {
    final amount = double.tryParse(deferredAmountCtrl.text.trim());
    final years = int.tryParse(deferredYearsCtrl.text.trim()) ?? 0;
    final months = int.tryParse(deferredMonthsCtrl.text.trim()) ?? 0;
    final rate = double.tryParse(deferredRateCtrl.text.trim());

    if (amount == null || amount <= 0) {
      AppConstants.showCommonSnackBar(
          message: AppTexts.pleaseEnterValidAmount, isError: true);
      return;
    }
    if (rate == null || rate < 0) {
      AppConstants.showCommonSnackBar(
          message: AppTexts.pleaseEnterValidRate, isError: true);
      return;
    }

    final t = years + (months / 12);
    final annualRate = rate / 100;
    final periodsPerYear = _periodsPerYear(deferredCompound.value);

    double futureValue;
    if (deferredCompound.value == AppTexts.compoundContinuously) {
      futureValue = amount * math.exp(annualRate * t);
    } else {
      futureValue =
          amount * math.pow(1 + annualRate / periodsPerYear, periodsPerYear * t);
    }

    deferredAmountDue.value = futureValue;
    deferredTotalInterest.value = futureValue - amount;
    deferredPrincipal.value = amount;
    deferredShowResult.value = true;
  }

  void clearDeferred() {
    deferredAmountCtrl.text = "100000";
    deferredYearsCtrl.text = "10";
    deferredMonthsCtrl.text = "0";
    deferredRateCtrl.text = "6";
    deferredCompound.value = AppTexts.compoundAnnually;
    deferredShowResult.value = false;
  }

  final bondAmountCtrl = TextEditingController(text: "100000");
  final bondYearsCtrl = TextEditingController(text: "10");
  final bondMonthsCtrl = TextEditingController(text: "0");
  final bondRateCtrl = TextEditingController(text: "6");
  final Rx<String> bondCompound = AppTexts.compoundAnnually.obs;

  final RxBool bondShowResult = false.obs;
  final RxDouble bondAmountReceived = 0.0.obs;
  final RxDouble bondTotalInterest = 0.0.obs;
  final RxDouble bondFaceValue = 0.0.obs;

  void calculateBond() {
    final faceValue = double.tryParse(bondAmountCtrl.text.trim());
    final years = int.tryParse(bondYearsCtrl.text.trim()) ?? 0;
    final months = int.tryParse(bondMonthsCtrl.text.trim()) ?? 0;
    final rate = double.tryParse(bondRateCtrl.text.trim());

    if (faceValue == null || faceValue <= 0) {
      AppConstants.showCommonSnackBar(
          message: AppTexts.pleaseEnterValidAmount, isError: true);
      return;
    }
    if (rate == null || rate < 0) {
      AppConstants.showCommonSnackBar(
          message: AppTexts.pleaseEnterValidRate, isError: true);
      return;
    }

    final t = years + (months / 12);
    final annualRate = rate / 100;
    final periodsPerYear = _periodsPerYear(bondCompound.value);

    double presentValue;
    if (bondCompound.value == AppTexts.compoundContinuously) {
      presentValue = faceValue * math.exp(-annualRate * t);
    } else {
      presentValue =
          faceValue / math.pow(1 + annualRate / periodsPerYear, periodsPerYear * t);
    }

    bondAmountReceived.value = presentValue;
    bondTotalInterest.value = faceValue - presentValue;
    bondFaceValue.value = faceValue;
    bondShowResult.value = true;
  }

  void clearBond() {
    bondAmountCtrl.text = "100000";
    bondYearsCtrl.text = "10";
    bondMonthsCtrl.text = "0";
    bondRateCtrl.text = "6";
    bondCompound.value = AppTexts.compoundAnnually;
    bondShowResult.value = false;
  }

  @override
  void onClose() {
    amortizedAmountCtrl.dispose();
    amortizedYearsCtrl.dispose();
    amortizedMonthsCtrl.dispose();
    amortizedRateCtrl.dispose();
    deferredAmountCtrl.dispose();
    deferredYearsCtrl.dispose();
    deferredMonthsCtrl.dispose();
    deferredRateCtrl.dispose();
    bondAmountCtrl.dispose();
    bondYearsCtrl.dispose();
    bondMonthsCtrl.dispose();
    bondRateCtrl.dispose();
    super.onClose();
  }
}
