import 'package:get/get.dart';

class LoginTypeController extends GetxController {
  String selected = '';

  void select(String type) {
    selected = type;
    update();
  }
}
