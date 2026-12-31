import 'package:flutter/material.dart';
import 'dart:math' as math;

class AttendanceLoader extends StatefulWidget {
  const AttendanceLoader({super.key});

  @override
  State<AttendanceLoader> createState() => _AttendanceLoaderState();
}

class _AttendanceLoaderState extends State<AttendanceLoader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1000),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 40,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) => Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(7, (i) {
                final double wave = math.sin(
                  (_controller.value - i * 0.1) * 2 * math.pi,
                );
                return Container(
                  width: 7,
                  height: 24 + wave * 14,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xFF6C5CE7), Color(0xFF00A8AA)],
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          "Marking attendance...",
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF00A8AA),
          ),
        ),
      ],
    );
  }
}
