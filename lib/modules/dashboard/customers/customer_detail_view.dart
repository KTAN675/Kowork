import 'package:flutter/material.dart';
import '../../../constant/app_theme.dart';
import 'widgets/customer_detail_header.dart';
import 'widgets/consultation_card.dart';
import 'widgets/section_title.dart';
import 'widgets/property_tile.dart';
import 'widgets/bottom_actions.dart';

class CustomerDetailView extends StatelessWidget {
  final Map<String,String> customer;

  const CustomerDetailView({super.key, required this.customer});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: Column(
          children: [

            const SizedBox(height: 8),

            /// HEADER
            CustomerDetailHeader(customer: customer),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const SizedBox(height: 20),

                    const ConsultationCard(),

                    const SizedBox(height: 24),

                    const SectionTitle("Customer Consultation"),
                    const SizedBox(height: 4),

                    Text(
                      "Last Contact: 2 days ago",
                      style: AppTextStyles.label.copyWith(
                        color: const Color(0xff4C6A8A),
                      ),
                    ),

                    const SizedBox(height: 20),

                    const SectionTitle("Interested property"),

                    const SizedBox(height: 12),

                    const PropertyTile("assets/images/house1.png","Available","123 Main St"),
                    const PropertyTile("assets/images/house2.png","Sold","456 Oak Ave",badge:true),
                    const PropertyTile("assets/images/house3.png","Under Contract","789 Pine Ln"),
                    const PropertyTile("assets/images/house4.png","Rented","101 Elm St"),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            BottomActions(customerName: customer["name"]!)
          ],
        ),
      ),
    );
  }
}