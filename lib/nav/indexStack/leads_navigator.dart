import 'package:flutter/material.dart';

import '../../modules/dashboard/leads/leads_view.dart';

class LeadsNavigator extends StatelessWidget {
  final GlobalKey<NavigatorState> navigatorKey;

  const LeadsNavigator({
    super.key,
    required this.navigatorKey,
  });

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: navigatorKey,
      onGenerateRoute: (settings) {
        return MaterialPageRoute(
          builder: (_) => const LeadsView(),
        );
      },
    );
  }
}