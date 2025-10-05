import 'package:flutter/material.dart';
import 'package:flutter_getx_full_demo/controllers/network_controller.dart';
import 'package:get/get.dart';
import '../../app/routes/app_pages.dart';

class NetworkPage extends StatelessWidget {
  final NetworkController c = Get.put(NetworkController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('network'.tr)),
      body: c.obx(
        (data) => ListView.builder(
          itemCount: data!.length,
          itemBuilder: (_, i) => ListTile(
            title: Text(data[i]['title'] ?? ''),
            onTap: () => Get.toNamed(Routes.DETAILS, arguments: data[i]),
          ),
        ),
        onLoading: Center(child: CircularProgressIndicator()),
        onEmpty: Center(child: Text('No posts found')),
        onError: (err) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(err ?? 'Unknown error'),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: c.fetchPosts,
                child: Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
