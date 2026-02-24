import 'package:flutter/material.dart';
import '../../../../constant/app_theme.dart';

class CustomerTile extends StatelessWidget {
  final String name;
  final String id;
  final String image;
  final String status;

  const CustomerTile({
    super.key,
    required this.name,
    required this.id,
    required this.image,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {

    final badge = _statusStyle(status);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          /// Avatar
          CircleAvatar(
            radius: 30,
            backgroundImage: AssetImage(image),
          ),

          const SizedBox(width: 14),

          /// Name + ID + Status
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  name,
                  style: AppTextStyles.body.copyWith(
                    fontSize: 19,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  "Customer ID: $id",
                  style: AppTextStyles.subBody.copyWith(
                    fontWeight: FontWeight.w400,
                    color: const Color(0xff4A739C),
                  ),
                ),

                const SizedBox(height: 6),

                /// STATUS BADGE
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: badge.background,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      color: badge.text,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// ---------- STATUS COLOR LOGIC ----------
  _BadgeStyle _statusStyle(String status) {

    switch (status.toLowerCase()) {

      case "property viewed":
        return _BadgeStyle(
          background: const Color(0xff56FF91),
          text: const Color(0xff0020408),
        );

      case "pending visit":
        return _BadgeStyle(
          background: const Color(0xffFF5656),
          text: const Color(0xffFFFFFF),
        );

      case "deal closed":
        return _BadgeStyle(
          background: const Color(0xff56D8FF),
          text: const Color(0xff002040),
        );

      default:
        return _BadgeStyle(
          background: Colors.grey.withValues(alpha: .2),
          text: Colors.grey.shade700,
        );
    }
  }
}

class _BadgeStyle {
  final Color background;
  final Color text;

  _BadgeStyle({
    required this.background,
    required this.text,
  });
}