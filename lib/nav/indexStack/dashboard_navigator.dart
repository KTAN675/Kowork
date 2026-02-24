import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../modules/dashboard/home/dashboard_controller.dart';
import '../../modules/dashboard/home/dashboard_view.dart';

class DashboardNavigator extends StatelessWidget {
  final GlobalKey<NavigatorState> navigatorKey;

  const DashboardNavigator({
    super.key,
    required this.navigatorKey,
  });

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: navigatorKey,
      onGenerateRoute: (settings) {
        return MaterialPageRoute(
          builder: (_) {
            // Inject controller here
            Get.put(DashboardController());
            return const DashboardView();
          },
        );
      },
    );
  }
}