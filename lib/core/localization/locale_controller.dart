import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyLocaleController extends GetxController {
  final Rx<Locale> currentLocale = const Locale('ar').obs;

  bool get isArabic => currentLocale.value.languageCode == 'ar';

  void toggleLang() {
    final next = isArabic ? const Locale('en') : const Locale('ar');
    currentLocale.value = next;
    Get.updateLocale(next);
  }
}