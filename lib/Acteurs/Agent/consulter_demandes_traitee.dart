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
import 'package:edemande/Acteurs/Agent/export_table_to_excel.dart';
import 'package:edemande/Acteurs/Agent/localization_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:edemande/utils/role_utils.dart';

class ConsulterDemandesTraitee extends StatefulWidget {
  const ConsulterDemandesTraitee({super.key});

  @override
  State<ConsulterDemandesTraitee> createState() =>
      _ConsulterDemandesTraiteeState();
}

class _ConsulterDemandesTraiteeState extends State<ConsulterDemandesTraitee> {
  // Search +filter
  final TextEditingController _searchController = TextEditingController();
  String? _searchMatricule; // null = no filter

  // Rôle courant (stocké dans SharedPreferences au login)
  String? _currentRole;

  final List<String> _exportHeaders = const [
    'demandeur',
    'type de demande',
    'date et temps debut de demande',
    'date et temps fin de demande',
    'duree estimee',
  ];
  List<List<String>> _exportRows = const [];

  @override
  void initState() {
    super.initState();
    _loadCurrentRole();
  }

  Future<void> _loadCurrentRole() async {
    final prefs = await SharedPreferences.getInstance();
    final r = prefs.getString('role');
    if (!mounted) return;
    setState(() => _currentRole = r);
  }

  // ✅ userName dynamique selon role (sans changer le UI)
  String _appBarUserName(BuildContext context) {
    final role = normalizeRole(_currentRole);
    if (role == roleResponsable) return 'Responsable';
    if (role == roleAgent) return AppLocalizations.of(context)!.agent;
    return AppLocalizations.of(context)!.agent; // fallback safe
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _applySearchFilter() {
    final typed = _searchController.text.trim();
    setState(() {
      _searchMatricule = typed.isEmpty ? null : typed;
    });
  }

  String _formatTs(dynamic value) {
    if (value is Timestamp) {
      final dt = value.toDate();
      String two(int n) => n.toString().padLeft(2, '0');
      return '${two(dt.day)}/${two(dt.month)}/${dt.year} ${two(dt.hour)}:${two(dt.minute)}';
    }
    return '';
  }

  DateTime? _toDate(dynamic v) {
    if (v is Timestamp) return v.toDate();
    if (v is DateTime) return v;
    return null;
  }

  int? _toInt(dynamic v) {
    if (v is int) return v;
    if (v is num) return v.toInt();
    return int.tryParse(v?.toString() ?? '');
  }

  bool _etatIsFinal(String etatRaw) {
    final e = etatRaw.trim().toLowerCase();
    return e == 'envoyee' ||
        e == 'terminee' ||
        e == 'rejetee' ||
        e == 'envoye' ||
        e == 'termine' ||
        e == 'rejete';
  }

  // filtré si matricule
  Stream<QuerySnapshot<Map<String, dynamic>>> _demandesStream() {
    Query<Map<String, dynamic>> q = FirebaseFirestore.instance.collection(
      'demandes',
    );

    if (_searchMatricule != null && _searchMatricule!.isNotEmpty) {
      q = q.where('demandeurId', isEqualTo: _searchMatricule);
    }

    q = q.orderBy('updatedAt', descending: true);

    return q.snapshots();
  }

  // filtré si matricule
  Stream<QuerySnapshot<Map<String, dynamic>>> _surPlaceStream() {
    Query<Map<String, dynamic>> q = FirebaseFirestore.instance.collection(
      'demandes_sur_place',
    );

    if (_searchMatricule != null && _searchMatricule!.isNotEmpty) {
      q = q.where('matricule', isEqualTo: _searchMatricule);
    }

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
      'rejetee': AppLocalizations.of(context)!.etat_rejetee,
      'termine': AppLocalizations.of(context)!.etat_terminee,
      'terminee': AppLocalizations.of(context)!.etat_terminee,
      'envoye': AppLocalizations.of(context)!.etat_envoyee,
      'envoyee': AppLocalizations.of(context)!.etat_envoyee,
      'oui': AppLocalizations.of(context)!.priorite_oui,
      'non': AppLocalizations.of(context)!.priorite_non,
      'studentCard': AppLocalizations.of(context)!.studentCard,
      'enrollmentCertificate': AppLocalizations.of(
        context,
      )!.enrollmentCertificate,
      'goodConductCertificate': AppLocalizations.of(
        context,
      )!.goodConductCertificate,
    };

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomAppBar(
              userName: _appBarUserName(context), // ✅ هنا التغيير فقط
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
                    )!.viewFinalizedRequestsThisMonthTitle,
                  ),
                  SizedBox(height: isDesktop ? 10 : 8),
                  CustomDescribtion(
                    describtionText: AppLocalizations.of(
                      context,
                    )!.viewFinalizedRequestsDescription,
                  ),
                  SizedBox(height: isDesktop ? 20 : 12),

                  ElevatedButton.icon(
                    icon: const Icon(Icons.download),
                    label: Text(AppLocalizations.of(context)!.downloadReport),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.backgroundDark,
                      foregroundColor: Colors.black,
                    ),
                    onPressed: () {
                      if (_exportRows.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Aucune donnée à exporter.'),
                          ),
                        );
                        return;
                      }

                      exportTableToExcel(
                        headers: _exportHeaders,
                        rows: _exportRows,
                        localizationMap: LocalizationHelper.getLocalizationMap(
                          context,
                        ),
                        fileName: AppLocalizations.of(
                          context,
                        )!.monthlyReportFileName,
                      );
                    },
                  ),

                  SizedBox(height: isDesktop ? 20 : 12),

                  SizedBox(
                    width: isDesktop ? 600 : 300,
                    child: Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            controller: _searchController,
                            hintText: AppLocalizations.of(context)!.search,
                            icon: Icons.search,
                            hintAlignment: TextAlign.left,
                          ),
                        ),
                        SizedBox(width: isDesktop ? 12 : 8),
                        SizedBox(
                          width: isDesktop ? 140 : 90,
                          child: CustomButton(
                            buttonText: AppLocalizations.of(context)!.submit,
                            onPressed: _applySearchFilter,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: isDesktop ? 30 : 20),

                  StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                    stream: _demandesStream(),
                    builder: (context, snapDemandes) {
                      if (snapDemandes.hasError) {
                        return Text('Erreur demandes: ${snapDemandes.error}');
                      }
                      if (!snapDemandes.hasData) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                        stream: _surPlaceStream(),
                        builder: (context, snapSurPlace) {
                          if (snapSurPlace.hasError) {
                            return Text(
                              'Erreur demandes_sur_place: ${snapSurPlace.error}',
                            );
                          }
                          if (!snapSurPlace.hasData) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }

                          final List<Map<String, dynamic>> merged = [];

                          for (final doc in snapDemandes.data!.docs) {
                            final d = doc.data();
                            final etat = (d['etat'] ?? '').toString();
                            if (!_etatIsFinal(etat)) continue;

                            final created = _toDate(d['createdAt']);
                            final updated = _toDate(d['updatedAt']);
                            final duree = _toInt(d['duree']);

                            merged.add({
                              'updatedAt': updated,
                              'row': [
                                (d['demandeurId'] ?? '').toString(),
                                (d['type_papier'] ?? '').toString(),
                                created == null
                                    ? ''
                                    : _formatTs(Timestamp.fromDate(created)),
                                updated == null
                                    ? ''
                                    : _formatTs(Timestamp.fromDate(updated)),
                                duree == null ? '' : '$duree h',
                              ],
                            });
                          }

                          for (final doc in snapSurPlace.data!.docs) {
                            final d = doc.data();
                            final etat = (d['etat'] ?? '').toString();
                            if (!_etatIsFinal(etat)) continue;

                            final created = _toDate(d['createdAt']);
                            final updated = _toDate(d['updatedAt']);
                            final duree = _toInt(d['duree']);

                            merged.add({
                              'updatedAt': updated,
                              'row': [
                                (d['matricule'] ?? '').toString(),
                                (d['type_papier'] ?? '').toString(),
                                created == null
                                    ? ''
                                    : _formatTs(Timestamp.fromDate(created)),
                                updated == null
                                    ? ''
                                    : _formatTs(Timestamp.fromDate(updated)),
                                duree == null ? '' : '$duree h',
                              ],
                            });
                          }

                          merged.sort((a, b) {
                            final da = a['updatedAt'] as DateTime?;
                            final db = b['updatedAt'] as DateTime?;
                            final aTime =
                                da ?? DateTime.fromMillisecondsSinceEpoch(0);
                            final bTime =
                                db ?? DateTime.fromMillisecondsSinceEpoch(0);
                            return bTime.compareTo(aTime);
                          });

                          final rows = merged
                              .map(
                                (e) =>
                                    (e['row'] as List<dynamic>).cast<String>(),
                              )
                              .toList();

                          _exportRows = rows
                              .map((r) => List<String>.from(r))
                              .toList();

                          return CustomTable(
                            localizedValues: localizedValues,
                            headers: _exportHeaders,
                            rows: rows,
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
