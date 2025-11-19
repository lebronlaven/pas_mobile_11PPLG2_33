import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_33/controllers/favorite_controller.dart';
import 'package:pas_mobile_11pplg2_33/helpers/db_helper.dart';
import 'package:pas_mobile_11pplg2_33/models/welcome_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../network/client_network.dart';

class HomeController extends GetxController {
  var isLoading = false.obs;
  var shows = <Shows>[].obs;
  var username = ''.obs;

  // list id favorit
  RxList<int> favoriteIds = <int>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadUsername();
    fetchShows();
    loadFavorites();
  }

  Future<void> loadUsername() async {
    final prefs = await SharedPreferences.getInstance();
    username.value = prefs.getString('username') ?? 'User';
  }

  Future<void> fetchShows() async {
    try {
      isLoading.value = true;
      final result = await ClientNetwork.fetchShows();
      shows.value = result;
      print('✅ Loaded ${shows.length} shows');
    } catch (e) {
      print('❌ Error fetching shows: $e');
      Get.snackbar(
        'Error',
        'Failed to load shows: $e',
        snackPosition: SnackPosition.BOTTOM,
        duration: Duration(seconds: 2),
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadFavorites() async {
    try {
      final data = await DatabaseHelper.instance.getAllFavorites();
      favoriteIds.value = data.map<int>((e) => e['id'] as int).toList();
      print('📚 Loaded ${favoriteIds.length} favorites');
    } catch (e) {
      print('❌ Error loading favorites: $e');
      favoriteIds.value = [];
    }
  }

  bool isFavorite(Shows show) {
    return favoriteIds.contains(show.id);
  }

  Future<void> toggleFavorite(Shows show) async {
    try {
      final db = DatabaseHelper.instance;

      if (isFavorite(show)) {
        await db.deleteFavorite(show.id);
        favoriteIds.remove(show.id);
        Get.snackbar(
          'Removed',
          '${show.name} removed from favorites',
          snackPosition: SnackPosition.BOTTOM,
          duration: Duration(seconds: 1),
        );
      } else {
        await db.insertFavorite({
          'id': show.id,
          'nameShows': show.name,
          'urlShows': show.url,
          'thumbImg': show.image.medium,
          'colorMain': '',
        });

        favoriteIds.add(show.id);
        Get.snackbar(
          'Added',
          '${show.name} added to favorites',
          snackPosition: SnackPosition.BOTTOM,
          duration: Duration(seconds: 1),
        );
      }

      favoriteIds.refresh();
      
      if (Get.isRegistered<FavoritesController>()) {
        Get.find<FavoritesController>().loadFavorites();
      }
    } catch (e) {
      print('❌ Error toggling favorite: $e');
      Get.snackbar(
        'Error',
        'Failed to update favorite: $e',
        snackPosition: SnackPosition.BOTTOM,
        duration: Duration(seconds: 2),
      );
    }
  }
}