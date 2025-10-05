import 'package:flutter/widgets.dart';
import 'package:flutter_getx_full_demo/app/routes/app_pages.dart';
import 'package:get/get.dart';
import '../../controllers/user_controller.dart';
class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    try {
      final user = Get.find<UserController>();
      if (!user.isLoggedIn.value) {
        return RouteSettings(name: Routes.LOGIN);
      }
    } catch (e) {
      return RouteSettings(name: Routes.LOGIN);
    }
    return null;
  }
}