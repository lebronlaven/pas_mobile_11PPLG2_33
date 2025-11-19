import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_33/controllers/bottom_nav_controller.dart';
import 'package:pas_mobile_11pplg2_33/controllers/favorite_controller.dart';
import 'package:pas_mobile_11pplg2_33/controllers/profile_controller.dart';
import '../controllers/home_controller.dart';

class BottomNavigationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BottomNavigationController>(() => BottomNavigationController());
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<FavoritesController>(() => FavoritesController());
    Get.lazyPut<ProfileController>(() => ProfileController());
  }
}