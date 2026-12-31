import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:hrxpertprodesign/features/auth/presentation/AuthController.dart';
import 'package:hrxpertprodesign/features/common/presentation/screens/bottom_nav_controller.dart';
import 'package:hrxpertprodesign/features/common/presentation/widgets/screen_background.dart';
import 'package:hrxpertprodesign/features/home/presentation/screens/customer_bottom_nav_controller.dart';
import 'package:hrxpertprodesign/features/profile/presentation/screens/profile.dart';
import 'package:network_info_plus/network_info_plus.dart';

class TrackingScreen extends StatefulWidget {
  final int fromTabIndex;
  const TrackingScreen({super.key, this.fromTabIndex = 3});

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  double? curlat;
  double? curlong;
  String address = "Loading...";
  String? wifiname;
  String? mackaddress;
  String? androidId;

  Future<void> _mackWifiName() async {
    String? name = await info.getWifiName();
    String? mac = await info.getWifiBSSID();
    name = name?.replaceAll('"', '').trim();

    setState(() {
      wifiname = name;
      mackaddress = mac;
    });
  }

  final NetworkInfo info = NetworkInfo();

  @override
  void initState() {
    super.initState();
    _loadAndroidId();
    _mackWifiName();
    _fetchLocationAndAddress();
  }

  Future<void> _loadAndroidId() async {
    // Get the ID from the method
    final id = await DeviceIdService.getDeviceId();

    setState(() {
      androidId = id ?? "Failed to get ID";
    });
  }

  static const Color _purple = Color(0xFF8F66DC);

  @override
  Widget build(BuildContext context) {
    final bool hasWifi = wifiname != null && mackaddress != null;
    final bool hasLocation = curlat != null && curlong != null;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Get.back(result: () => ProfileScreen()),
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
        ),
        title: const Text(
          "Track",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
      ),
      body: ScreenBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(14),
          child: Column(
            children: [
              _buildUserCard(),
              const SizedBox(height: 16),

              // wifi
              _buildTrackCard(
                image: "assets/images/wifi.png",
                title: "WIFI",
                emptyText: "Check Wifiname and Mackaddress",
                values: hasWifi
                    ? {"WIFI Name": "$wifiname", "MAC Address": "$mackaddress"}
                    : null,
                onTap: _mackWifiName,
              ),
              const SizedBox(height: 12),

              // gps
              _buildTrackCard(
                image: "assets/images/gps.png",
                title: "GPS",
                emptyText: "Check Latitude & Longitude",
                values: hasLocation
                    ? {
                        "Latitude": "$curlat",
                        "Longitude": "$curlong",
                        "Location": address,
                      }
                    : null,
                onTap: _fetchLocationAndAddress,
              ),
              const SizedBox(height: 12),

              // android id
              _buildTrackCard(
                image: "assets/images/android.png",
                title: "Android ID",
                emptyText: "Check Android Id",
                values: androidId != null ? {"Android ID": "$androidId"} : null,
                onTap: _loadAndroidId,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: widget.fromTabIndex,
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey.shade200),
      boxShadow: const [
        BoxShadow(
          color: Color(0x0F000000),
          blurRadius: 10,
          offset: Offset(0, 4),
        ),
      ],
    );
  }

  Widget _buildUserCard() {
    final user = AuthController.userModel;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: _cardDecoration(),
      child: Column(
        children: [
          Text(
            user?.nameenglish ?? "No Name",
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${user?.designationname ?? "-"} • ${user?.departmentname ?? "-"}',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: _purple,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            user?.companyName ?? "-",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey.shade700, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildTrackCard({
    required String image,
    required String title,
    required String emptyText,
    required Map<String, String>? values,
    required Future<void> Function() onTap,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3EEFC),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Image.asset(image, height: 20, width: 20),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),
              OutlinedButton.icon(
                onPressed: () => onTap(),
                style: OutlinedButton.styleFrom(
                  foregroundColor: _purple,
                  side: const BorderSide(color: _purple),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                icon: const Icon(Icons.refresh_rounded, size: 16),
                label: const Text("Check", style: TextStyle(fontSize: 12)),
              ),
            ],
          ),
          Divider(height: 20, color: Colors.grey.shade200),
          if (values == null)
            Text(
              emptyText,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
            )
          else
            for (final entry in values.entries)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 95,
                      child: Text(
                        entry.key,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    Expanded(
                      child: SelectableText(
                        entry.value,
                        style: const TextStyle(
                          color: Colors.black87,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
        ],
      ),
    );
  }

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
}

class DeviceIdService {
  static const MethodChannel _channel = MethodChannel('device_info_channel');

  static Future<String?> getDeviceId() async {
    try {
      final String? id = await _channel.invokeMethod('getDeviceId');
      return id;
    } catch (e) {
      return null;
    }
  }
}
