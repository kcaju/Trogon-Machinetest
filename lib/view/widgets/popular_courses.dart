import 'package:flutter/material.dart';
import 'package:trogon_machinetest/app_utils/color_palette.dart';
import 'package:trogon_machinetest/model/home_response_model.dart';

class PopularCoursesSection extends StatefulWidget {
  final List<PopularCourse> popularCourses;

  const PopularCoursesSection({super.key, required this.popularCourses});

  @override
  State<PopularCoursesSection> createState() => _PopularCoursesSectionState();
}

class _PopularCoursesSectionState extends State<PopularCoursesSection> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final categories = widget.popularCourses;
    final courses =
        categories.isNotEmpty ? categories[selectedIndex].courses ?? [] : [];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text("Popular Courses",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text("View all",
                  style: TextStyle(color: ColorPalette.cyan, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 12),

          /// Category Chips
          SizedBox(
            height: 36,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (_, index) {
                final item = categories[index];
                final active = selectedIndex == index;

                return GestureDetector(
                  onTap: () => setState(() => selectedIndex = index),
                  child: Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: active
                          ? ColorPalette.cyan
                          : ColorPalette.cyan.withOpacity(.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      item.name ?? "",
                      style: TextStyle(
                        color: active ? Colors.white : ColorPalette.cyan,
                        fontSize: 12,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 16),

          /// Course Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: courses.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 1,
              crossAxisSpacing: 12,
              childAspectRatio: 0.75,
            ),
            itemBuilder: (_, index) {
              final course = courses[index];
              return CourseCard(course: course);
            },
          ),
        ],
      ),
    );
  }
}

class CourseCard extends StatelessWidget {
  final HeroBanner course;

  const CourseCard({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          /// IMAGE
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              course.image ?? "",
              width: 156,
              height: 98,
              fit: BoxFit.cover,
            ),
          ),

          /// WHITE OVERLAP CARD
          Positioned(
            left: 0,
            right: 30,
            bottom: 100, // 👈 overlap amount
            child: Container(
              width: 141,
              height: 72,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 6,
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    course.title ?? "",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  _smallActionButton(course.action ?? "Explore More"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Widget _smallActionButton(String text) {
  return Container(
    height: 26,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: ColorPalette.cyan,
      borderRadius: BorderRadius.circular(6),
    ),
    child: Text(
      text,
      style: const TextStyle(
          color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12),
    ),
  );
}
