import 'package:edemande/CustomWidgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:edemande/Theme/colors/app_colors.dart';

class ConsulterLesDemandes extends StatelessWidget {
  const ConsulterLesDemandes({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Column(
        children: [
          const CustomAppBar(
            userName: "Agent_name",
          ), //bring it from data base _________________
          Expanded(
            child: Center(
              child: Text(
                "consulter demande interface goes here",
                style: TextStyle(color: AppColors.contentText, fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
