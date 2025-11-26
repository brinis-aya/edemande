import 'package:edemande/CustomWidgets/custom_appbar.dart';
import 'package:edemande/CustomWidgets/custom_button.dart';
import 'package:edemande/CustomWidgets/custom_describtion.dart';
import 'package:edemande/CustomWidgets/custom_menu.dart';
import 'package:edemande/CustomWidgets/custom_textfield.dart';
import 'package:edemande/CustomWidgets/custom_title_style.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:edemande/Theme/colors/app_colors.dart';

class DemanderPapier extends StatefulWidget {
  const DemanderPapier({super.key});

  @override
  State<DemanderPapier> createState() => _DemanderPapierState();
}

class _DemanderPapierState extends State<DemanderPapier> {
  String? _selectedDocument;
  bool _isPrioritized = false;
  final TextEditingController _autreController = TextEditingController();

  @override
  void dispose() {
    _autreController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> documentTypes = [
      {
        'value': 'student_card',
        'label': AppLocalizations.of(context)!.studentCard,
      },
      {
        'value': 'registration_certificate',
        'label': AppLocalizations.of(context)!.enrollmentCertificate,
      },
      {
        'value': 'good_repetition',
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
              userName: "user_name",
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
                      CustomMenu(
                        hintText: AppLocalizations.of(
                          context,
                        )!.selectDocumentType,
                        selectedValue: _selectedDocument,
                        items: documentTypes,
                        onChanged: (newValue) {
                          setState(() {
                            _selectedDocument = newValue;
                            debugPrint(
                              "Selected document: $_selectedDocument",
                            ); //HERE YOU CAN MANIPULATED THE SELECTED VALUE
                          });
                        },
                      ),
                      if (_selectedDocument == 'other') ...[
                        SizedBox(height: isDesktop ? 20 : 10),
                        CustomTextField(
                          hintText: AppLocalizations.of(context)!.otherDocument,
                          maxLength: 50,
                        ),
                      ],

                      SizedBox(height: isDesktop ? 30 : 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _isPrioritized = !_isPrioritized;
                              });
                            },
                            child: Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                color: _isPrioritized
                                    ? AppColors.titlesText
                                    : AppColors.buttonText,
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
                        buttonText: AppLocalizations.of(context)!.submit,
                        onPressed: () {},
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
