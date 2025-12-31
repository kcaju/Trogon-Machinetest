import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:trogon_machinetest/model/video_details_model.dart';

class SubjectsController extends GetxController {
  var isLoading = true.obs;
  var videoDetails = VideoDetailsModel().obs;

  late VideoDetailsModel apiData;

  @override
  void onInit() {
    super.onInit();
    fetchVideos();
  }

  Future<void> fetchVideos() async {
    try {
      isLoading(true);
      final url = Uri.parse("https://trogon.info/task/api/video_details.php");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        apiData = videoDetailsModelFromJson(response.body);
        videoDetails.value = apiData;
      } else {
        Get.snackbar("Error", "Failed to load videos");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading(false);
    }
  }
}
