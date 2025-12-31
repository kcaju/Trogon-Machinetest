import 'package:flutter/material.dart';
import 'package:trogon_machinetest/app_utils/color_palette.dart';
import 'package:trogon_machinetest/model/home_response_model.dart';

class LiveSessionSection extends StatelessWidget {
  final LiveSession? session;

  const LiveSessionSection({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
    if (session == null || session?.isLive != true) return const SizedBox();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: ColorPalette.yellowtext.withOpacity(0.3),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _LiveBadge(),
                const SizedBox(height: 6),
                Text(session?.title ?? "",
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(session?.instructor?.name ?? "",
                    style:
                        const TextStyle(fontSize: 12, color: Colors.black54)),
                Text(
                  "Session ${session?.sessionDetails?.sessionNumber} - "
                  "${session?.sessionDetails?.date} "
                  "${session?.sessionDetails?.time}",
                  style: const TextStyle(fontSize: 11, color: Colors.black54),
                ),
              ],
            ),
            const Spacer(),
            _outlineButton(session?.action ?? "Join"),
          ],
        ),
      ),
    );
  }
}

Widget _outlineButton(String text) {
  return Expanded(
    child: Container(
      height: 36,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: ColorPalette.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: ColorPalette.yellowtext),
      ),
      child: Text(text,
          style: const TextStyle(
              color: ColorPalette.yellowtext,
              fontSize: 14,
              fontWeight: FontWeight.w500)),
    ),
  );
}

class _LiveBadge extends StatelessWidget {
  const _LiveBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.green,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Text("Live",
          style: TextStyle(color: Colors.white, fontSize: 10)),
    );
  }
}
