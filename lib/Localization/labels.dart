import 'package:edemande/Data/demandes.dart';
import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

/// Translated labels, icons and colours for the data enums.
extension RequestTypeLabel on RequestType {
  String label(AppLocalizations t) => switch (this) {
    RequestType.scolarite => t.typeScolarite,
    RequestType.releveNotes => t.typeReleveNotes,
    RequestType.reussite => t.typeReussite,
    RequestType.stage => t.typeStage,
    RequestType.carte => t.typeCarte,
  };

  IconData get icon => switch (this) {
    RequestType.scolarite => Icons.school_outlined,
    RequestType.releveNotes => Icons.receipt_long_outlined,
    RequestType.reussite => Icons.workspace_premium_outlined,
    RequestType.stage => Icons.work_outline,
    RequestType.carte => Icons.badge_outlined,
  };
}

extension StageLabel on Stage {
  String label(AppLocalizations t) => switch (this) {
    Stage.assistante => t.stageAssistante,
    Stage.chefService => t.stageChefService,
    Stage.viceDoyen => t.stageViceDoyen,
    Stage.ready => t.stageReady,
    Stage.rejected => t.stageRejected,
  };

  Color get color => switch (this) {
    Stage.assistante => AppColors.pending,
    Stage.chefService || Stage.viceDoyen => AppColors.inProgress,
    Stage.ready => AppColors.success,
    Stage.rejected => AppColors.danger,
  };
}

extension RoleLabel on Role {
  String label(AppLocalizations t) => switch (this) {
    Role.etudiant => t.roleEtudiant,
    Role.assistante => t.roleAssistante,
    Role.chefService => t.roleChefService,
    Role.viceDoyen => t.roleViceDoyen,
  };

  IconData get icon => switch (this) {
    Role.etudiant => Icons.school,
    Role.assistante => Icons.inbox,
    Role.chefService => Icons.fact_check,
    Role.viceDoyen => Icons.draw,
  };
}
