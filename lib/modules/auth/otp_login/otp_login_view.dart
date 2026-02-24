import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constant/app_theme.dart';
import '../../../routes/app_routes.dart';
import '../../../utils/gradient_text.dart';
import 'otp_login_controller.dart';

class OtpLoginView extends GetView<OtpLoginController> {
  const OtpLoginView({super.key});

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
            child: GetBuilder<OtpLoginController>(
              builder: (c) {

                final bool isLogin = c.mode == "login";

                return LayoutBuilder(
                  builder: (context, constraints) {

                    return SingleChildScrollView(
                      keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                      child: ConstrainedBox(
                        constraints:
                        BoxConstraints(minHeight: constraints.maxHeight),
                        child: IntrinsicHeight(
                          child: Column(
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

                              const SizedBox(height: 40),

                              /// TITLE
                              Padding(
                                padding:
                                const EdgeInsets.symmetric(horizontal: 20),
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
                                padding:
                                EdgeInsets.symmetric(horizontal: 20),
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text("Mobile Number"),
                                ),
                              ),

                              const SizedBox(height: 8),

                              /// MOBILE FIELD
                              Padding(
                                padding:
                                const EdgeInsets.symmetric(horizontal: 20),
                                child: Row(
                                  children: [

                                    Expanded(
                                      child: TextField(
                                        controller: c.mobileController,
                                        enabled: !c.numberLocked,
                                        keyboardType: TextInputType.number,
                                        maxLength: 10,
                                        onChanged: (_) => c.update(),
                                        decoration: const InputDecoration(
                                          counterText: "",
                                          hintText:
                                          "Enter Register mobile number",
                                        ),
                                      ),
                                    ),

                                    if (c.numberLocked)
                                      TextButton(
                                        onPressed: c.editNumber,
                                        child: const Text("Edit"),
                                      ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 20),

                              /// OTP LABEL
                              const Padding(
                                padding:
                                EdgeInsets.symmetric(horizontal: 20),
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text("Enter OTP"),
                                ),
                              ),

                              const SizedBox(height: 12),

                              /// OTP BOXES
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(
                                  4,
                                      (index) => Container(
                                    margin: const EdgeInsets.symmetric(horizontal: 8),
                                    height: 64,
                                    width: 64,
                                    child: TextField(
                                      controller: c.otpControllers[index],
                                      enabled: c.canEnterOtp,
                                      textAlign: TextAlign.center,
                                      keyboardType: TextInputType.number,
                                      maxLength: 1,
                                      decoration: InputDecoration(
                                        counterText: "",
                                        filled: true,
                                        fillColor: Colors.grey.shade200,
                                        border: OutlineInputBorder(
                                          borderRadius:
                                          BorderRadius.circular(18),
                                          borderSide: BorderSide.none,
                                        ),
                                      ),
                                      onChanged: (value) {
                                        if (value.isNotEmpty && index < 3) {
                                          FocusScope.of(context).nextFocus();
                                        }
                                        c.onOtpChanged();
                                      },
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 18),

                              /// SEND / RESEND OTP
                              Builder(
                                builder: (_) {

                                  if (!c.otpSent) {
                                    return GestureDetector(
                                      onTap: c.sendOtp,
                                      child: Text(
                                        "Send OTP",
                                        style: AppTextStyles.label.copyWith(
                                          color: AppColors.primary,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    );
                                  }

                                  if (!c.canResend) {
                                    return Text(
                                      "Resend in 00:${c.seconds.toString().padLeft(2, '0')} sec",
                                      style: AppTextStyles.label.copyWith(
                                        color: AppColors.primary,
                                      ),
                                    );
                                  }

                                  return GestureDetector(
                                    onTap: c.resendOtp,
                                    child: Text(
                                      "Resend OTP",
                                      style: AppTextStyles.label.copyWith(
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  );
                                },
                              ),

                              const Spacer(),

                              /// VERIFY BUTTON
                              Padding(
                                padding:
                                const EdgeInsets.symmetric(horizontal: 20),
                                child: GestureDetector(
                                  onTap: c.verifyOtp,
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
                              ),

                              const SizedBox(height: 18),

                              /// FOOTER SWITCH (NOW WORKS)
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
                                    onTap: () {
                                      if (isLogin) {
                                        /// login → signup flow → go to role select
                                        Get.offNamed(Routes.roleSelect);
                                      } else {
                                        /// signup → back to login OTP
                                        Get.offNamed(Routes.otpLogin, arguments: "login");
                                      }
                                    },
                                    child: GradientText(
                                      isLogin ? "Sign Up" : "Login",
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
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}