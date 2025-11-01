import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AddPegawaiController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isLoadingAddPegawai = false.obs;
  TextEditingController nameController = TextEditingController();
  TextEditingController nipController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordAdminController = TextEditingController();
  TextEditingController jobController = TextEditingController();
  FirebaseAuth auth = FirebaseAuth.instance;
  FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<void> prosesAddPegawai() async {
    if (passwordAdminController.text.isNotEmpty) {
      isLoadingAddPegawai.value = true;
      try {
        String emailAdmin = auth.currentUser!.email!;
        UserCredential adminCredential = await auth.signInWithEmailAndPassword(
          email: emailAdmin,
          password: passwordAdminController.text,
        );

        UserCredential userCredential = await auth
            .createUserWithEmailAndPassword(
              email: emailController.text,
              password: "password",
            );

        if (userCredential.user != null) {
          String uid = userCredential.user!.uid;

          await firestore.collection("pegawai").doc(uid).set({
            "nip": nipController.text,
            "name": nameController.text,
            "email": emailController.text,
            "job": jobController.text,
            "uid": uid,
            "role": "pegawai",
            "createdAt": DateTime.now().toIso8601String(),
          });

          await userCredential.user!.sendEmailVerification();
          await auth.signOut();
          UserCredential adminCredential = await auth
              .signInWithEmailAndPassword(
                email: emailAdmin,
                password: passwordAdminController.text,
              );
          Get.back();
          Get.back();
          Get.snackbar("berhasil", "pegawai berhasil ditambahkan");
        }
        isLoadingAddPegawai.value = false;
      } on FirebaseAuthException catch (e) {
        isLoadingAddPegawai.value = false;
        if (e.code == 'weak-password') {
          Get.snackbar(
            "terjadi Kesalahan",
            "password yang digunakan tetlalu pendek",
          );
        } else if (e.code == 'email-already-in-use') {
          Get.snackbar("terjadi Kesalahan", "email sudah terdaftar");
        } else if (e.code == 'worng-password') {
          Get.snackbar("terjadi Kesalahan", "password admin salah");
        } else {
          Get.snackbar("terjadi Kesalahan", "${e.code}");
        }
      } catch (e) {
        isLoadingAddPegawai.value = false;
        Get.snackbar("terjadi Kesalahan", "tidak dapat menambahkan pegawai");
      }
    } else {
      isLoading.value = false;
      Get.snackbar("terjadi kesalahan", "Password wajib di isi");
    }
  }

  Future<void> addPegawai() async {
    if (nameController.text.isNotEmpty &&
        nipController.text.isNotEmpty &&
        emailController.text.isNotEmpty &&
        jobController.text.isNotEmpty) {
      isLoading.value = true;
      Get.defaultDialog(
        title: "validasi admin",
        content: Column(
          children: [
            Text("masukan password validasi admin!"),
            SizedBox(height: 10),
            TextField(
              controller: passwordAdminController,
              autocorrect: false,
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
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
              if (isLoadingAddPegawai.isFalse) {
                await prosesAddPegawai();
              }
              isLoading.value = false;
            },
            child: Text(
              isLoadingAddPegawai.isFalse ? "add pegawai" : "loading...",
            ),
          ),
        ],
      );
    } else {
      Get.snackbar("terjadi Kesalahan", "Nip, Nama, dan Email harus diisi");
    }
  }
}
