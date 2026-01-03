import 'package:edemande/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CustomAppBar extends StatelessWidget {
  final String userName;
  final Map<String, List<Map<String, String>>> options;

  const CustomAppBar({
    super.key,
    required this.userName,
    this.options = const {},
  });

  Future<void> logout(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    if (!context.mounted) return;

    Navigator.pushNamedAndRemoveUntil(
      context,
      '/role_selection',
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isDesktop = size.width > 1250;

    final double horizontalPadding = isDesktop ? 30 : 16;
    final double barHeight = isDesktop ? 60 : 50;
    final double logoSize = isDesktop ? 38 : 30;
    final double fontSizeTitle = isDesktop ? 16 : 14;
    final double fontSizeUser = isDesktop ? 16 : 12;

    return Container(
      width: double.infinity,
      height: barHeight,
      color: AppColors.backgroundDark,
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // =====================================================================
          // LEFT : Logo + App Name
          // =====================================================================
          Row(
            mainAxisSize: MainAxisSize.min,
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

          // =====================================================================
          // MIDDLE : OPTIONS (Only visible on Desktop)
          // =====================================================================
          if (isDesktop && options.isNotEmpty)
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: options.entries
                    .map(
                      (entry) => _buildMenuOption(
                        context,
                        entry.key,
                        entry.value,
                        fontSizeUser,
                      ),
                    )
                    .toList(),
              ),
            ),

          // =====================================================================
          // RIGHT : USERNAME + PROFILE MENU (+ Hamburger for Mobile)
          // =====================================================================
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!isDesktop && options.isNotEmpty) ...[
                _buildMobileMenu(context, fontSizeUser),
                const SizedBox(width: 10),
              ],
              MouseRegion(
                cursor: SystemMouseCursors.click,
                child: PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == 'logout') logout(context);
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 'logout',
                      child: Text(
                        AppLocalizations.of(context)!.logout,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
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
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMenuOption(
    BuildContext context,
    String title,
    List<Map<String, String>> items,
    double fontSize,
  ) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: PopupMenuButton<String>(
        onSelected: (route) {
          Navigator.pushNamed(context, route);
        },
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        itemBuilder: (context) {
          List<PopupMenuEntry<String>> menuItems = [];

          for (int i = 0; i < items.length; i++) {
            menuItems.add(
              PopupMenuItem(
                value: items[i]["route"],
                child: Text(items[i]["label"]!),
              ),
            );

            if (i < items.length - 1) {
              menuItems.add(const PopupMenuDivider(height: 8));
            }
          }

          return menuItems;
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            children: [
              Text(
                title,
                style: TextStyle(
                  color: AppColors.logoText,
                  fontSize: fontSize,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 5),
              Icon(
                Icons.arrow_drop_down,
                color: AppColors.logoText,
                size: fontSize + 4,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMobileMenu(BuildContext context, double fontSize) {
    return PopupMenuButton<String>(
      icon: Icon(Icons.menu, color: AppColors.logoText, size: fontSize + 8),
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      onSelected: (route) => Navigator.pushNamed(context, route),
      itemBuilder: (context) {
        List<PopupMenuEntry<String>> menuItems = [];

        options.forEach((category, items) {
          menuItems.add(
            PopupMenuItem<String>(
              enabled: false,
              height: 30,
              child: Text(
                category.toUpperCase(),

                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: AppColors.logoText,
                  fontSize: 11,
                ),
              ),
            ),
          );

          for (var item in items) {
            menuItems.add(
              PopupMenuItem<String>(
                value: item['route'],
                height: 40,
                child: Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: Text(
                    item['label']!,

                    style: const TextStyle(color: AppColors.logoText),
                  ),
                ),
              ),
            );
          }
          menuItems.add(const PopupMenuDivider(height: 8));
        });

        if (menuItems.isNotEmpty && menuItems.last is PopupMenuDivider) {
          menuItems.removeLast();
        }

        return menuItems;
      },
    );
  }
}
