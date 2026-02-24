import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constant/app_theme.dart';

class CustomerDetailHeader extends StatelessWidget {
  final Map<String,String> customer;

  const CustomerDetailHeader({super.key, required this.customer});

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal:16),
      child: Column(
        children: [

          Row(
            children: [

              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: Get.back,
              ),

              const Spacer(),

              Text(
                "Customer Data",
                style: AppTextStyles.heading.copyWith(
                  fontSize:18,

                ),
              ),

              const Spacer(),
              const SizedBox(width:40),
            ],
          ),

          const SizedBox(height:15),

          Row(
            children: [

              CircleAvatar(
                radius:28,
                backgroundImage: AssetImage(customer["image"]!),
              ),

              const SizedBox(width:14),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(customer["name"]!,
                      style: AppTextStyles.body.copyWith(
                        fontSize: 16
                      )
                    ),

                    Text(
                      "Customer ID: ${customer["id"]}",
                      style: AppTextStyles.subBody.copyWith(
                        fontWeight: FontWeight.w400,
                        color: const Color(0xff4A739C),
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(horizontal:14,vertical:8),
                // height: 32,
                decoration: BoxDecoration(
                  color: const Color(0xffEBEDF2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children:  [
                    Text("Hot",style: AppTextStyles.body.copyWith(fontSize: 14),),
                    SizedBox(width:6),
                    Icon(Icons.keyboard_arrow_down),
                  ],
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}