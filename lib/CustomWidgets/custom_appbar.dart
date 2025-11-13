import 'package:edemande/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:edemande/Theme/colors/app_colors.dart';

class CustomAppBar extends StatelessWidget {
  final String userName;

  const CustomAppBar({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isDesktop = size.width > 800;

    final double horizontalPadding = isDesktop ? 30 : 16;
    final double barHeight = isDesktop ? 60 : 50;
    final double logoSize = isDesktop ? 38 : 30;
    final double fontSizeTitle = isDesktop ? 18 : 14;
    final double fontSizeUser = isDesktop ? 16 : 12;

    return Container(
      width: double.infinity,
      height: barHeight,
      color: AppColors.backgroundDark, // Top bar color
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // ---------------- LEFT SIDE: Logo + App Name ----------------
          Row(
            children: [
              Image.asset(
                "assets/icons/AppIcon.png",
                width: logoSize,
                height: logoSize,
              ),
              const SizedBox(width: 12),
              Text(
                AppLocalizations.of(context)!.edemande,
                style: TextStyle(
                  color: AppColors.logoText,
                  fontSize: fontSizeTitle,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),

          // ---------------- RIGHT SIDE: Profile Icon + User Name ----------------
          Row(
            children: [
              Text(
                userName,
                style: TextStyle(
                  color: AppColors.logoText,
                  fontSize: fontSizeUser,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 10),
              Image.asset(
                "assets/icons/profileIcon.png",
                width: logoSize - 2,
                height: logoSize - 2,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
