import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constant/app_config.dart';
import '../../../routes/app_routes.dart';

class CompanyFormController extends GetxController {

  final businessType = TextEditingController();

  final companyName = TextEditingController();
  final aboutCompany = TextEditingController();

  final address = TextEditingController();
  final city = TextEditingController();
  final state = TextEditingController();

  final contactName = TextEditingController();
  final designation = TextEditingController();
  final mobile = TextEditingController();
  final whatsapp = TextEditingController();
  final email = TextEditingController();

  bool loading = false;

  /// VALIDATION
  bool validate() {

    /// 🔥 DEV MODE SKIP
    if (AppConfig.skipFormValidation) return true;

    if (businessType.text.isEmpty) {
      toast("Select business type");
      return false;
    }

    if (companyName.text.isEmpty) {
      toast("Enter company name");
      return false;
    }

    if (mobile.text.length != 10) {
      toast("Enter valid mobile number");
      return false;
    }

    return true;
  }
  /// CONTINUE BUTTON
  Future<void> continuePressed() async {

    if (!validate()) return;

    loading = true;
    update();

    ///  FUTURE API CALL HERE
    await Future.delayed(const Duration(seconds: 1));

    loading = false;
    update();

    /// GO SUCCESS SCREEN
    Get.offNamed(Routes.accountCreated);
  }

  /// SIMPLE TOAST (replace snackbar)
  void toast(String msg) {
    Get.showSnackbar(
      GetSnackBar(
        message: msg,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  void onClose() {
    businessType.dispose();
    companyName.dispose();
    aboutCompany.dispose();
    address.dispose();
    city.dispose();
    state.dispose();
    contactName.dispose();
    designation.dispose();
    mobile.dispose();
    whatsapp.dispose();
    email.dispose();
    super.onClose();
  }
}