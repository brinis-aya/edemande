import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edemande/CustomWidgets/custom_appbar.dart';
import 'package:edemande/CustomWidgets/custom_button.dart';
import 'package:edemande/CustomWidgets/custom_describtion.dart';
import 'package:edemande/CustomWidgets/custom_menu.dart';
import 'package:edemande/CustomWidgets/custom_textfield.dart';
import 'package:edemande/CustomWidgets/custom_title_style.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:edemande/Theme/colors/app_colors.dart';

class CreeDemandeSurplace extends StatefulWidget {
  const CreeDemandeSurplace({super.key});

  @override
  State<CreeDemandeSurplace> createState() => _CreeDemandeSurplaceState();
}

class _CreeDemandeSurplaceState extends State<CreeDemandeSurplace> {
  String? _selectedDocument;

  // ✅ Controllers (logic only, UI unchanged)
  final TextEditingController _matriculeController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _autreController = TextEditingController();

  @override
  void dispose() {
    _matriculeController.dispose();
    _emailController.dispose();
    _autreController.dispose();
    super.dispose();
  }

  String _typePapierValue() {
    if (_selectedDocument == null) return '';
    if (_selectedDocument == 'other') {
      return _autreController.text.trim();
    }
    return _selectedDocument!.trim();
  }

  Future<void> _saveDemandeSurPlace() async {
    final matricule = _matriculeController.text.trim();
    final email = _emailController.text.trim();
    final typePapier = _typePapierValue();

    if (matricule.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez entrer le matricule.')),
      );
      return;
    }

    if (email.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Veuillez entrer l’email.')));
      return;
    }

    if (_selectedDocument == null || _selectedDocument!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez sélectionner le type de document.'),
        ),
      );
      return;
    }

    if (_selectedDocument == 'other' && typePapier.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez préciser le document (Autre).')),
      );
      return;
    }

    // ✅ agentId : on essaie de le récupérer depuis les arguments de la route
    // (si tu le passes déjà depuis la page login/accueil agent)
    String agentId = '';
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is Map) {
      agentId = (args['agentId'] ?? '').toString().trim();
    }

    try {
      await FirebaseFirestore.instance.collection('demandes_sur_place').add({
        'agentId': agentId,
        'createdAt': FieldValue.serverTimestamp(),
        'description': '',
        'email': email,
        'matricule': matricule,
        'prioritaire': true,
        'etat': 'en_attente',
        'type_papier': typePapier,
        'updatedAt': FieldValue.serverTimestamp(),
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Demande sur place enregistrée.')),
      );

      // Reset fields (no UI change)
      _matriculeController.clear();
      _emailController.clear();
      _autreController.clear();
      setState(() => _selectedDocument = null);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Erreur: $e')));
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
    final double topPadding = isDesktop ? 50 : 40;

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
                        )!.createOnSiteRequestTitle,
                      ),
                      SizedBox(height: isDesktop ? 10 : 8),
                      CustomDescribtion(
                        describtionText: AppLocalizations.of(
                          context,
                        )!.createUrgentRequestDescription,
                      ),
                      SizedBox(height: isDesktop ? 50 : 20),

                      // ✅ UI unchanged, just added controller
                      CustomTextField(
                        hintText: AppLocalizations.of(context)!.matricule,
                        controller: _matriculeController,
                      ),
                      SizedBox(height: isDesktop ? 25 : 20),
                      CustomTextField(
                        hintText: AppLocalizations.of(context)!.email,
                        controller: _emailController,
                      ),
                      SizedBox(height: isDesktop ? 25 : 20),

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
                        SizedBox(height: isDesktop ? 25 : 10),
                        CustomTextField(
                          hintText: AppLocalizations.of(context)!.otherDocument,
                          maxLength: 50,
                          controller: _autreController,
                        ),
                      ],

                      SizedBox(height: isDesktop ? 25 : 30),
                      CustomButton(
                        buttonText: AppLocalizations.of(context)!.submit,
                        onPressed: _saveDemandeSurPlace,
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
