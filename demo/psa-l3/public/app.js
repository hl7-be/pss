// Test page for the PSA screening guideline: builds the patient data, stores it on HAPI,
// calls PlanDefinition/$r5.apply and Library/$evaluate, and handles the risk factor questionnaire.
const PSS = 'https://www.ehealth.fgov.be/standards/fhir/pss';
const SCREENING = `${PSS}/CodeSystem/PSSScreeningCodes`;
const OUTCOMES = `${PSS}/CodeSystem/PSSPSAScreeningOutcomes`;
const AGE_URL = `${PSS}/StructureDefinition/PSSRelevantAge`;

const PRESETS = [
  { id: 'S1', label: 'S1 · man 55, average risk', gender: 'male', age: 55, risk: [] },
  { id: 'S2', label: 'S2 · man 54, father < 60, PSA 2022', gender: 'male', age: 54, psa: '2022-03-15', risk: ['fdr_pca_dx_lt60'] },
  { id: 'S3', label: 'S3 · man 45, average risk', gender: 'male', age: 45, risk: [] },
  { id: 'S4', label: 'S4 · man 69, PSA 2025', gender: 'male', age: 69, psa: '2025-06-10', risk: [] },
  { id: 'S5', label: 'S5 · man 58, BRCA2, PSA 2025', gender: 'male', age: 58, psa: '2025-06-10', risk: ['brca2_carrier'] },
  { id: 'S6', label: 'S6 · man 62, prostate cancer', gender: 'male', age: 62, tumour: true, risk: [] },
  { id: 'S7', label: 'S7 · man 70', gender: 'male', age: 70, risk: [] },
  { id: 'S8', label: 'S8 · woman 60', gender: 'female', age: 60, risk: [] },
  { id: 'S9', label: 'S9 · man 60, risk not recorded', gender: 'male', age: 60, risk: null },
];

const $ = (s, el = document) => el.querySelector(s);
const esc = (s) => String(s ?? '').replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
let outcomes = {};     // code -> { display, definition, type }
let table = [];        // rows of the L2 decision table
let current = null;    // { pid, input, data }: data is the Bundle sent in $apply
const knowledge = {};  // the CQL and PlanDefinition, shown in the sequence

// ---------- FHIR calls, with a visible log ----------

async function fhir(method, path, body, note) {
  const t0 = performance.now();
  const r = await fetch('/fhir' + path, {
    method, body: body && JSON.stringify(body),
    headers: { 'Content-Type': 'application/fhir+json', Accept: 'application/fhir+json' },
  });
  const text = await r.text();
  const json = text ? JSON.parse(text) : null;
  logCall(method, path, r.status, Math.round(performance.now() - t0), body, json, note);
  if (!r.ok) throw new Error(`${method} ${path}: HTTP ${r.status}\n${(json?.issue || []).map((i) => i.diagnostics).join('\n')}`);
  return json;
}

function logCall(method, path, code, ms, request, response, note) {
  const li = document.createElement('li');
  li.innerHTML = `<details><summary><span class="m ${method}">${method}</span> <code>${esc(decodeURIComponent(path))}</code>
    <span class="code c${String(code)[0]}">${code}</span> <span class="muted">${ms} ms</span>${note ? ` <span class="note">${esc(note)}</span>` : ''}</summary>
    ${request ? `<h4>Request</h4><pre>${esc(JSON.stringify(request, null, 2))}</pre>` : ''}
    <h4>Response</h4><pre>${esc(JSON.stringify(response, null, 2))}</pre></details>`;
  $('#calls').prepend(li);
}

// ---------- Sequence diagram ----------
// Lanes: EHR (this page), PSS ($apply), CQL engine, knowledge artifacts. The EHR sends the patient's data
// in the $apply call (data parameter): nothing about the patient is stored on the server. The steps inside
// the server are drawn dashed, with the values from Library/$evaluate.

const LANES = { ehr: 0, pss: 1, cql: 2, kb: 3 };
const OUTCOME_EXPRESSIONS = ['RISK_ASSESSMENT_NEEDED', 'A_DEFER_MON', 'A_OFFER_HR', 'A_NOT_INDICATED', 'A_OFFER_GEN'];
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
const delay = () => ($('#slow').checked ? 1500 : 700);
let script = [];
let replaying = false;

function seqReset() {
  script = [];
  $('#steps').innerHTML = '';
  $('#payload').hidden = true;
  $('#replay').disabled = true;
}

async function step(from, to, label, payload, opts = {}) {
  const s = { from, to, label, payload, ...opts };
  script.push(s);
  await draw(s);
}

async function note(text) {
  const s = { note: text };
  script.push(s);
  await draw(s);
}

async function draw(s) {
  const row = document.createElement('div');
  if (s.note) {
    row.className = 'step note-row';
    row.innerHTML = `<span>${esc(s.note)}</span>`;
    $('#steps').append(row);
    await sleep(delay() / 2);
    return;
  }
  const a = LANES[s.from], b = LANES[s.to];
  const lo = Math.min(a, b), hi = Math.max(a, b);
  row.className = `step ${a < b ? 'right' : 'left'}${s.reply ? ' reply' : ''}${s.internal ? ' internal' : ''}`;
  row.style.setProperty('--dur', `${Math.round(delay() * 0.6)}ms`);
  row.innerHTML = `<div class="arrow" style="left:${(lo + 0.5) * 25}%;width:${(hi - lo) * 25}%">
    <span class="label">${esc(s.label)}</span><span class="line"></span></div>`;
  row.title = s.internal ? 'Inside the server (illustrative; values from Library/$evaluate). Click for the payload.' : 'Click for the payload';
  row.addEventListener('click', () => showPayload(s, row));
  $('#steps').append(row);
  row.scrollIntoView({ block: 'nearest', behavior: 'smooth' });
  showPayload(s, row);
  await sleep(delay());
}

function showPayload(s, row) {
  document.querySelectorAll('.step.sel').forEach((r) => r.classList.remove('sel'));
  row.classList.add('sel');
  const p = $('#payload');
  p.hidden = false;
  const names = ['EHR', 'PSS', 'CQL engine', 'Knowledge artifacts'];
  p.querySelector('.payload-title').innerHTML = `<b>${names[LANES[s.from]]} → ${names[LANES[s.to]]}</b> · ${esc(s.label)}`;
  p.querySelector('pre').textContent = typeof s.payload === 'string' ? s.payload : JSON.stringify(s.payload, null, 2);
}

async function replay() {
  if (replaying || !script.length) return;
  replaying = true; $('#replay').disabled = true;
  $('#steps').innerHTML = '';
  for (const s of script) await draw(s);
  replaying = false; $('#replay').disabled = false;
}

// Animate a call: the request arrow, the call itself, the reply arrow.
async function exchange(from, to, label, method, path, body, replyLabel, note) {
  await step(from, to, label, body ?? `${method} ${path}`);
  const json = await fhir(method, path, body, note);
  await step(to, from, typeof replyLabel === 'function' ? replyLabel(json) : replyLabel, json, { reply: true });
  return json;
}

async function applyFlow() {
  const params = applyParameters();
  const n = current.data.entry.length;
  await step('ehr', 'pss', `POST PlanDefinition/PSAScreeningRecommendation/$apply · subject + data (${n} resources)`, params);
  const [applied, evaluated] = await Promise.all([
    fhir('POST', '/PlanDefinition/PSAScreeningRecommendation/$r5.apply', params, 'apply the guideline'),
    fhir('POST', '/Library/PSAScreeningLogic/$evaluate', params, 'trace: evaluate every CQL expression'),
  ]);
  const byName = {};
  for (const p of evaluated.parameter) byName[p.name] ??= p;
  await step('pss', 'kb', 'read PlanDefinition PSAScreeningRecommendation + Library PSAScreeningLogic', [
    `${PSS}/PlanDefinition/PSAScreeningRecommendation`, `${PSS}/Library/PSAScreeningLogic`].join('\n'), { internal: true });
  await step('kb', 'pss', `PlanDefinition (${OUTCOME_EXPRESSIONS.length} actions) + CQL`, knowledge.cql || knowledge.planDefinition, { internal: true, reply: true });
  await step('pss', 'cql', `evaluate the conditions on the data of the request`, {
    expressions: OUTCOME_EXPRESSIONS, parameters: { 'Reference Date': current.input.refDate },
    data: current.data.entry.map((e) => `${e.resource.resourceType}/${e.resource.id}`),
  }, { internal: true });
  const results = Object.fromEntries(OUTCOME_EXPRESSIONS.map((e) => [e, value(byName[e])]));
  const hit = OUTCOME_EXPRESSIONS.filter((e) => results[e] === 'true');
  await step('cql', 'pss', hit.length ? `${hit.join(', ')} = true` : 'all conditions false', results, { internal: true, reply: true });
  const bundle = applied.parameter[0].resource;
  const [group, ...rest] = bundle.entry.map((e) => e.resource);
  const definitions = rest.flatMap((r) => r.instantiatesCanonical || (r.resourceType === 'Questionnaire' ? [r.url] : []));
  if (definitions.length) {
    await step('pss', 'kb', `read ${definitions.map((d) => d.split('/').slice(-2).join('/')).join(', ')}`, definitions.join('\n'), { internal: true });
    await step('kb', 'pss', `definition → ${rest.map((r) => r.resourceType).join(' + ')}`, rest, { internal: true, reply: true });
  }
  const what = rest.map((r) => r.resourceType).join(' + ');
  await step('pss', 'ehr', `RequestGroup ${outcomeOf(group)}${what ? ' + ' + what : ' (no action)'}`, bundle, { reply: true });
  return { bundle, evaluated };
}

// ---------- Form ----------

function readForm() {
  const f = $('#form');
  const risk = f.risk.value === 'recorded' ? [...f.querySelectorAll('[name=factor]:checked')].map((c) => c.value) : null;
  return {
    gender: f.gender.value, age: Number(f.age.value), tumour: f.tumour.checked,
    psa: f.psa.value === 'date' ? f.psaDate.value : null, risk, refDate: f.refDate.value,
  };
}

function setForm(p) {
  const f = $('#form');
  f.gender.value = p.gender; f.age.value = p.age; f.tumour.checked = !!p.tumour;
  f.psa.value = p.psa ? 'date' : 'none'; if (p.psa) f.psaDate.value = p.psa;
  f.risk.value = p.risk ? 'recorded' : 'none-recorded';
  f.querySelectorAll('[name=factor]').forEach((c) => { c.checked = !!p.risk?.includes(c.value); });
  syncFactors();
}

function syncFactors() {
  const off = $('#form').risk.value !== 'recorded';
  document.querySelectorAll('[name=factor]').forEach((c) => { c.disabled = off; });
}

function riskObservation(pid, n, code) {
  return {
    resourceType: 'Observation', id: `${pid}-risk-${n}`, status: 'final',
    category: [{ coding: [{ system: 'http://terminology.hl7.org/CodeSystem/observation-category', code: 'survey' }] }],
    code: { coding: [{ system: SCREENING, code: 'psa-risk-factors' }] },
    subject: { reference: `Patient/${pid}` }, effectiveDateTime: $('#form').refDate.value,
    valueCodeableConcept: { coding: [{ system: SCREENING, code }] },
  };
}

function resourcesFor(pid, i) {
  const subject = { reference: `Patient/${pid}` };
  const rs = [{
    resourceType: 'Patient', id: pid, gender: i.gender,
    extension: [{ url: AGE_URL, valueAge: { value: i.age, unit: 'years', system: 'http://unitsofmeasure.org', code: 'a' } }],
  }];
  if (i.tumour) rs.push({
    resourceType: 'Condition', id: `${pid}-tumour`, subject,
    clinicalStatus: { coding: [{ system: 'http://terminology.hl7.org/CodeSystem/condition-clinical', code: 'active' }] },
    code: { coding: [{ system: 'http://snomed.info/sct', code: '399068003', display: 'Malignant tumor of prostate' }] },
  });
  if (i.psa) rs.push({
    resourceType: 'Observation', id: `${pid}-psa`, status: 'final', subject, effectiveDateTime: i.psa,
    code: { coding: [{ system: 'http://loinc.org', code: '2857-1', display: 'Prostate specific Ag [Mass/volume] in Serum or Plasma' }] },
    valueQuantity: { value: 1.1, unit: 'ng/mL', system: 'http://unitsofmeasure.org', code: 'ng/mL' },
  });
  if (i.risk) (i.risk.length ? i.risk : ['no_pca_risk_factors']).forEach((c, n) => rs.push(riskObservation(pid, n, c)));
  return rs;
}

// ---------- Ask PSS ----------

async function ask(e) {
  e?.preventDefault();
  const input = readForm();
  const pid = `ui-${Date.now().toString(36)}`;
  const data = {
    resourceType: 'Bundle', type: 'collection', timestamp: `${input.refDate}T09:00:00+01:00`,
    entry: resourcesFor(pid, input).map((r) => ({ fullUrl: `${r.resourceType}/${r.id}`, resource: r })),
  };
  current = { pid, input, data };
  busy(true);
  seqReset();
  try { await applyAndShow(); } catch (err) { showError(err); } finally { busy(false); }
}

// The data travels in the call; useServerData=false: PSS uses only what the EHR sends.
function applyParameters() {
  return {
    resourceType: 'Parameters', parameter: [
      { name: 'subject', valueString: `Patient/${current.pid}` },
      { name: 'data', resource: current.data },
      { name: 'useServerData', valueBoolean: false },
      { name: 'parameters', resource: { resourceType: 'Parameters', parameter: [{ name: 'Reference Date', valueDate: current.input.refDate }] } },
    ],
  };
}

async function applyAndShow(round = 1) {
  const { bundle, evaluated } = await applyFlow();
  showAdvice(bundle, round);
  showTrace(evaluated);
  $('#replay').disabled = false;
}

// ---------- Results ----------

function outcomeOf(group) {
  for (const a of group.action || []) for (const c of a.code?.[0]?.coding || []) {
    if (c.system === OUTCOMES) return c.code;
    if (c.code === 'psa-risk-factors') return 'RISK_ASSESSMENT_NEEDED';
  }
  return 'NOT_TRIGGERED';
}

function showAdvice(bundle, round) {
  const [group, ...rest] = bundle.entry.map((e) => e.resource);
  const code = outcomeOf(group);
  const o = outcomes[code] || {};
  const type = code === 'RISK_ASSESSMENT_NEEDED' ? 'QUESTION' : o.type || '';
  const items = rest.filter((r) => r.resourceType !== 'Questionnaire').map((r) => {
    if (r.resourceType === 'ServiceRequest') return `<li><b>ServiceRequest</b> (intent ${esc(r.intent)}): ${esc(r.code?.coding?.[0]?.display)}</li>`;
    if (r.resourceType === 'CommunicationRequest') return `<li><b>CommunicationRequest</b>: ${esc(r.payload?.[0]?.contentString)}</li>`;
    return `<li>${esc(r.resourceType)}/${esc(r.id)}</li>`;
  }).join('');
  const q = rest.find((r) => r.resourceType === 'Questionnaire');
  $('#advice').innerHTML = `<h2>Advice${round > 1 ? ' <span class="muted">after the questionnaire</span>' : ''}</h2>
    <div class="outcome t-${esc(type)}"><span class="badge">${esc(code)}</span>
      <div><b>${esc(code === 'RISK_ASSESSMENT_NEEDED' ? 'PSS needs the GP\'s risk factor assessment' : o.display || '')}</b>
      <div class="muted">${esc(code === 'RISK_ASSESSMENT_NEEDED' ? 'Not in the decision table: N3 cannot be decided. The PlanDefinition proposes the questionnaire PSAScreeningRiskFactors.' : o.definition || '')}</div></div>
      <span class="type">${esc(type)}</span></div>
    ${items ? `<h3>Proposed in the RequestGroup</h3><ul>${items}</ul>` : code === 'NOT_TRIGGERED' ? '<p class="muted">The RequestGroup has no action: no PSA advice.</p>' : ''}
    ${q ? questionnaireForm(q) : ''}`;
  if (q) $('#qform').addEventListener('submit', (e) => answer(e, q));
}

function questionnaireForm(q) {
  const item = q.item[0];
  return `<form id="qform" class="questionnaire"><h3>${esc(q.title)}</h3><p>${esc(item.text)}</p>
    ${item.answerOption.map((a) => `<label><input type="checkbox" value="${esc(a.valueCoding.code)}"> ${esc(a.valueCoding.display)}</label>`).join('')}
    <button class="primary">Send the answer to PSS</button>
    <p class="muted">The EHR turns the QuestionnaireResponse into Observations with <code>$extract</code>, adds them to the data, and asks PSS again. Nothing is stored on the server.</p></form>`;
}

async function answer(e, q) {
  e.preventDefault();
  const codes = [...$('#qform').querySelectorAll('input:checked')].map((c) => c.value);
  if (!codes.length) return alert('Tick at least one answer (or "No prostate cancer risk factors").');
  const { pid } = current;
  busy(true);
  try {
    const qr = {
      resourceType: 'QuestionnaireResponse', id: `${pid}-qr`, questionnaire: q.url, status: 'completed',
      subject: { reference: `Patient/${pid}` }, authored: new Date().toISOString(),
      item: [{ linkId: q.item[0].linkId, answer: codes.map((code) => ({ valueCoding: { system: SCREENING, code } })) }],
    };
    $('#replay').disabled = true;
    await note('The GP answers the questionnaire');
    const extracted = await exchange('ehr', 'pss', 'POST QuestionnaireResponse/$extract · the answer', 'POST', '/QuestionnaireResponse/$extract',
      { resourceType: 'Parameters', parameter: [{ name: 'questionnaire-response', resource: qr }] },
      (j) => `${j.entry.length} Observation(s) psa-risk-factors`, 'SDC extraction (nothing stored)');
    extracted.entry.forEach((e, n) => {
      const o = e.resource;
      o.id = `${pid}-answer-${n}`;
      current.data.entry.push({ fullUrl: `Observation/${o.id}`, resource: o });
    });
    await note(`The EHR adds the ${extracted.entry.length} Observation(s) to the data and asks PSS again`);
    current.input.risk = codes.filter((c) => c !== 'no_pca_risk_factors');
    await applyAndShow(2);
  } catch (err) { showError(err); } finally { busy(false); }
}

const TRACE = [
  ['N1', 'Is Male', 'Man'], ['N1', 'Age In Years', 'Age in years'], ['N1', 'Has Prostate Tumour', 'Prostate tumour on file'],
  ['N1', 'In Trigger Population', 'Start trigger: man, 45-69, no prostate tumour'],
  ['N2', 'Most Recent PSA Date', 'Most recent PSA result'], ['N2', 'Has Recent PSA', 'PSA in the last 2 years'],
  ['N3', 'Risk Assessed', 'Risk factor assessment on file'], ['N3', 'Has Elevated Risk', 'Elevated risk'],
  ['', 'Outcome', 'Outcome'], ['', 'Decision Path', 'Decision path'],
];

function value(p) {
  if (!p) return '—';
  for (const k of ['valueBoolean', 'valueInteger', 'valueString', 'valueDate', 'valueDecimal']) if (k in p) return String(p[k]);
  return p._valueBoolean ? 'empty' : '…';
}

function showTrace(evaluated) {
  const byName = Object.fromEntries(evaluated.parameter.map((p) => [p.name, p]));
  const rows = TRACE.map(([node, name, label]) => {
    const v = value(byName[name]);
    return `<tr><td class="node">${node}</td><td>${esc(label)}<br><code>${esc(name)}</code></td><td class="v v-${esc(v)}">${esc(v)}</td></tr>`;
  }).join('');
  const rule = matchingRule(current.input);
  const got = value(byName.Outcome);
  const check = rule
    ? `<p class="${rule.outcome === got ? 'ok' : 'bad'}">Decision table rule <b>${esc(rule.rule)}</b> (${esc(rule.male)} · ${esc(rule.age_band)} · tumour ${esc(rule.prostate_tumour)} · ${esc(rule.psa_result)} · elevated risk ${esc(rule.elevated_risk)}) gives <b>${esc(rule.outcome)}</b> ${rule.outcome === got ? '✓ same as the CQL' : '✗ the CQL gives ' + esc(got)}</p>`
    : '<p class="muted">No decision table rule: the risk factor assessment is not recorded, which the L2 table does not cover.</p>';
  $('#trace').innerHTML = `<h2>Why: decision trace</h2>${check}<table><thead><tr><th>Node</th><th>CQL expression</th><th>Value</th></tr></thead><tbody>${rows}</tbody></table>`;
}

function band(age) { return age < 45 ? '<45' : age <= 54 ? '45-54' : age <= 69 ? '55-69' : '>=70'; }

function matchingRule(i) {
  if (!i.risk) return null;
  const ref = new Date(i.refDate); const limit = new Date(ref); limit.setFullYear(ref.getFullYear() - 2);
  const psa = !i.psa ? 'Not on file' : new Date(i.psa) > limit ? 'On file (recent)' : 'On file (not recent)';
  return table.find((r) => r.male === (i.gender === 'male' ? 'Yes' : 'No') && r.age_band === band(i.age)
    && r.prostate_tumour === (i.tumour ? 'Yes' : 'No') && r.psa_result === psa && r.elevated_risk === (i.risk.length ? 'Yes' : 'No'));
}

// ---------- Status and start-up ----------

function showError(err) {
  $('#advice').innerHTML = `<h2>Advice</h2><pre class="error">${esc(err.message)}</pre>`;
}

function busy(on) {
  $('#ask').disabled = on; $('#ask').textContent = on ? 'Asking PSS…' : 'Ask PSS for advice';
}

async function refreshStatus() {
  const s = await (await fetch('/api/status')).json();
  const el = $('#status');
  el.className = 'pill ' + (s.loaded ? 'ok' : 'wait');
  el.textContent = s.loaded ? `Guideline loaded ${new Date(s.loadedAt).toLocaleTimeString()}` : s.error || 'Starting…';
  el.title = s.loaded ? s.artifacts.join('\n') : s.error || '';
  if (s.loaded && !Object.keys(outcomes).length) await loadOutcomes();
  return s;
}

async function loadKnowledge() {
  knowledge.cql = await (await fetch('/api/cql')).text();
}

async function loadOutcomes() {
  await loadKnowledge();
  const cs = await fhir('GET', '/CodeSystem/PSSPSAScreeningOutcomes', null, 'outcome labels');
  for (const c of cs.concept) outcomes[c.code] = {
    display: c.display, definition: c.definition,
    type: c.property?.find((p) => p.code === 'outcomeType')?.valueCode,
  };
}

async function loadTable() {
  const [head, ...lines] = (await (await fetch('/decision-table.csv')).text()).trim().split(/\r?\n/);
  const keys = head.split(',');
  table = lines.map((l) => Object.fromEntries(l.split(',').map((v, n) => [keys[n], v])));
}

$('#presets').innerHTML = PRESETS.map((p) => `<button type="button" data-id="${p.id}">${esc(p.label)}</button>`).join('');
$('#presets').addEventListener('click', (e) => {
  const p = PRESETS.find((x) => x.id === e.target.dataset.id);
  if (!p) return;
  document.querySelectorAll('#presets button').forEach((b) => b.classList.toggle('on', b === e.target));
  setForm(p);   // fills the form only: PSS is asked when the button is clicked
});
$('#replay').addEventListener('click', replay);
$('#form').addEventListener('submit', ask);
$('#form').addEventListener('change', syncFactors);
$('#reload').addEventListener('click', async () => {
  $('#status').textContent = 'Reloading…';
  await fetch('/api/load', { method: 'POST' });
  outcomes = {};
  await refreshStatus();
});

loadTable();
syncFactors();
(async function poll() {
  const s = await refreshStatus().catch(() => ({}));
  if (!s.loaded) setTimeout(poll, 3000);
})();
