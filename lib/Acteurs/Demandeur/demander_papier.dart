import 'package:edemande/CustomWidgets/custom_appbar.dart';
import 'package:edemande/CustomWidgets/custom_button.dart';
import 'package:edemande/CustomWidgets/custom_describtion.dart';
import 'package:edemande/CustomWidgets/custom_menu.dart';
import 'package:edemande/CustomWidgets/custom_textfield.dart';
import 'package:edemande/CustomWidgets/custom_title_style.dart';
import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:edemande/services/firestore_service.dart';

class DemanderPapier extends StatefulWidget {
  const DemanderPapier({super.key});

  @override
  State<DemanderPapier> createState() => _DemanderPapierState();
}

class _DemanderPapierState extends State<DemanderPapier> {
  String? _selectedDocument;
  String? _demandeurId;

  bool _isPrioritized = false;
  bool _prioritizeLocked = false; // Après 1 clic => non cliquable

  bool _isSubmitting = false;

  final TextEditingController _autreController = TextEditingController();
  @override
  void initState() {
    super.initState();
    _loadDemandeurId();
  }

  Future<void> _loadDemandeurId() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _demandeurId = prefs.getString('matricule');
    });
  }

  @override
  void dispose() {
    _autreController.dispose();
    super.dispose();
  }

  String _resolveDemandeurId(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is Map && args['demandeurId'] != null) {
      return args['demandeurId'].toString();
    }
    return _demandeurId ?? "";
  }

  ({String typeDocument, String? autreDocument}) _mapToServicePayload({
    required String selectedValue,
    required String localizedLabel,

    required String otherText,
  }) {
    if (selectedValue == 'studentCard') {
      return (typeDocument: 'student_card', autreDocument: null);
    }

    if (selectedValue == 'goodConductCertificate') {
      return (typeDocument: 'attestation', autreDocument: null);
    }

    if (selectedValue == 'enrollmentCertificate') {
      return (typeDocument: 'other', autreDocument: localizedLabel);
    }

    if (selectedValue == 'other') {
      return (typeDocument: 'other', autreDocument: otherText.trim());
    }

    // fallback sécurisé
    return (typeDocument: 'other', autreDocument: localizedLabel);
  }

  Future<void> _submit(
    BuildContext context,
    List<Map<String, String>> documentTypes,
  ) async {
    if (_isSubmitting) return;

    // Validation
    if (_selectedDocument == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.selectDocumentType),
        ),
      );
      return;
    }

    if (_selectedDocument == 'other' && _autreController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.otherDocument)),
      );
      return;
    }

    final demandeurId = _resolveDemandeurId(context);

    if (demandeurId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Erreur: matricule demandeur introuvable."),
        ),
      );
      return;
    }

    // Récupérer le label localisé correspondant au value choisi
    final selectedMap = documentTypes.firstWhere(
      (e) => e['value'] == _selectedDocument,
      orElse: () => {'value': _selectedDocument!, 'label': _selectedDocument!},
    );
    final localizedLabel = selectedMap['label'] ?? _selectedDocument!;

    final payload = _mapToServicePayload(
      selectedValue: _selectedDocument!,
      localizedLabel: localizedLabel,
      otherText: _autreController.text,
    );

    setState(() => _isSubmitting = true);
/////////////////////////////////////////////////////////////////////////////////serialisations(prepa_valeur)
    try {
      await FirestoreService().createDemandePapier(
        demandeurId: demandeurId,
        typeDocument: payload.typeDocument,
        autreDocument: payload.autreDocument,
        prioritaire: _isPrioritized,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.submit)),
      );

      setState(() {
        _selectedDocument = null;
        _autreController.clear();
        _isPrioritized = false;
        _prioritizeLocked = false;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Erreur: $e")));
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> documentTypes = [
      {
        'value': 'studentCard',
        'label': AppLocalizations.of(context)!.studentCard,
      },
      {
        'value': 'enrollmentCertificate',
        'label': AppLocalizations.of(context)!.enrollmentCertificate,
      },
      {
        'value': 'goodConductCertificate',
        'label': AppLocalizations.of(context)!.goodConductCertificate,
      },
      {'value': 'other', 'label': AppLocalizations.of(context)!.other},
    ];

    final size = MediaQuery.of(context).size;
    final bool isDesktop = size.width > 800;
    final double basePadding = isDesktop
        ? size.width * 0.10
        : size.width * 0.12;
    final double topPadding = isDesktop ? 70 : 40;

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
                0,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 500),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CustomTitleStyle(
                        titleText: AppLocalizations.of(
                          context,
                        )!.documentRequest,
                      ),
                      SizedBox(height: isDesktop ? 10 : 8),
                      CustomDescribtion(
                        describtionText: AppLocalizations.of(
                          context,
                        )!.chooseRequestedDocument,
                      ),
                      SizedBox(height: isDesktop ? 40 : 20),

                      // Choix du document (AUCUNE sauvegarde ici)
                      CustomMenu(
                        hintText: AppLocalizations.of(
                          context,
                        )!.selectDocumentType,
                        selectedValue: _selectedDocument,
                        items: documentTypes,
                        onChanged: (newValue) {
                          setState(() {
                            _selectedDocument = newValue;
                            debugPrint("Selected document: $_selectedDocument");
                          });
                        },
                      ),

                      if (_selectedDocument == 'other') ...[
                        SizedBox(height: isDesktop ? 20 : 16),

                        CustomTextField(
                          hintText: AppLocalizations.of(context)!.otherDocument,
                          maxLength: 50,
                          controller: _autreController,
                        ),
                      ],

                      SizedBox(height: isDesktop ? 30 : 22),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: _prioritizeLocked
                                ? null
                                : () {
                                    setState(() {
                                      _isPrioritized = true;
                                      _prioritizeLocked = true;
                                    });
                                  },
                            child: Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                color: _isPrioritized
                                    ? AppColors.titlesText
                                    : Colors.transparent,
                                border: Border.all(
                                  color: AppColors.titlesText,
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: _isPrioritized
                                  ? const Icon(
                                      Icons.check,
                                      size: 18,
                                      color: Colors.white,
                                    )
                                  : null,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            AppLocalizations.of(context)!.prioritize,
                            style: TextStyle(
                              fontSize: isDesktop ? 16 : 14,
                              color: AppColors.contentText,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: isDesktop ? 40 : 30),

                      CustomButton(
                        buttonText: _isSubmitting
                            ? "${AppLocalizations.of(context)!.submit}..."
                            : AppLocalizations.of(context)!.submit,
                        onPressed: _isSubmitting
                            ? null
                            : () => _submit(context, documentTypes),
                      ),

                      SizedBox(height: isDesktop ? 50 : 30),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
