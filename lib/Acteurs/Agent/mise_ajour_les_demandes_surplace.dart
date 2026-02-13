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

class MiseAjourLesDemandesSurplace extends StatefulWidget {
  const MiseAjourLesDemandesSurplace({super.key});

  @override
  State<MiseAjourLesDemandesSurplace> createState() =>
      _MiseAjourLesDemandesSurplaceState();
}

class _MiseAjourLesDemandesSurplaceState
    extends State<MiseAjourLesDemandesSurplace> {
  // rowIndex -> doc snapshot
  List<QueryDocumentSnapshot<Map<String, dynamic>>> _visibleDocs = [];

  // 🔎 controller + filtre matricule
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

  String _boolToOuiNon(dynamic v) {
    return v == true ? 'oui' : 'non';
  }

  /// 🔎 Appliquer filtre par matricule (submit)
  void _applySearchFilter() {
    final typed = _matriculeController.text.trim();

    setState(() {
      _searchMatricule = typed.isEmpty ? null : typed;
    });
  }

  /// Stream selon filtre
  ///
  /// IMPORTANT:
  /// - Si tu gardes orderBy('createdAt') avec where('matricule'),
  ///   Firestore peut demander un index composite (matricule + createdAt).
  Stream<QuerySnapshot<Map<String, dynamic>>> _demandesSurPlaceStream() {
    final col = FirebaseFirestore.instance.collection('demandes_sur_place');

    Query<Map<String, dynamic>> q = col;

    if (_searchMatricule != null && _searchMatricule!.isNotEmpty) {
      q = q.where('matricule', isEqualTo: _searchMatricule);
    }

    q = q..orderBy('createdAt', descending: true);

    return q.snapshots();
  }

  /// ✅ Mise à jour immédiate dans Firestore dès que l'état change
  Future<void> _updateEtatSurPlace({
    required String docId,
    required String newEtat,
  }) async {
    try {
      await FirebaseFirestore.instance
          .collection('demandes_sur_place')
          .doc(docId)
          .update({'etat': newEtat, 'updatedAt': FieldValue.serverTimestamp()});

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('État mis à jour automatiquement.')),
      );
    } catch (e) {
      debugPrint('Erreur mise à jour état sur place: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Échec de mise à jour de l'état.")),
      );
    }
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
      'oui': AppLocalizations.of(context)!.priorite_oui,
      'non': AppLocalizations.of(context)!.priorite_non,
      'en_attente': 'en_attente',
      'en cour de traitement': AppLocalizations.of(context)!.etat_en_cours,
      'rejete': AppLocalizations.of(context)!.etat_rejetee,
      'termine': AppLocalizations.of(context)!.etat_terminee,
      'envoye': AppLocalizations.of(context)!.etat_envoyee,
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
                    "label": AppLocalizations.of(
                      context,
                    )!.manageStudentAccounts,
                    "route": "/gerer_compte_etudiant",
                  },
                ],
              },
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                basePadding,
                topPadding,
                basePadding,
                topPadding,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CustomTitleStyle(
                    titleText: AppLocalizations.of(
                      context,
                    )!.updateOnSiteRequests,
                  ),
                  const SizedBox(height: 10),
                  CustomDescribtion(
                    describtionText: AppLocalizations.of(
                      context,
                    )!.updateOrSendRequestsDescription,
                  ),
                  const SizedBox(height: 20),

                  // Search + submit (UI inchangé)
                  SizedBox(
                    width: isDesktop ? 600 : 300,
                    child: Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            // ✅ controller pour récupérer le matricule
                            controller: _matriculeController,
                            hintText: AppLocalizations.of(context)!.search,
                            icon: Icons.search,
                            hintAlignment: TextAlign.left,
                          ),
                        ),
                        const SizedBox(width: 12),
                        SizedBox(
                          width: 140,
                          child: CustomButton(
                            buttonText: AppLocalizations.of(context)!.submit,
                            // ✅ Submit = recherche
                            onPressed: _applySearchFilter,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                    stream: _demandesSurPlaceStream(),
                    builder: (context, snapshot) {
                      if (snapshot.hasError) {
                        return Text('Erreur: ${snapshot.error}');
                      }
                      if (!snapshot.hasData) {
                        return const CircularProgressIndicator();
                      }

                      _visibleDocs = snapshot.data!.docs;

                      final rows = _visibleDocs.map((doc) {
                        final data = doc.data();

                        return [
                          (data['matricule'] ?? '').toString(),
                          (data['type_papier'] ?? '').toString(),
                          _formatTs(data['createdAt']),
                          _boolToOuiNon(data['prioritaire']),
                          (data['etat'] ?? '').toString(),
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
                          'etat de demande',
                          'envoyer la document',
                        ],
                        rows: rows,
                        selectableColumns: {
                          'etat de demande': [
                            'en_attente',
                            'en cour de traitement',
                            'rejete',
                            'termine',
                            'envoye',
                          ],
                        },

                        /// ✅ Auto-save immédiat
                        onSelectionChanged: (rowIndex, header, newValue) async {
                          if (rowIndex < 0 || rowIndex >= _visibleDocs.length) {
                            return;
                          }

                          final docId = _visibleDocs[rowIndex].id;
                          final newEtat = newValue.toString();

                          await _updateEtatSurPlace(
                            docId: docId,
                            newEtat: newEtat,
                          );
                        },

                        sendDocumentColumn: 'envoyer la document',
                        onSendDocument: (rowIndex) {
                          if (rowIndex < 0 || rowIndex >= _visibleDocs.length) {
                            return;
                          }

                          final doc = _visibleDocs[rowIndex];
                          final matricule = (doc.data()['matricule'] ?? '')
                              .toString();

                          Navigator.pushNamed(
                            context,
                            '/envoyer_demande_par_mail',
                            arguments: {
                              'demandeId': doc.id,
                              'matricule': matricule,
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
