import 'package:edemande/Authentification/login.dart';
import 'package:edemande/CustomWidgets/custom_button.dart';
import 'package:edemande/CustomWidgets/custom_snackbar.dart';
import 'package:edemande/CustomWidgets/custom_textfield.dart';
import 'package:edemande/CustomWidgets/custom_title_style.dart';
import 'package:edemande/Data/demandes.dart';
import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

/// Student self-registration (Firebase Auth e-mail/password).
class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy || !_formKey.currentState!.validate()) return;
    final t = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    try {
      final user = await DemandeStore.instance.signUp(
        _name.text,
        _email.text,
        _password.text,
      );
      if (mounted) {
        Navigator.pushNamedAndRemoveUntil(context, user.role.route, (_) => false);
      }
    } on FirebaseAuthException catch (e) {
      if (mounted) CustomSnackBar.show(context, authErrorText(t, e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    String? required(String? v) =>
        (v == null || v.trim().isEmpty) ? t.fieldRequired : null;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(backgroundColor: AppColors.surface),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CustomTitleStyle(titleText: t.createAccount),
                  const SizedBox(height: 6),
                  Text(
                    t.signupSubtitle,
                    style: const TextStyle(color: AppColors.contentText),
                  ),
                  const SizedBox(height: 28),
                  CustomTextField(
                    hintText: t.fullName,
                    controller: _name,
                    icon: Icons.person_outline,
                    validator: required,
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    hintText: t.email,
                    controller: _email,
                    icon: Icons.mail_outline,
                    validator: (v) => required(v) ??
                        (staffEmails.containsKey(v!.trim().toLowerCase())
                            ? t.emailInUse
                            : null),
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    hintText: t.password,
                    controller: _password,
                    obscureText: true,
                    icon: Icons.lock_outline,
                    validator: (v) => (v == null || v.length < 6) ? t.weakPassword : null,
                    onSubmitted: (_) => _submit(),
                  ),
                  const SizedBox(height: 28),
                  CustomButton(
                    buttonText: t.createAccount,
                    onPressed: _busy ? null : _submit,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
