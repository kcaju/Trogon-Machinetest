import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trogon_machinetest/routes/app_routes.dart';
import 'package:trogon_machinetest/view/onboarding_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Learning App',
      getPages: AppRoutes.routes,
      home: OnboardingScreen(),
    );
  }
}
