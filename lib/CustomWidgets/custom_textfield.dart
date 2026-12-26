import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final TextEditingController? controller;
  final bool obscureText;
  final int maxLines;
  final IconData? icon;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onSubmitted;

  const CustomTextField({
    super.key,
    required this.hintText,
    this.controller,
    this.obscureText = false,
    this.maxLines = 1,
    this.icon,
    this.validator,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    OutlineInputBorder border(Color c, [double w = 1]) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: c, width: w),
    );

    return Theme(
      data: Theme.of(context).copyWith(
        textSelectionTheme: const TextSelectionThemeData(
          cursorColor: AppColors.cursorColor,
          selectionColor: AppColors.selectedText,
          selectionHandleColor: AppColors.primary,
        ),
      ),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        maxLines: maxLines,
        validator: validator,
        onFieldSubmitted: onSubmitted,
        decoration: InputDecoration(
          labelText: hintText,
          labelStyle: const TextStyle(color: AppColors.textFieldHint),
          prefixIcon: icon == null
              ? null
              : Icon(icon, color: AppColors.mutedText),
          border: border(AppColors.textFieldOutline),
          enabledBorder: border(AppColors.textFieldOutline),
          focusedBorder: border(AppColors.textFieldBorder, 2),
          errorBorder: border(AppColors.danger),
          focusedErrorBorder: border(AppColors.danger, 2),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          filled: true,
          fillColor: AppColors.textFieldBackground,
        ),
      ),
    );
  }
}
