import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_33/helpers/db_helper.dart';
import 'package:pas_mobile_11pplg2_33/controllers/home_controller.dart';

class FavoritesController extends GetxController {
  var favorites = <Map<String, dynamic>>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    try {
      isLoading.value = true;

      final result = await DatabaseHelper.instance.getAllFavorites();

      favorites.assignAll(result);

    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load favorites: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteFavorite(int id, String name) async {
    try {
      await DatabaseHelper.instance.deleteFavorite(id);

      Get.snackbar(
        'Deleted',
        '$name removed from favorites',
        backgroundColor: Colors.black,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        duration: Duration(seconds: 1),
      );

      if (Get.isRegistered<HomeController>()) {
        final homeController = Get.find<HomeController>();
        homeController.favoriteIds.remove(id);
        homeController.favoriteIds.refresh();
      }

      await loadFavorites();
      
    } catch (e) {
      print('❌ Error deleting favorite: $e');
      Get.snackbar(
        'Error',
        'Failed to delete favorite',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> deleteAllFavorites() async {
    Get.defaultDialog(
      title: 'Delete All',
      middleText: 'Are you sure you want to delete all favorites?',
      textConfirm: 'Yes',
      textCancel: 'No',
      confirmTextColor: Colors.white,
      onConfirm: () async {
        try {
          await DatabaseHelper.instance.deleteAllFavorites();
          Get.back();

          Get.snackbar(
            'Cleared',
            'All favorites have been deleted',
            backgroundColor: Colors.red,
            colorText: Colors.white,
            snackPosition: SnackPosition.BOTTOM,
            duration: Duration(seconds: 1),
          );

          if (Get.isRegistered<HomeController>()) {
            final homeController = Get.find<HomeController>();
            homeController.favoriteIds.clear();
            homeController.favoriteIds.refresh();
          }

          await loadFavorites();
          
        } catch (e) {
          print('❌ Error deleting all favorites: $e');
          Get.snackbar(
            'Error',
            'Failed to delete all favorites',
            snackPosition: SnackPosition.BOTTOM,
          );
        }
      },
    );
  }
}