import 'package:edemande/CustomWidgets/custom_button.dart';
import 'package:edemande/CustomWidgets/custom_title_style.dart';
import 'package:edemande/Localization/language_selector.dart';
import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'login.dart';

class RoleSelection extends StatelessWidget {
  const RoleSelection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isDesktop = size.width > 800;

    final double basePadding = isDesktop
        ? size.width * 0.10
        : size.width * 0.12;
    final double topPadding = isDesktop ? 10 : 30;
    final double logoSize = isDesktop ? 150 : 120;
    final double fontSizeTitle = isDesktop ? 22 : 20;

    Widget roleButtons() {
      return Container(
        color: AppColors.backgroundLight,
        padding: EdgeInsets.fromLTRB(basePadding, topPadding, basePadding, 0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CustomTitleStyle(
                    titleText: AppLocalizations.of(context)!.chooseYourRole,
                  ),
                  SizedBox(height: isDesktop ? 70 : 40),

                  CustomButton(
                    buttonText: AppLocalizations.of(context)!.demandeur,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const Login(selectedRole: "demandeur"),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: isDesktop ? 20 : 15),

                  CustomButton(
                    buttonText: AppLocalizations.of(context)!.agent,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const Login(selectedRole: "agent"),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: isDesktop ? 20 : 15),

                  CustomButton(
                    buttonText: AppLocalizations.of(context)!.responsable,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const Login(selectedRole: "responsable"),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: isDesktop ? 50 : 20),

                  LanguageSelector(),
                ],
              ),
            ),
          ),
        ),
      );
    }

    Widget logoSection() {
      return Container(
        color: AppColors.backgroundDark,
        padding: EdgeInsets.symmetric(vertical: isDesktop ? 0 : 60),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                "assets/icons/AppIcon.png",
                width: logoSize,
                height: logoSize,
              ),
              SizedBox(height: isDesktop ? 10 : 20),
              Text(
                AppLocalizations.of(context)!.edemande,
                style: TextStyle(
                  color: AppColors.logoText,
                  fontSize: fontSizeTitle,
                  letterSpacing: 2,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: isDesktop
          ? Row(
              children: [
                Expanded(flex: 1, child: roleButtons()),
                Expanded(flex: 1, child: logoSection()),
              ],
            )
          : SingleChildScrollView(
              child: Column(children: [logoSection(), roleButtons()]),
            ),
    );
  }
}
