import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/user_controller.dart';
import '../../app/routes/app_pages.dart';

class LoginPage extends StatelessWidget {
  final userController = Get.find<UserController>();
  final TextEditingController usernameCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          TextField(controller: usernameCtrl, decoration: InputDecoration(labelText: 'Username')),
          SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              userController.login(usernameCtrl.text);
              Get.offNamed(Routes.HOME);
            },
            child: Text('Login'),
          )
        ]),
      ),
    );
  }
}