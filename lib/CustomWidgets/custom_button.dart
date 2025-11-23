import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String buttonText;
  final VoidCallback? onPressed;
  final Color? buttonColor;
  final Color? textColor;

  const CustomButton({
    super.key,
    required this.buttonText,
    required this.onPressed,
    this.buttonColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ButtonStyle(
          fixedSize: WidgetStateProperty.all(Size(270, 45)),
          backgroundColor: WidgetStateProperty.all(
            buttonColor ?? AppColors.button,
          ),
          foregroundColor: WidgetStateProperty.all(
            textColor ?? AppColors.buttonText,
          ),
          shadowColor: WidgetStateProperty.all(AppColors.lightShadow),
          overlayColor: WidgetStateProperty.all(
            (buttonColor ?? AppColors.button).computeLuminance() > 0.5
                ? AppColors
                      .lightShadow //darkshadow is so dark
                : AppColors.lightShadow,
          ),

          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          ),
        ),
        child: Text(
          buttonText,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: textColor ?? AppColors.buttonText,
          ),
        ),
      ),
    );
  }
}
