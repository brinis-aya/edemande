import 'package:edemande/Data/demandes.dart';
import 'package:flutter_test/flutter_test.dart';

// Firebase itself is not unit-tested here; these cover the workflow logic the
// UI and firestore.rules both rely on.
Demande _d(String id, Stage s, {Role? by, int days = 0}) => Demande(
  id: id,
  studentUid: 'u1',
  studentName: 'Test',
  type: RequestType.scolarite,
  motif: '',
  createdAt: DateTime(2026, 1, 1 + days),
  stage: s,
  rejectedBy: by,
);

void main() {
  test('stages advance assistante → chef → vice-doyen → ready', () {
    expect(nextStage(Stage.assistante), Stage.chefService);
    expect(nextStage(Stage.chefService), Stage.viceDoyen);
    expect(nextStage(Stage.viceDoyen), Stage.ready);
    expect(() => nextStage(Stage.ready), throwsA(isA<AssertionError>()));
  });

  test('staff role names match their stage names (used by firestore.rules)', () {
    for (final r in staffEmails.values) {
      expect(r.stage!.name, r.name);
    }
  });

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
    expect(handledBy(all, Role.assistante).map((d) => d.id).toSet(), {'c', 'e'});
    expect(handledBy(all, Role.chefService).map((d) => d.id).toSet(), {'c', 'd', 'e'});
    expect(handledBy(all, Role.viceDoyen).map((d) => d.id), ['e']);
  });

  test('short reference is the first 6 characters, upper-cased', () {
    expect(_d('abc123xyz', Stage.ready).ref, 'ABC123');
  });
}
