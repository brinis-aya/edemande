// Live check of firestore.rules against the real project, signing in as the
// demo accounts. Usage: node tool/rules_check.mjs <webApiKey> <projectId>
// Creates test requests in edemande_requests and leaves them (they show as demo data).
const key = process.argv[2];
const project = process.argv[3];
const P = `https://firestore.googleapis.com/v1/projects/${project}/databases/(default)/documents`;
const pw = 'edemande2026';

async function token(email) {
  const r = await fetch(`https://identitytoolkit.googleapis.com/v1/accounts:signInWithPassword?key=${key}`, {
    method: 'POST', headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ email, password: pw, returnSecureToken: true }),
  });
  const j = await r.json();
  return { tok: j.idToken, uid: j.localId };
}
const str = (s) => ({ stringValue: s });
// Firestore REST commit, so server timestamps (request.time) can be used.
async function commit(tok, writes) {
  const r = await fetch(`${P}:commit`, {
    method: 'POST', headers: { Authorization: `Bearer ${tok}`, 'Content-Type': 'application/json' },
    body: JSON.stringify({ writes }),
  });
  return r.status;
}
const name = (id) => `projects/${project}/databases/(default)/documents/edemande_requests/${id}`;
const stamps = (...f) => f.map((fieldPath) => ({ fieldPath, setToServerValue: 'REQUEST_TIME' }));
const create = (tok, id, uid, extra = {}) => commit(tok, [{
  update: { name: name(id), fields: { studentUid: str(uid), studentName: str('Étudiant Démo'),
    type: str('releveNotes'), motif: str('Candidature master'), stage: str('assistante'), ...extra } },
  currentDocument: { exists: false }, updateTransforms: stamps('createdAt', 'updatedAt'),
}]);
// `dates` are extra fields set to the server time; `more` are extra writes in the same commit.
const setStage = (tok, id, fields, mask, dates = [], more = []) => commit(tok, [{
  update: { name: name(id), fields }, updateMask: { fieldPaths: mask }, updateTransforms: stamps('updatedAt', ...dates),
}, ...more]);
const get = async (tok, id) => (await fetch(`${P}/edemande_requests/${id}`, { headers: { Authorization: `Bearer ${tok}` } })).status;
const record = (id, studentName = 'Étudiant Démo') => ({
  update: { name: `projects/${project}/databases/(default)/documents/edemande_verify/${id}`,
    fields: { type: str('releveNotes'), studentName: str(studentName) } },
  currentDocument: { exists: false }, updateTransforms: stamps('signedAt'),
});
const anon = async (path) => (await fetch(`${P}/${path}?key=${key}`)).status;

let fails = 0;
const expect = (label, got, want) => {
  const ok = got === want; if (!ok) fails++;
  console.log(`${ok ? 'PASS' : 'FAIL'}  ${label}: ${got}${ok ? '' : ` (want ${want})`}`);
};

const stu = await token('etudiant@univ.dz');
const asst = await token('assistante@univ.dz');
const chef = await token('chef@univ.dz');
const doyen = await token('doyen@univ.dz');
const id = 'check' + Date.now();

expect('student creates own request', await create(stu.tok, id, stu.uid), 200);
expect('student cannot create for someone else', await create(stu.tok, id + 'x', 'other-uid'), 403);
expect('student cannot skip to stage ready', await create(stu.tok, id + 'y', stu.uid, { stage: str('ready') }), 403);
expect('staff cannot create requests', await create(asst.tok, id + 'z', asst.uid), 403);
expect('student reads own request', await get(stu.tok, id), 200);
expect('student cannot forward', await setStage(stu.tok, id, { stage: str('chefService') }, ['stage']), 403);
expect('chef cannot act at assistant stage', await setStage(chef.tok, id, { stage: str('viceDoyen') }, ['stage']), 403);
expect('assistant cannot jump two stages', await setStage(asst.tok, id, { stage: str('viceDoyen') }, ['stage']), 403);
expect('assistant cannot stamp another step', await setStage(asst.tok, id, { stage: str('chefService') }, ['stage'], ['signedAt']), 403);
expect('assistant forwards with its date', await setStage(asst.tok, id, { stage: str('chefService') }, ['stage'], ['checkedAt']), 200);
expect('chef cannot reject without reason', await setStage(chef.tok, id,
  { stage: str('rejected'), rejectedBy: str('chefService'), rejectReason: str('') }, ['stage', 'rejectedBy', 'rejectReason']), 403);
expect('chef forwards with its date', await setStage(chef.tok, id, { stage: str('viceDoyen') }, ['stage'], ['validatedAt']), 200);
expect('student cannot publish a record', await commit(stu.tok, [record(id)]), 403);
expect('vice-dean cannot sign without the public record', await setStage(doyen.tok, id, { stage: str('ready') }, ['stage'], ['signedAt']), 403);
expect('record must copy the request', await setStage(doyen.tok, id, { stage: str('ready') }, ['stage'], ['signedAt'], [record(id, 'Someone Else')]), 403);
expect('vice-dean signs and publishes the record', await setStage(doyen.tok, id, { stage: str('ready') }, ['stage'], ['signedAt'], [record(id)]), 200);
expect('anyone reads a record by its id', await anon(`edemande_verify/${id}`), 200);
expect('nobody lists the records', await anon('edemande_verify'), 403);
expect('records cannot be rewritten', await commit(doyen.tok, [{ ...record(id), currentDocument: { exists: true } }]), 403);
expect('nobody can change a finished request', await setStage(doyen.tok, id, { stage: str('rejected') }, ['stage']), 403);

const id2 = id + 'r';
expect('student creates second request', await create(stu.tok, id2, stu.uid), 200);
expect('no record for a request that is not being signed', await commit(doyen.tok, [record(id2)]), 403);
expect('assistant rejects with reason', await setStage(asst.tok, id2,
  { stage: str('rejected'), rejectedBy: str('assistante'), rejectReason: str('Pièce justificative manquante') },
  ['stage', 'rejectedBy', 'rejectReason']), 200);

process.exit(fails ? 1 : 0);
