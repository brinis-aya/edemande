import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edemande/CustomWidgets/custom_button.dart';
import 'package:edemande/CustomWidgets/custom_textfield.dart';
import 'package:edemande/CustomWidgets/custom_title_style.dart';
import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'email_request.dart'; // new email request screen

class Login extends StatefulWidget {
  final String selectedRole;

  const Login({super.key, required this.selectedRole});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController matriculeController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;

  void showError(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 3)),
    );
  }

  Future<void> handleFailedAttempt(SharedPreferences prefs, String matricule, int attempts) async {
    attempts++;
    if (attempts >= 5) {
      await prefs.setInt('last_fail_$matricule', DateTime.now().millisecondsSinceEpoch);
      showError("Vous avez atteint le nombre maximum d'essais. Réessayez dans 15 minutes.");
    }
    await prefs.setInt('login_attempts_$matricule', attempts);
  }

  Future<void> loginUser() async {
    final matricule = matriculeController.text.trim();
    final password = passwordController.text.trim();
    final selectedRole = widget.selectedRole;

    SharedPreferences prefs = await SharedPreferences.getInstance();
    int attempts = prefs.getInt('login_attempts_$matricule') ?? 0;
    int? lastFailTime = prefs.getInt('last_fail_$matricule');

    if (lastFailTime != null) {
      int diff = DateTime.now().millisecondsSinceEpoch - lastFailTime;
      if (diff < 15 * 60 * 1000) {
        showError(
          "Vous avez atteint le nombre maximum d'essais. Réessayez dans ${((15 * 60 * 1000 - diff) / 60000).ceil()} minutes."
        );
        return;
      } else {
        await prefs.setInt('login_attempts_$matricule', 0);
        await prefs.remove('last_fail_$matricule');
        attempts = 0;
      }
    }

    if (matricule.isEmpty || password.isEmpty) {
      showError("Veuillez remplir tous les champs");
      return;
    }

    setState(() => isLoading = true);

    try {
      final doc = await FirebaseFirestore.instance
          .collection("users")
          .doc(matricule)
          .get();

      if (!doc.exists) {
        await handleFailedAttempt(prefs, matricule, attempts);
        setState(() => isLoading = false);
        showError("Matricule introuvable");
        return;
      }

      final data = doc.data()!;
      final role = data["role"];
      final storedPassword = data["password"].toString();

      if (role != selectedRole) {
        await handleFailedAttempt(prefs, matricule, attempts);
        setState(() => isLoading = false);
        showError("Vous n'êtes pas autorisé en tant que $selectedRole.");
        return;
      }

      if (storedPassword != password) {
        await handleFailedAttempt(prefs, matricule, attempts);
        setState(() => isLoading = false);
        showError("Mot de passe incorrect");
        return;
      }

      // Login success → reset attempts
      await prefs.setInt('login_attempts_$matricule', 0);
      await prefs.setString('loggedInUser', matricule);
      await prefs.setString('role', role);

      setState(() => isLoading = false);

      // 🔹 STUDENT EMAIL CHECK
      if (role == "etudiant") {
        final email = data["mail"] ?? "";
        if (email.isEmpty) {
          // Navigate to email request page first
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => EmailRequest(matricule: matricule),
            ),
          );
          return;
        }
      }

      // Navigate to main page
      switch (role) {
        case "etudiant":
          Navigator.pushNamedAndRemoveUntil(
              context, "/etudiant", (Route<dynamic> route) => false);
          break;
        case "agent":
          Navigator.pushNamedAndRemoveUntil(
              context, "/assistante", (Route<dynamic> route) => false);
          break;
        case "responsable":
          Navigator.pushNamedAndRemoveUntil(
              context, "/vice_doyen", (Route<dynamic> route) => false);
          break;
      }
    } catch (e) {
      setState(() => isLoading = false);
      showError("Erreur : $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isDesktop = size.width > 800;
    final double basePadding = isDesktop ? size.width * 0.10 : size.width * 0.12;
    final double topPadding = isDesktop ? 10 : 30;
    final double logoSize = isDesktop ? 150 : 120;
    final double fontSizeTitle = isDesktop ? 22 : 20;
    final double fontSizeText = isDesktop ? 14 : 13;

    Widget loginForm() {
      final double topOffset = isDesktop ? 30 : 15;
      final double bottomPadding = isDesktop ? 25 : 16;

      return Container(
        color: AppColors.backgroundLight,
        padding: EdgeInsets.fromLTRB(basePadding, topPadding, basePadding, 0),
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(top: topOffset),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 500),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CustomTitleStyle(titleText: AppLocalizations.of(context)!.login),
                    SizedBox(height: isDesktop ? 10 : 8),
                    Text(
                      AppLocalizations.of(context)!.signInToContinue,
                      style: TextStyle(fontSize: fontSizeText, color: AppColors.titlesText),
                    ),
                    SizedBox(height: isDesktop ? 45 : 30),
                    CustomTextField(
                      hintText: "Matricule",
                      controller: matriculeController,
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      hintText: AppLocalizations.of(context)!.password,
                      controller: passwordController,
                      obscureText: true,
                    ),
                    SizedBox(height: isDesktop ? 40 : 30),
                    isLoading
                        ? const CircularProgressIndicator()
                        : CustomButton(
                            buttonText: AppLocalizations.of(context)!.login,
                            onPressed: loginUser,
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
              Image.asset("assets/icons/AppIcon.png", width: logoSize, height: logoSize),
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
          ? Row(children: [Expanded(flex: 1, child: loginForm()), Expanded(flex: 1, child: logoSection())])
          : SingleChildScrollView(child: Column(children: [logoSection(), loginForm()])),
    );
  }
}
