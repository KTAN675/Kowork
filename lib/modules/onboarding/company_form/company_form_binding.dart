import 'package:get/get.dart';
import 'company_form_controller.dart';

class CompanyFormBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CompanyFormController());
  }
}