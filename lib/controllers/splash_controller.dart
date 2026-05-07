import 'package:get/get.dart';

import '../views/screens/screen_dashboard.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    navigateToHome();
  }

  void navigateToHome() async {
    await Future.delayed(Duration(seconds: 3));
    Get.offAll(() => ScreenDashboard());
  }
}