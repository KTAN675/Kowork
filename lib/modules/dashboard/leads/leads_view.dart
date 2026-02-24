import 'package:flutter/material.dart';
import '../../../constant/app_theme.dart';
import 'widgets/leads_banner.dart';
import 'widgets/leads_stats.dart';
import 'widgets/leads_overview.dart';
import 'widgets/leads_properties.dart';

class LeadsView extends StatelessWidget {
  const LeadsView({super.key});

  @override
  Widget build(BuildContext context) {

    const bool hasBannerImage = true; // 🔥 change to false to test

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const SizedBox(height: 10),

          LeadsBanner(
            imagePath: hasBannerImage
                ? "assets/images/building.png"
                : null,
          ),

          const SizedBox(height: 18),

          LeadsStats(
            hasBannerImage: hasBannerImage,
          ),

          const SizedBox(height: 18),

          const LeadsOverview(),

          const SizedBox(height: 18),

          const LeadsProperties(),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}