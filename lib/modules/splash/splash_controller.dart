import 'dart:async';
import 'package:calulator_net_app/routes/app_routes.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    _goToHome();
  }

  void _goToHome() {
    _timer = Timer(const Duration(seconds: 6), () {
      Get.offAllNamed(AppRoutes.home);
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
