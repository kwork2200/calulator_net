import 'package:calulator_net_app/modules/bmi_calculator/bmi_calculator_binding.dart';
import 'package:calulator_net_app/modules/bmi_calculator/bmi_calculator_screen.dart';
import 'package:calulator_net_app/modules/home/home_binding.dart';
import 'package:calulator_net_app/modules/home/home_screen.dart';
import 'package:calulator_net_app/modules/loan_calculator/loan_calculator_binding.dart';
import 'package:calulator_net_app/modules/loan_calculator/loan_calculator_screen.dart';
import 'package:calulator_net_app/modules/splash/splash_binding.dart';
import 'package:calulator_net_app/modules/splash/splash_screen.dart';
import 'package:get/get.dart';
import 'app_routes.dart';

class AppPages {
  static const String initial = AppRoutes.splash;

  static final List<GetPage> pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeScreen(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.bmiCalculator,
      page: () => const BmiCalculatorScreen(),
      binding: BmiCalculatorBinding(),
    ),
    GetPage(
      name: AppRoutes.loanCalculator,
      page: () => LoanCalculatorScreen(),
      binding: LoanCalculatorBinding(),
    ),
  ];
}
