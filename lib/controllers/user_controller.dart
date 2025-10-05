import 'package:get/get.dart';

class UserController extends GetxController {
  var isLoggedIn = false.obs;
  var username = ''.obs;

  void login(String name) {
    username.value = name;
    isLoggedIn.value = true;
  }

  void logout() {
    username.value = '';
    isLoggedIn.value = false;
  }
}