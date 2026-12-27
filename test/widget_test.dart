import 'package:edemande/Data/ai.dart';
import 'package:edemande/Data/demandes.dart';
import 'package:edemande/Data/documents.dart';
import 'package:edemande/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

// Firebase itself is not unit-tested here; these cover the workflow logic the
// UI and firestore.rules both rely on.
Demande _d(
  String id,
  Stage s, {
  Role? by,
  int days = 0,
  String name = 'Test',
  String motif = '',
  RequestType type = RequestType.scolarite,
  DateTime? signedAt,
}) => Demande(
  id: id,
  studentUid: 'u1',
  studentName: name,
  type: type,
  motif: motif,
  createdAt: DateTime(2026, 1, 1 + days),
  stage: s,
  rejectedBy: by,
  signedAt: signedAt,
);

void main() {
  test('stages advance assistante → chef → vice-doyen → ready', () {
    expect(nextStage(Stage.assistante), Stage.chefService);
    expect(nextStage(Stage.chefService), Stage.viceDoyen);
    expect(nextStage(Stage.viceDoyen), Stage.ready);
    expect(() => nextStage(Stage.ready), throwsA(isA<AssertionError>()));
  });

  test(
    'staff role names match their stage names (used by firestore.rules)',
    () {
      for (final r in staffEmails.values) {
        expect(r.stage!.name, r.name);
      }
    },
  );

  test('role comes from the e-mail; unknown e-mails are students', () {
    expect(roleForEmail(' Chef@univ.dz '), Role.chefService);
    expect(roleForEmail('someone@gmail.com'), Role.etudiant);
  });

  test('inbox and history filters', () {
    final all = [
      _d('a', Stage.assistante, days: 2),
      _d('b', Stage.assistante, days: 1),
      _d('c', Stage.viceDoyen),
      _d('d', Stage.rejected, by: Role.chefService),
      _d('e', Stage.ready),
    ];
    expect(atStage(all, Stage.assistante).map((d) => d.id), ['b', 'a']);
    expect(handledBy(all, Role.assistante).map((d) => d.id).toSet(), {
      'c',
      'e',
    });
    expect(handledBy(all, Role.chefService).map((d) => d.id).toSet(), {
      'c',
      'd',
      'e',
    });
    expect(handledBy(all, Role.viceDoyen).map((d) => d.id), ['e']);
  });

  test('short reference is the first 6 characters, upper-cased', () {
    expect(_d('abc123xyz', Stage.ready).ref, 'ABC123');
  });

  test(
    'each staff stage stamps its own date field (names used by firestore.rules)',
    () {
      expect(stampField(Stage.assistante), 'checkedAt');
      expect(stampField(Stage.chefService), 'validatedAt');
      expect(stampField(Stage.viceDoyen), 'signedAt');
      expect(() => stampField(Stage.ready), throwsArgumentError);
    },
  );

  test('verification link keeps the site path and drops the current page', () {
    expect(
      verifyUrl(
        Uri.parse('https://brinis-aya.github.io/edemande-web/#/etudiant'),
        'abc',
      ),
      'https://brinis-aya.github.io/edemande-web/#/verify?id=abc',
    );
  });

  test('search matches name, reference or reason, and filters by type', () {
    final all = [
      _d('abc123', Stage.assistante, name: 'Amina B', motif: 'Visa'),
      _d('zzz999', Stage.assistante, name: 'Yacine', type: RequestType.stage),
    ];
    expect(search(all, 'amina', null).map((d) => d.id), ['abc123']);
    expect(search(all, 'ZZZ9', null).map((d) => d.id), ['zzz999']);
    expect(search(all, 'visa', null).map((d) => d.id), ['abc123']);
    expect(search(all, '', RequestType.stage).map((d) => d.id), ['zzz999']);
    expect(search(all, 'amina', RequestType.stage), isEmpty);
  });

  test('stats: counts and mean days to signature', () {
    final all = [
      _d('a', Stage.ready, signedAt: DateTime(2026, 1, 3)), // 2 days
      _d('b', Stage.ready, days: 1, signedAt: DateTime(2026, 1, 6)), // 4 days
      _d('c', Stage.ready), // signed before dates were kept: ignored
      _d('d', Stage.rejected, by: Role.assistante),
    ];
    expect(meanDaysToSign(all), 3);
    expect(meanDaysToSign([all[2]]), isNull);
    expect(countBy(all, (d) => d.stage), {Stage.ready: 3, Stage.rejected: 1});
  });

  group('documents', () {
    late AppLocalizations fr, ar;
    setUpAll(() async {
      await initializeDateFormatting();
      fr = lookupAppLocalizations(const Locale('fr'));
      ar = lookupAppLocalizations(const Locale('ar'));
    });

    test('CSV quotes fields and defuses spreadsheet formulas', () {
      final csv = requestsCsv([
        _d(
          'abc123',
          Stage.assistante,
          name: '=HYPERLINK("x")',
          motif: 'a "b", c',
        ),
      ], fr);
      final lines = csv.split('\r\n');
      expect(lines.first, startsWith('\uFEFF"Référence","Étudiant"'));
      expect(lines[1], contains('"\'=HYPERLINK(""x"")"'));
      expect(lines[1], contains('"a ""b"", c"'));
    });

    test(
      'certificate page escapes what students type and carries the QR code',
      () {
        final d = _d(
          'abc123',
          Stage.ready,
          name: '<script>x</script>',
          signedAt: DateTime(2026, 1, 5),
        );
        final html = certificateHtml(
          d,
          fr,
          'fr',
          'https://example.org/#/verify?id=abc123',
        );
        expect(html, isNot(contains('<script>')));
        expect(html, contains('&lt;script&gt;'));
        expect(html, contains('<svg'));
        expect(html, contains('Signée par le vice-doyen le 5 janvier 2026'));
        expect(
          certificateHtml(d, ar, 'ar', 'https://example.org/'),
          contains('dir="rtl"'),
        );
      },
    );
  });

  test('garbled AI French is repaired, clean text is left alone', () {
    expect(
      unmangle('certificat de scolaritÃ© pour vos Ã©tudes '),
      'certificat de scolarité pour vos études',
    );
    expect(unmangle('déjà prête'), 'déjà prête');
    expect(unmangle('طلب شهادة مدرسية'), 'طلب شهادة مدرسية');
    expect(
      unmangle('Ã© mais aussi ’'),
      'Ã© mais aussi ’',
    ); // cannot be undone: kept as it came
  });
}
