import 'package:easacc_task/setting_controller.dart';
import 'package:easacc_task/web_view_controller.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app_routes.dart';
import 'firebase_options.dart';
import 'login_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  Get.put(SettingsController());
  Get.put(WebViewScreenController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      //home:  LoginView(),
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.loginView,
      getPages: AppPages.routes,
    );
  }
}
