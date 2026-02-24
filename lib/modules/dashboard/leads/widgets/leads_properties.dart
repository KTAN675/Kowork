import 'package:flutter/material.dart';
import '../../../../constant/app_theme.dart';
import '../../../../utils/gradient_text.dart';

class LeadsProperties extends StatelessWidget {
  const LeadsProperties({super.key});

  @override
  Widget build(BuildContext context) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [

              Text("Properties",
                  style: AppTextStyles.body.copyWith(
                    fontWeight: FontWeight.w700,
                  )),

              const Spacer(),

              GradientText(
                "View all",
                style: AppTextStyles.label.copyWith(
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        SizedBox(
          height: 190,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemBuilder: (_, i) => _card(),
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemCount: 5,
          ),
        ),
      ],
    );
  }

  Widget _card(){

    return Container(
      width: 225,
      height: 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(
                "assets/images/property.png",
                height: 83,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              "103/143 West Street, Boston",
              style: AppTextStyles.subBody,
              maxLines: 2,
            ),
          ),
        ],
      ),
    );
  }
}