import 'package:flutter/material.dart';
import '../../modules/profile/profile_view.dart';

class ProfileNavigator extends StatelessWidget {
  final GlobalKey<NavigatorState> navigatorKey;
  const ProfileNavigator({super.key, required this.navigatorKey});

  @override
  Widget build(BuildContext context) {
    return Navigator(
      onGenerateRoute: (settings) {
        return MaterialPageRoute(
          builder: (_) => const ProfileView(),
        );
      },
    );
  }
}