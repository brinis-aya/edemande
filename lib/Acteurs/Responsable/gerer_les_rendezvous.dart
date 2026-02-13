import 'package:edemande/Acteurs/Responsable/day_availability_widget.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edemande/CustomWidgets/custom_appbar.dart';
import 'package:edemande/CustomWidgets/custom_button.dart';
import 'package:edemande/CustomWidgets/custom_describtion.dart';
import 'package:edemande/CustomWidgets/custom_title_style.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:edemande/Theme/colors/app_colors.dart';

class GererLesRendezvous extends StatefulWidget {
  const GererLesRendezvous({super.key});

  @override
  State<GererLesRendezvous> createState() => _GererLesRendezvousState();
}

class _GererLesRendezvousState extends State<GererLesRendezvous> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // List of days with AM/PM states
  final List<DayAvailability> days = [
    DayAvailability(day: "saturday"),
    DayAvailability(day: "sunday"),
    DayAvailability(day: "monday"),
    DayAvailability(day: "tuesday"),
    DayAvailability(day: "wednesday"),
    DayAvailability(day: "thursday"),
  ];

  bool _initialLoadDone = false;

  /// Construit la valeur du champ `rv` exactement comme dans ta base.
  /// Exemple: "dimanche matin".
  String _buildRvLabel({
    required String dayKey,
    required bool isAm,
    required Map<String, String> localizedValues,
  }) {
    final String dayLabel = (localizedValues[dayKey] ?? dayKey).toLowerCase();
    final String slotLabel =
        (localizedValues[isAm ? 'am' : 'pm'] ?? (isAm ? 'am' : 'pm'))
            .toLowerCase();
    return '$dayLabel $slotLabel';
  }

  /// Charge l'état des cases à cocher à partir des documents existants dans `rendezvous`.
  /// Frontend inchangé: on ne fait que synchroniser `days[index].am/pm`.
  Future<void> _loadAvailabilityFromFirestore(
    Map<String, String> localizedValues,
  ) async {
    final snapshot = await _firestore.collection('rendezvous').get();

    // Construire un set des RV existants.
    final Set<String> existingRv = snapshot.docs
        .map((d) => (d.data()['rv'] ?? '').toString().toLowerCase().trim())
        .where((s) => s.isNotEmpty)
        .toSet();

    if (!mounted) return;
    setState(() {
      for (final day in days) {
        final amLabel = _buildRvLabel(
          dayKey: day.day,
          isAm: true,
          localizedValues: localizedValues,
        );
        final pmLabel = _buildRvLabel(
          dayKey: day.day,
          isAm: false,
          localizedValues: localizedValues,
        );
        day.am = existingRv.contains(amLabel);
        day.pm = existingRv.contains(pmLabel);
      }
    });
  }

  /// Politique demandée: suppression brute.
  /// - Si décoché => supprimer tous les docs ayant `rv` correspondant.
  /// - Si coché => si existe, supprimer tous les docs `rv`, puis recréer un nouveau doc.
  /// - Création: tous les champs requis.
  Future<void> _soumettreDisponibilites(
    Map<String, String> localizedValues,
  ) async {
    final col = _firestore.collection('rendezvous');

    // Construire la liste complète des slots (AM/PM) à partir des `days`.
    final List<String> allSlots = [];
    for (final d in days) {
      allSlots.add(
        _buildRvLabel(
          dayKey: d.day,
          isAm: true,
          localizedValues: localizedValues,
        ),
      );
      allSlots.add(
        _buildRvLabel(
          dayKey: d.day,
          isAm: false,
          localizedValues: localizedValues,
        ),
      );
    }

    // Construire la liste des slots sélectionnés.
    final Set<String> selectedSlots = {};
    for (final d in days) {
      if (d.am) {
        selectedSlots.add(
          _buildRvLabel(
            dayKey: d.day,
            isAm: true,
            localizedValues: localizedValues,
          ),
        );
      }
      if (d.pm) {
        selectedSlots.add(
          _buildRvLabel(
            dayKey: d.day,
            isAm: false,
            localizedValues: localizedValues,
          ),
        );
      }
    }

    // Pour chaque slot: delete always; then if selected => create.
    for (final rv in allSlots) {
      // Supprimer tous les docs qui ont le même champ `rv`.
      final qs = await col.where('rv', isEqualTo: rv).get();
      if (qs.docs.isNotEmpty) {
        final batch = _firestore.batch();
        for (final doc in qs.docs) {
          batch.delete(doc.reference);
        }
        await batch.commit();
      }

      // Si le slot est coché: recréer un nouveau doc avec tous les champs initiaux.
      if (selectedSlots.contains(rv)) {
        await col.add({
          'createdAt': FieldValue.serverTimestamp(),
          'demandeurId': <String>[],
          'nb_demandeur': 0,
          'prioritaire': false,
          'rv': rv,
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isDesktop = size.width > 800;
    final double basePadding = isDesktop
        ? size.width * 0.10
        : size.width * 0.12;
    final double topPadding = isDesktop ? 35 : 20;
    final localizedValues = {
      'saturday': AppLocalizations.of(context)!.saturday,
      'sunday': AppLocalizations.of(context)!.sunday,
      'monday': AppLocalizations.of(context)!.monday,
      'tuesday': AppLocalizations.of(context)!.tuesday,
      'wednesday': AppLocalizations.of(context)!.wednesday,
      'thursday': AppLocalizations.of(context)!.thursday,
      'am': AppLocalizations.of(context)!.am,
      'pm': AppLocalizations.of(context)!.pm,
    };

    // Synchroniser les checkbox avec Firestore une seule fois
    // sans toucher le frontend.
    if (!_initialLoadDone) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        if (!mounted || _initialLoadDone) return;
        try {
          await _loadAvailabilityFromFirestore(localizedValues);
        } finally {
          if (mounted) {
            setState(() {
              _initialLoadDone = true;
            });
          }
        }
      });
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Top bar
            CustomAppBar(
              userName: AppLocalizations.of(context)!.responsable,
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
                AppLocalizations.of(context)!.appointmentManagement: [
                  {
                    "label": AppLocalizations.of(
                      context,
                    )!.manageAppointmentSessions,
                    "route": "/gerer_les_rendezvous",
                  },
                ],
                AppLocalizations.of(context)!.manageTimeEstimation: [
                  {
                    "label": AppLocalizations.of(context)!.manageTimeEstimation,
                    "route": "/gerer_estimation_temp",
                  },
                ],
              },
            ),

            // Page content
            Padding(
              padding: EdgeInsets.fromLTRB(
                basePadding,
                topPadding,
                basePadding,
                0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CustomTitleStyle(
                    titleText: AppLocalizations.of(
                      context,
                    )!.titleManageAppointmentSessions,
                  ),
                  SizedBox(height: isDesktop ? 10 : 8),

                  // Constrained content below title
                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 500),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CustomDescribtion(
                            describtionText: AppLocalizations.of(
                              context,
                            )!.descSelectAvailableSlots,
                          ),
                          SizedBox(height: isDesktop ? 30 : 20),

                          DayAvailabilityList(
                            isdesktop: isDesktop,
                            days: days,
                            onToggle: (index, isAm) {
                              setState(() {
                                if (isAm) {
                                  days[index].am = !days[index].am;
                                } else {
                                  days[index].pm = !days[index].pm;
                                }
                              });
                            },
                            localizedValues: localizedValues,
                          ),

                          SizedBox(height: isDesktop ? 30 : 20),

                          // Submit button
                          CustomButton(
                            buttonText: AppLocalizations.of(context)!.submit,
                            onPressed: () async {
                              try {
                                await _soumettreDisponibilites(localizedValues);
                                if (!context.mounted) return;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      AppLocalizations.of(context)!.submit,
                                    ),
                                  ),
                                );
                              } catch (e) {
                                if (!context.mounted) return;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text(e.toString())),
                                );
                              }
                            },
                          ),
                        ],
                      ),
                    ),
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
