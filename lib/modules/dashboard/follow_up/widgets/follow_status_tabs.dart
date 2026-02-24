import 'package:flutter/material.dart';
import '../../../../constant/app_theme.dart';

class FollowStatusTabs extends StatelessWidget {
  const FollowStatusTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [

          _chip("All", selected: true),

          const SizedBox(width: 10),

          _chip("Hot"),

          const SizedBox(width: 10),

          _chip("Warm"),

          const SizedBox(width: 10),

          _chip("Cold"),

          const SizedBox(width: 10),

          _chip("Closed"),
        ],
      ),
    );
  }

  Widget _chip(String text, {bool selected = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: selected ? AppColors.primary : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Text(
        text,
        style: AppTextStyles.subBody.copyWith(
          color: selected ? Colors.white : AppColors.textPrimary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}