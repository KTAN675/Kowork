import 'package:flutter/material.dart';
import '../../../constant/app_theme.dart';

enum AuthMode { login, signup }

class AuthForm extends StatelessWidget {
  final AuthMode mode;
  final VoidCallback onSubmit;
  final VoidCallback onSwitch;

  const AuthForm({
    super.key,
    required this.mode,
    required this.onSubmit,
    required this.onSwitch,
  });

  @override
  Widget build(BuildContext context) {

    final isLogin = mode == AuthMode.login;

    return Column(
      children: [

        const SizedBox(height: 30),

        /// LOGO
        Container(
          height: 90,
          width: 90,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: AppColors.primaryGradient,
          ),
          alignment: Alignment.center,
          child: Text("LOGO", style: AppTextStyles.button),
        ),

        const SizedBox(height: 30),

        /// HEADER
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Hello There👋",
              style: AppTextStyles.heading,
            ),
          ),
        ),

        const SizedBox(height: 25),

        /// MOBILE LABEL
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text("Mobile Number"),
          ),
        ),

        const SizedBox(height: 8),

        /// MOBILE FIELD
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: TextField(
            decoration: const InputDecoration(
              hintText: "Enter Register mobile number",
            ),
          ),
        ),

        const SizedBox(height: 20),

        /// OTP LABEL
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text("Enter OTP"),
          ),
        ),

        const SizedBox(height: 10),

        /// OTP BOXES (placeholder)
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            4,
                (index) => Container(
              margin: const EdgeInsets.symmetric(horizontal: 8),
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),

        const SizedBox(height: 20),

        /// TIMER
        Text(
          "Resent in 00:12 sec",
          style: AppTextStyles.label.copyWith(
            color: AppColors.primary,
          ),
        ),

        const Spacer(),

        /// BUTTON
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Container(
            height: 58,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(16),
            ),
            alignment: Alignment.center,
            child: Text(
              isLogin ? "Login" : "Sign Up",
              style: AppTextStyles.button,
            ),
          ),
        ),

        const SizedBox(height: 18),

        /// FOOTER SWITCH
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              isLogin
                  ? "Don't have an account ? "
                  : "Already have an account ? ",
              style: AppTextStyles.small,
            ),

            GestureDetector(
              onTap: onSwitch,
              child: Text(
                isLogin ? "Sign Up" : "Login",
                style: AppTextStyles.label.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 25),
      ],
    );
  }
}