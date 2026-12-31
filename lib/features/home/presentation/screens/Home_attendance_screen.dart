import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:hrxpertprodesign/app/url.dart';
// import 'package:hrxpertprodesign/core/services/location_services.dart';
import 'package:hrxpertprodesign/core/services/network_caller.dart';
import 'package:hrxpertprodesign/features/auth/presentation/AuthController.dart';
import 'package:hrxpertprodesign/features/common/presentation/screens/bottom_nav_controller.dart';
import 'package:hrxpertprodesign/features/common/presentation/widgets/attendance_loading_progress.dart';
import 'package:hrxpertprodesign/features/common/presentation/widgets/screen_background.dart';
import 'package:hrxpertprodesign/features/home/presentation/screens/calendar_button.dart';
import 'package:hrxpertprodesign/features/home/presentation/screens/jobcard_screen.dart';
import 'package:hrxpertprodesign/features/home/presentation/screens/notices_screen.dart';
import 'package:hrxpertprodesign/features/home/presentation/screens/password_screen.dart';
import 'package:hrxpertprodesign/features/home/presentation/screens/phonebook_button.dart';
import 'package:hrxpertprodesign/features/home/presentation/screens/report_screen.dart';
import 'package:intl/intl.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:ntp/ntp.dart';
import 'package:permission_handler/permission_handler.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _lateInErlyoutNoteController =
      TextEditingController();
  // latitude and longitude example gps
  final NetworkInfo info = NetworkInfo();

  bool alreadyInGiven = false;
  double _turns = 1;
  double? curlat;
  double? curlong;
  String address = "Loading...";
  bool inTimeGiven = false;
  bool inProgressAttendance = false;
  bool inProgressNotice = false;
  int totalNoticeCount = 0;
  bool _isSaving = false;
  double latitude = 0.0;
  double longitude = 0.0;

  // Notification API Function
  Future<void> fetchNoticeNotificationList() async {
    if (inProgressNotice) return;

    inProgressNotice = true;
    if (mounted) setState(() {});

    try {
      ApiResponse response = await NetworkCaller.getRequest(
        url: Urls.noticesNotificationUrl,
        token: AuthController.accessToken,
      );

      if (!mounted) return;

      if (response.isSuccess) {
        final data = response.responseData;

        totalNoticeCount = data['valid_notifications_count'] ?? 0;
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.red,
            content: Center(child: Text(response.errorMessage)),
          ),
        );
      }
    } catch (e) {
      debugPrint('Notice Notification API Error: $e');
    } finally {
      inProgressNotice = false;

      if (mounted) setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();
    fetchNoticeNotificationList();
    _fetchLocationAndAddress();
  }

  // dispose fun
  @override
  void dispose() {
    _lateInErlyoutNoteController.dispose();
    super.dispose();
  }

  // start build code....
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          ScreenBackground(
            child: Padding(
              padding: const EdgeInsets.only(left: 25, right: 25),
              child: Column(
                children: [
                  SizedBox(height: 10),

                  // .........................image..........................................
                  Image.asset("assets/images/logo.png", width: 200),
                  SizedBox(height: 25),

                  // .........................profile card..........................................
                  animatedProfileCard(
                    turns: _turns,
                    onAnimationEnd: () {
                      if (mounted) {
                        setState(() => _turns += 1);
                      }
                    },
                  ),
                  SizedBox(height: 28),

                  // ..........................All Action button........................................
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          // wifi button
                          dashboardMenuButton(
                            title: "WIFI",
                            subtitle: "Check-in",
                            image: "assets/images/wifi.png",
                            onTap: () async {
                              if (_isSaving) return;

                              final confirm = await wifiGpsButtonDialog(
                                context: context,
                                icon: Icons.wifi,
                                title: "Confirm Attendance",
                                message:
                                    "Do you want to mark your attendance using Wifi?",
                              );
                              if (!confirm || !mounted || _isSaving) return;

                              setState(() => _isSaving = true);

                              try {
                                // 1. age permission check
                                final bool permission =
                                    await isPermissionLocation();
                                if (!permission) {
                                  _showError("Location permission din");
                                  return; // ekhane return korleo finally cholbe
                                }

                                // 2. location nin, 15 second er beshi wait na
                                await getCurrentLocation().timeout(
                                  const Duration(seconds: 15),
                                );
                                if (latitude == 0.0 && longitude == 0.0) {
                                  _showError("Location pawa jayni");
                                  return;
                                }

                                // 3. attendance save
                                final bool saved = await savePostAttendance(
                                  "WIFI",
                                  latitude,
                                  longitude,
                                );
                                if (saved && mounted) {
                                  Get.to(() => JobcardScreen());
                                }
                              } catch (e) {
                                debugPrint("WiFi attendance error: $e");
                                _showError(
                                  "Location on ache kina check kore abar try korun",
                                );
                              } finally {
                                if (mounted) setState(() => _isSaving = false);
                              }
                            },
                          ),

                          // gps button
                          dashboardMenuButton(
                            title: "GPS",
                            subtitle: "Check-in",
                            image: "assets/images/gps.png",

                            onTap: () async {
                              if (_isSaving) return; // double tap bondho

                              final confirm = await wifiGpsButtonDialog(
                                context: context,
                                icon: Icons.location_on,
                                title: "Confirm Attendance",
                                message:
                                    "Do you want to mark your attendance using GPS?",
                              );
                              if (!confirm || !mounted || _isSaving) return;

                              setState(() => _isSaving = true);

                              try {
                                final bool permission =
                                    await isPermissionLocation();
                                if (!permission) {
                                  _showError("Location permission din");
                                  return;
                                }

                                await getCurrentLocation().timeout(
                                  const Duration(seconds: 15),
                                );
                                if (latitude == 0.0 && longitude == 0.0) {
                                  _showError("Location pawa jayni");
                                  return;
                                }

                                final bool saved = await savePostAttendance(
                                  "GPS",
                                  latitude,
                                  longitude,
                                );
                                if (saved && mounted) {
                                  Get.to(() => JobcardScreen());
                                }
                              } catch (e) {
                                debugPrint("GPS attendance error: $e");
                                _showError(
                                  "Location on ache kina check kore abar try korun",
                                );
                              } finally {
                                if (mounted) setState(() => _isSaving = false);
                              }
                            },
                          ),
                        ],
                      ),
                      SizedBox(height: 10),

                      // jobcard and report
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          dashboardMenuButton(
                            title: "Job Card",
                            subtitle: "Monthly Records",
                            image: "assets/images/attendance.png",
                            onTap: () async {
                              Get.to(() => JobcardScreen());
                            },
                          ),
                          dashboardMenuButton(
                            title: "Report",
                            subtitle: "All Employee Records",
                            image: "assets/images/report.png",
                            onTap: () async {
                              var res = await Get.to(() => PasswordScreen());
                              if (res == true) {
                                Get.to(() => ReportScreen());
                              }
                            },
                          ),
                        ],
                      ),

                      SizedBox(height: 10),
                      // phonebook and calendar
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          dashboardMenuButton(
                            title: "Phone Book",
                            subtitle: "Team Directory",
                            image: "assets/images/phonebook.png",
                            onTap: () async {
                              Get.to(() => PhonebookButton());
                            },
                          ),
                          dashboardMenuButton(
                            title: "Calendar",
                            subtitle: "Shifts & Holidays",
                            image: "assets/images/calendar.png",
                            onTap: () async {
                              Get.to(() => CalendarButtonScreen());
                            },
                          ),
                        ],
                      ),

                      SizedBox(height: 10),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          dashboardMenuButton(
                            title: "Leave",
                            subtitle: "Apply & Balance",
                            image: "assets/images/leave.png",
                            onTap: () async {
                              Get.offAll(
                                () =>
                                    BottomNavControllerScreen(initialIndex: 1),
                              );
                            },
                          ),
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              dashboardMenuButton(
                                title: "Notice",
                                subtitle: "Office Announcements",
                                image: "assets/images/notice.png",
                                onTap: () {
                                  Get.to(() => NoticeListScreen());
                                },
                              ),

                              if (totalNoticeCount > 0)
                                Positioned(
                                  right: -8,
                                  top: -8,
                                  child: Container(
                                    constraints: const BoxConstraints(
                                      minWidth: 23,
                                      minHeight: 23,
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 5,
                                      vertical: 4,
                                    ),
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 2,
                                      ),
                                    ),
                                    child: Text(
                                      totalNoticeCount > 99
                                          ? '99+'
                                          : totalNoticeCount.toString(),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        height: 1,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 25),

                  // .......................... Location Card.......................................
                  currentLocationCard(
                    address: address,
                    onRefresh: () async {
                      setState(() => address = "Loading...");
                      await _fetchLocationAndAddress();
                    },
                  ),

                  SizedBox(height: 6),
                  const Text(
                    "Version 1.20",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11,
                      color: Color(0xFF8A94A6),
                      fontWeight: FontWeight.w500,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // 👇 loader screen er upore bhashbe
          if (_isSaving)
            Container(
              color: Colors.black54,
              alignment: Alignment.center,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 20,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const AttendanceLoader(),
              ),
            ),
        ],
      ),
    );
  }

  /// ............................................Done scaffold.............................

  Future<bool> savePostAttendance(
    String sourceType,
    double lat,
    double lng, {
    String lateNote = "",
    String earlyNote = "",
  }) async {
    if (inProgressAttendance) return false;
    inProgressAttendance = true;
    if (mounted) setState(() {});
    try {
      // 4 ta kaj ek sathe shuru hobe
      final List<Object?> results = await Future.wait<Object?>([
        info.getWifiName(),
        info.getWifiBSSID(),
        NTP.now().timeout(const Duration(seconds: 5)),
        getLocationName(lat, lng),
      ]);

      final String? wifiName = results[0] as String?;
      final String? mackaddress = results[1] as String?;
      final DateTime utcTime = results[2] as DateTime;
      final String locationName = results[3] as String;

      String inTimeDisplay = DateFormat('HH:mm:ss').format(utcTime.toLocal());
      String cleanedWifiName = wifiName?.replaceAll('"', '') ?? '';

      final user = AuthController.userModel!;

      final Map<String, dynamic> requestBody = {
        "company_id": user.companyid,
        "emp_id": user.empoloyeeid,
        "source": sourceType,
        "latitude": lat,
        "longitude": lng,
        "attn_date": DateFormat('yyyy-MM-dd').format(utcTime),
        "address": locationName,
        "network_name": cleanedWifiName,
        "mac_address": mackaddress,
        "entry_time": inTimeDisplay,
        "late_in_note": lateNote,
        "early_out_note": earlyNote,
      };

      ApiResponse response = await NetworkCaller.postRequest(
        url: Urls.savepostattendancetUrl,
        body: requestBody,
        token: AuthController.accessToken,
      );

      // --- EKHANE CHECK KORTE HOBE ---
      if (!mounted) return false;

      // check early or late
      final bool requiresLate =
          response.responseData["requires_late_in_note"] ?? false;

      final bool requiresEarly =
          response.responseData["requires_early_out_note"] ?? false;

      if (response.isSuccess && response.responseData["success"] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            duration: const Duration(seconds: 2),
            backgroundColor: Color(0xFF00A8AA),

            content: Center(
              child: Text(
                response.errorMessage,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        );
        return true; // ✅ MUST
      }

      /// LATE NOTE REQUIRED
      if (requiresLate && lateNote.isEmpty) {
        _lateInErlyoutNoteController.clear();

        bool? confirm = await showAttendanceConfirmDialog(
          context,
          _lateInErlyoutNoteController,
          "Late In Reason",
          "Late In Reason...",
        );

        if (confirm != true) {
          return false;
        }

        inProgressAttendance = false;

        return await savePostAttendance(
          sourceType,
          lat,
          lng,
          lateNote: _lateInErlyoutNoteController.text.trim(),
          earlyNote: earlyNote,
        );
      }

      /// EARLY NOTE REQUIRED
      if (requiresEarly && earlyNote.isEmpty) {
        _lateInErlyoutNoteController.clear();

        bool? confirm = await showAttendanceConfirmDialog(
          context,
          _lateInErlyoutNoteController,
          "Early Out Reason",
          "Early Out Reason...",
        );

        if (confirm != true) {
          return false;
        }

        inProgressAttendance = false;

        return await savePostAttendance(
          sourceType,
          lat,
          lng,
          lateNote: lateNote,
          earlyNote: _lateInErlyoutNoteController.text.trim(),
        );
      }
      //  else
      else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            duration: const Duration(seconds: 2),
            backgroundColor: Colors.red,
            content: Center(
              child: Text(
                response.errorMessage,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        );
        return false; // ✅ MUST
      }
    } catch (e) {
      debugPrint("Attendance error: $e");
      _showError("Attendance could not be saved. Please try again.");
      return false;
    } finally {
      // --- FINALLY TE O CHECK LAGBE ---
      if (mounted) {
        inProgressAttendance = false;
        setState(() {});
      }
    }
  }

  // Permisson location Function
  Future<bool> isPermissionLocation() async {
    var status = await Permission.location.request();
    if (status.isDenied || status.isPermanentlyDenied) {}
    return status.isGranted;
  }

  // WIFI NAME functions
  Future<bool> isWifiName() async {
    final NetworkInfo info = NetworkInfo();

    String? wifi = await info.getWifiName();
    if (wifi == null) return false;

    return wifi.startsWith("TSEBD.COM");
  }

  // mackaddress functions
  Future<bool> isMackAddressName() async {
    final NetworkInfo info = NetworkInfo();
    String? mac = await info.getWifiBSSID();
    if (mac == null) return false;
    return mac.startsWith("84:d8:1b:07:0d:0e");
  }

  // Combined function: GPS + address
  Future<void> _fetchLocationAndAddress() async {
    try {
      // 1️⃣ GPS permission & service check
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        if (mounted) setState(() => address = "Please Turn On location");
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          if (mounted) setState(() => address = "Location permission denied");
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        if (mounted)
          // ignore: curly_braces_in_flow_control_structures
          setState(() => address = "Location permission permanently denied");
        return;
      }

      // 2️⃣ Get GPS coordinates
      Position pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      double lat = pos.latitude;
      double long = pos.longitude;

      // Check mounted before modifying state after async gap
      if (!mounted) return;
      setState(() {
        curlat = lat;
        curlong = long;
      });

      // 3️⃣ Fetch address
      List<Placemark> placemarks = await placemarkFromCoordinates(lat, long);

      if (!mounted) return;

      if (placemarks.isNotEmpty) {
        Placemark first = placemarks.first;
        setState(() {
          address =
              "${first.street ?? ''}, ${first.subLocality ?? ''}, ${first.locality ?? ''}";
        });
      } else {
        setState(() => address = "No address found");
      }
    } catch (e) {
      if (mounted) setState(() => address = "Error fetching location");
    }
  }

  // location name function
  Future<String> getLocationName(double? latitude, double? longitude) async {
    if (latitude == null || longitude == null) {
      return "Invalid Coordinates";
    }
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        latitude,
        longitude,
      );
      if (placemarks.isNotEmpty) {
        Placemark first = placemarks.first;
        String address =
            " ${first.street},"
            " ${first.subLocality},"
            " ${first.locality}";

        return address;
      } else {
        return "No location found";
      }
    } catch (e) {
      return "Error";
    }
  }

  // current location latitude longitude
  Future<void> getCurrentLocation() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return;
    }

    if (permission == LocationPermission.deniedForever) return;

    Position pos = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    setState(() {
      latitude = pos.latitude;
      longitude = pos.longitude;
    });
  }

  // check late early dialog box............................
  Future<bool?> showAttendanceConfirmDialog(
    BuildContext context,
    TextEditingController explainController,
    String text,
    String hintText,
  ) async {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

    return await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: const BorderSide(color: Color(0xFF3F51B5), width: 1.5),
        ),
        title: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF4A4A4A),
            ),
          ),
        ),
        content: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: explainController,
                  minLines: 3,
                  maxLines: 5,
                  keyboardType: TextInputType.text,
                  style: const TextStyle(fontSize: 15),
                  decoration: InputDecoration(
                    hintText: hintText,
                    hintStyle: const TextStyle(color: Colors.black26),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.all(12),

                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(4),
                      borderSide: const BorderSide(
                        color: Color(0xFF3F51B5),
                        width: 1.0,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(4),
                      borderSide: const BorderSide(
                        color: Color(0xFF3F51B5),
                        width: 1.5,
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(4),
                      borderSide: const BorderSide(
                        color: Colors.red,
                        width: 1.0,
                      ),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(4),
                      borderSide: const BorderSide(
                        color: Colors.red,
                        width: 1.5,
                      ),
                    ),
                  ),
                  validator: (String? value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Please enter your explanation";
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actionsPadding: const EdgeInsets.only(bottom: 20, left: 15, right: 15),
        actions: [
          // Submit Button (Purple)
          ElevatedButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.pop(context, true);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6C5CE7),
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            child: const Text(
              "Submit",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ),
          const SizedBox(width: 8),
          // Cancel Button (Grey)
          ElevatedButton(
            onPressed: () => Navigator.pop(context, false),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6C757D),
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            child: const Text(
              "Cancel",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  // date formate fun
  String formatDate(String date) {
    final parts = date.split('-');
    return '${parts[2]}-${parts[1]}-${parts[0]}';
  }

  Future<bool> wifiGpsButtonDialog({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String message,
  }) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        icon: Icon(icon, color: const Color(0xFF123F8C), size: 40),
        title: Text(title),
        content: Text(message, textAlign: TextAlign.center),
        actionsAlignment: MainAxisAlignment.spaceEvenly,
        actions: [
          OutlinedButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text("Cancel"),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF123F8C),
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text("Confirm"),
          ),
        ],
      ),
    );

    return confirm ?? false;
  }

  Widget animatedProfileCard({
    required double turns,
    required VoidCallback onAnimationEnd,
  }) {
    final user = AuthController.userModel;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: turns),
      duration: const Duration(seconds: 3),
      onEnd: onAnimationEnd,
      builder: (context, value, child) {
        return Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(23),
            gradient: SweepGradient(
              transform: GradientRotation(value * 6.283185),
              colors: const [
                Color(0xFF123F8C),
                Color(0xFF123F8C),
                Color(0xFF8E9EAB),
                Color(0xFFE5E9F0),
                Color(0xFFFFFFFF),
                Color(0xFF123F8C),
              ],
              stops: const [0.0, 0.55, 0.72, 0.85, 0.95, 1.0],
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFC0C8D6).withValues(alpha: 0.45),
                blurRadius: 14,
                spreadRadius: 1,
              ),
            ],
          ),
          child: child,
        );
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF2458A6), Color(0xFF0B2554)],
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF0B2554).withValues(alpha: 0.28),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            // Profile Photo
            Container(
              height: 108,
              width: 92,
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(13),
                child: Image.network(
                  user?.image ?? '',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.person,
                      color: Colors.grey,
                      size: 48,
                    );
                  },
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;
                    return const Center(
                      child: CircularProgressIndicator(strokeWidth: 2),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(width: 14),

            // Profile Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user?.nameenglish ?? 'No Name',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 2),

                  Text(
                    user?.designationname ?? '—',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),

                  const SizedBox(height: 6),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      user?.departmentname ?? '—',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    user == null
                        ? 'Joining Date: —'
                        : 'Joining Date: ${formatDate(user.joiningdate)}',
                    style: const TextStyle(
                      color: Color(0xE6FFFFFF),
                      fontSize: 11,
                    ),
                  ),

                  const SizedBox(height: 2),

                  Text(
                    user?.companyName ?? '—',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xE6FFFFFF),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget dashboardMenuButton({
    required String title,
    required String subtitle,
    required String image,
    required VoidCallback onTap,
    Color color = const Color(0xFF123F8C),
    Color lightColor = const Color(0xFF2B7DE9),
    double width = 155,
  }) {
    final radius = BorderRadius.circular(15);

    return SizedBox(
      width: width,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: radius,
          border: Border.all(color: color.withValues(alpha: 0.20), width: 1.0),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white,
              Color.alphaBlend(color.withValues(alpha: 0.08), Colors.white),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.12),
              blurRadius: 8,
              spreadRadius: 0.5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: FilledButton(
          onPressed: onTap,
          style:
              FilledButton.styleFrom(
                backgroundColor: Colors.transparent,
                foregroundColor: Colors.transparent,
                elevation: 0,
                shadowColor: Colors.transparent,
                padding: const EdgeInsets.fromLTRB(8, 8, 14, 8),
                minimumSize: Size(width, 66),
                alignment: Alignment.centerLeft,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: RoundedRectangleBorder(borderRadius: radius),
                side: BorderSide.none,
              ).copyWith(
                overlayColor: WidgetStateProperty.resolveWith((states) {
                  if (states.contains(WidgetState.pressed)) {
                    return color.withValues(alpha: 0.12);
                  }
                  if (states.contains(WidgetState.hovered) ||
                      states.contains(WidgetState.focused)) {
                    return color.withValues(alpha: 0.05);
                  }
                  return null;
                }),
              ),
          child: Row(
            children: [
              // Icon
              Container(
                height: 40,
                width: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [lightColor, color],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: color.withValues(alpha: 0.30),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Image.asset(
                  image,
                  height: 22,
                  width: 22,
                  fit: BoxFit.contain,
                  color: Colors.white,
                ),
              ),

              const SizedBox(width: 8),

              // Title & Subtitle
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF172B4D),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 10,
                        height: 1.2,
                        color: Color(0xFF5E6C84),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget currentLocationCard({
    required String address,
    required VoidCallback onRefresh,
  }) {
    final isLoading = address == "Loading...";

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF1E6FD9).withValues(alpha: 0.18),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1E6FD9).withValues(alpha: 0.14),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          // Location Icon
          Container(
            height: 42,
            width: 42,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF2B7DE9), Color(0xFF123F8C)],
              ),
            ),
            child: const Icon(Icons.location_on_rounded, color: Colors.white),
          ),

          const SizedBox(width: 12),

          // Title & Address
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Current Location',
                  style: TextStyle(
                    color: Color(0xFF172B4D),
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  address.replaceAll(RegExp(r',(\s*,)+'), ','),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF5E6C84),
                    fontSize: 12,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // Refresh Button
          IconButton(
            tooltip: 'Refresh location',
            style: IconButton.styleFrom(
              backgroundColor: const Color(0xFFE5F3FF),
            ),
            onPressed: isLoading ? null : onRefresh,
            icon: isLoading
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.refresh_rounded, color: Color(0xFF1E6FD9)),
          ),
        ],
      ),
    );
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(backgroundColor: Colors.red, content: Text(message)),
    );
  }
}
