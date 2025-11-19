import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_33/controllers/splash_screen_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<SplashController>(SplashController());
  }
}