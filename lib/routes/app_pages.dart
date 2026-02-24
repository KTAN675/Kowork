import 'package:get/get.dart';
import '../modules/auth/login_type/login_type_binding.dart';
import '../modules/auth/login_type/login_type_view.dart';
import '../modules/auth/otp_login/otp_login_binding.dart';
import '../modules/auth/otp_login/otp_login_view.dart';
import '../modules/auth/role_select/role_select_binding.dart';
import '../modules/auth/role_select/role_select_view.dart';
import '../modules/dashboard/home/dashboard_binding.dart';
import '../modules/dashboard/home/dashboard_view.dart';
import '../modules/onboarding/company_form/company_form_binding.dart';
import '../modules/onboarding/company_form/company_form_view.dart';
import '../modules/onboarding/success/account_created_view.dart';
import '../nav/appshell.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: Routes.loginType,
      page: () =>  LoginTypeView(),
      binding: LoginTypeBinding(),   // THIS MUST EXIST
    ),

    GetPage(
      name: Routes.otpLogin,
      page: () => const OtpLoginView(),
      binding: OtpLoginBinding(),
    ),

    GetPage(
      name: Routes.companyForm,
      page: () => const CompanyFormView(),
      binding: CompanyFormBinding(),
    ),

    GetPage(
      name: Routes.accountCreated,
      page: () => const AccountCreatedView(),
    ),
    GetPage(
      name: Routes.roleSelect,
      page: () => const RoleSelectView(),
      binding: RoleSelectBinding(),
    ),

    GetPage(
      name: Routes.dashboard,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: Routes.appShell,
      page: () => const AppShell(),
    ),


    // GetPage(
    //   name: Routes.followUp,
    //   page: () => const FollowUpView(),
    //   binding: FollowUpBinding(),
    // ),
    //
    // GetPage(
    //   name: Routes.customers,
    //   page: () => const CustomerView(),
    //   binding: CustomerBinding(),
    // ),
    //
    // GetPage(
    //   name: Routes.notification,
    //   page: () => const NotificationView(),
    //   binding: NotificationBinding(),
    // ),
    GetPage(
      name: Routes.dashboard,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
    ),
  ];
}
