import 'package:edemande/Data/demandes.dart';
import 'package:edemande/Localization/labels.dart';
import 'package:edemande/Localization/language_selector.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:edemande/Theme/colors/app_colors.dart';

/// Top bar for signed-in pages: logo, current user and role, language, logout.
class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final user = DemandeStore.instance.user;
    final isDesktop = MediaQuery.of(context).size.width > 800;

    return Container(
      height: 64,
      color: AppColors.primary,
      padding: EdgeInsets.symmetric(horizontal: isDesktop ? 32 : 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Image.asset('assets/icons/AppIcon.png', width: 28, height: 28),
          ),
          const SizedBox(width: 12),
          Text(
            t.edemande,
            style: const TextStyle(
              color: AppColors.logoText,
              fontSize: 17,
              fontWeight: FontWeight.w800,
              letterSpacing: 2,
            ),
          ),
          const Spacer(),
          const LanguageSelector(),
          const SizedBox(width: 12),
          if (user != null) ...[
            if (isDesktop)
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    user.name,
                    style: const TextStyle(
                      color: AppColors.logoText,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    user.role.label(t),
                    style: const TextStyle(color: Color(0xB3FFFFFF), fontSize: 12),
                  ),
                ],
              ),
            const SizedBox(width: 10),
            CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.accent,
              child: Text(
                user.name.characters.first,
                style: const TextStyle(
                  color: AppColors.primaryDark,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
          IconButton(
            tooltip: t.logout,
            icon: const Icon(Icons.logout, color: AppColors.logoText),
            onPressed: () async {
              await DemandeStore.instance.signOut();
              if (context.mounted) {
                Navigator.pushNamedAndRemoveUntil(context, '/', (_) => false);
              }
            },
          ),
        ],
      ),
    );
  }
}
