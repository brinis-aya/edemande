import 'package:edemande/CustomWidgets/custom_appbar.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:edemande/Theme/colors/app_colors.dart';

class ViceDoyen extends StatelessWidget {
  const ViceDoyen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Column(
        children: [
          const CustomAppBar(
            userName: "ViceDoyen_name",
          ), //bring it from data base _________________
          Expanded(
            child: Center(
              child: Text(
                AppLocalizations.of(context)!.pageContent,
                style: TextStyle(color: AppColors.contentText, fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
