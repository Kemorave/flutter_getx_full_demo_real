import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'dart:ui';

class HomeController extends GetxController {
  final box = GetStorage();

  var searchQuery = ''.obs;

  var allItems = <String>[
    'Dashboard',
    'Profile',
    'Settings',
    'Notifications',
    'Reports',
    'Messages',
    'Users',
    'Help Center'
  ].obs;
  var filteredItems = <String>[].obs;

  var welcome = 'welcome'.obs;

  @override
  void onInit() {
    super.onInit();

    filteredItems.assignAll(allItems);

    debounce(searchQuery, (_) {
      final query = searchQuery.value.trim();
      if (query.isEmpty) {
        filteredItems.assignAll(allItems);
      } else {
        filteredItems.assignAll(
          allItems
              .where((item) => item.toLowerCase().contains(query.toLowerCase()))
              .toList(),
        );
      }
    }, time: const Duration(milliseconds: 400));
  }

  void setLang(String code) {
    if (code == 'en') Get.updateLocale(const Locale('en', 'US'));
    if (code == 'es') Get.updateLocale(const Locale('es', 'ES'));
    if (code == 'ar') Get.updateLocale(const Locale('ar', 'SA'));
  }

  void saveTheme(bool dark) => box.write('isDark', dark);
  bool isDarkTheme() => box.read('isDark') ?? false;
}
