import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_3/bindings/login_binnding.dart';
import 'package:pas_mobile_11pplg2_3/bindings/register_binding.dart';
import 'package:pas_mobile_11pplg2_3/main.dart';
import 'package:pas_mobile_11pplg2_3/pages/Login_page.dart';
import 'package:pas_mobile_11pplg2_3/pages/favorit_page.dart';
import 'package:pas_mobile_11pplg2_3/pages/home_page.dart';
import 'package:pas_mobile_11pplg2_3/pages/register_page.dart';
import 'package:pas_mobile_11pplg2_3/routes/routes.dart';

class AppPages{
  static final pages = [
      GetPage(name: AppRoutes.homepage, page: () => HomePage()),
      GetPage(name: AppRoutes.loginpage, page:() => LoginPage(), binding: LoginBinnding()),
      GetPage(name: AppRoutes.RegisterPage, page:() => RegisterPage(), binding: RegisterBinding()),
      GetPage(name: AppRoutes.FavoritePage, page:() => FavoritePage(), binding: RegisterBinding()),

  ];
}