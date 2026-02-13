import 'package:edemande/CustomWidgets/custom_appbar.dart';
import 'package:edemande/CustomWidgets/custom_button.dart';
import 'package:edemande/CustomWidgets/custom_describtion.dart';
import 'package:edemande/CustomWidgets/custom_menu.dart';
import 'package:edemande/CustomWidgets/custom_title_style.dart';
import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DemanderRendezvous extends StatefulWidget {
  const DemanderRendezvous({super.key});

  @override
  State<DemanderRendezvous> createState() => _DemanderRendezvousState();
}

class _DemanderRendezvousState extends State<DemanderRendezvous> {
  String? _selectedDate;
  final TextEditingController _autreController = TextEditingController();

  bool _isSubmitting = false;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  String? _demandeurId;

  @override
  void initState() {
    super.initState();
    _loadDemandeurId();
  }

  Future<void> _loadDemandeurId() async {
    final prefs = await SharedPreferences.getInstance();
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

  Future<void> _submit(BuildContext context) async {
    if (_isSubmitting) return;

    if (_selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.selectAppointmentDate),
        ),
      );
      return;
    }

    final demandeurId = _resolveDemandeurId(context);

    if (demandeurId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Erreur: matricule demandeur introuvable.'),
        ),
      );
      return;
    }

    final selectedRv =
        _selectedDate!; // ici, _selectedDate stocke directement `rv`

    setState(() => _isSubmitting = true);

    try {
      // 1) Trouver le document du créneau correspondant (rv)
      final qs = await _firestore
          .collection('rendezvous')
          .where('rv', isEqualTo: selectedRv)
          .limit(1)
          .get();

      if (qs.docs.isEmpty) {
        throw Exception('Créneau supprimé.');
      }

      final docRef = qs.docs.first.reference;

      // 2) Réserver via transaction : max 5 IDs
      await _firestore.runTransaction((tx) async {
        final snap = await tx.get(docRef);
        if (!snap.exists) {
          throw Exception('Créneau supprimé.');
        }
        final data = (snap.data() as Map<String, dynamic>);
        final int nb = (data['nb_demandeur'] ?? 0) as int;
        final List<dynamic> ids = (data['demandeurId'] ?? []) as List<dynamic>;

        // déjà réservé par ce demandeur
        if (ids.contains(demandeurId)) {
          throw Exception('Vous avez déjà réservé ce créneau.');
        }

        // max 5
        if (nb >= 5) {
          throw Exception('Créneau complet.');
        }

        tx.update(docRef, {
          'demandeurId': FieldValue.arrayUnion([demandeurId]),
          'nb_demandeur': nb + 1,
        });
      });

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.submit)),
      );

      setState(() {
        _selectedDate = null;
      });
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Erreur: $e")));
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    // La liste vient maintenant de Firestore (collection `rendezvous`).
    // On ne touche pas à l'UI: on alimente juste `dateOptions` dynamiquement.
    final stream = _firestore
        .collection('rendezvous')
        .where('nb_demandeur', isLessThan: 5)
        .snapshots();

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
                        )!.appointmentRequest,
                      ),
                      SizedBox(height: isDesktop ? 10 : 8),
                      CustomDescribtion(
                        describtionText: AppLocalizations.of(
                          context,
                        )!.chooseAppointmentDate,
                      ),
                      SizedBox(height: isDesktop ? 40 : 20),

                      // Choix du RDV (AUCUNE sauvegarde ici)
                      StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                        stream: stream,
                        builder: (context, snapshot) {
                          final docs = snapshot.data?.docs ?? [];
                          final List<Map<String, String>> dateOptions = docs
                              .map((d) {
                                final rv = (d.data()['rv'] ?? '')
                                    .toString()
                                    .trim();
                                if (rv.isEmpty) return null;
                                return {'value': rv, 'label': rv};
                              })
                              .whereType<Map<String, String>>()
                              .toList();

                          return CustomMenu(
                            hintText: AppLocalizations.of(
                              context,
                            )!.selectAppointmentDate,
                            selectedValue: _selectedDate,
                            items: dateOptions,
                            onChanged: (newValue) {
                              setState(() {
                                _selectedDate = newValue;
                                debugPrint("Selected date: $_selectedDate");
                              });
                            },
                          );
                        },
                      ),

                      SizedBox(height: isDesktop ? 40 : 30),

                      // Submit => c’est ICI qu’on sauvegarde
                      CustomButton(
                        buttonText: _isSubmitting
                            ? "${AppLocalizations.of(context)!.submit}..."
                            : AppLocalizations.of(context)!.submit,
                        onPressed: _isSubmitting
                            ? null
                            : () => _submit(context),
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
