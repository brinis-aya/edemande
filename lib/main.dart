import 'package:edemande/Acteurs/Agent/consulter_demandes_traitee.dart';
import 'package:edemande/Acteurs/Agent/cree_demande_surplace.dart';
import 'package:edemande/Acteurs/Agent/envoyer_demande_par_mail.dart';
import 'package:edemande/Acteurs/Agent/gerer_compte_etudiant.dart';
import 'package:edemande/Acteurs/Agent/mise_ajour_les_demandes.dart';
import 'package:edemande/Acteurs/Agent/mise_ajour_les_demandes_surplace.dart';
import 'package:edemande/Acteurs/Responsable/gerer_estimation_temp.dart';
import 'package:edemande/Acteurs/Responsable/gerer_les_rendezvous.dart';
import 'package:edemande/Authentification/role_selection.dart';
import 'package:edemande/Authentification/email_request.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// Demandeur
import 'package:edemande/Acteurs/Demandeur/consulter_papier.dart';
import 'package:edemande/Acteurs/Demandeur/consulter_redezvous.dart';
import 'package:edemande/Acteurs/Demandeur/demande_options.dart';
import 'package:edemande/Acteurs/Demandeur/demander_papier.dart';
import 'package:edemande/Acteurs/Demandeur/demander_rendezvous.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();//utiliser des plugins async au démarrage (Firebase, SharedPreferences)
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform); //initialise l’app Firebase avec la configuration
//firebase-options==  accéder à Firestore dans le reste du code
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final String? savedMatricule = prefs.getString('loggedInUser');
  final String? savedRole = prefs.getString('role');

  String initialRoute = '/role_selection';

  if (savedMatricule != null && savedRole != null) {
    if (savedRole == 'demandeur') {
      final doc = await FirebaseFirestore.instance
          .collection("demandeurs")
          .doc(savedMatricule)
          .get();

      final data = doc.data();
      final email = (data?['mail'] ?? '').toString().trim();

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
    case 'demandeur':
      return '/demande_options';

    case 'agent':
      return '/mise_ajour_les_demandes';

    case 'responsable':
      return '/gerer_les_rendezvous';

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
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? code = prefs.getString('lang_code');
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
    final SharedPreferences prefs = await SharedPreferences.getInstance();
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
        '/role_selection': (context) => const RoleSelection(),

        '/email_request': (context) {
          final String? matricule = widget.matricule;
          if (matricule == null || matricule.isEmpty) {
            return const RoleSelection();
          }
          return EmailRequest(matricule: matricule);
        },

        // Demandeur
        '/demande_options': (context) => const DemandeOptions(),
        '/demander_papier': (context) => const DemanderPapier(),
        '/demander_rendezvous': (context) => const DemanderRendezvous(),
        '/consulter_papier': (context) => const ConsulterPapier(),
        '/consulter_rendezvous': (context) => const ConsulterRedezvous(),

        // Agent
        '/mise_ajour_les_demandes': (context) => const MiseAjourLesDemandes(),

        '/consulter_les_demandes': (context) => const MiseAjourLesDemandes(),

        '/envoyer_demande_par_mail': (context) => const EnvoyerDemandeParMail(),
        '/gerer_compte_etudiant': (context) => const GererCompteEtudiant(),
        '/cree_demande_surplace': (context) => const CreeDemandeSurplace(),
        '/consulter_demandes_traitee': (context) =>
            const ConsulterDemandesTraitee(),
        '/mise_ajour_les_demandes_surplace': (context) =>
            const MiseAjourLesDemandesSurplace(),

        // Responsable
        '/gerer_estimation_temp': (context) => const GererEstimationTemp(),
        '/consulter_les_rendezvous': (context) => const GererLesRendezvous(),
      },
    );
  }
}
