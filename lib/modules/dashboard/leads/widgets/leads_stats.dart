import 'package:flutter/material.dart';
import '../../../../constant/app_theme.dart';
import '../../../../utils/gradient_text.dart';

class LeadsStats extends StatelessWidget {
  final bool hasBannerImage;

  const LeadsStats({
    super.key,
    required this.hasBannerImage,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final baseHeight = screenWidth * 0.42;
    final rightHeight =
    hasBannerImage ? baseHeight * 0.82 : baseHeight;

    final baseFontSize = screenWidth * 0.11;
    final rightFontSize =
    hasBannerImage ? baseFontSize * 0.682 : baseFontSize;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [

          /// LEFT CARD
          Expanded(
            child: _StatCard(
              title: "Property\nSale",
              value: "2,963",
              height: baseHeight,
              fontSize: baseFontSize,
            ),
          ),

          const SizedBox(width: 12),

          /// RIGHT CARD
          Expanded(
            child: _StatCard(
              title: "Live Client\ncounts",
              value: "1,500",
              height: rightHeight,
              fontSize: rightFontSize,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final double height;
  final double fontSize;

  const _StatCard({
    required this.title,
    required this.value,
    required this.height,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return SizedBox(
      height: height,
      child: Container(
        padding: EdgeInsets.all(screenWidth * 0.045),
        decoration: BoxDecoration(
          color: AppColors.surfaceSoft,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              title,
              style: AppTextStyles.heading.copyWith(
                fontSize: screenWidth * 0.045,
              ),
            ),

            const Spacer(),

            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: GradientText(
                value,
                style: AppTextStyles.heading.copyWith(
                  fontSize: fontSize,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}