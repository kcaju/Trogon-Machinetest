import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:trogon_machinetest/app_utils/color_palette.dart';
import 'package:trogon_machinetest/model/home_response_model.dart';

class CommunitySection extends StatelessWidget {
  final Community? community;

  const CommunitySection({super.key, required this.community});

  @override
  Widget build(BuildContext context) {
    if (community == null) return const SizedBox();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  backgroundColor: ColorPalette.cyan,
                  child: Icon(Icons.groups, color: Colors.white, size: 18),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(community?.name ?? "",
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text("${community?.activeMembers ?? 0} active members",
                        style:
                            const TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(community?.description ?? "",
                style: const TextStyle(fontSize: 12)),
            const SizedBox(height: 10),
            Center(
              child: Text(community?.action ?? "",
                  style: const TextStyle(
                      color: ColorPalette.cyan, fontWeight: FontWeight.w600)),
            ),
          ],
        ),
      ),
    );
  }
}
