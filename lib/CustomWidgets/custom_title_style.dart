import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:flutter/material.dart';

class CustomTitleStyle extends StatelessWidget {
  final String titleText;
  const CustomTitleStyle({super.key, required this.titleText});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isDesktop = size.width > 800;
    return Text(
      titleText,
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: isDesktop
            ? 40 // large screens
            : 30,
        fontWeight: FontWeight.bold,
        color: AppColors.titlesText,
      ),
    );
  }
}
