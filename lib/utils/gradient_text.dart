import 'package:flutter/material.dart';
import '../constant/app_theme.dart';

class GradientText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final TextAlign? textAlign;

  const GradientText(
      this.text, {
        super.key,
        required this.style,
        this.textAlign,
      });

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) =>
          AppColors.primaryGradient.createShader(
            Rect.fromLTWH(0, 0, bounds.width, bounds.height),
          ),
      child: Text(
        text,
        textAlign: textAlign,
        style: style.copyWith(
          color: Colors.white, // required for shader to appear
        ),
      ),
    );
  }
}