import 'package:get/get.dart';

class RoleSelectController extends GetxController {

  String selectedRole = "";

  void selectRole(String role) {
    selectedRole = role;
    update();
  }

  bool get canContinue => selectedRole.isNotEmpty;
}