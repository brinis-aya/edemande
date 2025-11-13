import 'package:edemande/CustomWidgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:edemande/Theme/colors/app_colors.dart';

class Etudiant extends StatelessWidget {
  const Etudiant({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Column(
        children: [
          const CustomAppBar(
            userName: "Etudiant_name",
          ), //bring it from data base _________________
          Expanded(
            child: Center(
              child: Text(
                "Page Content",
                style: TextStyle(color: AppColors.contentText, fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
