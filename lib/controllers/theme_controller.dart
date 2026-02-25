import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter/material.dart';

class ThemeController extends GetxController {
  final box = GetStorage();
  final key = "darkMode";

  ThemeMode get themeMode =>
      box.read(key) ?? false ? ThemeMode.dark : ThemeMode.light;

  void toggleTheme() {
    final isDark = box.read(key) ?? false;
    box.write(key, !isDark);
    Get.changeThemeMode(!isDark ? ThemeMode.dark : ThemeMode.light);
  }
}