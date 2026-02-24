import 'package:flutter/material.dart';
import '../../../../constant/app_theme.dart';

class PropertyTile extends StatelessWidget {

  final String img;
  final String title;
  final String addr;
  final bool badge;

  const PropertyTile(
      this.img,
      this.title,
      this.addr, {
        super.key,
        this.badge = false,
      });

  @override
  Widget build(BuildContext context){

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [

          /// IMAGE
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              img,
              width: 56,
              height: 56,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 16),

          /// TITLE + ADDRESS
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style: AppTextStyles.body.copyWith(
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  addr,
                  style: AppTextStyles.subBody.copyWith(
                    fontWeight: FontWeight.w400,
                    color: Color(0xff5C738A)
                  ),
                ),
              ],
            ),
          ),

          /// STATUS BADGE
          if (badge)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color:Color(0xff56FF91),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Text(
                "Property viewed",
                style: AppTextStyles.body.copyWith(
                  fontSize: 12,
                  color: Color(0xff0020408),
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
        ],
      ),
    );
  }
}