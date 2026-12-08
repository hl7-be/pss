// PSA screening demo: serves the test page, proxies /fhir to HAPI (so the browser needs no CORS),
// and loads the computable guideline (SMART Guidelines L3) from the IG build into HAPI:
// the CQL from input/cql and the FHIR artifacts from fsh-generated/resources (run `sushi .` first).
import http from 'node:http';
import { readFile, readdir } from 'node:fs/promises';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const ROOT = path.dirname(fileURLToPath(import.meta.url));
const PUBLIC = path.join(ROOT, 'public');
const IG_DIR = process.env.IG_DIR || path.join(ROOT, '..', '..', 'fsh-generated', 'resources');
const CQL_DIR = process.env.CQL_DIR || path.join(ROOT, '..', '..', 'input', 'cql');
const PORT = Number(process.env.PORT || 4200);
const FHIR = new URL(process.env.FHIR_BASE || 'http://127.0.0.1:8096/fhir');

const TYPES = { '.html': 'text/html', '.js': 'text/javascript', '.css': 'text/css', '.json': 'application/json', '.csv': 'text/csv', '.svg': 'image/svg+xml' };
const ARTIFACTS = [/^Library-PSAScreeningLogic\.json$/, /^PlanDefinition-PSAScreeningRecommendation\.json$/,
  /^ActivityDefinition-PSA.*\.json$/, /^Questionnaire-PSAScreeningRiskFactors\.json$/,
  /^CodeSystem-PSSScreeningCodes\.json$/, /^CodeSystem-PSSPSAScreeningOutcomes\.json$/];

const status = { fhir: false, loaded: false, loadedAt: null, artifacts: [], error: null };

function send(res, code, body, type = 'application/json') {
  res.writeHead(code, { 'Content-Type': `${type}; charset=utf-8`, 'Cache-Control': 'no-store' });
  res.end(typeof body === 'string' || Buffer.isBuffer(body) ? body : JSON.stringify(body));
}

function proxy(req, res) {
  const { origin, referer, ...headers } = req.headers;
  const target = http.request({
    host: FHIR.hostname, port: FHIR.port, method: req.method,
    path: FHIR.pathname + req.url.slice('/fhir'.length),
    headers: { ...headers, host: FHIR.host, connection: 'close' },
  }, (up) => { res.writeHead(up.statusCode, up.headers); up.pipe(res); });
  target.on('error', () => send(res, 502, { error: 'The FHIR server is not reachable yet.' }));
  req.pipe(target);
}

async function fhir(method, p, body) {
  const r = await fetch(FHIR.href.replace(/\/$/, '') + p, {
    method, body: body && JSON.stringify(body),
    headers: { 'Content-Type': 'application/fhir+json', Accept: 'application/fhir+json' },
  });
  const text = await r.text();
  if (!r.ok) throw new Error(`${method} ${p}: HTTP ${r.status} ${text.slice(0, 500)}`);
  return text ? JSON.parse(text) : null;
}

async function loadGuideline() {
  const files = (await readdir(IG_DIR)).filter((f) => ARTIFACTS.some((re) => re.test(f))).sort();
  if (!files.some((f) => f.startsWith('PlanDefinition-'))) throw new Error(`No PSA artifacts in ${IG_DIR}: run "sushi ." in the repository first.`);
  const cql = await readFile(path.join(CQL_DIR, 'PSAScreeningLogic.cql'));
  const entry = [];
  for (const f of files) {
    const r = JSON.parse(await readFile(path.join(IG_DIR, f), 'utf8'));
    if (r.resourceType === 'Library') r.content = [{ contentType: 'text/cql', data: cql.toString('base64') }];
    entry.push({ resource: r, request: { method: 'PUT', url: `${r.resourceType}/${r.id}` } });
  }
  await fhir('POST', '', { resourceType: 'Bundle', type: 'transaction', entry });
  Object.assign(status, { loaded: true, loadedAt: new Date().toISOString(), artifacts: files.map((f) => f.replace(/\.json$/, '')), error: null });
  console.log(`Loaded ${files.length} artifacts into ${FHIR.href}`);
}

async function waitAndLoad() {
  for (;;) {
    try {
      await fhir('GET', '/metadata?_summary=true');
      status.fhir = true;
      await loadGuideline();
      return;
    } catch (e) {
      status.error = status.fhir ? e.message : 'Waiting for the FHIR server to start…';
      await new Promise((r) => setTimeout(r, 4000));
    }
  }
}

http.createServer(async (req, res) => {
  try {
    const url = new URL(req.url, 'http://x');
    if (url.pathname === '/fhir' || url.pathname.startsWith('/fhir/')) return proxy(req, res);
    if (url.pathname === '/api/status') return send(res, 200, status);
    if (url.pathname === '/api/load' && req.method === 'POST') {
      try { await loadGuideline(); return send(res, 200, status); }
      catch (e) { status.error = e.message; return send(res, 500, status); }
    }
    if (url.pathname === '/api/cql') return send(res, 200, await readFile(path.join(CQL_DIR, 'PSAScreeningLogic.cql')), 'text/plain');
    if (url.pathname === '/decision-table.csv') return send(res, 200, await readFile(path.join(ROOT, 'decision-table.csv')), 'text/csv');
    const rel = url.pathname === '/' ? 'index.html' : decodeURIComponent(url.pathname.slice(1));
    const file = path.join(PUBLIC, rel);
    if (!file.startsWith(PUBLIC + path.sep)) return send(res, 403, { error: 'forbidden' });
    return send(res, 200, await readFile(file), TYPES[path.extname(file)] || 'application/octet-stream');
  } catch (e) {
    if (e.code === 'ENOENT') return send(res, 404, { error: 'not found' });
    console.error(e); send(res, 500, { error: e.message });
  }
}).listen(PORT, process.env.HOST || '127.0.0.1', () => {
  console.log(`PSA screening demo: http://localhost:${PORT}  (FHIR: ${FHIR.href})`);
  waitAndLoad();
});
