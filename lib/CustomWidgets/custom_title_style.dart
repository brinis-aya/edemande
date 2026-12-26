import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:flutter/material.dart';

class CustomTitleStyle extends StatelessWidget {
  final String titleText;
  const CustomTitleStyle({super.key, required this.titleText});

  @override
  Widget build(BuildContext context) {
    return Text(
      titleText,
      style: const TextStyle(
        fontSize: 30,
        fontWeight: FontWeight.w800,
        color: AppColors.titlesText,
        letterSpacing: -0.5,
      ),
    );
  }
}
