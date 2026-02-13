import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edemande/CustomWidgets/custom_appbar.dart';
import 'package:edemande/CustomWidgets/custom_describtion.dart';
import 'package:edemande/CustomWidgets/custom_title_style.dart';
import 'package:edemande/CustomWidgets/custom_table.dart';
import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:edemande/services/firestore_service.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ConsulterPapier extends StatefulWidget {
  const ConsulterPapier({super.key});

  @override
  State<ConsulterPapier> createState() => _ConsulterPapierState();
}

class _ConsulterPapierState extends State<ConsulterPapier> {
  String? _demandeurId;

  @override
  void initState() {
    super.initState();
    _loadDemandeurId();
  }

  Future<void> _loadDemandeurId() async {
    final prefs = await SharedPreferences.getInstance();
    final matricule = prefs.getString('matricule'); // défini dans login.dart
    if (!mounted) return;
    setState(() {
      _demandeurId = matricule;
    });
  }

  String _formatTimestamp(dynamic ts) {
    if (ts == null) return "-";
    DateTime dt;
    if (ts is Timestamp) {
      dt = ts.toDate();
    } else if (ts is DateTime) {
      dt = ts;
    } else {
      return "-";
    }
    String two(int n) => n.toString().padLeft(2, '0');
    return "${two(dt.day)}/${two(dt.month)}/${dt.year} ${two(dt.hour)}:${two(dt.minute)}";
  }

  String _formatStatus(String? etat) {
    if (etat == null || etat.trim().isEmpty) return "-";
    switch (etat) {
      case 'en cour de traitement':
        return 'en cour de traitement';
      case 'terminee':
        return 'Terminée';
      case 'refusee':
        return 'Refusée';
      default:
        return etat;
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

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomAppBar(
              userName: AppLocalizations.of(context)!.demandeur,
              options: {
                AppLocalizations.of(context)!.newRequest: [
                  {
                    "label": AppLocalizations.of(context)!.documentRequest,
                    "route": "/demander_papier",
                  },
                  {
                    "label": AppLocalizations.of(context)!.appointmentRequest,
                    "route": "/demander_rendezvous",
                  },
                ],
                AppLocalizations.of(context)!.viewRequests: [
                  {
                    "label": AppLocalizations.of(context)!.viewDocumentRequest,
                    "route": "/consulter_papier",
                  },
                  {
                    "label": AppLocalizations.of(
                      context,
                    )!.viewAppointmentRequest,
                    "route": "/consulter_rendezvous",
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
                    )!.viewDocumentRequest,
                  ),
                  SizedBox(height: isDesktop ? 10 : 8),
                  CustomDescribtion(
                    describtionText: AppLocalizations.of(
                      context,
                    )!.viewAllDocumentRequestsDescription,
                  ),
                  SizedBox(height: isDesktop ? 30 : 20),

                  if (_demandeurId == null)
                    const Padding(
                      padding: EdgeInsets.all(16),
                      child: CircularProgressIndicator(),
                    )
                  else
                    StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                      stream: FirestoreService().listenDemandesForDemandeur(
                        _demandeurId!,
                      ),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Padding(
                            padding: EdgeInsets.all(16),
                            child: CircularProgressIndicator(),
                          );
                        }

                        if (snapshot.hasError) {
                          return Padding(
                            padding: const EdgeInsets.all(12),
                            child: Text("Erreur: ${snapshot.error}"),
                          );
                        }

                        final docs = snapshot.data?.docs ?? [];
                        if (docs.isEmpty) {
                          return const Padding(
                            padding: EdgeInsets.all(12),
                            child: Text("Aucune demande trouvée."),
                          );
                        }
////////////////////////////////////////////////////////////////////////////////////deserialisation
                        final rows = docs.map((d) {
                          final data = d.data();
                          final typePapier = (data['type_papier'] ?? '')
                              .toString();
                          final createdAt = _formatTimestamp(data['createdAt']);
                          final etat = _formatStatus(data['etat']?.toString());

                          return [
                            typePapier.isEmpty ? "-" : typePapier,
                            createdAt,
                            etat,
                          ];
                        }).toList();

                        return CustomTable(
                          localizedValues: const {},
                          headers: const ['Type de document', 'Date', 'État'],
                          rows: rows,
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
