import 'package:flutter_getx_full_demo/services/api_service.dart';
import 'package:get/get.dart';

class NetworkController extends GetxController with StateMixin<List<dynamic>> {
  final ApiService api = Get.find();

  @override
  void onInit() {
    super.onInit();
    fetchPosts();
  }

  Future<void> fetchPosts() async {
    change(null, status: RxStatus.loading());
    try {
      final res = await api.fetchPosts();
      if (res.statusCode == 200) {
        final List<dynamic> data = res.body;
        change(data, status: RxStatus.success());
      } else {
        change(null, status: RxStatus.error("Error: ${res.statusCode}"));
      }
    } catch (e) {
      change(null, status: RxStatus.error("Exception: $e"));
    }
  }
}
