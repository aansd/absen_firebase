import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/update_password_controller.dart';

class UpdatePasswordView extends GetView<UpdatePasswordController> {
  const UpdatePasswordView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Update Password'), centerTitle: true),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          TextField(
            controller: controller.currentPasswordController,
            autocorrect: false,
            obscureText: true,
            decoration: InputDecoration(
              labelText: "current password",
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 10),
          TextField(
            controller: controller.newPasswordController,
            autocorrect: false,
            obscureText: true,
            decoration: InputDecoration(
              labelText: "new password",
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 10),
          TextField(
            controller: controller.confirmNewPasswordController,
            autocorrect: false,
            obscureText: true,
            decoration: InputDecoration(
              labelText: "confirm new password",
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 10),
          Obx(
            () => ElevatedButton(
              onPressed: () {
                if (controller.isLoading.isFalse) {
                  controller.updatePassword();
                }
              },
              child: Text(
                (controller.isLoading.isFalse)
                    ? "upadate password"
                    : "loading...",
              ),
            ),
          ),
        ],
      ),
    );
  }
}
