import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trogon_machinetest/app_utils/color_palette.dart';
import 'package:trogon_machinetest/controller/subjectscontroller.dart';
import 'package:video_player/video_player.dart';
import 'package:trogon_machinetest/model/video_details_model.dart';

class SubjectsScreen extends StatefulWidget {
  const SubjectsScreen({super.key});

  @override
  State<SubjectsScreen> createState() => _SubjectsScreenState();
}

class _SubjectsScreenState extends State<SubjectsScreen> {
  VideoPlayerController? _videoController;
  final SubjectsController controller = Get.put(SubjectsController());
  Video? selectedVideo;

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  /// ================= PLAY VIDEO =================
  void playVideo(String url) {
    // Dispose old controller
    _videoController?.dispose();

    // Initialize new controller
    _videoController = VideoPlayerController.network(url)
      ..initialize().then((_) {
        setState(() {}); // Refresh UI after init
        _videoController!.play();
      });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: Icon(
            Icons.arrow_back_ios,
          )),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final videosList = controller.videoDetails.value.videos?.videos ?? [];
        if (videosList.isEmpty) {
          return const Center(child: Text("No videos available"));
        }

        // Set first video if none selected
        selectedVideo ??= videosList.first;

        // Initialize controller if not initialized
        if (_videoController == null) {
          playVideo(selectedVideo!.videoUrl ?? "");
        }

        return SingleChildScrollView(
          child: Column(
            children: [
              /// ================= VIDEO PLAYER =================
              AspectRatio(
                aspectRatio: _videoController?.value.isInitialized == true
                    ? _videoController!.value.aspectRatio
                    : 16 / 9,
                child: _videoController?.value.isInitialized == true
                    ? Stack(
                        alignment: Alignment.center,
                        children: [
                          VideoPlayer(_videoController!),
                          IconButton(
                            icon: Icon(
                              _videoController!.value.isPlaying
                                  ? Icons.pause_circle_filled
                                  : Icons.play_circle_fill,
                              size: 56,
                              color: Colors.white,
                            ),
                            onPressed: () {
                              setState(() {
                                _videoController!.value.isPlaying
                                    ? _videoController!.pause()
                                    : _videoController!.play();
                              });
                            },
                          ),
                        ],
                      )
                    : const Center(child: CircularProgressIndicator()),
              ),

              /// ================= VIDEO INFO =================
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            selectedVideo?.title ?? "",
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            selectedVideo?.description ?? "",
                            style: const TextStyle(
                                fontSize: 13, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        border:
                            Border.all(color: Colors.grey.shade300, width: 1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.download, size: 20),
                    ),
                  ],
                ),
              ),

              /// ================= VIDEO LIST =================
              Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: LinearGradient(
                    colors: [
                      Colors.cyan.shade50,
                      Colors.cyan.shade100,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        "Meditation Journey",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: videosList.length,
                      itemBuilder: (context, index) {
                        final item = videosList[index];
                        return _videoTile(item);
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  /// ================= VIDEO TILE =================
  Widget _videoTile(Video item) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        children: [
          /// STATUS ICON
          Column(
            children: [
              _statusIcon(item),
              const SizedBox(height: 8),
            ],
          ),
          const SizedBox(width: 12),

          /// CONTENT
          Expanded(
            child: GestureDetector(
              onTap: item.status != "locked"
                  ? () {
                      setState(() {
                        selectedVideo = item;
                        playVideo(item.videoUrl ?? "");
                      });
                    }
                  : null,
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.title ?? "",
                            style:
                                const TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 4),
                        Text(
                          item.description ?? "",
                          style:
                              const TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                    Icon(
                      item.status == "locked" ? Icons.lock : Icons.play_circle,
                      color:
                          item.status == "locked" ? Colors.grey : Colors.black,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusIcon(Video item) {
    if (item.status == "completed") {
      return const CircleAvatar(
        radius: 14,
        backgroundColor: ColorPalette.dotsGreen,
        child: Icon(Icons.check, size: 16, color: Colors.white),
      );
    }
    if (item.status == "locked") {
      return const CircleAvatar(
        radius: 14,
        backgroundColor: Colors.white,
        child: Icon(Icons.lock, size: 16, color: Colors.grey),
      );
    }
    return const CircleAvatar(
      radius: 14,
      backgroundColor: Colors.cyan,
      child: Icon(Icons.play_arrow, size: 16, color: Colors.white),
    );
  }
}
