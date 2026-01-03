import 'package:flutter/material.dart';
import 'package:edemande/Theme/colors/app_colors.dart';

class ActionRow extends StatelessWidget {
  final String label;
  final Widget field;
  final Widget button;

  const ActionRow({
    super.key,
    required this.label,
    required this.field,
    required this.button,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isDesktop = size.width > 700;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 100),

      child: Row(
        children: [
          SizedBox(
            width: isDesktop ? 300 : 180,
            child: Text(
              label,
              style: TextStyle(
                fontSize: isDesktop ? 16 : 14,
                fontWeight: FontWeight.w500,
                color: AppColors.contentText,
              ),
            ),
          ),
          Expanded(child: field),
          const SizedBox(width: 20),
          SizedBox(width: 130, child: button),
        ],
      ),
    );
  }
}
