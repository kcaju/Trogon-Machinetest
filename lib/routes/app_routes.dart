import 'package:get/get.dart';
import 'package:trogon_machinetest/view/bottom_nav_screen.dart';
import 'package:trogon_machinetest/view/onboarding_screen.dart';

class AppRoutes {
  static final routes = [
    GetPage(name: '/onboarding', page: () => OnboardingScreen()),
    GetPage(name: '/dashboard', page: () => BottomNavScreen()),
  ];
}
