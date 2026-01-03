import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:flutter/material.dart';

class DayAvailability {
  final String day;
  bool am;
  bool pm;

  DayAvailability({required this.day, this.am = false, this.pm = false});
}

// Single day row
class DayAvailabilityRow extends StatelessWidget {
  final DayAvailability dayData;
  final VoidCallback onAmChanged;
  final VoidCallback onPmChanged;
  final bool isdesktop;
  final Map<String, String> localizedValues;

  const DayAvailabilityRow({
    super.key,
    required this.dayData,
    required this.onAmChanged,
    required this.onPmChanged,
    required this.isdesktop,
    required this.localizedValues,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: isdesktop ? 5 : 3),
      child: SizedBox(
        width: isdesktop ? 400 : 300,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // LEFT: Bullet + Day text
            Row(
              children: [
                Text(
                  "• ",
                  style: TextStyle(
                    fontSize: isdesktop ? 20 : 16,
                    color: AppColors.contentText,
                  ),
                ),
                Text(
                  "${localizedValues[dayData.day] ?? dayData.day} :",
                  style: TextStyle(
                    fontSize: isdesktop ? 17 : 15,
                    fontWeight: FontWeight.w500,
                    color: AppColors.contentText,
                  ),
                ),
              ],
            ),

            // RIGHT: AM + PM on the same row (aligned)
            Row(
              children: [
                _buildCheckbox(
                  value: dayData.am,
                  label: localizedValues['am'] ?? "AM",
                  onChanged: onAmChanged,
                ),

                SizedBox(width: isdesktop ? 20 : 10),

                _buildCheckbox(
                  value: dayData.pm,
                  label: localizedValues['pm'] ?? "PM",
                  onChanged: onPmChanged,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCheckbox({
    required bool value,
    required String label,
    required VoidCallback onChanged,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: isdesktop ? 20 : 14,
          height: isdesktop ? 20 : 14,
          child: Checkbox(
            value: value,
            onChanged: (_) => onChanged(),
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            visualDensity: VisualDensity.compact,
            activeColor: Colors.black,
            checkColor: Colors.white,
          ),
        ),
        SizedBox(width: 4),
        Text(label, style: TextStyle(fontSize: isdesktop ? 15 : 12)),
      ],
    );
  }
}

// Full list
class DayAvailabilityList extends StatelessWidget {
  final List<DayAvailability> days;
  final Function(int index, bool isAm) onToggle;
  final bool isdesktop;
  final Map<String, String> localizedValues;

  const DayAvailabilityList({
    super.key,
    required this.days,
    required this.onToggle,
    required this.isdesktop,
    required this.localizedValues,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: days.asMap().entries.map((entry) {
        final index = entry.key;
        final dayData = entry.value;
        return DayAvailabilityRow(
          dayData: dayData,
          onAmChanged: () => onToggle(index, true),
          onPmChanged: () => onToggle(index, false),
          isdesktop: isdesktop,
          localizedValues: localizedValues,
        );
      }).toList(),
    );
  }
}
