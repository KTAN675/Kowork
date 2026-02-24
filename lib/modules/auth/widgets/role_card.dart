import 'package:flutter/material.dart';
import '../../../constant/app_theme.dart';

class RoleCard extends StatelessWidget {
  final String label;
  final String image;
  final bool selected;
  final VoidCallback onTap;

  const RoleCard({
    super.key,
    required this.label,
    required this.image,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Column(
        children: [

          Container(
            height: 120,
            width: 120,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),

              /// BORDER uses brand color
              border: Border.all(
                color: selected
                    ? AppColors.primary
                    : Colors.transparent,
                width: 2,
              ),

              /// SOFT BRAND SHADOW WHEN SELECTED
              boxShadow: selected
                  ? [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.15),
                  blurRadius: 14,
                  spreadRadius: 2,
                  offset: const Offset(0, 4),
                ),
              ]
                  : [],

              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(height: 10),

          /// LABEL USES GLOBAL TEXT STYLE
          Text(
            label,
            style: AppTextStyles.body.copyWith(
              fontWeight:
              selected ? FontWeight.w600 : FontWeight.w500,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}