import 'package:flutter/material.dart';

class ScreenBackground extends StatelessWidget {
  const ScreenBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFEAF3FC), // Soft sky-blue top
              Color(0xFFF6F8FB), // Clean neutral middle
              Color(0xFFF8F9FA), // Off-white bottom
            ],
            stops: [0.0, 0.55, 1.0],
          ),
        ),
        child: SafeArea(child: child),
      ),
    );
  }
}
