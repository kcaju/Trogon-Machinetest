import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:trogon_machinetest/app_utils/color_palette.dart';
import 'package:trogon_machinetest/controller/home_controller.dart';
import 'package:trogon_machinetest/view/widgets/communitysection.dart';
import 'package:trogon_machinetest/view/widgets/live_session.dart';
import 'package:trogon_machinetest/view/widgets/popular_courses.dart';
import 'package:trogon_machinetest/view/widgets/supportsection.dart';
import 'package:trogon_machinetest/view/widgets/testimonial.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final data = controller.homeData.value;
        final user = data.user;
        final banners = data.heroBanners ?? [];
        final activeCourse = data.activeCourse;

        return SingleChildScrollView(
          child: Column(
            children: [
              /// ================= HEADER =================
              SizedBox(
                height: 260,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    /// ================= HEADER BACKGROUND =================
                    Container(
                      height: 200,
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 0),
                      decoration: const BoxDecoration(
                        color: ColorPalette.cyan,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(80),
                          bottomRight: Radius.circular(80),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            /// USER GREETING
                            Text(
                              user?.greeting ?? "",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),

                            Row(
                              children: [
                                Container(
                                  height: 31,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 5.5),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    "Day ${user?.streak?.days ?? 0} ${user?.streak?.icon ?? ""}",
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 13),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    const CircleAvatar(
                                      radius: 15.5,
                                      backgroundColor: Colors.white,
                                      child: Icon(
                                        Icons.notifications_none,
                                        size: 20,
                                        color: Colors.black,
                                      ),
                                    ),

                                    /// Red badge
                                    Positioned(
                                      top: 6,
                                      right: 8,
                                      child: Container(
                                        width: 8,
                                        height: 8,
                                        alignment: Alignment.center,
                                        decoration: const BoxDecoration(
                                          color: Colors.red,
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Text(
                                          "3",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 6,
                                            fontWeight: FontWeight.bold,
                                            height: 1,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    //banner
                    Positioned(
                      bottom: -30,
                      left: 0,
                      right: 0,
                      child: Column(
                        children: [
                          CarouselSlider.builder(
                            itemCount: banners.length,
                            itemBuilder: (context, index, realIndex) {
                              final banner = banners[index];

                              return Container(
                                width: 327,
                                height: 141,
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 16),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  image: DecorationImage(
                                    image: NetworkImage(banner.image ?? ""),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              );
                            },
                            options: CarouselOptions(
                              height: 141,
                              viewportFraction: 1,
                              autoPlay: true,
                              autoPlayInterval: const Duration(seconds: 3),
                              autoPlayAnimationDuration:
                                  const Duration(milliseconds: 800),
                              autoPlayCurve: Curves.easeInOut,
                              enableInfiniteScroll: true,
                              onPageChanged: (index, reason) {
                                controller.currentBanner.value = index;
                              },
                            ),
                          ),

                          const SizedBox(height: 12),

                          /// INDICATOR
                          Obx(
                            () => Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(
                                banners.length,
                                (index) => Container(
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 4),
                                  width: 27,
                                  height: 4,
                                  decoration: BoxDecoration(
                                    color:
                                        controller.currentBanner.value == index
                                            ? ColorPalette.yellow
                                            : ColorPalette.indicatorColor,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 70),

              //active course
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Active Courses",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        gradient: const LinearGradient(
                          colors: [
                            ColorPalette.blue1,
                            ColorPalette.blue2,
                          ],
                        ),
                      ),
                      child: Row(
                        children: [
                          CircularPercentIndicator(
                            radius: 42,
                            lineWidth: 8,
                            percent: (activeCourse?.progress ?? 0) / 100,
                            center: Text(
                              "${activeCourse?.progress ?? 0}%",
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold),
                            ),
                            progressColor: ColorPalette.yellow,
                            backgroundColor: ColorPalette.white,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  activeCourse?.title ?? "",
                                  style: const TextStyle(
                                      color: ColorPalette.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  "${activeCourse?.testsCompleted ?? 0}/${activeCourse?.totalTests ?? 0} Tests",
                                  style: const TextStyle(
                                      color: ColorPalette.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600),
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    _actionButton("Continue >>>"),
                                    const SizedBox(width: 10),
                                    _actionButton("Shift Course"),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              PopularCoursesSection(popularCourses: data.popularCourses ?? []),
              const SizedBox(height: 24),
              LiveSessionSection(session: data.liveSession),
              const SizedBox(height: 24),
              CommunitySection(community: data.community),
              const SizedBox(height: 24),
              TestimonialsSection(testimonials: data.testimonials ?? []),
              const SizedBox(height: 24),
              SupportSection(support: data.support),
              const SizedBox(height: 50),
            ],
          ),
        );
      }),
    );
  }
}

Widget _actionButton(String text) {
  return Expanded(
    child: Container(
      height: 26,
      padding: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: ColorPalette.cyan,
        borderRadius: BorderRadius.circular(6),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(
            color: ColorPalette.white,
            fontWeight: FontWeight.w600,
            fontSize: 12),
      ),
    ),
  );
}
