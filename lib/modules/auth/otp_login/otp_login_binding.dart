import 'package:get/get.dart';
import 'otp_login_controller.dart';

class OtpLoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OtpLoginController>(() => OtpLoginController());
  }
}