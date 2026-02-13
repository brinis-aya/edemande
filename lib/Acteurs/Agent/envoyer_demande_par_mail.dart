import 'package:edemande/CustomWidgets/custom_appbar.dart';
import 'package:edemande/CustomWidgets/custom_button.dart';
import 'package:edemande/CustomWidgets/custom_describtion.dart';
import 'package:edemande/CustomWidgets/custom_textfield.dart';
import 'package:edemande/CustomWidgets/custom_title_style.dart';
import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class EnvoyerDemandeParMail extends StatefulWidget {
  const EnvoyerDemandeParMail({super.key});

  @override
  State<EnvoyerDemandeParMail> createState() => _EnvoyerDemandeParMailState();
}

class _EnvoyerDemandeParMailState extends State<EnvoyerDemandeParMail> {
  final TextEditingController fileController =
      TextEditingController(); // store picked file
  String? pickedFilePath; // full path to send later

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isDesktop = size.width > 800;
    final double basePadding = isDesktop
        ? size.width * 0.10
        : size.width * 0.12;
    final double topPadding = isDesktop ? 40 : 40;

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
            SizedBox(height: isDesktop ? 70 : 30),
            CustomTitleStyle(
              titleText: AppLocalizations.of(context)!.sendPreparedRequest,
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
                      CustomDescribtion(
                        describtionText: AppLocalizations.of(
                          context,
                        )!.uploadDocumentInstruction,
                      ),
                      SizedBox(height: isDesktop ? 50 : 20),
                      CustomTextField(
                        hintText: AppLocalizations.of(
                          context,
                        )!.uploadDocumentHint,
                        icon: Icons.upload_sharp,
                        hintAlignment: TextAlign.left,
                        pickFileMode: true, // enable file picker mode
                        controller: fileController,
                        allowedExtensions: ['pdf'], //, 'xlsx'
                      ),
                      SizedBox(height: isDesktop ? 60 : 20),
                      CustomButton(
                        buttonText: AppLocalizations.of(context)!.submit,
                        onPressed: () async {
                          String filePath = fileController.text;
                          if (filePath.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  AppLocalizations.of(context)!.pickFileFirst,
                                ),
                              ),
                            );
                            return;
                          }
                        },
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
