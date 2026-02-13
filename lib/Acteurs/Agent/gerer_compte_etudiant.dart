import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edemande/CustomWidgets/Action_row.dart';
import 'package:edemande/CustomWidgets/custom_appbar.dart';
import 'package:edemande/CustomWidgets/custom_button.dart';
import 'package:edemande/CustomWidgets/custom_textfield.dart';
import 'package:edemande/CustomWidgets/custom_title_style.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:excel/excel.dart';
import 'package:flutter/material.dart';
import 'package:edemande/Theme/colors/app_colors.dart';
import 'dart:typed_data';

class GererCompteEtudiant extends StatefulWidget {
  const GererCompteEtudiant({super.key});

  @override
  State<GererCompteEtudiant> createState() => _GererCompteEtudiantState();
}

class _GererCompteEtudiantState extends State<GererCompteEtudiant> {
  // --- Controllers ---
  final TextEditingController fileControllerAdd = TextEditingController();
  final TextEditingController fileControllerRemove = TextEditingController();

  final TextEditingController singleAddController = TextEditingController();
  final TextEditingController singleRemoveController = TextEditingController();
  final TextEditingController singleSearchController = TextEditingController();

  Uint8List? excelBytesAdd;
  Uint8List? excelBytesRemove;

  bool _busyAddBatch = false;
  bool _busyRemoveBatch = false;
  bool _busyAddSingle = false;
  bool _busyRemoveSingle = false;
  bool _busySearch = false;

  final _demandeurRef = FirebaseFirestore.instance.collection('demandeur');

  @override
  void dispose() {
    fileControllerAdd.dispose();
    fileControllerRemove.dispose();
    singleAddController.dispose();
    singleRemoveController.dispose();
    singleSearchController.dispose();
    super.dispose();
  }

  // -------------------------
  // Helpers
  // -------------------------
  bool _isValidMatricule(String v) => RegExp(r'^\d{8}$').hasMatch(v.trim());

  List<String> _extractIdsFromExcelBytes(Uint8List bytes) {
    final excel = Excel.decodeBytes(bytes);
    final List<String> ids = [];

    for (final table in excel.tables.values) {
      // skip header row
      for (final row in table.rows.skip(1)) {
        if (row.isEmpty) continue;
        final cellValue = row.first?.value?.toString().trim();

        if (cellValue != null && _isValidMatricule(cellValue)) {
          ids.add(cellValue);
        }
      }
    }

    // remove duplicates
    final unique = ids.toSet().toList();
    unique.sort();
    return unique;
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  Map<String, dynamic> _studentDocData(String matricule) {
    return {
      'mail': '',
      'password': matricule,
      'updatedAt': FieldValue.serverTimestamp(),
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  // -------------------------
  // Firestore operations
  // -------------------------

  Future<void> _addStudentsBatch(List<String> ids) async {
    // Firestore batch limit = 500 operations
    const int chunkSize = 450; // safe margin

    int created = 0;

    for (int i = 0; i < ids.length; i += chunkSize) {
      final chunk = ids.sublist(
        i,
        (i + chunkSize > ids.length) ? ids.length : i + chunkSize,
      );
      final batch = FirebaseFirestore.instance.batch();

      // To avoid overwriting existing mail if already set, we do "set(..., merge: true)"
      for (final id in chunk) {
        final docRef = _demandeurRef.doc(id);
        batch.set(docRef, _studentDocData(id), SetOptions(merge: true));
      }

      await batch.commit();
      created += chunk.length;
    }

    // Note: with merge true, "skipped" isn't strictly known without reads.
    // We report "processed" instead.
    _snack('Ajout batch terminé. Comptes traités: $created.');
  }

  Future<void> _removeStudentsBatch(List<String> ids) async {
    const int chunkSize = 450;

    int deleted = 0;

    for (int i = 0; i < ids.length; i += chunkSize) {
      final chunk = ids.sublist(
        i,
        (i + chunkSize > ids.length) ? ids.length : i + chunkSize,
      );
      final batch = FirebaseFirestore.instance.batch();

      for (final id in chunk) {
        batch.delete(_demandeurRef.doc(id));
      }

      await batch.commit();
      deleted += chunk.length;
    }

    _snack('Suppression batch terminée. Comptes supprimés: $deleted.');
  }

  Future<void> _addSingleStudent(String matricule) async {
    await _demandeurRef
        .doc(matricule)
        .set(_studentDocData(matricule), SetOptions(merge: true));
    _snack('Étudiant $matricule ajouté/mis à jour.');
  }

  Future<void> _removeSingleStudent(String matricule) async {
    await _demandeurRef.doc(matricule).delete();
    _snack('Étudiant $matricule supprimé.');
  }

  Future<void> _searchStudent(String matricule) async {
    final doc = await _demandeurRef.doc(matricule).get();
    if (doc.exists) {
      _snack('Étudiant $matricule trouvé.');
    } else {
      _snack('Étudiant $matricule introuvable.');
    }
  }

  // -------------------------
  // UI Actions
  // -------------------------

  Future<void> _handleAddBatch() async {
    if (excelBytesAdd == null) {
      _snack(AppLocalizations.of(context)!.pickExcelFirst);
      return;
    }

    setState(() => _busyAddBatch = true);
    try {
      final ids = _extractIdsFromExcelBytes(excelBytesAdd!);
      if (ids.isEmpty) {
        _snack(AppLocalizations.of(context)!.noValidIdsFound);
        return;
      }
      await _addStudentsBatch(ids);
    } catch (e) {
      debugPrint('Add batch error: $e');
      if (!mounted) return;
      _snack(AppLocalizations.of(context)!.excelReadError);
    } finally {
      if (mounted) setState(() => _busyAddBatch = false);
    }
  }

  Future<void> _handleRemoveBatch() async {
    if (excelBytesRemove == null) {
      _snack(AppLocalizations.of(context)!.pickExcelFirst);
      return;
    }

    setState(() => _busyRemoveBatch = true);
    try {
      final ids = _extractIdsFromExcelBytes(excelBytesRemove!);
      if (ids.isEmpty) {
        _snack(AppLocalizations.of(context)!.noValidIdsFound);
        return;
      }
      await _removeStudentsBatch(ids);
    } catch (e) {
      debugPrint('Remove batch error: $e');
      if (!mounted) return;
      _snack(AppLocalizations.of(context)!.excelReadError);
    } finally {
      if (mounted) setState(() => _busyRemoveBatch = false);
    }
  }

  Future<void> _handleAddSingle() async {
    final m = singleAddController.text.trim();
    if (!_isValidMatricule(m)) {
      _snack('Matricule invalide. Il faut 8 chiffres.');
      return;
    }

    setState(() => _busyAddSingle = true);
    try {
      await _addSingleStudent(m);
      singleAddController.clear();
    } catch (e) {
      debugPrint('Add single error: $e');
      if (!mounted) return;
      _snack('Erreur lors de l’ajout.');
    } finally {
      if (mounted) setState(() => _busyAddSingle = false);
    }
  }

  Future<void> _handleRemoveSingle() async {
    final m = singleRemoveController.text.trim();
    if (!_isValidMatricule(m)) {
      _snack('Matricule invalide. Il faut 8 chiffres.');
      return;
    }

    setState(() => _busyRemoveSingle = true);
    try {
      await _removeSingleStudent(m);
      singleRemoveController.clear();
    } catch (e) {
      debugPrint('Remove single error: $e');
      if (!mounted) return;
      _snack('Erreur lors de la suppression.');
    } finally {
      if (mounted) setState(() => _busyRemoveSingle = false);
    }
  }

  Future<void> _handleSearch() async {
    final m = singleSearchController.text.trim();
    if (!_isValidMatricule(m)) {
      _snack('Matricule invalide. Il faut 8 chiffres.');
      return;
    }

    setState(() => _busySearch = true);
    try {
      await _searchStudent(m);
    } catch (e) {
      debugPrint('Search error: $e');
      if (!mounted) return;
      _snack('Erreur lors de la recherche.');
    } finally {
      if (mounted) setState(() => _busySearch = false);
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
                topPadding,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CustomTitleStyle(
                    titleText: AppLocalizations.of(
                      context,
                    )!.manageStudentAccounts,
                  ),
                  SizedBox(height: isDesktop ? 50 : 30),

                  // ------------------- ADD BATCH -------------------
                  ActionRow(
                    label: AppLocalizations.of(context)!.addStudentsBatch,
                    field: CustomTextField(
                      hintText: AppLocalizations.of(context)!.uploadFile,
                      hintAlignment: TextAlign.left,
                      icon: Icons.upload_sharp,
                      pickFileMode: true,
                      controller: fileControllerAdd,
                      allowedExtensions: const ['xlsx'],
                      onFilePicked: (bytes) {
                        excelBytesAdd = bytes;
                      },
                    ),
                    button: CustomButton(
                      buttonText: _busyAddBatch
                          ? '...'
                          : AppLocalizations.of(context)!.submit,
                      onPressed: _busyAddBatch ? () {} : _handleAddBatch,
                    ),
                  ),

                  // ------------------- ADD SINGLE -------------------
                  ActionRow(
                    label: AppLocalizations.of(context)!.addSingleStudent,
                    field: CustomTextField(
                      controller: singleAddController,
                      hintText: AppLocalizations.of(context)!.enterStudentId,
                    ),
                    button: CustomButton(
                      buttonText: _busyAddSingle
                          ? '...'
                          : AppLocalizations.of(context)!.submit,
                      onPressed: _busyAddSingle ? () {} : _handleAddSingle,
                    ),
                  ),

                  // ------------------- REMOVE BATCH -------------------
                  ActionRow(
                    label: AppLocalizations.of(context)!.removeStudentsBatch,
                    field: CustomTextField(
                      hintText: AppLocalizations.of(context)!.uploadFile,
                      icon: Icons.upload_sharp,
                      hintAlignment: TextAlign.left,
                      pickFileMode: true,
                      controller: fileControllerRemove,
                      allowedExtensions: const ['xlsx'],
                      onFilePicked: (bytes) {
                        excelBytesRemove = bytes;
                      },
                    ),
                    button: CustomButton(
                      buttonText: _busyRemoveBatch
                          ? '...'
                          : AppLocalizations.of(context)!.submit,
                      onPressed: _busyRemoveBatch ? () {} : _handleRemoveBatch,
                    ),
                  ),

                  // ------------------- REMOVE SINGLE -------------------
                  ActionRow(
                    label: AppLocalizations.of(context)!.removeSingleStudent,
                    field: CustomTextField(
                      controller: singleRemoveController,
                      hintText: AppLocalizations.of(context)!.enterStudentId,
                    ),
                    button: CustomButton(
                      buttonText: _busyRemoveSingle
                          ? '...'
                          : AppLocalizations.of(context)!.submit,
                      onPressed: _busyRemoveSingle
                          ? () {}
                          : _handleRemoveSingle,
                    ),
                  ),

                  // ------------------- SEARCH -------------------
                  ActionRow(
                    label: AppLocalizations.of(context)!.searchStudent,
                    field: CustomTextField(
                      controller: singleSearchController,
                      hintText: AppLocalizations.of(context)!.enterStudentId,
                    ),
                    button: CustomButton(
                      buttonText: _busySearch
                          ? '...'
                          : AppLocalizations.of(context)!.submit,
                      onPressed: _busySearch ? () {} : _handleSearch,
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
