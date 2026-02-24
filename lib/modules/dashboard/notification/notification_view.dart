import 'package:flutter/material.dart';
import 'package:kowork/modules/dashboard/notification/widgets/notification_title.dart';
import '../../../constant/app_theme.dart';

class NotificationView extends StatelessWidget {
  const NotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, size: 24),
          color: AppColors.textPrimary,
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Notification",
          style: AppTextStyles.heading.copyWith(
            fontSize: 18,
          ),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 10),
        children: const [

          NotificationTile(
            name: "Sophia Clark",
            id: "12345",
            image: "assets/images/user1.png",
            unread: true,
          ),

          NotificationTile(
            name: "Ethan Miller",
            id: "12345",
            image: "assets/images/user2.png",
            unread: true,
          ),

          NotificationTile(
            name: "Olivia Davis",
            id: "12345",
            image: "assets/images/user3.png",
          ),

          NotificationTile(
            name: "Noah Wilson",
            id: "12345",
            image: "assets/images/user4.png",
          ),

          NotificationTile(
            name: "Ava Martinez",
            id: "12345",
            image: "assets/images/user5.png",
          ),

          NotificationTile(
            name: "Liam Anderson",
            id: "12345",
            image: "assets/images/user6.png",
          ),

          NotificationTile(
            name: "Isabella Taylor",
            id: "12345",
            image: "assets/images/user7.png",
          ),

          NotificationTile(
            name: "Mason Thomas",
            id: "12345",
            image: "assets/images/user8.png",
          ),
        ],
      ),
    );
  }
}