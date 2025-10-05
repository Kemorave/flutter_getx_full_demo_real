import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'counter_controller.dart';

class CounterPage extends StatelessWidget {
  final  c = Get.put(CounterController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('counter'.tr)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Obx(() => Text('Reactive count: ${c.rxCount.value}', style: TextStyle(fontSize: 18))),
            SizedBox(height: 8),
            ElevatedButton(onPressed: c.incrementRx, child: Text('increment_reactive'.tr)),
            Divider(),
            GetBuilder<CounterController>(
              builder: (_) => Text('Simple count: ${_.simpleCount}', style: TextStyle(fontSize: 18)),
            ),
            ElevatedButton(onPressed: c.incrementSimple, child: Text('increment_simple'.tr)),
          ],
        ),
      ),
    );
  }
}