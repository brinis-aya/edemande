import 'package:edemande/CustomWidgets/custom_appbar.dart';
import 'package:edemande/CustomWidgets/custom_describtion.dart';
import 'package:edemande/CustomWidgets/custom_title_style.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:edemande/CustomWidgets/custom_button.dart';
import 'package:edemande/CustomWidgets/custom_textfield.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EmailRequest extends StatefulWidget {
  final String matricule;

  const EmailRequest({super.key, required this.matricule});

  @override
  State<EmailRequest> createState() => _EmailRequestState();
}

class _EmailRequestState extends State<EmailRequest> {
  final TextEditingController emailController = TextEditingController();
  bool isLoading = false;

  final List<String> allowedDomains = [
    'gmail.com',
    'yahoo.com',
    'outlook.com',
    'hotmail.com',
    'icloud.com',
    'protonmail.com',
    'aol.com',
    'univ-mosta.dz',
  ];

  void showError(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 3)),
    );
  }

  bool isValidEmail(String email) {
    if (!email.contains('@')) return false;
    final parts = email.split('@');
    if (parts.length != 2) return false;
    return allowedDomains.contains(parts[1].toLowerCase());
  }

  Future<void> submitEmail() async {
    final email = emailController.text.trim();

    if (email.isEmpty) {
      showError(AppLocalizations.of(context)!.enterYourEmail);
      return;
    }

    if (!isValidEmail(email)) {
      showError(AppLocalizations.of(context)!.invalidEmail);
      return;
    }

    setState(() => isLoading = true);

    try {
      // Save email to Firestore
      await FirebaseFirestore.instance
          .collection('demandeurs')
          .doc(widget.matricule)
          .update({'mail': email});

      // Optionally save locally that the email is set
      SharedPreferences prefs = await SharedPreferences.getInstance();

      await prefs.setBool('emailSet', true);
      if (!mounted) return;

      // Navigate to the student home page
      Navigator.pushReplacementNamed(context, '/demande_options');
    } catch (e) {
      if (!mounted) return;
      if (!mounted) return;
      showError(AppLocalizations.of(context)!.registrationError);
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isDesktop = size.width > 800;
    final double basePadding = isDesktop
        ? size.width * 0.10
        : size.width * 0.12;
    final double topPadding = isDesktop ? 100 : 40;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomAppBar(userName: AppLocalizations.of(context)!.demandeur),
            Padding(
              padding: EdgeInsets.fromLTRB(
                basePadding,
                topPadding,
                basePadding,
                0,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 500),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CustomTitleStyle(
                        titleText: AppLocalizations.of(
                          context,
                        )!.completeYourAccount,
                      ),
                      SizedBox(height: isDesktop ? 10 : 8),
                      CustomDescribtion(
                        describtionText: AppLocalizations.of(
                          context,
                        )!.enterEmailToCompleteAccount,
                      ),
                      SizedBox(height: isDesktop ? 55 : 30),
                      CustomTextField(
                        hintText: AppLocalizations.of(context)!.email,
                        controller: emailController,
                      ),
                      SizedBox(height: isDesktop ? 40 : 30),
                      isLoading
                          ? const CircularProgressIndicator()
                          : CustomButton(
                              buttonText: AppLocalizations.of(context)!.submit,
                              onPressed: submitEmail,
                            ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
