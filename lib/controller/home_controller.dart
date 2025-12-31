import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../model/home_response_model.dart';

class HomeController extends GetxController {
  var isLoading = true.obs;
  var homeData = HomeResponseModel().obs;
  var currentBanner = 0.obs;

  final String apiUrl = "https://trogon.info/task/api/home.php";

  @override
  void onInit() {
    super.onInit();
    fetchHomeData();
  }

  Future<void> fetchHomeData() async {
    try {
      isLoading(true);
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        homeData.value = homeResponseModelFromJson(response.body);
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading(false);
    }
  }
}
