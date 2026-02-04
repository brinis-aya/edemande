import 'package:edemande/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:edemande/Theme/colors/app_colors.dart';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';

class CustomTable extends StatefulWidget {
  final List<String> headers;
  final List<List<String>> rows;

  /// Map of header names to their dropdown options.
  /// Only headers included here will render as dropdowns.
  /// Example: {'etat de demande': ['non traitée', 'en cours de traitement', 'traitée']}
  final Map<String, List<String>>? selectableColumns;
  final Map<String, String> localizedValues; //⭐⭐⭐⭐⭐

  /// Callback when a dropdown value changes.
  /// Provides rowIndex, columnHeader, and the new selected value.
  final void Function(int rowIndex, String header, String newValue)?
  onSelectionChanged;

  /// Header name for the "Send Document" column.
  /// If provided, cells in this column will display a clickable "Envoyer ->" text.
  final String? sendDocumentColumn;

  /// Callback when the "Send Document" cell is clicked.
  /// Provides the rowIndex of the clicked row.
  final void Function(int rowIndex)? onSendDocument;

  const CustomTable({
    super.key,
    required this.headers,
    required this.rows,
    required this.localizedValues, //⭐⭐⭐⭐
    this.selectableColumns,
    this.onSelectionChanged,
    this.sendDocumentColumn,
    this.onSendDocument,
  });

  @override
  State<CustomTable> createState() => _CustomTableState();
}

class _CustomTableState extends State<CustomTable> {
  late List<List<String>> _currentValues;
  //those two for hilighting the late demandes
  int _colIndex(String header) {
    return widget.headers.indexOf(header);
  }

  DateTime? _tryParseDate(String value) {
    try {
      return DateFormat('dd/MM/yyyy HH:mm').parse(value);
    } catch (_) {
      return null;
    }
  }

  int durationToMinutes(String value) {
    // Normalisation
    final v = value.toLowerCase().replaceAll(' ', '').trim();

    if (v.isEmpty) return 0;

    // Cas: juste un nombre -> minutes
    if (RegExp(r'^\d+$').hasMatch(v)) {
      return int.tryParse(v) ?? 0;
    }

    // Cas: heures (1h, 1h30, 1 h 30, 1h30min)
    if (v.contains('h')) {
      final parts = v.split('h');
      final hours = int.tryParse(parts[0]) ?? 0;

      int minutes = 0;
      if (parts.length > 1 && parts[1].isNotEmpty) {
        final m = RegExp(r'(\d+)').firstMatch(parts[1]);
        minutes = int.tryParse(m?.group(1) ?? '') ?? 0;
      }

      return hours * 60 + minutes;
    }

    // Cas: minutes ou texte quelconque → on extrait le premier nombre
    final m = RegExp(r'(\d+)').firstMatch(v);
    return int.tryParse(m?.group(1) ?? '') ?? 0;
  }

  bool isLateForRow(int rowIndex) {
    // Required headers
    const startHeader = 'date et temps debut de demande';
    const endHeader = 'date et temps fin de demande';
    const estimatedHeader = 'duree estimee';

    // Ensure required columns exist
    if (!widget.headers.contains(startHeader) ||
        !widget.headers.contains(estimatedHeader)) {
      return false;
    }

    // End date is optional
    if (!widget.headers.contains(endHeader)) {
      return false;
    }

    final startValue = _currentValues[rowIndex][_colIndex(startHeader)];
    final endValue = _currentValues[rowIndex][_colIndex(endHeader)];
    final estimatedValue = _currentValues[rowIndex][_colIndex(estimatedHeader)];

    // If no end date provided → no calculation
    if (endValue.trim().isEmpty) {
      return false;
    }

    final startDate = _tryParseDate(startValue);
    final endDate = _tryParseDate(endValue);

    if (startDate == null || endDate == null) {
      return false;
    }

    final actualMinutes = endDate.difference(startDate).inMinutes;
    final estimatedMinutes = durationToMinutes(estimatedValue);

    return actualMinutes > estimatedMinutes;
  }

  @override
  void initState() {
    super.initState();
    _currentValues = widget.rows.map((row) => List<String>.from(row)).toList();
  }

  bool _rowsChanged(List<List<String>> oldRows, List<List<String>> newRows) {
    if (oldRows.length != newRows.length) return true;
    for (int i = 0; i < oldRows.length; i++) {
      if (!listEquals(oldRows[i], newRows[i])) return true;
    }
    return false;
  }

  @override
  void didUpdateWidget(CustomTable oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_rowsChanged(oldWidget.rows, widget.rows)) {
      _currentValues = widget.rows
          .map((row) => List<String>.from(row))
          .toList();
    }
  }

  String _localize(String key) {
    //⭐⭐⭐⭐⭐⭐⭐⭐⭐
    return widget.localizedValues[key] ?? key;
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isDesktop = size.width > 800;

    // Map header keys to localized strings
    final Map<String, String> localizedHeaders = {
      'demandeur': AppLocalizations.of(context)!.requester,
      'type de demande': AppLocalizations.of(context)!.requestType,
      'date et temps debut de demande': AppLocalizations.of(
        context,
      )!.requestDateTime,
      'priorite': AppLocalizations.of(context)!.priority,
      'duree estimee': AppLocalizations.of(context)!.estimatedDuration,
      'etat de demande': AppLocalizations.of(context)!.requestStatus,
      'envoyer le document': AppLocalizations.of(context)!.sendDocument,
      'jour': AppLocalizations.of(context)!.day,
      'periode': AppLocalizations.of(context)!.timePeriod,
      'date': AppLocalizations.of(context)!.date,
    };

    // Use the localized header in TableRow
    return LayoutBuilder(
      builder: (context, constraints) {
        assert(
          widget.rows.every((row) => row.length == widget.headers.length),
          "Every row must have the same number of columns as headers",
        );

        final double estimatedTableWidth =
            widget.headers.length * (isDesktop ? 120.0 : 100.0);

        Widget table = Table(
          border: TableBorder(
            horizontalInside: BorderSide(color: AppColors.icons, width: 2),
            verticalInside: BorderSide(color: AppColors.icons, width: 2),
          ),
          columnWidths: {
            for (int i = 0; i < widget.headers.length; i++)
              i: const FlexColumnWidth(1),
          },
          children: [
            // Header row
            TableRow(
              decoration: BoxDecoration(color: AppColors.backgroundLight),
              children: [
                for (final header in widget.headers)
                  _buildCell(
                    localizedHeaders[header] ?? header,
                    isHeader: true,
                    isDesktop: isDesktop,
                  ),
              ],
            ),

            // Data rows remain unchanged
            for (
              int rowIndex = 0;
              rowIndex < _currentValues.length;
              rowIndex++
            ) ...[
              (() {
                final bool late = isLateForRow(rowIndex);

                return TableRow(
                  decoration: BoxDecoration(
                    color: late
                        ? Colors.red.withValues(alpha: 0.30)
                        : AppColors.backgroundDark,
                  ),
                  children: [
                    for (
                      int colIndex = 0;
                      colIndex < widget.headers.length;
                      colIndex++
                    )
                      _buildDataCell(
                        rowIndex: rowIndex,
                        colIndex: colIndex,
                        isDesktop: isDesktop,
                      ),
                  ],
                );
              })(),
            ],
          ],
        );

        if (estimatedTableWidth > constraints.maxWidth) {
          table = SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: estimatedTableWidth),
              child: table,
            ),
          );
        }

        return Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.icons, width: 2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: table,
          ),
        );
      },
    );
  }

  Widget _buildDataCell({
    required int rowIndex,
    required int colIndex,
    required bool isDesktop,
  }) {
    final String header = widget.headers[colIndex];
    final String currentValue = _currentValues[rowIndex][colIndex];

    // Check if this is a "Send Document" column
    if (widget.sendDocumentColumn != null &&
        header == widget.sendDocumentColumn) {
      return _buildSendDocumentCell(rowIndex: rowIndex, isDesktop: isDesktop);
    }

    // Check if this column should be a dropdown
    final List<String>? options = widget.selectableColumns?[header];

    if (options != null && options.isNotEmpty) {
      return _buildDropdownCell(
        rowIndex: rowIndex,
        colIndex: colIndex,
        currentValue: currentValue,
        options: options,
        header: header,
        isDesktop: isDesktop,
      );
    } else {
      return _buildCell(
        _localize(currentValue), //⭐⭐⭐⭐⭐
        isHeader: false,
        isDesktop: isDesktop,
      );
    }
  }

  Widget _buildSendDocumentCell({
    required int rowIndex,
    required bool isDesktop,
  }) {
    Color normalColor = AppColors.contentText;
    Color hoverColor =
        AppColors.lightShadow; // change to your desired hover color
    bool isHovered = false; // <-- move it here

    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: isDesktop ? 16.0 : 12.0,
        horizontal: isDesktop ? 12.0 : 8.0,
      ),
      child: Center(
        child: StatefulBuilder(
          builder: (context, setHoverState) {
            return MouseRegion(
              onEnter: (_) => setHoverState(() => isHovered = true),
              onExit: (_) => setHoverState(() => isHovered = false),
              cursor: widget.onSendDocument != null
                  ? SystemMouseCursors.click
                  : SystemMouseCursors.basic,
              child: GestureDetector(
                onTap: widget.onSendDocument != null
                    ? () => widget.onSendDocument!(rowIndex)
                    : null,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.send,
                      style: TextStyle(
                        color: isHovered ? hoverColor : normalColor,
                        fontSize: isDesktop ? 16 : 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(
                      Icons.arrow_forward,
                      color: isHovered ? hoverColor : normalColor,
                      size: isDesktop ? 18 : 14,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildDropdownCell({
    required int rowIndex,
    required int colIndex,
    required String currentValue,
    required List<String> options,
    required String header,
    required bool isDesktop,
  }) {
    final String displayValue = options.contains(currentValue)
        ? currentValue
        : options.first;

    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: isDesktop ? 8.0 : 6.0,
        horizontal: isDesktop ? 8.0 : 4.0,
      ),
      child: Center(
        child: PopupMenuButton<String>(
          initialValue: displayValue, //⭐⭐⭐⭐
          onSelected: (String newValue) {
            if (newValue != currentValue) {
              setState(() {
                _currentValues[rowIndex][colIndex] = newValue;
              });
              widget.onSelectionChanged?.call(rowIndex, header, newValue);
            }
          },
          color: AppColors.backgroundLight,
          constraints: BoxConstraints(maxWidth: isDesktop ? 250 : 200),
          itemBuilder: (BuildContext context) {
            return options.map((String option) {
              return PopupMenuItem<String>(
                value: option,
                child: Text(
                  _localize(option), //⭐⭐⭐⭐⭐
                  style: TextStyle(
                    color: AppColors.contentText,
                    fontSize: isDesktop ? 16 : 14,
                  ),
                  softWrap: true,
                ),
              );
            }).toList();
          },
          child: ConstrainedBox(
            constraints: BoxConstraints(minWidth: isDesktop ? 100 : 80),
            child: Container(
              padding: EdgeInsets.symmetric(
                vertical: 4.0,
                horizontal: isDesktop ? 8.0 : 4.0,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      _localize(displayValue), //⭐⭐⭐⭐
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      maxLines: isDesktop ? 1 : 2,
                      style: TextStyle(
                        color: AppColors.contentText,
                        fontSize: isDesktop ? 16 : 14,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(
                    Icons.arrow_drop_down,
                    color: AppColors.contentText,
                    size: isDesktop ? 24 : 20,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCell(
    String text, {
    required bool isHeader,
    required bool isDesktop,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: isDesktop ? 16.0 : 12.0,
        horizontal: isDesktop ? 12.0 : 8.0,
      ),
      child: Center(
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.contentText,
            fontSize: isDesktop ? 16 : 14,
            fontWeight: isHeader ? FontWeight.w900 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
