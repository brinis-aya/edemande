import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edemande/CustomWidgets/custom_button.dart';
import 'package:edemande/CustomWidgets/custom_textfield.dart';
import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:flutter/material.dart';

class EmailRequest extends StatefulWidget {
  final String matricule;

  const EmailRequest({super.key, required this.matricule});

  @override
  State<EmailRequest> createState() => _EmailRequestState();
}

class _EmailRequestState extends State<EmailRequest> {
  final TextEditingController emailController = TextEditingController();
  bool isLoading = false;

  void showError(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 3)),
    );
  }

  Future<void> submitEmail() async {
    final email = emailController.text.trim();
    if (email.isEmpty || !email.contains("@")) {
      showError("Veuillez entrer un email valide");
      return;
    }

    setState(() => isLoading = true);
    try {
      await FirebaseFirestore.instance
          .collection("users")
          .doc(widget.matricule)
          .update({"mail": email});

      // Navigate to student main page
      Navigator.pushNamedAndRemoveUntil(context, "/etudiant", (route) => false);
    } catch (e) {
      showError("Erreur : $e");
    }
    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Veuillez saisir votre email pour recevoir les notifications",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.titlesText, fontSize: 18),
                ),
                const SizedBox(height: 20),
                CustomTextField(hintText: "Email", controller: emailController),
                const SizedBox(height: 20),
                isLoading
                    ? const CircularProgressIndicator()
                    : CustomButton(buttonText: "Valider", onPressed: submitEmail),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
