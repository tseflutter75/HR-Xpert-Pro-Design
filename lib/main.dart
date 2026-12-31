import 'package:flutter/material.dart';
import 'package:hrxpertprodesign/app/app.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  // background service initialization
  WidgetsFlutterBinding.ensureInitialized();
  // await BackgroundLocationService.initialize();
  runApp(MyApp());
}
