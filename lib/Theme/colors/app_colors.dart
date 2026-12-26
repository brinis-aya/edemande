import 'package:flutter/material.dart';

class AppColors {
  // Brand
  static const Color primary = Color(0xFF1F3F75); // deep university blue
  static const Color primaryDark = Color(0xFF142A50);
  static const Color accent = Color(0xFFF2A541); // warm amber

  // Backgrounds
  static const Color backgroundLight = Color(0xFFF4F6FB);
  static const Color backgroundDark = primary;
  static const Color surface = Color(0xFFFFFFFF);
  static const Color lightShadow = Color(0x1A1F3F75);
  static const Color darkShadow = Color(0x33000000);

  // Text
  static const Color titlesText = Color(0xFF1B2333);
  static const Color contentText = Color(0xFF4A5468);
  static const Color mutedText = Color(0xFF6B7385);
  static const Color selectedText = Color(0x401F3F75);
  static const Color cursorColor = primary;

  // TextFields
  static const Color textFieldBackground = Color(0xFFFFFFFF);
  static const Color textFieldHint = mutedText;
  static const Color textFieldBorder = primary;
  static const Color textFieldOutline = Color(0xFFD5DAE5);

  // Buttons
  static const Color button = primary;
  static const Color buttonText = Color(0xFFFFFFFF);

  // Cards
  static const Color cardBackground = surface;
  static const Color cardText = contentText;

  // Status
  static const Color pending = Color(0xFFB7791F);
  static const Color inProgress = Color(0xFF2B6CB0);
  static const Color success = Color(0xFF2F855A);
  static const Color danger = Color(0xFFC53030);

  // Icons and Logo
  static const Color icons = titlesText;
  static const Color logoText = Color(0xFFFFFFFF);
}
