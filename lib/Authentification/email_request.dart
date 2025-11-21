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
  'univ-mosta.dz'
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
      showError("Veuillez entrer votre email");
      return;
    }

    if (!isValidEmail(email)) {
      showError("Email non valide. Utilisez un domaine autorisé.");
      return;
    }

    setState(() => isLoading = true);

    try {
      // Save email to Firestore
      await FirebaseFirestore.instance
          .collection('users')
          .doc(widget.matricule)
          .update({'mail': email});

      // Optionally save locally that the email is set
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setBool('emailSet', true);

      // Navigate to the student home page
      Navigator.pushReplacementNamed(context, '/etudiant');

    } catch (e) {
      showError("Erreur lors de l'enregistrement : $e");
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Entrez votre email pour recevoir les notifications",
                  style: TextStyle(
                    fontSize: 18,
                    color: AppColors.titlesText,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                CustomTextField(
                  hintText: "Ex: votre.email@gmail.com",
                  controller: emailController,
                ),
                const SizedBox(height: 25),
                isLoading
                    ? const CircularProgressIndicator()
                    : CustomButton(
                        buttonText: "Valider",
                        onPressed: submitEmail,
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
