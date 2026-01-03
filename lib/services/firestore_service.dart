// lib/services/firestore_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  FirestoreService._internal();
  static final FirestoreService _instance = FirestoreService._internal();
  factory FirestoreService() => _instance;

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // --------------------------------------------------
  // LOGIN PAR MATRICULE (demandeur / agent / responsable)
  // --------------------------------------------------
  Future<Map<String, dynamic>> loginWithMatricule({
    required String roleCollection, // 'demandeur' / 'agent' / 'responsable'
    required String matricule,
    required String password,
  }) async {
    final docRef = _db.collection(roleCollection).doc(matricule);
    final doc = await docRef.get();

    if (!doc.exists) {
      throw Exception('user-not-found');
    }

    final data = doc.data() as Map<String, dynamic>;
    final storedPassword = data['password'] as String?;

    if (storedPassword == null || storedPassword != password) {
      throw Exception('invalid-password');
    }

    return {'id': doc.id, ...data};
  }

  // --------------------------------------------------
  // DEMANDES DE PAPIERS  (collection: 'demandes')
  // --------------------------------------------------
  Future<String> createDemandePapier({
    required String demandeurId,
    required String typeDocument, // 'student_card' | 'attestation' | 'other'
    String? autreDocument,
    required bool prioritaire,
  }) async {
    final docRef = _db.collection('demandes').doc();

    // Traduire le code interne en texte lisible
    String typePapier;

    if (typeDocument == 'other' &&
        autreDocument != null &&
        autreDocument.trim().isNotEmpty) {
      typePapier = autreDocument.trim();
    } else if (typeDocument == 'student_card') {
      typePapier = 'Carte étudiant';
    } else if (typeDocument == 'attestation') {
      typePapier = 'Attestation de bonne conduite';
    } else {
      typePapier = typeDocument;
    }

    await docRef.set({
      'demandeurId': demandeurId,
      'type_papier': typePapier,
      'description': prioritaire
          ? 'Demande prioritaire via application'
          : 'Demande via application',
      'etat': 'en_attente',
      'agentId': null,
      'prioritaire': prioritaire,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });

    return docRef.id;
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> listenDemandesForDemandeur(
    String demandeurId,
  ) {
    return _db
        .collection('demandes')
        .where('demandeurId', isEqualTo: demandeurId)
        .orderBy('updatedAt', descending: true) // date d’affectation
        .snapshots();
  }

  // --------------------------------------------------
  // RENDEZ-VOUS  (collection: 'rendezvous')
  // --------------------------------------------------
  Future<String> createRendezvous({
    required String demandeurId,
    required DateTime dateHeure,
    required String type,
    String? commentaire,
    required bool prioritaire,
  }) async {
    final docRef = _db.collection('rendezvous').doc();

    await docRef.set({
      'demandeurId': demandeurId,
      'dateHeure': Timestamp.fromDate(dateHeure),
      'type': type,
      'prioritaire': prioritaire,
      'etat': 'en_attente', // on garde 'etat' pour rester cohérent
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });

    return docRef.id;
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> listenRendezvousForDemandeur(
    String demandeurId,
  ) {
    return _db
        .collection('rendezvous')
        .where('demandeurId', isEqualTo: demandeurId)
        .orderBy('updatedAt', descending: true) // date d’affectation
        .snapshots();
  }
}
