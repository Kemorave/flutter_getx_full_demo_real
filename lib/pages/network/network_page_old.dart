import 'package:flutter/material.dart';
import 'package:flutter_getx_full_demo/app/routes/app_pages.dart';
import 'package:get/get.dart';
import '../../services/api_service.dart'; 

class NetworkPage extends StatefulWidget {
  @override
  _NetworkPageState createState() => _NetworkPageState();
}

class _NetworkPageState extends State<NetworkPage> {
  final ApiService api = Get.find();
  var posts = <dynamic>[].obs;
  var loading = false.obs;

  void load() async {
    loading.value = true;
    final res = await api.fetchPosts();
    if (res.statusCode == 200) {
      posts.assignAll(res.body);
    } else {
      Get.snackbar('Error', 'Failed to fetch posts: ${res.statusCode}');
    }
    loading.value = false;
  }

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: 200), load);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('network'.tr)),
      body: Obx(() {
        if (loading.value) return Center(child: CircularProgressIndicator());
        return ListView.builder(
          itemCount: posts.length,
          itemBuilder: (_, i) => ListTile(
            title: Text(posts[i]['title'] ?? ''),
            onTap: () => Get.toNamed(Routes.DETAILS, arguments: posts[i]),
          ),
        );
      }),
    );
  }
}