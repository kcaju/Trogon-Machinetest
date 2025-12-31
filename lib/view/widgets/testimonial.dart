import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:trogon_machinetest/app_utils/color_palette.dart';
import 'package:trogon_machinetest/model/home_response_model.dart';

class TestimonialsSection extends StatelessWidget {
  final List<Testimonial> testimonials;

  const TestimonialsSection({super.key, required this.testimonials});

  @override
  Widget build(BuildContext context) {
    final active = testimonials.where((e) => e.isActive == true).toList();

    if (active.isEmpty) return const SizedBox();

    return Padding(
      padding: const EdgeInsets.only(left: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("What Learners Are Saying",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          CarouselSlider.builder(
            itemCount: active.length,
            itemBuilder: (_, index, __) {
              final item = active[index];
              return _reviewCard(item);
            },
            options: CarouselOptions(
              height: 150,
              viewportFraction: 0.85,
            ),
          ),
        ],
      ),
    );
  }
}

Widget _reviewCard(Testimonial item) {
  return Container(
    margin: const EdgeInsets.only(right: 12),
    width: 311,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.08),
          blurRadius: 8,
        ),
      ],
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        /// TOP – NAME & STARS (CYAN BG)
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: ColorPalette.cyan,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(16),
            ),
          ),
          child: Row(
            children: [
              /// Avatar
              CircleAvatar(
                  radius: 16,
                  backgroundColor: Colors.white,
                  child: Image.network(item.learner?.avatar ?? "")),
              const SizedBox(width: 10),

              /// Name + Stars
              Expanded(
                child: Text(
                  "${item.learner?.name ?? ""}  ⭐⭐⭐⭐⭐",
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),

        /// BOTTOM – REVIEW (WHITE BG)
        Container(
          padding: const EdgeInsets.all(14),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(16),
            ),
          ),
          child: Text(
            item.review ?? "",
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black87,
              height: 1.4,
            ),
          ),
        ),
      ],
    ),
  );
}
