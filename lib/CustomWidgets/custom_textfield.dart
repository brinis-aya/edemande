import 'dart:typed_data';

import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final TextEditingController? controller;
  final bool obscureText;
  final int? maxLength;
  final IconData? icon;
  final TextAlign hintAlignment;
  final bool pickFileMode;
  final List<String>? allowedExtensions;
  final void Function(Uint8List bytes)? onFilePicked; // ✅ NEW
  const CustomTextField({
    super.key,
    required this.hintText,
    this.controller,
    this.obscureText = false,
    this.maxLength,
    this.icon,
    this.hintAlignment = TextAlign.center,
    this.pickFileMode = false,
    this.allowedExtensions,
    this.onFilePicked, // ✅ NEW
  });
  Future<void> _pickFile(BuildContext context) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: allowedExtensions != null ? FileType.custom : FileType.any,
        allowedExtensions: allowedExtensions,
        withData: true, // 🔴 REQUIRED FOR WEB
      );

      if (result != null && controller != null) {
        controller!.text = result.files.single.name;

        final bytes = result.files.single.bytes;
        if (bytes != null && onFilePicked != null) {
          onFilePicked!(bytes); // 🚀 send bytes to parent
        }
      }
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error picking file')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: AppColors.cursorColor, //Custom cursor color
          selectionColor: AppColors.selectedText, //Custom text highlight color
          selectionHandleColor: AppColors.selectedText, //Handle color
        ),
      ),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        textAlign: hintAlignment,
        maxLength: maxLength,
        readOnly: pickFileMode, // ✋ disable typing if picking files
        onTap: pickFileMode ? () => _pickFile(context) : null, // 📂 open picker
        decoration: InputDecoration(
          prefixIcon: icon == null
              ? null
              : Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Icon(icon, color: AppColors.textFieldHint),
                ),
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
      ),
    );
  }
}
