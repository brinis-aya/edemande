import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:flutter/material.dart';

class CustomSnackBar {
  static void show(BuildContext context, String message) {
    // Hide any existing snackbar immediately before showing the new one
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.backgroundLight,
        behavior: SnackBarBehavior.floating,
        elevation: 6,
        margin: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                message,
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.contentText,
                  fontWeight: FontWeight.w500,
                ),
                softWrap: true,
              ),
            ),
            GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(context).hideCurrentSnackBar();
              },
              child: Icon(Icons.close, color: AppColors.icons, size: 20),
            ),
          ],
        ),
      ),
    );
  }
}
