import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trogon_machinetest/controller/bottomnav_controller.dart';
import 'package:trogon_machinetest/view/home_screen.dart';
import 'package:trogon_machinetest/view/profile_screen.dart';
import 'package:trogon_machinetest/view/streaks_screen.dart';
import 'package:trogon_machinetest/view/subjects_screen.dart';

class BottomNavScreen extends StatelessWidget {
  BottomNavScreen({super.key});

  final controller = Get.put(BottomNavController());

  final screens = [
    HomeScreen(),
    SubjectsScreen(),
    StreaksScreen(),
    ProfileScreen()
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        body: screens[controller.currentIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: controller.currentIndex.value,
          selectedItemColor: const Color(0xFF00A8B5),
          unselectedItemColor: Colors.grey,
          onTap: (index) => controller.currentIndex.value = index,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.menu_book),
              label: 'Courses',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today),
              label: 'Calendar',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      );
    });
  }
}
