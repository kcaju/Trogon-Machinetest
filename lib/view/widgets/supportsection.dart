import 'package:flutter/material.dart';
import 'package:trogon_machinetest/app_utils/color_palette.dart';
import 'package:trogon_machinetest/model/home_response_model.dart';

class SupportSection extends StatelessWidget {
  final Support? support;

  const SupportSection({super.key, required this.support});

  @override
  Widget build(BuildContext context) {
    if (support == null) return const SizedBox();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          /// MAIN WHITE CONTAINER
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  support?.title ?? "",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                Text(
                  support?.description ?? "",
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 16),
                Text(
                  support?.exampleQuestion ?? "",
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                SizedBox(
                  height: 50,
                ),
                Row(
                  children: support!.actions!
                      .map(
                        (a) => Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: _outlineButton(a.label ?? "", a.icon ?? ""),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),

          /// RIGHT SIDE CIRCLE BACKGROUND
          Positioned(
            top: 35,
            right: -12,
            child: Container(
              height: 90,
              width: 90,
              decoration: const BoxDecoration(
                color: Color(0xFFFFE3E2),
                shape: BoxShape.circle,
              ),
            ),
          ),

          /// ASSET IMAGE OVER CIRCLE
          Positioned(
            top: 00,
            right: -50,
            child: Image.asset(
              "assets/images/img3.png",
              height: 178,
              width: 178,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}

Widget _outlineButton(String text, icon) {
  return Expanded(
    child: Container(
      height: 36,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: ColorPalette.grey),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(icon,
              style: const TextStyle(color: ColorPalette.black, fontSize: 12)),
          Text(text,
              style: const TextStyle(color: ColorPalette.black, fontSize: 12)),
        ],
      ),
    ),
  );
}
