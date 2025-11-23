import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final TextEditingController? controller; // Add this line
  final bool obscureText; // Add this line
  final int? maxLength;
  const CustomTextField({
    super.key,
    required this.hintText,
    this.controller, // Add this line
    this.obscureText = false, // Add this line
    this.maxLength,
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      // VISIBLE: Wrap with Theme to customize cursor and selection color
      data: Theme.of(context).copyWith(
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: AppColors.cursorColor, // VISIBLE: Custom cursor color
          selectionColor:
              AppColors.selectedText, // VISIBLE: Custom text highlight color
          selectionHandleColor: AppColors.selectedText, // VISIBLE: Handle color
        ),
      ),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        maxLength: maxLength,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: const BorderSide(color: Colors.transparent, width: 0),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: const BorderSide(color: Colors.transparent, width: 0),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide(color: AppColors.textFieldBorder, width: 2),
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          filled: true,
          fillColor: AppColors.textFieldBackground,
          hintText: hintText,
          hintStyle: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w400,
            color: AppColors.textFieldHint,
          ),
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
