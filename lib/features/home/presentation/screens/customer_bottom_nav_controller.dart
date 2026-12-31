import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hrxpertprodesign/features/common/presentation/screens/bottom_nav_controller.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int)? onTap;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    this.onTap,
  });

  static const Color _primary = Color(0xFF2196F3);
  static const Color _inactive = Color(0xFF9CA3AF);

  final List<IconData> _icons = const [
    Icons.fingerprint_outlined,
    Icons.event_busy_outlined,
    Icons.business_center_outlined,
    Icons.person_outline_rounded,
  ];

  final List<IconData> _selectedIcons = const [
    Icons.fingerprint_rounded,
    Icons.event_busy_rounded,
    Icons.business_center_rounded,
    Icons.person_rounded,
  ];

  final List<String> _labels = const [
    "Attendance",
    "Leave",
    "Visit",
    "Profile",
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: _primary.withValues(alpha: 0.10),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: NavigationBarTheme(
        data: NavigationBarThemeData(
          height: 68,
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          indicatorColor: const Color(0xFFE5F3FF),

          iconTheme: WidgetStateProperty.resolveWith<IconThemeData>((states) {
            final active = states.contains(WidgetState.selected);

            return IconThemeData(
              size: 24,
              color: active ? _primary : _inactive,
            );
          }),

          labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((states) {
            final active = states.contains(WidgetState.selected);

            return TextStyle(
              fontSize: 11,
              color: active ? _primary : _inactive,
              fontWeight: active ? FontWeight.w700 : FontWeight.w500,
            );
          }),
        ),
        child: NavigationBar(
          elevation: 0,
          selectedIndex: selectedIndex,
          onDestinationSelected: (index) {
            if (onTap != null) {
              onTap!(index);
            } else {
              Get.offAll(() => BottomNavControllerScreen(initialIndex: index));
            }
          },
          destinations: List.generate(
            _labels.length,
            (index) => NavigationDestination(
              icon: Icon(_icons[index]),
              selectedIcon: Icon(_selectedIcons[index]),
              label: _labels[index],
            ),
          ),
        ),
      ),
    );
  }
}
