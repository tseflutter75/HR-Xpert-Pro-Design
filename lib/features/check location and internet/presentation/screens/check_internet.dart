import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:hrxpertprodesign/features/auth/presentation/AuthController.dart';
import 'package:hrxpertprodesign/features/auth/presentation/screens/login_screen.dart';
import 'package:hrxpertprodesign/features/check%20location%20and%20internet/presentation/screens/location_permisson.dart';
import 'package:hrxpertprodesign/features/check%20location%20and%20internet/presentation/screens/no_internet.dart';
import 'package:hrxpertprodesign/features/common/presentation/screens/bottom_nav_controller.dart';
import 'package:hrxpertprodesign/features/common/presentation/widgets/circular_progress_indicator.dart';

class CheckLocationInternetScreen extends StatefulWidget {
  const CheckLocationInternetScreen({super.key});

  @override
  State<CheckLocationInternetScreen> createState() => _CheckInternetState();
}

class _CheckInternetState extends State<CheckLocationInternetScreen>
    with WidgetsBindingObserver {
  bool? hasInternet;
  bool? hasLocation;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initChecks();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // 🔁 When user returns from settings
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _initChecks();
    }
  }

  Future<void> _initChecks() async {
    setState(() {
      hasInternet = null;
      hasLocation = null;
    });

    await _checkInternet();

    if (hasInternet == true) {
      await _checkLocation();
    }

    if (hasInternet == true && hasLocation == true) {
      _moveToNextScreen();
    }
  }

  // 🌐 Internet check
  Future<void> _checkInternet() async {
    List<ConnectivityResult> res = await Connectivity().checkConnectivity();

    hasInternet = !res.contains(ConnectivityResult.none);
    setState(() {});
  }

  // 📍 Location + permission check
  Future<void> _checkLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      hasLocation = false;
      setState(() {});
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      hasLocation = false;
      setState(() {});
      return;
    }

    hasLocation = true;
    setState(() {});
  }

  // login yes or no
  Future<void> _moveToNextScreen() async {
    final bool isLoggedIn = await AuthController.isUserAlreadyLoggedIn();
    if (isLoggedIn) {
      await AuthController.getUserData();
      // await _restartBackgroundServiceIfNeeded();
      Get.off(() => BottomNavControllerScreen());
    } else {
      Get.off(() => LoginScreen());
    }
  }

  @override
  Widget build(BuildContext context) {
    // ⏳ checking internet
    if (hasInternet == null) {
      return const Scaffold(
        body: Center(child: CustomCircularProgressIndicator()),
      );
    }

    // ❌ No internet
    if (hasInternet == false) {
      return NoInternetScreen(onRetry: _initChecks);
    }

    // ⏳ checking location
    if (hasLocation == null) {
      return const Scaffold(
        body: Center(child: CustomCircularProgressIndicator()),
      );
    }

    // ❌ Location issue
    if (hasLocation == false) {
      return LocationRequiredScreen(
        onRetry: () async {
          await Geolocator.openLocationSettings();
        },
      );
    }

    // ✅ All good
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [CustomCircularProgressIndicator(), SizedBox(height: 16)],
        ),
      ),
    );
  }
}
