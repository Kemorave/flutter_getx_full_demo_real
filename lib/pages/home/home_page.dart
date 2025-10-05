import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/home_controller.dart';
import '../../app/routes/app_pages.dart';

class HomePage extends GetView<HomeController> {
  @override
  Widget build(BuildContext context) {
    final c = controller;
    final searchCtrl = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('GetX Full Demo')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Obx(() => Text(
                    'welcome_text'.tr + ': ' + c.welcome.value,
                    style: const TextStyle(fontSize: 18),
                  )),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Get.toNamed(Routes.COUNTER),
                child: Text('counter'.tr),
              ),
              ElevatedButton(
                onPressed: () => Get.toNamed(Routes.STORAGE),
                child: Text('storage'.tr),
              ),
              ElevatedButton(
                onPressed: () => Get.toNamed(Routes.NETWORK),
                child: Text('network'.tr),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  ElevatedButton(
                      onPressed: () => c.setLang('en'),
                      child: const Text('English')),
                  const SizedBox(width: 8),
                  ElevatedButton(
                      onPressed: () => c.setLang('es'),
                      child: const Text('Español')),
                  const SizedBox(width: 8),
                  ElevatedButton(
                      onPressed: () => c.setLang('ar'),
                      child: const Text('العربية')),
                ],
              ),
              const SizedBox(height: 16),
              TextField(
                controller: searchCtrl,
                decoration: InputDecoration(
                  labelText: 'Search with reactive workers',
                  prefixIcon: const Icon(Icons.search),
                  border: const OutlineInputBorder(),
                ),
                onChanged: (val) => c.searchQuery.value = val,
              ),
              Obx(() {
                if (c.filteredItems.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: Text('No results found type ' 'a' ''),
                  );
                }
                return Container(
                  margin: const EdgeInsets.only(top: 8),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade400),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: c.filteredItems
                        .map(
                          (item) => ListTile(
                            title: Text(item),
                            onTap: () {
                              Get.snackbar('Selected', item,
                                  snackPosition: SnackPosition.BOTTOM);
                            },
                          ),
                        )
                        .toList(),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
