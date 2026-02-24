import 'package:flutter/material.dart';
import 'widgets/follow_filter_tabs.dart';
import 'widgets/follow_status_tabs.dart';
import 'widgets/follow_item_tile.dart';

class FollowUpView extends StatelessWidget {
  const FollowUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: true,
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
      
            FollowFilterTabs(),
      
            SizedBox(height: 16),
      
            FollowStatusTabs(),
      
            SizedBox(height: 20),
      
            FollowItemTile(
              icon: Icons.home_outlined,
              title: "Property Viewing",
              time: "10:00 AM - 11:00 AM",
            ),
      
            FollowItemTile(
              icon: Icons.people_outline,
              title: "Client Consultation",
              time: "2:00 PM - 3:00 PM",
            ),
      
            FollowItemTile(
              icon: Icons.people_outline,
              title: "Client Consultation",
              time: "2:00 PM - 3:00 PM",
            ),
      
            FollowItemTile(
              icon: Icons.people_outline,
              title: "Client Consultation",
              time: "2:00 PM - 3:00 PM",
            ),
      
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}