import 'package:edemande/Acteurs/Assistante/assistante.dart';
import 'package:edemande/Acteurs/ChefService/chef_service.dart';
import 'package:edemande/Acteurs/Etudiant/etudiant.dart';
import 'package:edemande/Acteurs/ViceDoyen/vice_doyen.dart';
import 'package:edemande/Authentification/login.dart';
import 'package:edemande/Data/demandes.dart';
import 'package:edemande/Authentification/signup.dart';
import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:edemande/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await DemandeStore.instance.load();
  runApp(const MyApp());
}

/// The page for a role; also used as a guard so a refresh on e.g. #/etudiant
/// without the matching session falls back to the login page.
Widget pageFor(Role? role) => switch (role) {
  Role.etudiant => const Etudiant(),
  Role.assistante => const Assistante(),
  Role.chefService => const ChefService(),
  Role.viceDoyen => const ViceDoyen(),
  null => const Login(),
};

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  // This allows any widget (like LanguageSelector) to change the app’s locale
  static void setLocale(BuildContext context, Locale newLocale) {
    _MyAppState? state = context.findAncestorStateOfType<_MyAppState>();
    state?.setLocale(newLocale);
  }

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Locale _locale = const Locale('fr');

  @override
  void initState() {
    super.initState();
    _loadSavedLocale();
  }

  void _loadSavedLocale() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? code = prefs.getString('lang_code');
    if (code != null) {
      setState(() {
        _locale = Locale(code);
      });
    }
  }

  void setLocale(Locale locale) async {
    setState(() {
      _locale = locale;
    });
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('lang_code', locale.languageCode);
  }

  Widget _guard(Role role) =>
      pageFor(DemandeStore.instance.user?.role == role ? role : null);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'eDemande',
      locale: _locale,
      supportedLocales: const [Locale('en'), Locale('fr')],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          secondary: AppColors.accent,
          surface: AppColors.surface,
        ),
        scaffoldBackgroundColor: AppColors.backgroundLight,
      ),
      routes: {
        '/vice_doyen': (context) => _guard(Role.viceDoyen),
        '/etudiant': (context) => _guard(Role.etudiant),
        '/chef_service': (context) => _guard(Role.chefService),
        '/assistante': (context) => _guard(Role.assistante),
        '/signup': (context) => const Signup(),
      },
      home: const _Home(),
    );
  }
}

/// Reads the session on every build, so navigating to '/' after logout shows Login.
class _Home extends StatelessWidget {
  const _Home();

  @override
  Widget build(BuildContext context) => pageFor(DemandeStore.instance.user?.role);
}
