import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class ForgotPasswordController extends GetxController {
  RxBool isLoading = false.obs;
  TextEditingController emailController = TextEditingController();
  FirebaseAuth auth = FirebaseAuth.instance;
  void sendEmail() async {
    if (emailController.text.isNotEmpty) {
      isLoading.value = true;
      try {
        await auth.sendPasswordResetEmail(email: emailController.text);
        Get.snackbar("berhasil", "link reset password terkirim ke email anda");
        Get.back();
      } catch (e) {
        Get.snackbar(
          "terjadi kesalahan",
          "tidak dapat mengirim link reset password",
        );
      } finally {
        isLoading.value = false;
      }
    }
  }
}
