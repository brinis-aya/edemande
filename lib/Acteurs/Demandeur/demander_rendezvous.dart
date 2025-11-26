import 'package:edemande/CustomWidgets/custom_appbar.dart';
import 'package:edemande/CustomWidgets/custom_button.dart';
import 'package:edemande/CustomWidgets/custom_describtion.dart';
import 'package:edemande/CustomWidgets/custom_menu.dart';
import 'package:edemande/CustomWidgets/custom_title_style.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:edemande/Theme/colors/app_colors.dart';

class DemanderRendezvous extends StatefulWidget {
  const DemanderRendezvous({super.key});

  @override
  State<DemanderRendezvous> createState() => _DemanderRendezvousState();
}

class _DemanderRendezvousState extends State<DemanderRendezvous> {
  String? _selectedDate;
  bool _isPrioritized = false;
  final TextEditingController _autreController = TextEditingController();

  @override
  void dispose() {
    _autreController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> dateOptions = [
      {'value': '12/01/2025 am', 'label': '12/01/2025 am'},
      {'value': '12/01/2026 pm', 'label': '12/01/2025 pm'},
      {'value': '12/01/2025 pm', 'label': '12/01/2025 am'},
      {'value': '12/01/2026 am', 'label': '12/01/2025 pm'},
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
                        )!.appointmentRequest,
                      ),
                      SizedBox(height: isDesktop ? 10 : 8),
                      CustomDescribtion(
                        describtionText: AppLocalizations.of(
                          context,
                        )!.chooseAppointmentDate,
                      ),
                      SizedBox(height: isDesktop ? 40 : 20),
                      CustomMenu(
                        hintText: AppLocalizations.of(
                          context,
                        )!.selectAppointmentDate,
                        selectedValue: _selectedDate,
                        items: dateOptions,
                        onChanged: (newValue) {
                          setState(() {
                            _selectedDate = newValue;
                            debugPrint(
                              "Selected date: $_selectedDate",
                            ); //HERE YOU CAN MANIPULATED THE SELECTED VALUE
                          });
                        },
                      ),

                      SizedBox(height: isDesktop ? 40 : 15),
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
