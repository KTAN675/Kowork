import 'package:flutter/material.dart';
import '../../../../constant/app_theme.dart';

class FollowFilterTabs extends StatelessWidget {
  const FollowFilterTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [

        _chip("All", selected: true),

        const SizedBox(width: 10),

        _chip("Client"),

        const SizedBox(width: 10),

        _chip("Property"),

        const Spacer(),

        const Icon(Icons.tune_rounded),
      ],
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