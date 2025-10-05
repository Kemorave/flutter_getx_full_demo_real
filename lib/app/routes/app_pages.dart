import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../bindings/home_binding.dart';
import '../middleware/auth_middleware.dart';
import '../../pages/home/home_page.dart';
import '../../pages/login/login_page.dart';
import '../../pages/counter/counter_page.dart';
import '../../pages/storage/storage_page.dart';
import '../../pages/network/network_page_old.dart';
import '../../pages/details/details_page.dart';

part 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: Routes.LOGIN, page: () => LoginPage()),
    GetPage(
        name: Routes.HOME,
        page: () => HomePage(),
        binding: HomeBinding(),
        middlewares: [AuthMiddleware()]),
    GetPage(name: Routes.COUNTER, page: () => CounterPage()),
    GetPage(name: Routes.STORAGE, page: () => StoragePage()),
    GetPage(name: Routes.NETWORK, page: () => NetworkPage()),
    GetPage(
        name: Routes.DETAILS,
        page: () {
          final title = Get.arguments?['title'];
          final body = Get.arguments?['body'];

          return DetailsPage(title: title, body: body);
        }),
  ];
}
