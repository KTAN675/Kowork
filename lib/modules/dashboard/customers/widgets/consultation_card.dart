import 'package:flutter/material.dart';
import '../../../../constant/app_theme.dart';

class ConsultationCard extends StatelessWidget {
  const ConsultationCard({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,   // ✅ already correct
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  "Upcoming Consultation",
                  style: AppTextStyles.subheading.copyWith(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  "22 May 2026",
                  style: AppTextStyles.button.copyWith(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),

          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.add,
              color: Colors.white,
              size: 22,
            ),
          ),
        ],
      ),
    );
  }
}