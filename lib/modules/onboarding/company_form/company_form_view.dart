import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constant/app_theme.dart';
import 'company_form_controller.dart';

class CompanyFormView extends GetView<CompanyFormController> {
  const CompanyFormView({super.key});

  Widget _label(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Text(text, style: AppTextStyles.subBody),
  );

  Widget _field(TextEditingController c, {int maxLines = 1}) => TextField(
    controller: c,
    maxLines: maxLines,
    decoration: const InputDecoration(hintText: "Office Space"),
  );

  Widget _uploadBox() => Container(
    height: 60,
    decoration: BoxDecoration(
      color: Colors.grey.shade200,
      borderRadius: BorderRadius.circular(12),
    ),
    alignment: Alignment.center,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        Icon(Icons.image_outlined, color: Colors.grey),
        SizedBox(width: 8),
        Text("Upload Here", style: TextStyle(color: Colors.grey)),
      ],
    ),
  );

  Widget _section(String title) => Padding(
    padding: const EdgeInsets.only(top: 24, bottom: 10),
    child: Align(
      alignment: Alignment.centerLeft,
      child: Text(title, style: AppTextStyles.heading.copyWith(fontSize: 18)),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          /// background
          // Container(color: Colors.white),

          // Positioned(
          //   top: 0,
          //   left: 0,
          //   right: 0,
          //   child: Image.asset(
          //     "assets/images/auth_bg.png",
          //     width: double.infinity,
          //     fit: BoxFit.cover,
          //   ),
          // ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const SizedBox(height: 20),

                  /// HELLO
                  Text("Hello There👋", style: AppTextStyles.heading),

                  const SizedBox(height: 20),

                  _label("Select Business Type:"),
                  _field(controller.businessType),

                  /// COMPANY DETAILS
                  _section("Company Details"),

                  _label("Company / Organization Name"),
                  _field(controller.companyName),

                  const SizedBox(height: 12),
                  _label("Logo Upload"),
                  _uploadBox(),

                  const SizedBox(height: 12),
                  _label("About Company (Short Description)"),
                  _field(controller.aboutCompany),

                  /// ADDRESS
                  _section("Company Address"),

                  _label("Registered Address"),
                  _field(controller.address),

                  const SizedBox(height: 12),
                  _label("City"),
                  _field(controller.city),

                  const SizedBox(height: 12),
                  _label("State"),
                  _field(controller.state),

                  /// CONTACT
                  _section("Contact"),

                  _label("Contact Person Name"),
                  _field(controller.contactName),

                  const SizedBox(height: 12),
                  _label("Designation / Role"),
                  _field(controller.designation),

                  const SizedBox(height: 12),
                  _label("Mobile Number"),
                  _field(controller.mobile),

                  const SizedBox(height: 12),
                  _label("WhatsApp Number"),
                  _field(controller.whatsapp),

                  const SizedBox(height: 12),
                  _label("Email ID"),
                  _field(controller.email),

                  const SizedBox(height: 12),
                  _label("V-Card Upload (Optional)"),
                  _uploadBox(),

                  const SizedBox(height: 30),

                  /// CONTINUE BUTTON
                  GetBuilder<CompanyFormController>(
                    builder: (c) => GestureDetector(
                      onTap: c.loading ? null : c.continuePressed,
                      child: Container(
                        height: 58,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        alignment: Alignment.center,
                        child: c.loading
                            ? const CircularProgressIndicator(color: Colors.white)
                            : Text("Continue", style: AppTextStyles.button),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}