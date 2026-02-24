import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'FloatingNavBar.dart';
import 'indexStack/AppNavigationController.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context) {
    final nav = Get.put(AppNavigationController());

    return GetBuilder<AppNavigationController>(
      builder: (_) {
        return Scaffold(
          body: Stack(
            children: [
              IndexedStack(
                index: nav.currentIndex,
                children: nav.tabs,
              ),
              const Align(
                alignment: Alignment.bottomCenter,
                child: FloatingNavBar(),
              ),
            ],
          ),
        );
      },
    );
  }
}