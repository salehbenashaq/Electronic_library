import 'package:flutter/material.dart';
import 'package:get/get.dart';

void goTo(String routeName, {Map<String, dynamic>? arguments}) {
  Get.toNamed(routeName, arguments: arguments);
}

void goOff(String routeName, {Map<String, dynamic>? arguments}) {
  Get.offAllNamed(routeName, arguments: arguments);
}

void back() => Get.back();

void showSnack(String message, {Duration duration = const Duration(seconds: 2)}) {
  Get.snackbar(
    'تنبيه',
    message,
    duration: duration,
    snackPosition: SnackPosition.TOP,
    backgroundColor: Colors.blueGrey.shade900,
    colorText: Colors.white,
  );
}

void showError(String message) {
  Get.snackbar(
    'خطأ',
    message,
    duration: const Duration(seconds: 3),
    snackPosition: SnackPosition.TOP,
    backgroundColor: Colors.red.shade800,
    colorText: Colors.white,
  );
}
