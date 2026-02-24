import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'dashboard_navigator.dart';
import 'customers_navigator.dart';
import 'leads_navigator.dart';
import 'calendar_navigator.dart';
import 'profile_navigator.dart';

class AppNavigationController extends GetxController
    with WidgetsBindingObserver {

  int currentIndex = 0;

  /// Navigator keys for each tab
  final List<GlobalKey<NavigatorState>> navigatorKeys = [
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
  ];

  /// Tabs with independent navigation stacks
  List<Widget> get tabs => [
    DashboardNavigator(navigatorKey: navigatorKeys[0]),
    CustomersNavigator(navigatorKey: navigatorKeys[1]),
    LeadsNavigator(navigatorKey: navigatorKeys[2]),
    CalendarNavigator(navigatorKey: navigatorKeys[3]),
    ProfileNavigator(navigatorKey: navigatorKeys[4]),
  ];

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }

  /// Lifecycle listener (App -> WhatsApp -> Back -> App)
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      debugPrint("App resumed");
    }

    if (state == AppLifecycleState.paused) {
      debugPrint("App paused");
    }
  }

  /// Change bottom tab
  void changeTab(int index) {
    if (currentIndex == index) {
      /// Optional: Reset stack if user taps active tab again
      navigatorKeys[index]
          .currentState
          ?.popUntil((route) => route.isFirst);
      return;
    }

    currentIndex = index;
    update();
  }

  /// Android back button handling
  Future<bool> onWillPop() async {
    final NavigatorState? currentNavigator =
        navigatorKeys[currentIndex].currentState;

    /// If current tab has inner navigation stack → pop it
    if (currentNavigator != null &&
        currentNavigator.canPop()) {
      currentNavigator.pop();
      return false;
    }

    /// If not on first tab → go to first tab
    if (currentIndex != 0) {
      changeTab(0);
      return false;
    }

    /// If already on first tab root → allow app exit
    return true;
  }
}