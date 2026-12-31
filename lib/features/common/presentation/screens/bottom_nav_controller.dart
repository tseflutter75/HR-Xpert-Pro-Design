import 'package:flutter/material.dart';
import 'package:hrxpertprodesign/features/home/presentation/screens/Home_attendance_screen.dart';
import 'package:hrxpertprodesign/features/leave/presentation/screens/leave_list_screen.dart';
import 'package:hrxpertprodesign/features/profile/presentation/screens/profile.dart';
import 'package:hrxpertprodesign/features/visit/presentation/screens/visit_view_screen.dart';

class BottomNavControllerScreen extends StatefulWidget {
  final int initialIndex;

  const BottomNavControllerScreen({super.key, this.initialIndex = 0});

  @override
  State<BottomNavControllerScreen> createState() => _BottomNavControllerState();
}

class _BottomNavControllerState extends State<BottomNavControllerScreen> {
  static const Color _primary = Color(0xFF1E6FD9);
  static const Color _inactive = Color(0xFF75849A);

  late int selected;

  final List<Widget> _pages = [
    HomeScreen(),
    const LeaveInfoScreen(),
    const VisitScreen(),
    const ProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    selected = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, animation) {
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.0, 0.05),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            ),
          );
        },
        child: _pages[selected],
      ),
      bottomNavigationBar: Container(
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
            labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((
              states,
            ) {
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
            selectedIndex: selected,
            onDestinationSelected: (value) {
              setState(() => selected = value);
            },
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.fingerprint_outlined),
                selectedIcon: Icon(Icons.fingerprint_rounded),
                label: "Attendance",
              ),
              NavigationDestination(
                icon: Icon(Icons.event_busy_outlined),
                selectedIcon: Icon(Icons.event_busy_rounded),
                label: "Leave",
              ),
              NavigationDestination(
                icon: Icon(Icons.business_center_outlined),
                selectedIcon: Icon(Icons.business_center_rounded),
                label: "Visit",
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline_rounded),
                selectedIcon: Icon(Icons.person_rounded),
                label: "Profile",
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// class BottomNavControllerScreen extends StatefulWidget {
//   final int initialIndex;

//   const BottomNavControllerScreen({super.key, this.initialIndex = 0});

//   @override
//   State<BottomNavControllerScreen> createState() => _BottomNavControllerState();
// }

// class _BottomNavControllerState extends State<BottomNavControllerScreen> {
//   late int selected;

//   final List<Widget> _pages = [
//     HomeScreen(),
//     const LeaveInfoScreen(),
//     const VisitScreen(),
//     const ProfileScreen(),
//   ];

//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     selected = widget.initialIndex;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // AnimatedSwitcher for smooth transitions
//       body: AnimatedSwitcher(
//         duration: const Duration(milliseconds: 300),
//         transitionBuilder: (child, animation) {
//           return FadeTransition(
//             opacity: animation,
//             child: SlideTransition(
//               position: Tween<Offset>(
//                 begin: const Offset(0.0, 0.1),
//                 end: Offset.zero,
//               ).animate(animation),
//               child: child,
//             ),
//           );
//         },
//         child: _pages[selected],
//       ),
//       bottomNavigationBar: Container(
//         decoration: BoxDecoration(
//           border: Border(
//             top: BorderSide(
//               color: Colors.grey.shade200, // Border color
//               width: 1, // Border thickness
//             ),
//           ),
//         ),
//         child: NavigationBarTheme(
//           data: NavigationBarThemeData(
//             backgroundColor: Colors.white,
//             indicatorColor: Colors.white.withOpacity(0.2),

//             // 🔸 Label text color customization
//             labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((
//               Set<WidgetState> states,
//             ) {
//               if (states.contains(WidgetState.selected)) {
//                 return const TextStyle(
//                   color: Colors.black,
//                   fontWeight: FontWeight.w500,
//                 );
//               }
//               return const TextStyle(
//                 color: Colors.black,
//                 fontWeight: FontWeight.w400,
//               );
//             }),
//           ),
//           child: NavigationBar(
//             selectedIndex: selected,
//             elevation: 10,
//             onDestinationSelected: (value) {
//               setState(() => selected = value);
//             },
//             destinations: [
//               NavigationDestination(
//                 icon: Image.asset(
//                   "assets/images/attendance.png",

//                   height: 30,
//                   width: 30,
//                 ),
//                 label: "Attendance",
//               ),
//               NavigationDestination(
//                 icon: Image.asset(
//                   "assets/images/leave.png",

//                   height: 30,
//                   width: 30,
//                 ),
//                 label: "Leave",
//               ),
//               NavigationDestination(
//                 icon: Image.asset(
//                   "assets/images/visit.png",

//                   height: 30,
//                   width: 30,
//                 ),
//                 label: "Visit",
//               ),
//               NavigationDestination(
//                 icon: Image.asset(
//                   "assets/images/profile.png",

//                   height: 30,
//                   width: 30,
//                 ),

//                 label: "Profile",
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
