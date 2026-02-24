import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../constant/app_toast.dart';
import '../../../routes/app_routes.dart';

class OtpLoginController extends GetxController {

  final mobileController = TextEditingController();
  final otpControllers = List.generate(4, (_) => TextEditingController());

  bool otpSent = false;
  bool numberLocked = false;

  int seconds = 30;
  Timer? _timer;

  bool get canEnterOtp => otpSent && mobileController.text.length == 10;
  bool get canResend => seconds == 0 && otpSent;

  String get otp => otpControllers.map((e) => e.text).join();

  String mode = "login"; // default

  bool get isLogin => mode == "login";

  void setMode(String newMode) {
    mode = newMode;
    update();
  }
  @override
  void onInit() {
    final arg = Get.arguments;
    if (arg is String) mode = arg;
    super.onInit();
  }

  /// SEND OTP
  void sendOtp() {

    final mobile = mobileController.text.trim();

    if (mobile.length != 10) {
      AppToast.show("Enter valid 10-digit number");
      return;
    }

    otpSent = true;
    numberLocked = true;

    /// TEST NUMBER AUTO-FILL OTP
    if (mobile == "8111111111") {
      Future.delayed(const Duration(milliseconds: 500), () {
        for (int i = 0; i < 4; i++) {
          otpControllers[i].text = "1234"[i];
        }
        update();
        verifyOtp(); // auto verify
      });
    }

    startTimer();
    update();
  }

  void startTimer() {
    seconds = 30;
    update();

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (seconds > 0) {
        seconds--;
        update();
      } else {
        timer.cancel();
      }
    });
  }

  void resendOtp() => startTimer();

  /// EDIT NUMBER
  void editNumber() {
    numberLocked = false;
    otpSent = false;

    for (var c in otpControllers) {
      c.clear();
    }

    _timer?.cancel();
    update();
  }

  /// AUTO VERIFY
  void onOtpChanged() {
    if (otp.length == 4) {
      verifyOtp();
    }
  }

  /// VERIFY
  void verifyOtp() {

    final mobile = mobileController.text.trim();

    /// TEST LOGIN CASE
    if (mobile == "8111111111" && otp == "1234") {

      if (isLogin) {
        Get.offAllNamed(Routes.appShell);     // LOGIN → DASHBOARD
      } else {
        Get.offAllNamed(Routes.companyForm);      // SIGNUP → FORM
      }

      return;
    }

    if (otp.length < 4) {
      AppToast.show("Enter complete OTP");
      return;
    }

    /// REAL FLOW
    if (isLogin) {
      Get.offAllNamed(Routes.dashboard);
    } else {
      Get.offAllNamed(Routes.companyForm);
    }
  }  @override
  void onClose() {
    mobileController.dispose();
    for (var c in otpControllers) {
      c.dispose();
    }
    _timer?.cancel();
    super.onClose();
  }
}