import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_3/controllers/login_page_controller.dart';

class LoginBinnding extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut<LoginPageController>(()=>LoginPageController());
  }
}