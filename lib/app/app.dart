import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hrxpertprodesign/app/app_rountes.dart';
import 'package:hrxpertprodesign/main.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      // handel font size dafult small or larage in android system...
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: const TextScaler.linear(1.0)),
          child: child!,
        );
      },

      //....
      debugShowCheckedModeBanner: false,
      navigatorKey: navigatorKey,
      title: 'HRXpert',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF7F2AFF)),
        useMaterial3: true,

        // for appbar.................
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      initialRoute: '/splash',
      getPages: AppPages.routes,
    );
  }
}
