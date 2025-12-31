import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trogon_machinetest/app_utils/color_palette.dart';
import 'package:trogon_machinetest/controller/onboarding_controller.dart';

class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({super.key});

  final controller = Get.put(OnboardingController());

  final pages = [
    {
      "title": "Smarter Learning\nStarts Here",
      "subtitle": "Personalized lessons that adapt to \nyour pace and goals.",
      "image": "assets/images/img1.png",
    },
    {
      "title": "Learn. Practice.\nSucceed",
      "subtitle":
          "Structured content, mock tests, and \nprogress tracking in one place.",
      "image": "assets/images/img2.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;

    return Scaffold(
      body: Obx(() {
        final page = pages[controller.currentIndex.value];

        return Stack(
          alignment: Alignment.bottomCenter,
          children: [
            /// BACKGROUND + IMAGE
            Container(
              height: height,
              color: ColorPalette.cyan,
              child: Align(
                alignment: Alignment.topCenter,
                child: SizedBox(
                  height: height * 0.65,
                  child: Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      Container(
                        width: 220,
                        height: 40,
                        margin: const EdgeInsets.only(bottom: 20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 50,
                              spreadRadius: 200,
                            ),
                          ],
                        ),
                      ),
                      Image.asset(
                        page['image']!,
                        height: 486,
                        width: 335,
                        fit: BoxFit.contain,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            /// WHITE CURVED CONTAINER
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                constraints: BoxConstraints(
                  minHeight: height * 0.41,
                ),
                padding: const EdgeInsets.fromLTRB(24, 72, 24, 24),
                decoration: const BoxDecoration(
                  color: ColorPalette.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(180),
                    topRight: Radius.circular(180),
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      page['title']!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: ColorPalette.black,
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      page['subtitle']!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: ColorPalette.textGrey,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 24),

                    /// INDICATOR
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        pages.length,
                        (index) => Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: controller.currentIndex.value == index
                                ? ColorPalette.dotsGreen
                                : ColorPalette.grey.withOpacity(0.6),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorPalette.cyan,
                        minimumSize: const Size(double.infinity, 43),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: controller.nextPage,
                      child: const Text(
                        "Next",
                        style: TextStyle(
                          color: ColorPalette.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                    TextButton(
                      onPressed: () => Get.offAllNamed('/dashboard'),
                      child: const Text(
                        "Skip",
                        style: TextStyle(
                          color: ColorPalette.cyan,
                          fontSize: 17,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            ///  FLOATING ICON
            Positioned(
              top: 500,
              child: Container(
                height: 61,
                width: 61,
                decoration: BoxDecoration(
                  color: ColorPalette.cyan,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: ColorPalette.white,
                    width: 2,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Image.asset(
                    'assets/images/icon1.png',
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
