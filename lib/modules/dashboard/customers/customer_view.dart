import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'customer_controller.dart';
import 'customer_detail_view.dart';
import 'widgets/customer_search_bar.dart';
import 'widgets/customer_filter_tabs.dart';
import 'widgets/customer_tile.dart';

class CustomerDataView extends StatelessWidget {
  const CustomerDataView({super.key});

  @override
  Widget build(BuildContext context) {

    final c = Get.put(CustomerController()); // auto create

    return SafeArea(
      top: true,
      bottom: false,
      child: GetBuilder<CustomerController>(
        builder: (_) {
          return Column(
            children: [

              /// TOP SECTION
              Container(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(24),
                  ),
                ),
                child: Column(
                  children: [

                    CustomerSearchBar(
                      onChanged: c.setSearch,
                    ),

                    const SizedBox(height: 16),

                    CustomerFilterTabs(
                      selected: c.filter,
                      onSelect: c.setFilter,
                    ),
                  ],
                ),
              ),

              /// LIST
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  itemCount: c.filtered.length,
                  itemBuilder: (_, i) {

                    final item = c.filtered[i];

                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        Get.to(() => CustomerDetailView(customer: item));
                      },
                      child: CustomerTile(
                        name: item["name"]!,
                        id: item["id"]!,
                        image: item["image"]!,
                        status: item["status"]!,
                      ),
                    );                },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}