import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_pas/routes.dart';
import 'package:project_pas/controller/keranjangbelanja_controller.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'PAS Android',
      initialRoute: Routes.login,
      getPages: Routes.myPages,
      initialBinding: BindingsBuilder(() {
        Get.put(KeranjangBelanjaController(), permanent: true);
      }),
    );
  }
}
