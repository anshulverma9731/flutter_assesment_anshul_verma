import 'package:flutter/material.dart';
import 'package:flutterassignment/views/splash_screen.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'controllers/contact_controller.dart';
import 'controllers/theme_controller.dart';
import 'core/app_theme.dart';
import 'views/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();

  Get.put(ContactController());
  Get.put(ThemeController());

  runApp(SafeArea( top: false,  bottom: true,child: MyApp()));
}

class MyApp extends StatelessWidget {
  final ThemeController themeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeController.themeMode,
      home: SplashScreen(),
    );
  }
}