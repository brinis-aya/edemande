import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:flutter/material.dart';

class CustomDescribtion extends StatelessWidget {
  final String describtionText;
  const CustomDescribtion({super.key, required this.describtionText});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isDesktop = size.width > 800;
    final double fontSizeText = isDesktop ? 14 : 13;
    return Text(
      describtionText,
      textAlign: TextAlign.center,
      style: TextStyle(fontSize: fontSizeText, color: AppColors.titlesText),
    );
  }
}
