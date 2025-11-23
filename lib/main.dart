//import 'package:edemande/Acteurs/Assistante/assistante.dart';
//import 'package:edemande/Acteurs/ChefService/chef_service.dart';
//import 'package:edemande/Acteurs/Etudiant/etudiant.dart';
//import 'package:edemande/Acteurs/ViceDoyen/vice_doyen.dart';
import 'package:edemande/Authentification/login.dart';
import 'package:edemande/Authentification/role_selection.dart';
import 'package:edemande/Authentification/email_request.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
//import other necessary screens
import 'package:edemande/Acteurs/Agent/consulter_les_demandes.dart';
import 'package:edemande/Acteurs/Demandeur/consulter_papier.dart';
import 'package:edemande/Acteurs/Demandeur/consulter_redezvous.dart';
import 'package:edemande/Acteurs/Demandeur/demande_options.dart';
import 'package:edemande/Acteurs/Demandeur/demander_papier.dart';
import 'package:edemande/Acteurs/Demandeur/demander_rendezvous.dart';
import 'package:edemande/Acteurs/Responsable/consulter_les_rendezvous.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  SharedPreferences prefs = await SharedPreferences.getInstance();
  String? savedMatricule = prefs.getString('loggedInUser');
  String? savedRole = prefs.getString('role');

  String initialRoute = '/role_selection';

  if (savedMatricule != null && savedRole != null) {
    if (savedRole == 'etudiant') {
      // Check if email is set
      final doc = await FirebaseFirestore.instance
          .collection("users")
          .doc(savedMatricule)
          .get();
      final data = doc.data();
      final email = data?['mail'] ?? '';

      if (email.isEmpty) {
        initialRoute = '/email_request';
      } else {
        initialRoute = getHomeRoute(savedRole);
      }
    } else {
      initialRoute = getHomeRoute(savedRole);
    }
  }

  runApp(MyApp(initialRoute: initialRoute, matricule: savedMatricule));
}

String getHomeRoute(String role) {
  switch (role) {
    case 'etudiant':
      return '/demande_options';
    case 'agent':
      return '/cunsulter_les_demandes';
    case 'responsable':
      return '/consulter_les_rendezvous';
    default:
      return '/role_selection';
  }
}

class MyApp extends StatefulWidget {
  final String initialRoute;
  final String? matricule;
  const MyApp({super.key, required this.initialRoute, this.matricule});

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
      initialRoute: widget.initialRoute,
      routes: {
        //TODO: commet out the old actors and add the new
        //TODO: don't forget to change them in the other routes like role_selection
        //'/vice_doyen': (context) => const ViceDoyen(),
        //'/etudiant': (context) => const Etudiant(),
        //'/chef_service': (context) => const ChefService(),
        //'/assistante': (context) => const Assistante(),
        '/role_selection': (context) => const RoleSelection(),
        '/email_request': (context) =>
            EmailRequest(matricule: widget.matricule!),
        //routes of demandeur:
        '/demande_options': (context) => const DemandeOptions(),
        '/demander_papier': (context) => const DemanderPapier(),
        '/demander_rendezvous': (context) => const DemanderRendezvous(),
        '/consulter_papier': (context) => const ConsulterPapier(),
        '/consulter_rendezvous': (context) => const ConsulterRedezvous(),
        //routes of Agent
        '/consulter_les_demandes': (context) => const ConsulterLesDemandes(),
        //routes of Responsable
        '/consulter_les_rendezvous': (context) =>
            const ConsulterLesRendezvous(),
      },
    );
  }
}
