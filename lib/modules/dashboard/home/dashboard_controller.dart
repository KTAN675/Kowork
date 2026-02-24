import 'package:get/get.dart';

class DashboardController extends GetxController {

  /// Tabs
  int tabIndex = 0;

  void changeTab(int index) {
    tabIndex = index;
    update();
  }

  /// Drawer State
  bool isDrawerOpen = false;

  void toggleDrawer() {
    isDrawerOpen = !isDrawerOpen;
    update();
  }

  void closeDrawer() {
    isDrawerOpen = false;
    update();
  }
}