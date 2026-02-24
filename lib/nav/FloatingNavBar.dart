import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kowork/constant/app_theme.dart';
import 'indexStack/AppNavigationController.dart';

class FloatingNavBar extends StatelessWidget {
  const FloatingNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final nav = Get.find<AppNavigationController>();

    return GetBuilder<AppNavigationController>(
      builder: (_) {
        return Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          height: 70,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(40),
            gradient: AppColors.primaryGradient,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _navItem(Icons.home, 0, nav),
              _navItem(Icons.business, 1, nav),
              _navItem(Icons.people, 2, nav),
              _navItem(Icons.calendar_today, 3, nav),
              _navItem(Icons.person, 4, nav),
            ],
          ),
        );
      },
    );
  }

  Widget _navItem(IconData icon, int index, AppNavigationController nav) {
    final isActive = nav.currentIndex == index;

    return GestureDetector(
      onTap: () => nav.changeTab(index),
      child: Icon(
        icon,
        color: isActive ? Colors.white : Colors.white54,
      ),
    );
  }
}