import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edemande/CustomWidgets/custom_appbar.dart';
import 'package:edemande/CustomWidgets/custom_button.dart';
import 'package:edemande/CustomWidgets/custom_describtion.dart';
import 'package:edemande/CustomWidgets/custom_textfield.dart';
import 'package:edemande/CustomWidgets/custom_title_style.dart';
import 'package:edemande/CustomWidgets/custom_table.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:edemande/Theme/colors/app_colors.dart';

class MiseAjourLesDemandes extends StatefulWidget {
  const MiseAjourLesDemandes({super.key});

  @override
  State<MiseAjourLesDemandes> createState() => _MiseAjourLesDemandesState();
}

class _MiseAjourLesDemandesState extends State<MiseAjourLesDemandes> {
  // mapper rowIndex -> doc snapshot
  List<QueryDocumentSnapshot<Map<String, dynamic>>> _visibleDocs = [];

  // 🔎 controller + valeur de filtre
  final TextEditingController _matriculeController = TextEditingController();
  String? _searchMatricule; // null => pas de filtre

  @override
  void dispose() {
    _matriculeController.dispose();
    super.dispose();
  }

  String _formatTs(dynamic value) {
    if (value is Timestamp) {
      final dt = value.toDate();
      String two(int n) => n.toString().padLeft(2, '0');
      return '${two(dt.day)}/${two(dt.month)}/${dt.year} ${two(dt.hour)}:${two(dt.minute)}';
    }
    return value?.toString() ?? '';
  }

  /// ✅ Mise à jour immédiate dans Firestore dès que l'état change
  Future<void> _updateEtatDemande({
    required String demandeId,
    required String newEtat,
  }) async {
    try {
      final demandesRef = FirebaseFirestore.instance.collection('demandes');
      final docRef = demandesRef.doc(demandeId);

      final Map<String, dynamic> updateData = {
        'etat': newEtat,
        'updatedAt': FieldValue.serverTimestamp(),
      };

      if (newEtat == 'termine') {
        updateData['finishedAt'] = FieldValue.serverTimestamp();
      }

      await docRef.update(updateData);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('État mis à jour automatiquement.')),
      );
    } catch (e) {
      debugPrint('Erreur mise à jour état: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Échec de mise à jour de l'état.")),
      );
    }
  }

  /// 🔎 Appliquer le filtre quand l'agent clique sur Submit
  void _applySearchFilter() {
    final typed = _matriculeController.text.trim();

    setState(() {
      // si vide => on enlève le filtre
      _searchMatricule = typed.isEmpty ? null : typed;
    });
  }

  /// Stream selon filtre (toutes les demandes ou celles d'un demandeur)
  Stream<QuerySnapshot<Map<String, dynamic>>> _demandesStream() {
    final col = FirebaseFirestore.instance.collection('demandes');

    Query<Map<String, dynamic>> q = col;

    // Important: on filtre par demandeurId == matricule
    if (_searchMatricule != null && _searchMatricule!.isNotEmpty) {
      q = q.where('demandeurId', isEqualTo: _searchMatricule);
    }

    // on garde l'ordre par date (FireStore peut demander un index si where+orderBy)
    q = q.orderBy('updatedAt', descending: true);

    return q.snapshots();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isDesktop = size.width > 800;

    final double basePadding = isDesktop
        ? size.width * 0.05
        : size.width * 0.03;
    final double topPadding = isDesktop ? 30 : 10;

    final localizedValues = {
      'recue': AppLocalizations.of(context)!.etat_recue,
      'en cour de traitement': AppLocalizations.of(context)!.etat_en_cours,
      'rejete': AppLocalizations.of(context)!.etat_rejetee,
      'termine': AppLocalizations.of(context)!.etat_terminee,
      'envoye': AppLocalizations.of(context)!.etat_envoyee,
      'oui': AppLocalizations.of(context)!.priorite_oui,
      'non': AppLocalizations.of(context)!.priorite_non,
      'studentCard': AppLocalizations.of(context)!.studentCard,
      'enrollmentCertificate': AppLocalizations.of(
        context,
      )!.enrollmentCertificate,
      'goodConductCertificate': AppLocalizations.of(
        context,
      )!.goodConductCertificate,
      'other': AppLocalizations.of(context)!.other,
    };

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomAppBar(
              userName: AppLocalizations.of(context)!.agent,
              options: {
                AppLocalizations.of(context)!.requestManagement: [
                  {
                    "label": AppLocalizations.of(context)!.updateRequestStatus,
                    "route": '/mise_ajour_les_demandes',
                  },
                  {
                    "label": AppLocalizations.of(
                      context,
                    )!.viewRequestsFinalizedThisMonth,
                    "route": "/consulter_demandes_traitee",
                  },
                  {
                    "label": AppLocalizations.of(context)!.createRequestsOnSite,
                    "route": "/cree_demande_surplace",
                  },
                  {
                    "label": AppLocalizations.of(context)!.viewRequestsOnSite,
                    "route": "/mise_ajour_les_demandes_surplace",
                  },
                ],
                AppLocalizations.of(context)!.studentManagement: [
                  {
                    "label": "Gérer les comptes étudiants",
                    "route": "/gerer_compte_etudiant",
                  },
                ],
              },
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: basePadding,
                vertical: topPadding,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CustomTitleStyle(
                    titleText: AppLocalizations.of(
                      context,
                    )!.updateRequestStatus,
                  ),
                  SizedBox(height: isDesktop ? 10 : 8),
                  CustomDescribtion(
                    describtionText:
                        "Tapez le matricule puis cliquez sur Soumettre pour afficher uniquement les demandes de ce demandeur.",
                  ),
                  SizedBox(height: isDesktop ? 25 : 20),

                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          // ✅ on utilise un controller pour récupérer le texte
                          controller: _matriculeController,
                          hintText: AppLocalizations.of(context)!.matricule,
                          icon: Icons.search,
                          hintAlignment: TextAlign.left,
                        ),
                      ),
                      SizedBox(width: isDesktop ? 12 : 8),
                      SizedBox(
                        width: isDesktop ? 150 : 110,
                        child: CustomButton(
                          buttonText: AppLocalizations.of(context)!.submit,
                          onPressed: _applySearchFilter, // ✅ recherche ici
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: isDesktop ? 25 : 20),

                  StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                    stream: _demandesStream(),
                    builder: (context, snapshot) {
                      if (snapshot.hasError) {
                        return Text('Erreur: ${snapshot.error}');
                      }
                      if (!snapshot.hasData) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      final allDocs = snapshot.data!.docs;

                      // Ne pas afficher les demandes "sur place"
                      _visibleDocs = allDocs
                          .where((d) => (d.data()['surplace'] ?? false) != true)
                          .toList();

                      final rows = _visibleDocs.map((doc) {
                        final data = doc.data();

                        return [
                          (data['demandeurId'] ?? '').toString(),
                          (data['type_papier'] ?? '').toString(),
                          _formatTs(data['createdAt']),
                          (data['priorite'] ?? 'non').toString(),
                          (data['duree'] != null) ? '${data['duree']} h' : '',
                          (data['etat'] ?? 'recue').toString(),
                          'envoyer',
                        ];
                      }).toList();

                      return CustomTable(
                        localizedValues: localizedValues,
                        headers: [
                          'demandeur',
                          'type de demande',
                          'date et temps debut de demande',
                          'priorite',
                          'duree estimee',
                          'etat de demande',
                          'envoyer le document',
                        ],
                        rows: rows,
                        selectableColumns: {
                          'etat de demande': [
                            'recue',
                            'en cour de traitement',
                            'rejete',
                            'termine',
                          ],
                        },
                        onSelectionChanged: (rowIndex, header, newValue) async {
                          if (rowIndex < 0 || rowIndex >= _visibleDocs.length) {
                            return;
                          }
                          final demandeId = _visibleDocs[rowIndex].id;
                          final newEtat = newValue.toString();

                          await _updateEtatDemande(
                            demandeId: demandeId,
                            newEtat: newEtat,
                          );
                        },
                        sendDocumentColumn: 'envoyer le document',
                        onSendDocument: (rowIndex) {
                          if (rowIndex < 0 || rowIndex >= _visibleDocs.length) {
                            return;
                          }
                          final doc = _visibleDocs[rowIndex];
                          final data = doc.data();

                          final demandeurId = (data['demandeurId'] ?? '')
                              .toString();

                          Navigator.pushNamed(
                            context,
                            '/envoyer_demande_par_mail',
                            arguments: {
                              'demandeId': doc.id,
                              'matricule': demandeurId,
                            },
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
