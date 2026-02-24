import 'package:flutter/material.dart';
import '../../modules/dashboard/follow_up/follow_up_view.dart';

class CalendarNavigator extends StatelessWidget {
  final GlobalKey<NavigatorState> navigatorKey;

  const CalendarNavigator({super.key, required this.navigatorKey});

  @override
  Widget build(BuildContext context) {
    return Navigator(
      onGenerateRoute: (settings) {
        return MaterialPageRoute(
          builder: (_) => const FollowUpView(),
        );
      },
    );
  }
}