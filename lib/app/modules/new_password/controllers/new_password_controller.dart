import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_absen/app/routes/app_pages.dart';

class NewPasswordController extends GetxController {
  TextEditingController newPasswordController = TextEditingController();
  FirebaseAuth auth = FirebaseAuth.instance;
  void newPassword() async {
    if (newPasswordController.text.isNotEmpty) {
      if (newPasswordController.text != "passowrd") {
        try {
          await auth.currentUser!.updatePassword(newPasswordController.text);
          String email = auth.currentUser!.email!;
          await auth.signOut();
          await auth.signInWithEmailAndPassword(
            email: email,
            password: newPasswordController.text,
          );
          Get.offAllNamed(Routes.HOME);
        } on FirebaseAuthException catch (e) {
          if (e.code == 'week-password') {
            Get.snackbar(
              "terjadi kesalahan",
              "password yang digunakan terlalu pendek. minimal 6 karakter",
            );
          }
        } catch (e) {
          Get.snackbar(
            "terjadi kesalahan",
            "tidak dapat mengganti password. hubungi admin",
          );
        }
      } else {
        Get.snackbar(
          "terjadi kesalahan",
          "Password baru tidak boleh 'password'",
        );
      }
    } else {
      Get.snackbar("terjadi kesalahan", "Password baru tidak boleh kosong");
    }
  }
}
