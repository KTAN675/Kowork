import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constant/app_theme.dart';
import '../../../routes/app_routes.dart';
import '../widgets/role_card.dart';
import 'role_select_controller.dart';

class RoleSelectView extends GetView<RoleSelectController> {
  const RoleSelectView({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Stack(
        children: [

          /// BACKGROUND
          Container(color: AppColors.background),

          /// TOP IMAGE
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Image.asset(
              "assets/images/auth_bg.png",
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          /// CONTENT
          SafeArea(
            child: GetBuilder<RoleSelectController>(
              builder: (c) {

                return Column(
                  children: [

                    const SizedBox(height: 40),

                    /// LOGO
                    Container(
                      height: 90,
                      width: 90,
                      decoration: const BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "LOGO",
                        style: AppTextStyles.button,
                      ),
                    ),

                    const SizedBox(height: 80),

                    /// TITLE
                    Text(
                      "Select Your Role",
                      style: AppTextStyles.heading,
                    ),

                    const SizedBox(height: 50),

                    /// ROLE CARDS
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        RoleCard(
                          label: "Sales",
                          image: "assets/images/sales.png",
                          selected: c.selectedRole == "sales",
                          onTap: () => c.selectRole("sales"),
                        ),

                        const SizedBox(width: 24),

                        RoleCard(
                          label: "Vendor",
                          image: "assets/images/vendor.png",
                          selected: c.selectedRole == "vendor",
                          onTap: () => c.selectRole("vendor"),
                        ),
                      ],
                    ),

                    const Spacer(),

                    /// CONTINUE BUTTON
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: GestureDetector(
                        onTap: c.canContinue
                            ? () {
                          Get.toNamed(
                            Routes.otpLogin,
                            arguments: "signup",
                          );
                        }
                            : null,
                        child: Container(
                          height: 58,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            gradient: c.canContinue
                                ? AppColors.primaryGradient
                                : null,
                            color: c.canContinue
                                ? null
                                : Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            "Continue",
                            style: c.canContinue
                                ? AppTextStyles.button
                                : AppTextStyles.body.copyWith(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}