import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_33/controllers/favorite_controller.dart';

class FavoritesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FavoritesController>(() => FavoritesController());
  }
}