import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class StoragePage extends StatelessWidget {
  final box = GetStorage();

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: Text('storage'.tr)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          TextField(controller: controller, decoration: InputDecoration(labelText: 'enter_value'.tr)),
          SizedBox(height: 8),
          ElevatedButton(
            onPressed: () {
              box.write('saved_value', controller.text);
              Get.snackbar('Saved', 'Value saved to GetStorage');
            },
            child: Text('save'.tr),
          ),
          SizedBox(height: 8),
          ElevatedButton(
            onPressed: () {
              final v = box.read('saved_value') ?? '...';
              Get.defaultDialog(title: 'Stored Value', middleText: v.toString());
            },
            child: Text('read'.tr),
          ),
        ]),
      ),
    );
  }
}