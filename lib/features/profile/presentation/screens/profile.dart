import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hrxpertprodesign/features/auth/presentation/AuthController.dart';
import 'package:hrxpertprodesign/features/auth/presentation/screens/change_password.dart';
import 'package:hrxpertprodesign/features/auth/presentation/screens/login_screen.dart';
import 'package:hrxpertprodesign/features/common/presentation/screens/bottom_nav_controller.dart';
import 'package:hrxpertprodesign/features/common/presentation/widgets/screen_background.dart';
import 'package:hrxpertprodesign/features/profile/presentation/screens/track_emplyee_screen.dart';

// class ProfileScreen extends StatelessWidget {
//   const ProfileScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       extendBodyBehindAppBar: true,
//       appBar: AppBar(
//         leading: IconButton(
//           onPressed: () {
//             Get.offAll(() => BottomNavControllerScreen());
//           },
//           icon: Icon(Icons.arrow_back, color: Colors.black),
//         ),

//         title: Text(
//           "Profile",
//           style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
//         ),
//         centerTitle: true,
//       ),
//       body: ScreenBackground(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               // 👤 Profile section
//               Row(
//                 children: [
//                   // --- Instagram Style Gradient Frame ---
//                   Container(
//                     width: 68,
//                     height: 68,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       gradient: SweepGradient(
//                         colors: [
//                           Color(0xFF9161FF),
//                           Color(0xFFFFF9D0),
//                           Color(0xFFFFF9D0),
//                           Colors.pinkAccent,
//                           Colors.blue,
//                           Color(0xFF9161FF),
//                         ],
//                       ),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.3),
//                           blurRadius: 12,
//                           spreadRadius: 2,
//                           offset: Offset(
//                             0,
//                             6,
//                           ), // Shadow-ke niche namiye 3D effect dey (x, y)
//                         ),
//                       ],
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(2.5),
//                       child: Container(
//                         decoration: BoxDecoration(
//                           color: Color(
//                             0xFF81E9FF,
//                           ), // Apnar blue background code
//                           shape: BoxShape.circle,
//                         ),
//                         child: CircleAvatar(
//                           radius: 30,
//                           backgroundImage: NetworkImage(
//                             Uri.encodeFull(
//                               AuthController.userModel?.image ?? "",
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),

//                   SizedBox(width: 16),

//                   // --- User Info ---
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         AuthController.userModel?.nameenglish ?? "",
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                       Text(
//                         AuthController.userModel?.email ?? "",
//                         style: TextStyle(color: Colors.black54, fontSize: 14),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),

//               const Divider(height: 32, color: Color(0xFF8F66DC)),

//               ListTile(
//                 leading: const Icon(
//                   Icons.track_changes,
//                   color: Color(0xFF9161FF),
//                 ),
//                 title: const Text(
//                   "Track Employee",
//                   style: TextStyle(color: Colors.black),
//                 ),
//                 trailing: const Icon(
//                   Icons.arrow_forward_ios,
//                   size: 18,
//                   color: Colors.black54,
//                 ),
//                 onTap: () {
//                   // Navigate to about page
//                   Get.to(() => TrackingScreen());
//                 },
//               ),

//               ListTile(
//                 leading: const Icon(
//                   Icons.lock_outline,
//                   color: Color(0xFF8F66DC),
//                 ),
//                 title: const Text(
//                   "Change Password",
//                   style: TextStyle(color: Colors.black),
//                 ),
//                 trailing: const Icon(
//                   Icons.arrow_forward_ios,
//                   size: 18,
//                   color: Colors.black54,
//                 ),
//                 onTap: () {
//                   // Navigate to change password page
//                   Get.to(() => ChangePassword());
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.logout, color: Colors.red),
//                 title: const Text(
//                   "Logout",
//                   style: TextStyle(
//                     color: Colors.red,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 onTap: _signOut,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Future<void> _signOut() async {
//     await Future.delayed(const Duration(seconds: 1));

//     await AuthController.clearUserData();

//     Get.offAll(() => LoginScreen());
//   }
// }

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const Color _purple = Colors.blue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.offAll(() => BottomNavControllerScreen()),
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
        ),
        title: const Text(
          "Profile",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
      ),
      body: ScreenBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // 👤 Profile section
              _buildCard(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      const _AnimatedAvatar(),
                      const SizedBox(width: 16),
                      Expanded(child: _buildUserInfo()),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Menu
              _buildCard(
                child: Column(
                  children: [
                    _buildMenuTile(
                      icon: Icons.track_changes,
                      title: "Track Employee",
                      onTap: () => Get.to(() => TrackingScreen()),
                    ),
                    _buildDivider(),
                    _buildMenuTile(
                      icon: Icons.lock_outline,
                      title: "Change Password",
                      onTap: () => Get.to(() => ChangePassword()),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              _buildCard(
                child: _buildMenuTile(
                  icon: Icons.logout,
                  title: "Logout",
                  color: Colors.red,
                  showArrow: false,
                  onTap: _confirmSignOut,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard({required Widget child}) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.white,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: Colors.grey.shade200),
        ),
        child: child,
      ),
    );
  }

  // --- User Info ---
  Widget _buildUserInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AuthController.userModel?.nameenglish ?? "",
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Icon(Icons.mail_outline, size: 15, color: Colors.grey.shade600),
            const SizedBox(width: 5),
            Expanded(
              child: Text(
                AuthController.userModel?.email ?? "",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMenuTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color color = _purple,
    bool showArrow = true,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color == Colors.red
              ? Colors.red.shade50
              : const Color(0xFFF3EEFC),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 20, color: color),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: color == Colors.red ? Colors.red : Colors.black87,
        ),
      ),
      trailing: showArrow
          ? const Icon(Icons.arrow_forward_ios, size: 15, color: Colors.black38)
          : null,
      onTap: onTap,
    );
  }

  Widget _buildDivider() {
    return Divider(height: 1, indent: 66, color: Colors.grey.shade200);
  }

  void _confirmSignOut() {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text("Logout?", style: TextStyle(fontSize: 18)),
        content: const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text("No", style: TextStyle(color: Colors.grey.shade700)),
          ),
          ElevatedButton(
            onPressed: _signOut,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text("Yes, Logout"),
          ),
        ],
      ),
    );
  }

  Future<void> _signOut() async {
    await AuthController.clearUserData();

    Get.offAll(() => LoginScreen());
  }
}

// --- Animated Gradient Frame ---
class _AnimatedAvatar extends StatefulWidget {
  const _AnimatedAvatar();

  @override
  State<_AnimatedAvatar> createState() => _AnimatedAvatarState();
}

class _AnimatedAvatarState extends State<_AnimatedAvatar>
    with SingleTickerProviderStateMixin {
  // 3 second e ekbar ghurbe, bar bar cholte thakbe
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 3),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String image = AuthController.userModel?.image ?? "";
    const Widget fallback = Icon(
      Icons.person,
      size: 36,
      color: ProfileScreen._purple,
    );

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          width: 76,
          height: 76,
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: SweepGradient(
              transform: GradientRotation(_controller.value * 6.283185),
              colors: const [
                Color(0xFF9161FF),
                Color(0xFF8E9EAB), // silver
                Color(0xFFE5E9F0), // light silver
                Color(0xFFFFFFFF), // silver shine
                Color(0xFFC0C8D6), // silver
                Colors.pinkAccent,
                Colors.blue,
                Color(0xFF9161FF),
              ],
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x99C0C8D6),
                blurRadius: 14,
                spreadRadius: 1,
              ),
            ],
          ),
          child: child,
        );
      },
      // Chobi ta child e rakha, tai protibar rebuild hoy na
      child: Container(
        padding: const EdgeInsets.all(2),
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: ClipOval(
          child: ColoredBox(
            color: const Color(0xFFF3EEFC),
            child: image.isEmpty
                ? fallback
                : Image.network(
                    Uri.encodeFull(image),
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                    errorBuilder: (_, __, ___) => fallback,
                  ),
          ),
        ),
      ),
    );
  }
}
