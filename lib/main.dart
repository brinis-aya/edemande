import 'package:edemande/Acteurs/Assistante/assistante.dart';
import 'package:edemande/Acteurs/ChefService/chef_service.dart';
import 'package:edemande/Acteurs/Etudiant/etudiant.dart';
import 'package:edemande/Acteurs/ViceDoyen/vice_doyen.dart';
import 'package:edemande/Authentification/login.dart';
import 'package:edemande/Authentification/role_selection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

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

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: _locale,
      supportedLocales: const [Locale('en'), Locale('fr')],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      routes: {
        '/login': (context) => const Login(),
        '/vice_doyen': (context) => const ViceDoyen(),
        '/etudiant': (context) => const Etudiant(),
        '/chef_service': (context) => const ChefService(),
        '/assistante': (context) => const Assistante(),
      },

      home: const RoleSelection(),
    );
  }
}
