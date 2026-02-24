import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vector_math/vector_math_64.dart' as vm;
import '../ drawer/drawer_view.dart';
import '../../../constant/app_theme.dart';
import '../customers/customer_view.dart';
import '../follow_up/follow_up_view.dart';
import '../leads/leads_view.dart';
import '../widgets/dashboard_header.dart';
import '../widgets/dashboard_tab.dart';
import '../widgets/wallet_card.dart';
import 'dashboard_controller.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DashboardController>(
      builder: (c) {

        final size = MediaQuery.of(context).size;

        final double xOffset = size.width * 0.70;
        final double yOffset = size.height * 0.19; // MORE DOWN

        return Scaffold(
          backgroundColor: AppColors.background,
          body: Stack(
            children: [

              /// Drawer Background
              const DashboardDrawer(),

              /// Dashboard Card
              AnimatedContainer(
                duration: const Duration(milliseconds: 320),
                curve: Curves.easeInOut,
                transform: Matrix4.translationValues(
                  c.isDrawerOpen ? xOffset : 0,
                  c.isDrawerOpen ? yOffset : 0,
                  0,
                )..scaleByVector3(vm.Vector3.all(c.isDrawerOpen ? 0.72 : 1.0)), // Fixed: vm.Vector3 prefix
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(c.isDrawerOpen ? 44 : 0),
                  boxShadow: c.isDrawerOpen
                      ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2), // Fixed: withOpacity instead of withValues
                      blurRadius: 40,
                      offset: const Offset(-20, 30),
                    ),
                  ]
                      : [],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(c.isDrawerOpen ? 40 : 0),
                  child: GestureDetector(
                    onTap: c.isDrawerOpen ? c.closeDrawer : null,
                    child: _dashboardContent(c),
                  ),
                ),
              ),

            ],
          ),
        );
      },
    );
  }

  Widget _dashboardContent(DashboardController c) {
    return Container(
      color: AppColors.background,
      child: SafeArea(
        child: Column(
          children: [

            const DashboardHeader(),
            const SizedBox(height: 18),
            if (c.tabIndex == 0) ...[
              const WalletCard(),
              const SizedBox(height: 18),
            ],

            DashboardTabs(
              tabIndex: c.tabIndex,
              onTap: c.changeTab,
            ),

            const SizedBox(height: 12),

            Expanded(
              child: IndexedStack(
                index: c.tabIndex,
                children: const [
                  LeadsView(),
                  FollowUpView(),
                  CustomerDataView(),
                ],
              ),
            ),          ],
        ),
      ),
    );
  }

  // Widget _body(DashboardController c) {
  //   switch (c.tabIndex) {
  //     case 0:
  //       return const LeadsView();
  //     case 1:
  //       return const FollowUpView();
  //     case 2:
  //       return const CustomerDataView();
  //     default:
  //       return const SizedBox();
  //   }
  // }
}