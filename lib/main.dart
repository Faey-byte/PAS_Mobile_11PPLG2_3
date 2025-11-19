import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_3/routes/pages.dart';
import 'package:pas_mobile_11pplg2_3/routes/routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Login API Example',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: AppRoutes.loginpage,
      getPages: AppPages.pages,
    );
  }
}