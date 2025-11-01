import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class UpdatePasswordController extends GetxController {
  RxBool isLoading = false.obs;
  TextEditingController currentPasswordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmNewPasswordController = TextEditingController();

  FirebaseAuth auth = FirebaseAuth.instance;

  void updatePassword() async {
    if (currentPasswordController.text.isNotEmpty &&
        newPasswordController.text.isNotEmpty &&
        confirmNewPasswordController.text.isNotEmpty) {
      if (newPasswordController.text == confirmNewPasswordController.text) {
        isLoading.value = true;
        try {
          String email = auth.currentUser!.email!;
          await auth.signInWithEmailAndPassword(
            email: email,
            password: currentPasswordController.text,
          );
          await auth.currentUser!.updatePassword(newPasswordController.text);
          await auth.signOut();

          Get.back();
          Get.snackbar("berhasil", "berhasil mengupdate password");
        } on FirebaseAuthException catch (e) {
          if (e.code == 'wrong-password') {
            Get.snackbar("terjadi kesalahan", "password sekarang salah");
          } else {
            Get.snackbar("terjadi kesalahan", "${e.code.toLowerCase()}");
          }
        } catch (e) {
          Get.snackbar("terjadi kesalahan", "tidak dapat ganti password");
        } finally {
          isLoading.value = false;
        }
      } else {
        Get.snackbar(
          "terjadi kesalahan",
          "password baru dan konfirmasi password baru tidak sesuai",
        );
      }
    } else {
      Get.snackbar("terjadi kesalahan", "Semua field harus diisi");
    }
  }
}
