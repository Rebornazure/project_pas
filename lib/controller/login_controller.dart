import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:project_pas/routes.dart';

class LoginController extends GetxController {
  TextEditingController txtUsername = TextEditingController();
  TextEditingController txtPassword = TextEditingController();
  
  var isLoading = false.obs;

  void login() async {
    if(txtUsername.text.toString().isEmpty || txtPassword.text.toString().isEmpty){
      Get.snackbar('Error', 'Username dan Password tidak boleh kosong');
    }else{
      try{
        isLoading.value = true;

        final url = Uri.parse('https://mediadwi.com/api/latihan/login');
        final response = await http.post(url, body: {
          'username': txtUsername.text.toString(),
          'password': txtPassword.text.toString(),
        });

        isLoading.value = false;

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          if (data['status'] == true) {
            Get.snackbar('Berhasil', data['message']);
             Get.offNamed(Routes.menudrawer);
          } else {
            Get.snackbar('Gagal', data['message']);
          }
        }else{
          Get.snackbar('Error', 'Terjadi kesalahan saat login');
        }
      }catch(e){
        Get.snackbar('Gagal', e.toString());
      }
    }

  }

}