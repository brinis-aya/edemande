# eDemande

Une application pour demander ses papiers universitaires sans faire la queue : attestation de scolarité, relevé de notes, attestation de réussite, convention de stage, duplicata de carte.

**Démo en ligne : https://brinis-aya.github.io/edemande-web/** (les comptes d'essai sont affichés sur la page de connexion)

## Comment ça marche

Une demande passe par quatre personnes, dans l'ordre :

| Rôle | Ce qu'il fait |
| --- | --- |
| Étudiant | choisit un document ou décrit son besoin en une phrase, puis suit l'avancement |
| Assistante | vérifie la demande, la transmet ou la rejette avec un motif |
| Chef de service | valide ou rejette |
| Vice-doyen | signe : le document est prêt |

- **Les droits sont dans la base, pas seulement à l'écran.** [`firestore.rules`](firestore.rules) laisse un étudiant lire ses propres demandes seulement, et chaque responsable déplacer uniquement celles qui sont à son étape, d'un seul pas. [`tool/rules_check.mjs`](tool/rules_check.mjs) vérifie ces règles sur le vrai serveur.
- **Une aide par IA, jamais une décision.** Gemini propose le type de document et un motif à l'étudiant, et un avis d'une phrase au personnel. C'est toujours une personne qui décide.
- **Une attestation vérifiable.** Une fois la demande signée, l'étudiant ouvre son attestation, prête à imprimer ou à enregistrer en PDF. Son code QR mène à une page publique qui confirme qu'elle a bien été signée, sans rien montrer d'autre. La règle de la base oblige le vice-doyen à créer cette preuve au moment même où il signe.
- **Chaque étape est datée** : dépôt, vérification, validation, signature, ou rejet.
- **Pour le personnel** : recherche par nom, référence ou motif, filtre par document, export CSV (lisible par Excel), et des statistiques simples (demandes par document et par étape, délai moyen jusqu'à la signature, part de rejets).
- **Français, anglais et arabe** (de droite à gauche), sur Android et sur le web.
- **Protégé contre les robots.** Les appels à Gemini passent par Firebase App Check avec reCAPTCHA : sans jeton valide, le serveur refuse.

## Lancer le projet

Il faut Flutter et un projet Firebase à vous (Authentication par e-mail, Cloud Firestore) :

```
flutterfire configure     # crée lib/firebase_options.dart, qui n'est pas dans ce dépôt
flutter pub get
flutter test
flutter run -d chrome
```

Pour l'IA, activez Firebase AI Logic et App Check (reCAPTCHA Enterprise), puis mettez votre propre clé de site dans `recaptchaSiteKey` ([`lib/main.dart`](lib/main.dart)).

Pour la version web publiée sous `/edemande-web/` :

```
flutter build web --release --base-href /edemande-web/
```

(Sous Git Bash sur Windows, préfixez par `MSYS_NO_PATHCONV=1`, sinon le chemin `/edemande-web/` est transformé.)

## Origine

Projet universitaire commencé en novembre 2025 par **Fatima Zohra Abdelmalek** et **Aya Brinis**. L'historique complet des deux autrices est conservé ici. La branche `firebase-setup` contient une autre version de l'application (demandes, rendez-vous, export Excel). Le parcours étudiant → assistante → chef de service → vice-doyen a été ajouté par Aya Brinis en décembre 2026.

Seuls les clés d'accès, les adresses e-mail privées et les bibliothèques copiées par erreur ont été retirés de l'historique.

---

## In English

eDemande lets students request university documents online. Each request moves through four roles (student, assistant, head of service, vice-dean), and the order is enforced by the database rules, not only by the screens. Gemini suggests a document type and a reason; a person always decides. A signed request gives a printable certificate whose QR code opens a public check page. Staff can search, filter, export to CSV and see simple statistics. Built with Flutter and Firebase, in French, English and Arabic, with App Check guarding the AI calls.

Started in November 2025 as a university project by Fatima Zohra Abdelmalek and Aya Brinis; the four-step workflow was added by Aya Brinis in December 2026.

Licence MIT, see [LICENSE](LICENSE).
