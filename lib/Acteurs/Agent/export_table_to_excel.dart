import 'dart:typed_data';
import 'dart:js_interop';

import 'package:excel/excel.dart';
import 'package:web/web.dart' as web;

/// Exports a table to Excel.
/// If (dateFin - dateDebut) < dureeEstimee => row is colored RED
void exportTableToExcel({
  required List<String> headers,
  required List<List<String>> rows,
  required Map<String, String> localizationMap,
  String fileName = 'table_export.xlsx',
}) {
  final excel = Excel.createExcel();
  final sheet = excel['Sheet1'];

  // Header style
  final headerStyle = CellStyle(bold: true);

  // ✅ RED row style (FIXED)
  final redRowStyle = CellStyle(
    backgroundColorHex: '#FFFF0000', // solid red
  );

  // Write headers
  for (int col = 0; col < headers.length; col++) {
    final cell = sheet.cell(
      CellIndex.indexByColumnRow(columnIndex: col, rowIndex: 0),
    );
    final rawHeader = headers[col];
    cell.value = localizationMap[rawHeader] ?? rawHeader;

    cell.cellStyle = headerStyle;
  }

  // Column indexes (must match rows)
  const int startDateCol = 2;
  const int endDateCol = 3;
  const int estimatedDurationCol = 4;

  // Write rows with condition
  for (int rowIndex = 0; rowIndex < rows.length; rowIndex++) {
    final row = rows[rowIndex];

    final start = DateTime.parse(_toIso(row[startDateCol]));
    final end = DateTime.parse(_toIso(row[endDateCol]));

    final estimatedHours = int.parse(
      row[estimatedDurationCol].replaceAll(RegExp(r'[^0-9]'), ''),
    );
    final estimatedMinutes = estimatedHours * 60;

    final actualMinutes = end.difference(start).inMinutes;

    final bool shouldBeRed = actualMinutes > estimatedMinutes;

    for (int col = 0; col < row.length; col++) {
      final cell = sheet.cell(
        CellIndex.indexByColumnRow(columnIndex: col, rowIndex: rowIndex + 1),
      );

      final rawValue = row[col];
      cell.value = localizationMap[rawValue] ?? rawValue;

      if (shouldBeRed) {
        cell.cellStyle = redRowStyle;
      }
    }
  }

  final bytes = excel.encode();
  if (bytes == null) return;

  final jsUint8Array = Uint8List.fromList(bytes).toJS;
  final jsArray = <JSAny>[jsUint8Array].toJS;

  final blob = web.Blob(
    jsArray,
    web.BlobPropertyBag(
      type: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
    ),
  );

  final url = web.URL.createObjectURL(blob);

  web.HTMLAnchorElement()
    ..href = url
    ..download = fileName
    ..click();

  web.URL.revokeObjectURL(url);
}

/// Converts `dd/MM/yyyy HH:mm` → ISO
String _toIso(String date) {
  final parts = date.split(' ');
  final d = parts[0].split('/');
  return '${d[2]}-${d[1].padLeft(2, '0')}-${d[0].padLeft(2, '0')} ${parts[1]}';
}
