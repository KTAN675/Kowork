import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constant/app_theme.dart';
import '../home/dashboard_controller.dart';
import '../notification/notification_view.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DashboardController>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [

          IconButton(
            icon: const Icon(Icons.menu),
            onPressed: controller.toggleDrawer,
          ),

          const Spacer(),

          Row(
            children: [
              const Icon(Icons.location_on_outlined, size: 12),
              const SizedBox(width: 4),
              Text("Jakarta, Indonesia", style: AppTextStyles.label),
              const SizedBox(width: 4),
              const Icon(Icons.location_on_outlined, size: 12),
            ],
          ),

          const Spacer(),

          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {
              Get.to(() => const NotificationView());
            },
          ),
        ],
      ),
    );
  }
}