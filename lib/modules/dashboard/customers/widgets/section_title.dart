import 'package:flutter/material.dart';
import 'package:kowork/utils/gradient_text.dart';
import '../../../../constant/app_theme.dart';

class SectionTitle extends StatelessWidget {
  final String text;

  const SectionTitle(this.text,{super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children:[
        Text(text,
          style: AppTextStyles.body.copyWith(
            fontSize:16,
            fontWeight:FontWeight.w600,
          ),
        ),
        const GradientText("View all",style:TextStyle(fontSize:16,fontWeight:FontWeight.w400,decoration: TextDecoration.underline,decorationColor: AppColors.primary))
      ],
    );
  }
}