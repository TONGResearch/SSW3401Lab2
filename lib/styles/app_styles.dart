import 'package:flutter/material.dart';

class AppColors {
  static const background = Color(0xFFF4F6FD);
  static const ink = Color(0xFF3B3B3B);
  static const muted = Color(0xFF777777);
  static const blue = Color(0xFF526799);
  static const coral = Color(0xFFF37B67);
  static const teal = Color(0xFF2B6873);
}

class AppStyles {
  static const greeting = TextStyle(
    fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.muted,
  );
  static const headline = TextStyle(
    fontSize: 26, fontWeight: FontWeight.w700, color: AppColors.ink,
  );
  static const section = TextStyle(
    fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.ink,
  );
  static const body = TextStyle(fontSize: 15, color: AppColors.ink);
  static const muted = TextStyle(fontSize: 14, color: AppColors.muted);
}
