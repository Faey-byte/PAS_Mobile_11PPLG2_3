import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pas_mobile_11pplg2_3/routes/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pas_mobile_11pplg2_3/models/register_model.dart';
class RegisterPageController extends GetxController {
  final username = TextEditingController();
  final password = TextEditingController();
  final fullname = TextEditingController();
  final email = TextEditingController();
  
  var isLoading = false.obs;
  var registerstatus = ''.obs;
  Future<void> register() async{
     isLoading.value =true;
     registerstatus.value = "";
     final user = username.text.trim();
    final pass = password.text.trim();
    final full_name = password.text.trim();
    final emails = email.text.trim();

     if (user.isEmpty || pass.isEmpty || full_name.isEmpty || emails.isEmpty) {
      Get.snackbar("Error", "Tidak Boleh ada yang kosong");
      return;
    }
  try{
    final url = Uri.parse('https://mediadwi.com/api/latihan/register-user');

    final response = await http.post(
        url,
        body: {
          'username': user,
          'password': pass,
          'full_name': full_name,
          'email': email,
        },
      );
  if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final registerModel = Registermodel.fromJson(data);

        if (registerModel.status == true) {
          final prefs = await SharedPreferences.getInstance();

          await prefs.setString('username', user);
          await prefs.setString('full_name', full_name);
          await prefs.setString('email', emails);

          Get.snackbar(
            "Sukses",
            registerModel.message,
            snackPosition: SnackPosition.TOP,
            duration: const Duration(seconds: 2),
          );

          Get.offAllNamed(AppRoutes.loginpage);
        } else {
          registerstatus.value = "register gagal: ${registerModel.message}";
          Get.snackbar("Gagal", registerModel.message);
        }
      } else {
        registerstatus.value = "Error: ${response.statusCode}";
        Get.snackbar("Error", "Kode HTTP: ${response.statusCode}");
      }   
    } catch (e) {
      registerstatus.value = "Terjadi kesalahan: $e";
      Get.snackbar("Error", "Terjadi kesalahan: $e");
    } 
    isLoading.value = false;
  }

  @override
  void onClose() {
    username.dispose();
    password.dispose();
    fullname.dispose();
    email.dispose();
    super.onClose();
  }
}
