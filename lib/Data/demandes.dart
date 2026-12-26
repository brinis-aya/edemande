import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

/// Kinds of documents a student can request.
enum RequestType { scolarite, releveNotes, reussite, stage, carte }

/// The pipeline: each stage is handled by one role, then moves to the next.
/// The names of the 3 staff stages match the Role names (also in firestore.rules).
enum Stage { assistante, chefService, viceDoyen, ready, rejected }

enum Role { etudiant, assistante, chefService, viceDoyen }

extension RoleX on Role {
  String get route => switch (this) {
    Role.etudiant => '/etudiant',
    Role.assistante => '/assistante',
    Role.chefService => '/chef_service',
    Role.viceDoyen => '/vice_doyen',
  };

  /// The stage this role is responsible for (null for students).
  Stage? get stage => switch (this) {
    Role.etudiant => null,
    Role.assistante => Stage.assistante,
    Role.chefService => Stage.chefService,
    Role.viceDoyen => Stage.viceDoyen,
  };
}

/// Staff accounts are fixed e-mails (same map in firestore.rules); anyone else
/// who signs up is a student.
const staffEmails = {
  'assistante@univ.dz': Role.assistante,
  'chef@univ.dz': Role.chefService,
  'doyen@univ.dz': Role.viceDoyen,
};

// shortcut: shared demo password shown on the login page; fine for a public demo only.
const demoPassword = 'edemande2026';
const demoAccounts = {
  'etudiant@univ.dz': Role.etudiant,
  ...staffEmails,
};

Role roleForEmail(String email) =>
    staffEmails[email.trim().toLowerCase()] ?? Role.etudiant;

class AppUser {
  final String uid;
  final String email;
  final String name;
  final Role role;
  const AppUser(this.uid, this.email, this.name, this.role);
}

Stage nextStage(Stage s) {
  assert(s.index < Stage.ready.index, 'only in-progress requests move on');
  return Stage.values[s.index + 1];
}

class Demande {
  final String id;
  final String studentUid;
  final String studentName;
  final RequestType type;
  final String motif;
  final DateTime createdAt;
  final Stage stage;
  final DateTime updatedAt;
  final String? rejectReason;
  final Role? rejectedBy;
  final String? aiNote; // optional Gemini summary attached at creation

  Demande({
    required this.id,
    required this.studentUid,
    required this.studentName,
    required this.type,
    required this.motif,
    required this.createdAt,
    this.stage = Stage.assistante,
    DateTime? updatedAt,
    this.rejectReason,
    this.rejectedBy,
    this.aiNote,
  }) : updatedAt = updatedAt ?? createdAt;

  /// Short human reference, e.g. "A1B2C3".
  String get ref => id.substring(0, id.length < 6 ? id.length : 6).toUpperCase();

  factory Demande.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final j = doc.data()!;
    DateTime ts(Object? v) =>
        v is Timestamp ? v.toDate() : DateTime.now(); // pending server time
    return Demande(
      id: doc.id,
      studentUid: j['studentUid'],
      studentName: j['studentName'] ?? '',
      type: RequestType.values.byName(j['type']),
      motif: j['motif'] ?? '',
      createdAt: ts(j['createdAt']),
      updatedAt: ts(j['updatedAt']),
      stage: Stage.values.byName(j['stage']),
      rejectReason: j['rejectReason'],
      rejectedBy: j['rejectedBy'] == null
          ? null
          : Role.values.byName(j['rejectedBy']),
      aiNote: j['aiNote'],
    );
  }
}

/// Pure filters over a list of requests (unit-tested without Firebase).
List<Demande> atStage(Iterable<Demande> all, Stage s) =>
    all.where((d) => d.stage == s).toList()
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));

List<Demande> handledBy(Iterable<Demande> all, Role r) {
  final s = r.stage!;
  return all
      .where(
        (d) => d.stage == Stage.rejected
            ? d.rejectedBy == r
            : d.stage.index > s.index,
      )
      .toList()
    ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
}

/// App-wide state: the signed-in user and the requests they may see, live
/// from Firestore. Access is enforced server-side by firestore.rules.
class DemandeStore extends ChangeNotifier {
  static final DemandeStore instance = DemandeStore();

  FirebaseAuth get _auth => FirebaseAuth.instance;
  CollectionReference<Map<String, dynamic>> get _col =>
      // Own collection: 'demandes' holds another app's data in this project.
      FirebaseFirestore.instance.collection('edemande_requests');

  AppUser? user;
  List<Demande> _all = [];
  bool loading = false;
  Object? error;
  StreamSubscription? _sub;

  List<Demande> get all => List.unmodifiable(_all);

  /// Resolves once Firebase has restored (or not) the previous session.
  Future<void> load() async {
    _setUser(await _auth.authStateChanges().first);
  }

  void _setUser(User? u) {
    _sub?.cancel();
    _all = [];
    error = null;
    if (u == null || u.email == null) {
      user = null;
      notifyListeners();
      return;
    }
    final role = roleForEmail(u.email!);
    user = AppUser(u.uid, u.email!, u.displayName ?? u.email!.split('@').first, role);
    // Students may only query their own requests (the rules require this filter).
    final q = role == Role.etudiant
        ? _col.where('studentUid', isEqualTo: u.uid)
        : _col;
    loading = true;
    _sub = q.snapshots().listen(
      (snap) {
        _all = snap.docs.map(Demande.fromFirestore).toList();
        loading = false;
        notifyListeners();
      },
      onError: (e) {
        error = e;
        loading = false;
        notifyListeners();
      },
    );
    notifyListeners();
  }

  /// Throws FirebaseAuthException on wrong credentials.
  Future<AppUser> signIn(String email, String password) async {
    final c = await _auth.signInWithEmailAndPassword(
      email: email.trim().toLowerCase(),
      password: password,
    );
    _setUser(c.user);
    return user!;
  }

  Future<AppUser> signUp(String name, String email, String password) async {
    final c = await _auth.createUserWithEmailAndPassword(
      email: email.trim().toLowerCase(),
      password: password,
    );
    await c.user!.updateDisplayName(name.trim());
    await c.user!.reload();
    _setUser(_auth.currentUser);
    return user!;
  }

  Future<void> sendPasswordReset(String email) =>
      _auth.sendPasswordResetEmail(email: email.trim().toLowerCase());

  Future<void> signOut() async {
    await _auth.signOut();
    _setUser(null);
  }

  List<Demande> mine() =>
      _all.toList()..sort((a, b) => b.createdAt.compareTo(a.createdAt));

  Future<void> create(RequestType type, String motif, {String? aiNote}) =>
      _col.add({
        'studentUid': user!.uid,
        'studentName': user!.name,
        'type': type.name,
        'motif': motif.trim(),
        'aiNote': ?aiNote,
        'stage': Stage.assistante.name,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

  Future<void> approve(Demande d) => _col.doc(d.id).update({
    'stage': nextStage(d.stage).name,
    'updatedAt': FieldValue.serverTimestamp(),
  });

  Future<void> reject(Demande d, String reason) => _col.doc(d.id).update({
    'stage': Stage.rejected.name,
    'rejectedBy': user!.role.name,
    'rejectReason': reason.trim(),
    'updatedAt': FieldValue.serverTimestamp(),
  });
}
