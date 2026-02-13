import 'package:edemande/CustomWidgets/Action_row.dart';
import 'package:edemande/CustomWidgets/custom_appbar.dart';
import 'package:edemande/CustomWidgets/custom_button.dart';
import 'package:edemande/CustomWidgets/custom_textfield.dart';
import 'package:edemande/CustomWidgets/custom_title_style.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class GererEstimationTemp extends StatefulWidget {
  const GererEstimationTemp({super.key});

  @override
  State<GererEstimationTemp> createState() => _GererEstimationTempState();
}

class _GererEstimationTempState extends State<GererEstimationTemp> {
  // Backend only: controllers to read typed hours
  final TextEditingController _studentCardController = TextEditingController();
  final TextEditingController _enrollmentController = TextEditingController();
  final TextEditingController _goodConductController = TextEditingController();

  // Known stored labels (legacy + localized variants).
  static const String _studentCardStored = 'Carte Ç¸tudiant';
  static const String _goodConductStored = 'Attestation de bonne conduite';
  static const String _enrollmentFrStored = 'Attestation dƒ?Tinscription';
  static const String _enrollmentEnStored = 'Enrollment certificate';
  static const String _enrollmentLegacyStored = "Attestation d'inscription";

  @override
  void dispose() {
    _studentCardController.dispose();
    _enrollmentController.dispose();
    _goodConductController.dispose();
    super.dispose();
  }

  List<String> _normalizeTypePapierValues(Iterable<String> values) {
    final Set<String> normalized = {};
    for (final value in values) {
      final trimmed = value.trim();
      if (trimmed.isNotEmpty) {
        normalized.add(trimmed);
      }
    }
    return normalized.toList();
  }

  List<String> _typePapierCandidates({
    required BuildContext context,
    required String typePapier,
    required TextEditingController controller,
  }) {
    if (controller == _studentCardController) {
      return _normalizeTypePapierValues([
        typePapier,
        AppLocalizations.of(context)!.studentCard,
        _studentCardStored,
      ]);
    }

    if (controller == _enrollmentController) {
      return _normalizeTypePapierValues([
        typePapier,
        AppLocalizations.of(context)!.enrollmentCertificate,
        _enrollmentFrStored,
        _enrollmentEnStored,
        _enrollmentLegacyStored,
      ]);
    }

    if (controller == _goodConductController) {
      return _normalizeTypePapierValues([
        typePapier,
        AppLocalizations.of(context)!.goodConductCertificate,
        _goodConductStored,
      ]);
    }

    return _normalizeTypePapierValues([typePapier]);
  }

  Future<void> _updateDuree({
    required String typePapier,
    required TextEditingController controller,
  }) async {
    final raw = controller.text.trim();
    if (raw.isEmpty) return;

    final heures = int.tryParse(raw);
    if (heures == null || heures <= 0) return;

    final firestore = FirebaseFirestore.instance;
    final values = _typePapierCandidates(
      context: context,
      typePapier: typePapier,
      controller: controller,
    );
    if (values.isEmpty) return;

    final query = await firestore
        .collection('demandes')
        .where('type_papier', whereIn: values)
        .get();

    if (query.docs.isEmpty) {
      return;
    }

    WriteBatch batch = firestore.batch();
    int counter = 0;

    for (final doc in query.docs) {
      batch.update(doc.reference, {
        'duree': heures, // ONLY this field, as requested
      });

      counter++;

      // Firestore batch safety
      if (counter >= 450) {
        await batch.commit();
        batch = firestore.batch();
        counter = 0;
      }
    }

    if (counter > 0) {
      await batch.commit();
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isDesktop = size.width > 800;

    final double basePadding = isDesktop
        ? size.width * 0.20
        : size.width * 0.03;

    final double topPadding = isDesktop ? 30 : 10;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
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

            SizedBox(height: isDesktop ? 50 : 30),
            CustomTitleStyle(
              titleText: AppLocalizations.of(context)!.manageTimeEstimation,
            ),
            SizedBox(height: isDesktop ? 50 : 30),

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
                  ActionRow(
                    label: AppLocalizations.of(context)!.studentCard,
                    field: CustomTextField(
                      controller: _studentCardController,
                      hintText: AppLocalizations.of(context)!.hours,
                    ),
                    button: CustomButton(
                      buttonText: AppLocalizations.of(context)!.submit,
                      onPressed: () async {
                        await _updateDuree(
                          // MUST match Firestore exact string
                          typePapier: 'Carte étudiant',
                          controller: _studentCardController,
                        );
                      },
                    ),
                  ),

                  ActionRow(
                    label: AppLocalizations.of(context)!.enrollmentCertificate,
                    field: CustomTextField(
                      controller: _enrollmentController,
                      hintText: AppLocalizations.of(context)!.hours,
                    ),
                    button: CustomButton(
                      buttonText: AppLocalizations.of(context)!.submit,
                      onPressed: () async {
                        await _updateDuree(
                          // MUST match Firestore exact string (check your DB)
                          typePapier: "Attestation d'inscription",
                          controller: _enrollmentController,
                        );
                      },
                    ),
                  ),

                  ActionRow(
                    label: AppLocalizations.of(context)!.goodConductCertificate,
                    field: CustomTextField(
                      controller: _goodConductController,
                      hintText: AppLocalizations.of(context)!.hours,
                    ),
                    button: CustomButton(
                      buttonText: AppLocalizations.of(context)!.submit,
                      onPressed: () async {
                        await _updateDuree(
                          // MUST match Firestore exact string (confirmed by your screenshot)
                          typePapier: 'Attestation de bonne conduite',
                          controller: _goodConductController,
                        );
                      },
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
