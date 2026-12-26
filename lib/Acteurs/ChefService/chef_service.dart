import 'package:edemande/Acteurs/staff_inbox.dart';
import 'package:edemande/Data/demandes.dart';
import 'package:flutter/material.dart';

class ChefService extends StatelessWidget {
  const ChefService({super.key});

  @override
  Widget build(BuildContext context) =>
      const StaffInbox(role: Role.chefService);
}
