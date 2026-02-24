import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constant/app_theme.dart';
import '../../../routes/app_routes.dart';
import '../../../utils/gradient_text.dart';

class AccountCreatedView extends StatefulWidget {
  const AccountCreatedView({super.key});

  @override
  State<AccountCreatedView> createState() => _AccountCreatedViewState();
}

class _AccountCreatedViewState extends State<AccountCreatedView> {

  @override
  void initState() {
    super.initState();

    /// wait 3 sec → go dashboard
    Timer(const Duration(seconds: 3), () {
      Get.offAllNamed(Routes.dashboard);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              /// IMAGE
              Image.asset(
                "assets/images/congrats.png",
                width: 181,
                height: 200,
              ),

              const SizedBox(height: 30),

              /// TITLE
          GradientText(
                "Congratulations",
                style: AppTextStyles.heading.copyWith(
                  fontStyle: FontStyle.italic,
                ),
              ),

              const SizedBox(height: 12),

              /// SUBTITLE
              Text(
                "Your Account Has Been Created!",
                style: AppTextStyles.small.copyWith(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}