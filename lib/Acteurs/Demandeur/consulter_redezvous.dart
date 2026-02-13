import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edemande/CustomWidgets/custom_appbar.dart';
import 'package:edemande/CustomWidgets/custom_describtion.dart';
import 'package:edemande/CustomWidgets/custom_title_style.dart';
import 'package:edemande/CustomWidgets/custom_table.dart';
import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ConsulterRedezvous extends StatefulWidget {
  const ConsulterRedezvous({super.key});

  @override
  State<ConsulterRedezvous> createState() => _ConsulterRedezvousState();
}

class _ConsulterRedezvousState extends State<ConsulterRedezvous> {
  String? _demandeurId;

  @override
  void initState() {
    super.initState();
    _loadDemandeurId();
  }

  Future<void> _loadDemandeurId() async {
    final prefs = await SharedPreferences.getInstance();
    final matricule = prefs.getString('matricule');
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
                    )!.viewAppointmentRequest,
                  ),
                  SizedBox(height: isDesktop ? 10 : 8),
                  CustomDescribtion(
                    describtionText: AppLocalizations.of(
                      context,
                    )!.viewAllAppointmentsDescription,
                  ),
                  SizedBox(height: isDesktop ? 30 : 20),

                  if (_demandeurId == null)
                    const Padding(
                      padding: EdgeInsets.all(16),
                      child: CircularProgressIndicator(),
                    )
                  else
                    StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                      // Nouveau schéma: le demandeur est listé dans `demandeurId` (array)
                      stream: FirebaseFirestore.instance
                          .collection('rendezvous')
                          .where('demandeurId', arrayContains: _demandeurId)
                          .snapshots(),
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
                            child: Text("Aucun rendez-vous trouvé."),
                          );
                        }

                        final rows = docs.map((d) {
                          final data = d.data();

                          // Dans le nouveau schéma, `rv` contient le créneau.
                          final motif = (data['rv'] ?? '').toString();

                          // On affiche `createdAt` comme date d'affichage (pas d'historique de réservation dans ta logique).
                          final date = _formatTimestamp(data['createdAt']);

                          // Pas de champ `etat` dans le nouveau schéma: on affiche une valeur fixe.
                          const etat = 'Réservé';

                          return [motif.isEmpty ? "-" : motif, date, etat];
                        }).toList();

                        return CustomTable(
                          localizedValues: const {},
                          headers: const ['Motif', 'Date', 'État'],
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
