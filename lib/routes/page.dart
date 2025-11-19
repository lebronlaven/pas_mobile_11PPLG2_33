import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_33/bindings/bottom_nav_binding.dart';
import 'package:pas_mobile_11pplg2_33/bindings/favorite_binding.dart';
import 'package:pas_mobile_11pplg2_33/bindings/home_binding.dart';
import 'package:pas_mobile_11pplg2_33/bindings/login_binding.dart';
import 'package:pas_mobile_11pplg2_33/bindings/register_binding.dart';
import 'package:pas_mobile_11pplg2_33/bindings/splash_screen_binding.dart';
import 'package:pas_mobile_11pplg2_33/pages/bottom_nav_pages.dart';
import 'package:pas_mobile_11pplg2_33/pages/favorites_page.dart';
import 'package:pas_mobile_11pplg2_33/pages/home_page.dart';
import 'package:pas_mobile_11pplg2_33/pages/login_page.dart';
import 'package:pas_mobile_11pplg2_33/pages/register_page.dart';
import 'package:pas_mobile_11pplg2_33/pages/splash_screen.dart';
import 'package:pas_mobile_11pplg2_33/routes/route.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashPage(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginPage(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterPage(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: AppRoutes.bottomNavigation,
      page: () => const BottomNavigationPage(),
      binding: BottomNavigationBinding(),
    ),
    GetPage(
      name: AppRoutes.favorites,
      page: () => const FavoritesPage(),
      binding: FavoritesBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomePage(),
      binding: HomeBinding(),
    ),
  ];
}
