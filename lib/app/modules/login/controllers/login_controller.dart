import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_absen/app/routes/app_pages.dart';

class LoginController extends GetxController {
  RxBool isLoading = false.obs;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  FirebaseAuth auth = FirebaseAuth.instance;

  Future<void> login() async {
    if (emailController.text.isNotEmpty && passwordController.text.isNotEmpty) {
      isLoading.value = true;
      try {
        UserCredential userCredential = await auth.signInWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text,
        );
        if (userCredential.user != null) {
          if (userCredential.user!.emailVerified == true) {
            isLoading.value = false;
            if (passwordController.text == "password") {
              Get.offAllNamed(Routes.NEW_PASSWORD);
            } else {
              Get.offAllNamed(Routes.HOME);
            }
          } else {
            Get.defaultDialog(
              title: "berlum melakuakan verifikasi",
              middleText: "silahkan melakukan verifikasi email terlebih dahulu",
              actions: [
                OutlinedButton(
                  onPressed: () {
                    isLoading.value = false;
                    Get.back();
                  },
                  child: Text("cancel"),
                ),
                ElevatedButton(
                  onPressed: () async {
                    try {
                      await userCredential.user!.sendEmailVerification();
                      Get.back();
                      Get.snackbar(
                        "berhasil",
                        "Email verifikasi telah dikirim, silahkan cek email Anda",
                      );
                      isLoading.value = false;
                    } catch (e) {
                      isLoading.value = false;
                      Get.snackbar(
                        "terjadi kesalahan",
                        "Tidak dapat mengirim email verifikasi. hubungi admin",
                      );
                    }
                  },
                  child: Text('Kirim Ulang'),
                ),
              ],
            );
          }
        }
        isLoading.value = false;
      } on FirebaseAuthException catch (e) {
        isLoading.value = false;
        if (e.code == 'user-not-found') {
          Get.snackbar("terjadi kesalahan", "email dan Email tidak terdaftar");
        } else if (e.code == 'wrong-password') {
          Get.snackbar("terjadi kesalahan", "password salah");
        }
      } catch (e) {
        isLoading.value = false;
        Get.snackbar("terjadi kesalahan", "Tidak dapat Login");
      }
    } else {
      Get.snackbar("terjadi kesalahan", "email dan password wajib disis");
    }
  }
}
