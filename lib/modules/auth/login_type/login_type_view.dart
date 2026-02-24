import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constant/app_theme.dart';
import '../../../routes/app_routes.dart';
import '../../../utils/gradient_text.dart';
import '../widgets/role_card.dart';
import 'login_type_controller.dart';

class LoginTypeView extends StatelessWidget {
  LoginTypeView({super.key});

  final LoginTypeController controller = Get.put(LoginTypeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<LoginTypeController>(
        builder: (_) {
          final bool enabled = controller.selected.isNotEmpty;

          return Stack(
            children: [

              /// BASE BACKGROUND
              Container(color: AppColors.background),

              /// TOP DESIGN IMAGE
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
                child: Column(
                  children: [

                    const SizedBox(height: 40),

                    /// LOGO (replace later with actual image)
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
                      "Login As",
                      style: AppTextStyles.heading,
                    ),

                    const SizedBox(height: 20),

                    /// ROLE CARDS
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        RoleCard(
                          label: "Owner",
                          image: "assets/images/owner.png",
                          selected: controller.selected == "owner",
                          onTap: () => controller.select("owner"),
                        ),

                        const SizedBox(width: 24),

                        RoleCard(
                          label: "Manager",
                          image: "assets/images/manager.png",
                          selected: controller.selected == "manager",
                          onTap: () => controller.select("manager"),
                        ),

                      ],
                    ),

                    const Spacer(),

                    /// LOGIN BUTTON (uses gradient)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: GestureDetector(
                        onTap: enabled
                            ? () {
                          Get.toNamed(
                            Routes.otpLogin,
                            arguments: "login",
                          );
                          print("Selected: ${controller.selected}");
                        }
                            : null,
                        child: Container(
                          height: 58,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            gradient: enabled
                                ? AppColors.primaryGradient
                                : null,
                            color: enabled ? null : Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            "Login",
                            style: enabled
                                ? AppTextStyles.button
                                : AppTextStyles.body.copyWith(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    /// SIGNUP TEXT
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        Text(
                          "Don't have an account ? ",
                          style: AppTextStyles.small,
                        ),

                        GestureDetector(
                          onTap: () {
                            Get.toNamed(Routes.roleSelect);
                          },
                          child: GradientText(
                            "Sign Up",
                            style: AppTextStyles.small.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}