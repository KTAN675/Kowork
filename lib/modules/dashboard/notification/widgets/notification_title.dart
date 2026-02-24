import 'package:flutter/material.dart';
import '../../../../constant/app_theme.dart';

class NotificationTile extends StatelessWidget {
  final String name;
  final String id;
  final String image;
  final bool unread;

  const NotificationTile({
    super.key,
    required this.name,
    required this.id,
    required this.image,
    this.unread = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [

          CircleAvatar(
            radius: 32,
            backgroundImage: AssetImage(image),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: AppTextStyles.subheading.copyWith(
                    color: AppColors.textPrimary
                  )
                ),
                const SizedBox(height: 4),
                Text(
                  "Customer ID: $id",
                  style: AppTextStyles.subBody.copyWith(
                    color: const Color(0xff4A739C),
                  ),
                ),
              ],
            ),
          ),

          if (unread)
            Container(
              width: 12,
              height: 12,
              decoration: const BoxDecoration(
                gradient: AppColors.primaryGradient,
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
    );
  }
}