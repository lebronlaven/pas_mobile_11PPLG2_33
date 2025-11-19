import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_33/helpers/db_helper.dart';
import 'package:pas_mobile_11pplg2_33/models/welcome_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../network/client_network.dart';
import '../routes/route.dart';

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
    fetchProducts();
    loadFavorites();
  }

  Future<void> loadUsername() async {
    final prefs = await SharedPreferences.getInstance();
    username.value = prefs.getString('username') ?? 'User';
  }

  Future<void> fetchProducts() async {
    try {
      isLoading.value = true;
      final result = await ClientNetwork.fetchProducts();
      shows.value = result;
    } finally {
      isLoading.value = false;
    }
  }

  // ⭐ load favorites dari SQLite
  Future<void> loadFavorites() async {
    final data = await DatabaseHelper.instance.getAllFavorites();

    favoriteIds.value = data.map<int>((e) => e['id'] as int).toList();
  }

  bool isFavorite(Shows shows) {
    return favoriteIds.contains(shows.id);
  }

  Future<void> toggleFavorite(Shows shows) async {
    final db = DatabaseHelper.instance;

    if (isFavorite(shows)) {
      await db.deleteFavorite(shows.id);
      favoriteIds.remove(shows.id);
    } else {
      await db.insertFavorite({
        'id': shows.id,
        'nameShows': shows.name,
        'urlShows': shows.url,
        'thumbImg': shows.image.medium,
        'colorMain': '',
      });

      favoriteIds.add(shows.id);
    }

    favoriteIds.refresh();
  }
}