import 'package:flutter/material.dart';

class AuthBackground extends StatelessWidget {
  final Widget child;

  const AuthBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [

        /// WHITE BASE
        Container(color: Colors.white),

        /// TOP RED IMAGE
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

        /// SCREEN CONTENT
        SafeArea(child: child),
      ],
    );
  }
}
