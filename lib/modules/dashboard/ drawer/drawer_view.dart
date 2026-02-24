import 'package:flutter/material.dart';
import '../../../constant/app_theme.dart';

class DashboardDrawer extends StatelessWidget {
  const DashboardDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: Container(
        color: AppColors.background,
        padding: const EdgeInsets.only(
          left: 12,
          right: 12,
          top: 80,
          bottom: 40,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// ================= PROFILE HEADER =================
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // /// Avatar
                // CircleAvatar(
                //   radius: 30, // half of 60 height
                //   backgroundImage: const AssetImage('assets/images/drawer_profile.png'), // Your image path
                //   backgroundColor: AppColors.primary, // Fallback color
                // ),


                const SizedBox(width: 5),

                /// Name + Role + Edit Button
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          /// Avatar
                          CircleAvatar(
                            radius: 30,
                            backgroundImage: const AssetImage('assets/images/drawer_profile.png'),
                            backgroundColor: AppColors.primary,
                          ),

                          const SizedBox(width: 10),

                          /// RIGHT SIDE
                          Expanded(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                /// NAME + ROLE (flexible area)
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Emily Bibbler",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppTextStyles.body.copyWith(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 22,
                                        ),
                                      ),
                                      Text(
                                        "Sales",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppTextStyles.label.copyWith(
                                          color: AppColors.primary,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 22,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(width: 6),

                                /// EDIT BUTTON (natural width)
                                _editButton(),
                              ],
                            ),
                          ),
                        ],
                      )                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// ================= MENU =================
            /// ================= MENU =================
            _menuItem('assets/images/leads.png', "Leads"),
            _menuItem('assets/images/list_property.png', "List Property"),
            _menuItem('assets/images/updates.png', "Updates"),
            _menuItem('assets/images/help.png', "Help"),
            _menuItem('assets/images/settings.png', "Setting"),


            const Spacer(),

            /// ================= FOOTER =================
            Text(
              "Privacy Policy",
              style: AppTextStyles.subheading,
            ),
            const SizedBox(height: 18),
            Text(
              "Terms & Condition",
              style: AppTextStyles.subheading,
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuItem(String imagePath, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          // Image instead of Icon
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: AppTextStyles.subBody,
          ),
        ],
      ),
    );
  }

  Widget _editButton() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        border: Border.all(
          color: AppColors.textPrimary.withValues(alpha: 0.8),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.edit,
            size: 14,
            color: AppColors.textPrimary.withValues(alpha: 0.8),
          ),
          const SizedBox(width: 4),
          Text(
            "Edit Profile",
            style: AppTextStyles.body.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }
}