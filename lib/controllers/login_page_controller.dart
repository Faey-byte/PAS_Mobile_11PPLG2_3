import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pas_mobile_11pplg2_3/models/login_model.dart';
import 'package:pas_mobile_11pplg2_3/routes/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
class LoginPageController extends GetxController {
  var isLoading = false.obs;
  var username = ''.obs;
  var password = ''.obs;
  Future<void> login()  async{
    isLoading.value =true;
    try{
      var url = Uri.parse('https://mediadwi.com/api/latihan/login');
      var response = await http.post(url, body: {
      "username": username.value,
      "password": password.value,

      });
      if(response.statusCode == 200) {
        final loginResponse = loginModelFromJson(response.body);
        Get.snackbar( 
          loginResponse.status ? "Sukses" : "Gagal",
          loginResponse.message,
          snackPosition: SnackPosition.TOP,
          );
          if(loginResponse.status && loginResponse.token.isNotEmpty){
            final prefs = await SharedPreferences.getInstance();
            await prefs.setString("token", loginResponse.token);
            isLoading.value = false;
            Get.offAllNamed(AppRoutes.homepage);
          }
      }else{
          Get.snackbar(
          "Error",
          "Server error: ${response.statusCode}",
          snackPosition: SnackPosition.TOP,
        );
      }
    }catch (e) {
      Get.snackbar("Exception", e.toString(), snackPosition: SnackPosition.TOP);
    } finally {
      isLoading.value = false;
    }
  } 
}