import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'package:hrxpertprodesign/app/url.dart';
import 'package:hrxpertprodesign/core/services/network_caller.dart';
import 'package:hrxpertprodesign/features/auth/data/models/user_model.dart';
import 'package:hrxpertprodesign/features/auth/presentation/AuthController.dart';
import 'package:hrxpertprodesign/features/common/presentation/screens/bottom_nav_controller.dart';
import 'package:hrxpertprodesign/features/common/presentation/widgets/circular_progress_indicator.dart';
import 'package:hrxpertprodesign/features/common/presentation/widgets/login_background_screen.dart';
import 'package:permission_handler/permission_handler.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late TextEditingController _emailcontroller;
  late TextEditingController _passwordcontroller;

  final GlobalKey<FormState> _fromKey = GlobalKey<FormState>();

  bool _obscurePassword = true;
  bool inprogresslogin = false;

  @override
  void initState() {
    super.initState();

    _emailcontroller = TextEditingController();
    _passwordcontroller = TextEditingController();

    _loadSavedCredentials();
  }

  Future<void> _loadSavedCredentials() async {
    const storage = FlutterSecureStorage();

    final savedUsername = await storage.read(key: 'saved_username');
    final savedPassword = await storage.read(key: 'saved_password');

    if (savedUsername != null) _emailcontroller.text = savedUsername;
    if (savedPassword != null) _passwordcontroller.text = savedPassword;
  }

  @override
  void dispose() {
    _emailcontroller.dispose();
    _passwordcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: LoginBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight:
                    screenHeight -
                    MediaQuery.of(context).padding.top -
                    MediaQuery.of(context).padding.bottom,
              ),
              child: IntrinsicHeight(
                child: Form(
                  key: _fromKey,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // লোগোসহ পুরো ব্লকটা নিচে নামানোর জন্য
                        const Spacer(),

                        // Logo
                        Image.asset("assets/images/logo.png", width: 240),

                        const SizedBox(height: 18),

                        const Text(
                          "Sign In to Continue",
                          style: TextStyle(
                            fontSize: 18,
                            color: Color.fromARGB(255, 20, 15, 65),
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 18),

                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.88),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.06),
                                blurRadius: 15,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              TextFormField(
                                controller: _emailcontroller,
                                keyboardType: TextInputType.emailAddress,
                                decoration: InputDecoration(
                                  prefixIcon: Icon(
                                    Icons.person_outline,
                                    color: Colors.grey.shade700,
                                  ),
                                  isDense: true,
                                  filled: true,
                                  fillColor: Colors.white,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 14,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: Colors.grey.shade300,
                                      width: 1.0,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: const BorderSide(
                                      color: Color(0xFF1A8CFF),
                                      width: 1.2,
                                    ),
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  hintText: "Username / Email",
                                  hintStyle: TextStyle(
                                    color: Colors.grey.shade600,
                                    fontSize: 14,
                                  ),
                                ),
                                validator: (String? value) {
                                  if (value == null || value.isEmpty) {
                                    return "enter the email";
                                  }
                                  return null;
                                },
                              ),

                              const SizedBox(height: 16),

                              TextFormField(
                                controller: _passwordcontroller,
                                obscureText: _obscurePassword,
                                keyboardType: TextInputType.text,
                                decoration: InputDecoration(
                                  isDense: true,
                                  prefixIcon: Icon(
                                    Icons.lock_outline,
                                    color: Colors.grey.shade700,
                                  ),
                                  hintText: "Enter Password",
                                  hintStyle: TextStyle(
                                    color: Colors.grey.shade600,
                                    fontSize: 14,
                                  ),
                                  filled: true,
                                  fillColor: Colors.white,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 14,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: Colors.grey.shade300,
                                      width: 1.0,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: const BorderSide(
                                      color: Color(0xFF1A8CFF),
                                      width: 1.2,
                                    ),
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  suffixIcon: IconButton(
                                    onPressed: () {
                                      setState(() {
                                        _obscurePassword = !_obscurePassword;
                                      });
                                    },
                                    icon: Icon(
                                      _obscurePassword
                                          ? Icons.visibility_off_outlined
                                          : Icons.visibility_outlined,
                                      color: Colors.grey.shade700,
                                    ),
                                  ),
                                ),
                                validator: (String? value) {
                                  if (value == null || value.isEmpty) {
                                    return "enter the correct password";
                                  }
                                  return null;
                                },
                              ),

                              const SizedBox(height: 10),

                              TextButton(
                                onPressed: () {
                                  // Forgot Password action
                                },
                                child: const Text(
                                  "Forgot Password?",
                                  style: TextStyle(
                                    color: Color(0xFF0E5A7A),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),

                              const SizedBox(height: 6),

                              // Simple Sign In Button
                              Visibility(
                                visible: !inprogresslogin,
                                replacement: const Center(
                                  child: CustomCircularProgressIndicator(),
                                ),
                                child: SizedBox(
                                  width: double.infinity,
                                  height: 54,
                                  child: DecoratedBox(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(14),
                                      gradient: const LinearGradient(
                                        colors: [
                                          Color(0xFF1A8CFF),
                                          Color(0xFF0055D4),
                                        ],
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.blue.withOpacity(0.3),
                                          blurRadius: 10,
                                          offset: const Offset(0, 5),
                                        ),
                                      ],
                                    ),
                                    child: ElevatedButton(
                                      onPressed: () {
                                        if (_fromKey.currentState!.validate()) {
                                          _login();
                                        }
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.transparent,
                                        shadowColor: Colors.transparent,
                                        foregroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            14,
                                          ),
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 20,
                                        ),
                                      ),
                                      child: const Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          Text(
                                            "Sign In",
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w600,
                                              letterSpacing: 0.5,
                                            ),
                                          ),
                                          Align(
                                            alignment: Alignment.centerRight,
                                            child: Icon(
                                              Icons.arrow_forward,
                                              size: 22,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        const Text(
                          "Office Management & HR Solution",
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.black54,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          "Powered by HR Xpert",
                          style: TextStyle(
                            fontSize: 13,
                            color: Color.fromARGB(255, 20, 15, 65),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // // login
  Future<void> _login() async {
    inprogresslogin = true;
    setState(() {});

    // String androidId = await getAndroidId();
    String? androidId = await DeviceIdService.getDeviceId();

    final Map<String, dynamic> requestBody = {
      "email": _emailcontroller.text.trim(),
      "password": _passwordcontroller.text.trim(),
      "android_id": androidId,
    };

    ApiResponse response = await NetworkCaller.postRequest(
      url: Urls.loginUrl,
      body: requestBody,
    );

    // 🔴 FIX-4: Safe check

    try {
      if (response.isSuccess && response.responseData["status"] == "success") {
        UserModel model = UserModel.fromJson(response.responseData["data"]);

        String accessToken = response.responseData["jwtToken"];
        // String? refreshToken = response.responseData["refreshToken"];

        await AuthController.saveUserData(model, accessToken);

        final storage = FlutterSecureStorage();

        // Login success হলে save করা
        await storage.write(
          key: 'saved_username',
          value: _emailcontroller.text.trim(),
        );

        await storage.write(
          key: 'saved_password',
          value: _passwordcontroller.text.trim(),
        );

        Get.offAll(() => BottomNavControllerScreen());
      } else {
        inprogresslogin = false;
        setState(() {});
        // ignore: use_build_context_synchronously
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            duration: const Duration(seconds: 2),
            backgroundColor: Colors.red,
            content: Center(
              child: Text(
                response.errorMessage,
                style: TextStyle(
                  fontSize: 17,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        );
      }
    } catch (e) {
      inprogresslogin = false;
      setState(() {});
      // ignore: use_build_context_synchronously
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            duration: const Duration(seconds: 2),
            backgroundColor: Colors.red,
            content: Center(
              child: Text(
                response.errorMessage,
                style: TextStyle(
                  fontSize: 17,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        );
      }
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
