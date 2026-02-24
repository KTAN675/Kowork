import 'package:flutter/material.dart';
import '../../../constant/app_theme.dart';
import '../../../utils/gradient_text.dart';

class DashboardTabs extends StatelessWidget {
  final int tabIndex;
  final Function(int) onTap;

  const DashboardTabs({
    super.key,
    required this.tabIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42, // fixed height prevents layout jumping
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisSize: MainAxisSize.min, // 👈 important
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _tab("Leads", 0),
              _tab("Follow Up", 1),
              _tab("Customer Data", 2),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tab(String title, int index) {
    final bool selected = tabIndex == index;

    final baseStyle = AppTextStyles.subBody.copyWith(
      fontWeight: FontWeight.w600,
    );

    final animatedStyle = baseStyle.copyWith(
      fontSize: selected ? 20 : 16,
      color: selected ? null : AppColors.textSecondary,
    );

    /// Measure underline width using max font size
    final measureStyle = baseStyle.copyWith(fontSize: 20);

    final textPainter = TextPainter(
      text: TextSpan(text: title, style: measureStyle),
      maxLines: 1,
      textDirection: TextDirection.ltr,
    )..layout();

    final width = textPainter.size.width;

    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.only(right: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// TEXT ANIMATION
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
              style: animatedStyle,
              child: selected
                  ? GradientText(title, style: animatedStyle)
                  : Text(title),
            ),

            const SizedBox(height: 6),

            /// UNDERLINE
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
              height: 3,
              width: selected ? width : 0,
              decoration: const BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}