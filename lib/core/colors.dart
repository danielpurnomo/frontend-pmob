import 'package:flutter/material.dart';

class AppColors {
  static const Color dark = Color(0xFF222222);
  static const Color darkMedium = Color(0xFF333333);
  static const Color gray = Color(0xFF666666);
  static const Color grayLight = Color(0xFFCCCCCC);
  static const Color background = Color(0xFFF9F9F9);
  static const Color white = Color(0xFFFFFFFF);
  static const Color accentRed = Color(0xFFE74C3C);
  static const Color successGreen = Color(0xFF27AE60);
  static const Color border = Color(0xFFE0E0E0);
}

// Fungsi formatter Rupiah
String formatRupiah(int number) {
  return 'Rp ${number.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}';
}