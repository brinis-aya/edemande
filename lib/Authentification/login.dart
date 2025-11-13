import 'package:edemande/CustomWidgets/custom_button.dart';
import 'package:edemande/CustomWidgets/custom_textfield.dart';
import 'package:edemande/CustomWidgets/custom_title_style.dart';
import 'package:edemande/Localization/language_selector.dart';
import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:edemande/l10n/app_localizations.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isDesktop = size.width > 800;

    // Adjusted: desktop padding is now lighter (so more width available)
    final double basePadding = isDesktop
        ? size.width * 0.10
        : size.width * 0.12; // reduced a bit
    final double verticalPadding = isDesktop ? 50 : 40;
    final double logoSize = isDesktop ? 150 : 120;
    final double fontSizeTitle = isDesktop ? 22 : 20;
    final double fontSizeText = isDesktop ? 14 : 13;

    Widget loginForm() {
      final double topOffset = isDesktop ? 30 : 15; // space if needed
      final double bottomPadding = isDesktop ? 25 : 16;

      return Container(
        color: AppColors.backgroundLight,
        padding: EdgeInsets.symmetric(
          horizontal: basePadding,
          vertical: verticalPadding,
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(top: topOffset),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 500),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CustomTitleStyle(
                      titleText: AppLocalizations.of(context)!.login,
                    ),
                    SizedBox(height: isDesktop ? 10 : 8),
                    Text(
                      AppLocalizations.of(context)!.signInToContinue,
                      style: TextStyle(
                        fontSize: fontSizeText,
                        color: AppColors.titlesText,
                      ),
                    ),
                    SizedBox(height: isDesktop ? 45 : 30),
                    CustomTextField(
                      hintText: AppLocalizations.of(context)!.email,
                      controller: TextEditingController(),
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      hintText: AppLocalizations.of(context)!.password,
                      controller: TextEditingController(),
                      obscureText: true,
                    ),
                    SizedBox(height: isDesktop ? 40 : 30),
                    CustomButton(
                      buttonText: AppLocalizations.of(context)!.login,
                      onPressed: () {
                        Navigator.pushNamed(context, '/vice_doyen');
                      },
                    ),
                    const SizedBox(height: 25),
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        AppLocalizations.of(context)!.forgotPassword,
                        style: TextStyle(
                          fontSize: fontSizeText,
                          color: AppColors.contentText,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.contentText,
                          decorationThickness: 1.2,
                        ),
                      ),
                    ),
                    SizedBox(height: bottomPadding),
                    // Language selector at bottom-left
                    Align(
                      alignment: Alignment.centerLeft,
                      child: LanguageSelector(),
                    ),
                  ],
                ),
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
                Expanded(flex: 1, child: loginForm()),
                Expanded(flex: 1, child: logoSection()),
              ],
            )
          : SingleChildScrollView(
              child: Column(children: [logoSection(), loginForm()]),
            ),
    );
  }
}
