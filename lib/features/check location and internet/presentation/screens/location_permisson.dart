import 'package:flutter/material.dart';
import 'package:hrxpertprodesign/features/common/presentation/widgets/screen_background.dart';

class LocationRequiredScreen extends StatelessWidget {
  final VoidCallback onRetry;

  const LocationRequiredScreen({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.location_off, size: 80, color: Colors.white),
                const SizedBox(height: 16),
                const Text(
                  "Turn On Location & continue",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 20),

                GestureDetector(
                  onTap: onRetry,
                  child: Container(
                    height: 45,
                    width: 110,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(
                            0.1,
                          ), // Soft shadow color
                          spreadRadius: 2, // How far the shadow spreads
                          blurRadius: 4, // How soft the shadow looks
                          offset: const Offset(
                            0,
                            4,
                          ), // Shifts shadow down (X, Y) to look raised
                        ),
                      ],
                    ),

                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: Column(
                        children: [
                          SizedBox(height: 3),
                          Image.asset(
                            "assets/images/gps.png",
                            height: 17,
                            width: 17,
                          ),
                          Text(
                            "Enable Location",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
