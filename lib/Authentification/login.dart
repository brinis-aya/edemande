import 'package:edemande/CustomWidgets/custom_button.dart';
import 'package:edemande/CustomWidgets/custom_snackbar.dart';
import 'package:edemande/CustomWidgets/custom_textfield.dart';
import 'package:edemande/CustomWidgets/custom_title_style.dart';
import 'package:edemande/Data/demandes.dart';
import 'package:edemande/Localization/labels.dart';
import 'package:edemande/Localization/language_selector.dart';
import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:edemande/l10n/app_localizations.dart';

String authErrorText(AppLocalizations t, FirebaseAuthException e) =>
    switch (e.code) {
      'invalid-credential' ||
      'wrong-password' ||
      'user-not-found' ||
      'invalid-email' => t.badCredentials,
      'email-already-in-use' => t.emailInUse,
      'weak-password' => t.weakPassword,
      'too-many-requests' => t.tooManyRequests,
      _ => t.genericError(e.code),
    };

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  bool _busy = false;

  Future<void> _submit() async {
    if (_busy || !_formKey.currentState!.validate()) return;
    final t = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    try {
      final user = await DemandeStore.instance.signIn(_email.text, _password.text);
      if (mounted) {
        Navigator.pushNamedAndRemoveUntil(context, user.role.route, (_) => false);
      }
    } on FirebaseAuthException catch (e) {
      if (mounted) CustomSnackBar.show(context, authErrorText(t, e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _resetPassword() async {
    final t = AppLocalizations.of(context)!;
    if (_email.text.trim().isEmpty) {
      CustomSnackBar.show(context, t.enterEmailFirst);
      return;
    }
    try {
      await DemandeStore.instance.sendPasswordReset(_email.text);
      if (mounted) CustomSnackBar.show(context, t.resetSent);
    } on FirebaseAuthException catch (e) {
      if (mounted) CustomSnackBar.show(context, authErrorText(t, e));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final isDesktop = MediaQuery.of(context).size.width > 800;
    String? required(String? v) =>
        (v == null || v.trim().isEmpty) ? t.fieldRequired : null;

    final form = Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Align(
            alignment: Alignment.centerRight,
            child: LanguageSelector(),
          ),
          const SizedBox(height: 24),
          CustomTitleStyle(titleText: t.login),
          const SizedBox(height: 6),
          Text(
            t.signInToContinue,
            style: const TextStyle(fontSize: 15, color: AppColors.contentText),
          ),
          const SizedBox(height: 32),
          CustomTextField(
            hintText: t.email,
            controller: _email,
            icon: Icons.mail_outline,
            validator: required,
            onSubmitted: (_) => _submit(),
          ),
          const SizedBox(height: 16),
          CustomTextField(
            hintText: t.password,
            controller: _password,
            obscureText: true,
            icon: Icons.lock_outline,
            validator: required,
            onSubmitted: (_) => _submit(),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: _resetPassword,
              child: Text(t.forgotPassword),
            ),
          ),
          const SizedBox(height: 8),
          CustomButton(buttonText: t.login, onPressed: _busy ? null : _submit),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(t.noAccount, style: const TextStyle(color: AppColors.contentText)),
              TextButton(
                onPressed: () => Navigator.pushNamed(context, '/signup'),
                child: Text(t.createAccount),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            t.demoAccounts(demoPassword),
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.mutedText,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final MapEntry(key: email, value: role) in demoAccounts.entries)
                ActionChip(
                  avatar: Icon(role.icon, size: 18, color: AppColors.primary),
                  label: Text(role.label(t)),
                  tooltip: email,
                  backgroundColor: AppColors.surface,
                  side: const BorderSide(color: AppColors.textFieldOutline),
                  onPressed: () => setState(() {
                    _email.text = email;
                    _password.text = demoPassword;
                  }),
                ),
            ],
          ),
          const SizedBox(height: 24),
          // Required wording, since web/index.html hides the reCAPTCHA badge.
          Text(
            t.recaptchaNotice,
            style: const TextStyle(fontSize: 11, color: AppColors.mutedText),
          ),
        ],
      ),
    );

    final formPane = SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 48 : 24,
        vertical: 32,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: form,
        ),
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: isDesktop
          ? Row(
              children: [
                Expanded(child: _BrandPanel(isDesktop: true)),
                Expanded(child: formPane),
              ],
            )
          : SingleChildScrollView(
              child: Column(
                children: [
                  _BrandPanel(isDesktop: false),
                  formPane,
                ],
              ),
            ),
    );
  }
}

/// Blue welcome panel: logo, tagline and what the app does.
class _BrandPanel extends StatelessWidget {
  final bool isDesktop;
  const _BrandPanel({required this.isDesktop});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primary, AppColors.primaryDark],
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 64 : 24,
        vertical: isDesktop ? 48 : 32,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Image.asset(
                  'assets/icons/AppIcon.png',
                  width: isDesktop ? 48 : 36,
                  height: isDesktop ? 48 : 36,
                ),
              ),
              const SizedBox(width: 14),
              Text(
                t.edemande,
                style: TextStyle(
                  color: AppColors.logoText,
                  fontSize: isDesktop ? 24 : 20,
                  letterSpacing: 3,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          SizedBox(height: isDesktop ? 40 : 20),
          Text(
            t.appTagline,
            style: TextStyle(
              color: AppColors.logoText,
              fontSize: isDesktop ? 36 : 22,
              height: 1.2,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (isDesktop) ...[
            const SizedBox(height: 32),
            for (final (icon, text) in [
              (Icons.bolt, t.appPitch1),
              (Icons.timeline, t.appPitch2),
              (Icons.event_seat_outlined, t.appPitch3),
            ])
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.accent.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(icon, color: AppColors.accent, size: 20),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        text,
                        style: const TextStyle(
                          color: Color(0xE6FFFFFF),
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 24),
            Text(
              t.demoNotice,
              style: const TextStyle(color: Color(0x99FFFFFF), fontSize: 13),
            ),
          ],
        ],
      ),
    );
  }
}
