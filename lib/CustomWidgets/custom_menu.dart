import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:flutter/material.dart';

class CustomMenu extends StatelessWidget {
  final String? selectedValue;
  final List<Map<String, String>> items;
  final ValueChanged<String?> onChanged;
  final String hintText;

  const CustomMenu({
    super.key,
    required this.selectedValue,
    required this.items,
    required this.onChanged,
    required this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.textFieldBackground,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.darkShadow),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          dropdownColor: AppColors.backgroundLight,
          borderRadius: BorderRadius.circular(15),
          hint: Text(
            hintText,
            style: TextStyle(color: AppColors.textFieldHint),
          ),
          value: selectedValue,
          selectedItemBuilder: (BuildContext context) {
            return items.map<Widget>((Map<String, String> item) {
              return Center(
                child: Text(
                  item['label']!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
              );
            }).toList();
          },
          items: items.asMap().entries.map((entry) {
            int idx = entry.key;
            Map<String, String> item = entry.value;

            return DropdownMenuItem<String>(
              value: item['value'],
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Center(
                      child: Text(
                        item['label']!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                  if (idx < items.length - 1)
                    Divider(color: AppColors.logoText, height: 1, thickness: 1),
                ],
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
