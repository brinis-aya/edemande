import 'dart:convert';

import 'package:barcode/barcode.dart';
import 'package:edemande/Data/demandes.dart';
import 'package:edemande/Localization/labels.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:intl/intl.dart';

final _html = const HtmlEscape();

/// Printable page for a signed request: the browser prints it or saves it as
/// PDF, so every script (Arabic included) uses the system's own fonts.
String certificateHtml(Demande d, AppLocalizations t, String lang, String link) {
  final day = DateFormat.yMMMMd(lang);
  final e = _html.convert;
  final lines = [
    t.certIssuedTo(d.studentName),
    if (d.motif.isNotEmpty) t.certReason(d.motif),
    t.certRequested(day.format(d.createdAt)),
    if (d.signedAt case final s?) t.certSigned(day.format(s)),
    t.certRef('\u2066#${d.ref}\u2069'), // kept left to right inside Arabic text
  ];
  final qr = Barcode.qrCode().toSvg(link, width: 128, height: 128);
  return '''<!DOCTYPE html>
<html lang="$lang" dir="${lang == 'ar' ? 'rtl' : 'ltr'}"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>${e(d.type.label(t))} #${d.ref}</title>
<style>
@page { size: A4; margin: 20mm; }
body { font: 13pt/1.6 Georgia, "Times New Roman", serif; color: #1b2333; max-width: 165mm; margin: 32px auto; padding: 0 20px; }
header { display: flex; justify-content: space-between; gap: 16px; align-items: baseline; border-bottom: 2px solid #1f3f75; padding-bottom: 10px; font-family: system-ui, sans-serif; }
.brand { font-weight: 800; letter-spacing: .2em; color: #1f3f75; }
.demo { color: #c53030; font-size: 10pt; text-align: end; }
h1 { font-size: 26pt; line-height: 1.2; margin: 48px 0 28px; }
p { margin: 0 0 10px; }
.check { display: flex; gap: 20px; align-items: center; margin-top: 48px; padding-top: 20px; border-top: 1px solid #d5dae5; }
.check svg { flex: none; width: 34mm; height: 34mm; }
.check p { font: 11pt/1.5 system-ui, sans-serif; }
.check small { color: #4a5468; overflow-wrap: anywhere; }
button { margin-top: 32px; font: 600 12pt system-ui, sans-serif; padding: 10px 18px; border: 0; border-radius: 8px; background: #1f3f75; color: #fff; cursor: pointer; }
button:focus-visible { outline: 3px solid #f2a541; outline-offset: 2px; }
@media print { button { display: none; } body { margin: 0; } }
</style></head><body>
<header><span class="brand">EDEMANDE</span><span class="demo">${e(t.certDemo)}</span></header>
<h1>${e(d.type.label(t))}</h1>
${lines.map((l) => '<p>${e(l)}</p>').join('\n')}
<div class="check">$qr<p>${e(t.certScan)}<br><small>${e(link)}</small></p></div>
<button type="button" onclick="print()">${e(t.certPrintButton)}</button>
</body></html>''';
}

/// The listed requests as CSV for a spreadsheet: quoted fields, and a byte
/// order mark so Excel reads accents and Arabic.
String requestsCsv(Iterable<Demande> list, AppLocalizations t) {
  String cell(Object? v) {
    var s = '${v ?? ''}';
    // A student-typed "=..." must not run as a formula in the staff's spreadsheet.
    if (s.isNotEmpty && '=+-@\t\r'.contains(s[0])) s = "'$s";
    return '"${s.replaceAll('"', '""')}"';
  }

  String day(DateTime? d) => d == null ? '' : DateFormat('yyyy-MM-dd').format(d);
  return '\uFEFF${[
    t.csvHeader.split(',').map(cell).join(','),
    for (final d in list)
      [
        d.ref,
        d.studentName,
        d.type.label(t),
        d.motif,
        d.stage.label(t),
        day(d.createdAt),
        day(d.signedAt),
        d.rejectReason,
      ].map(cell).join(','),
  ].join('\r\n')}';
}
