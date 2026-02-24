import 'package:flutter/material.dart';
import '../../../constant/app_theme.dart';
import '../../../utils/gradient_text.dart';

class WalletCard extends StatelessWidget {
  const WalletCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(16),
        width: 361,

        decoration: BoxDecoration(
          color: AppColors.surfaceSoft,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Vale Balance", style: AppTextStyles.subLabel.copyWith(fontSize: 16,fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text("Balance Minutes", style: AppTextStyles.subLabel.copyWith(fontSize: 16,fontWeight: FontWeight.w600)),
              ],
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                GradientText(
                  "299/-",
                  style: AppTextStyles.subLabel.copyWith(fontSize: 16,fontWeight: FontWeight.w600)
                ),
                const SizedBox(height: 4),
                GradientText(
                  "12 Mins",
                  style: AppTextStyles.subLabel.copyWith(fontSize: 16,fontWeight: FontWeight.w600)
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}