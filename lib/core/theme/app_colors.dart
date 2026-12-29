import 'package:flutter/material.dart';

class AppColors {
  // --- ألوان مشروعك (Flutter 2 & 3) ---
  static const Color background = Color(0xFFF7F2EA);
  static const Color card = Color(0xFFFFFBF5);
  static const Color border = Color(0xFFE1D3BA);
  static const Color inputBorder = Color(0xFFD2BF9F);

  static const Color primary = Color(0xFF8B5E3C);
  static const Color primaryDark = Color(0xFF5A3E2B);
  static const Color textPrimary = Color(0xFF2E211A);
  static const Color textSecondary = Color(0xFF7A6A5C);
  static const Color chipBg = Color(0xFFE9DFCC);

  // شارات الحالات (من screens.html)
  static const Color badgePreparingBg = Color(0xFFF1E3C6);
  static const Color badgePreparingText = Color(0xFF6B4A12);

  static const Color badgeShippedBg = Color(0xFFDCE6EE);
  static const Color badgeShippedText = Color(0xFF2F4F68);

  static const Color badgeSuccessBg = Color(0xFFDDE8D6);
  static const Color badgeSuccessText = Color(0xFF355229);

  static const Color badgeDangerBg = Color(0xFFF1D9D2);
  static const Color badgeDangerText = Color(0xFF7A2E1E);

  // --- ألوان قسم تسجيل الدخول (Flutter 1) مطابقة لنفس الهوية ---
  static const Color cream = background;
  static const Color paper = card;
  static const Color sand = border;
  static const Color tan = inputBorder;
  static const Color beige = chipBg;

  static const Color brown = primary;
  static const Color darkBrown = primaryDark;
  static const Color espresso = textPrimary;
  static const Color muted = textSecondary;

  static const Color preparing = badgePreparingText;
  static const Color shipped = badgeShippedText;
  static const Color received = badgeSuccessText;
  static const Color danger = badgeDangerText;
}