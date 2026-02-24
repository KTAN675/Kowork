import 'package:flutter/material.dart';
import '../../modules/dashboard/customers/customer_view.dart';

class CustomersNavigator extends StatelessWidget {
  final GlobalKey<NavigatorState> navigatorKey;

  const CustomersNavigator({super.key, required this.navigatorKey});

  @override
  Widget build(BuildContext context) {
    return Navigator(
      onGenerateRoute: (settings) {
        return MaterialPageRoute(
          builder: (_) => const CustomerDataView(),
        );
      },
    );
  }
}