import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_3/controllers/register_page_controller.dart';

class RegisterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RegisterPageController>(() => RegisterPageController());
  }

}