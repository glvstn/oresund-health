// Laddar upp data/current.json till Vercel Blob, med vinden (data/vind.json) inbakad som fältet "vind".
// Klorofyll, klarhet och prognos laddas bara upp när de hämtats i denna körning: ange dem som argument,
// till exempel `node scripts/upload_blob.mjs klorofyll.json prognos.json`. Varje uppladdning är en avancerad
// operation, och gratisnivån räcker till 2 000 i månaden (se docs/beslut.md). Kräver BLOB_READ_WRITE_TOKEN.
// Används av .github/workflows/refresh.yml. Token ger bara åtkomst till Blob-storen.
import { access, readFile } from 'node:fs/promises';
import { put } from '@vercel/blob';

const ALLOWED = ['klorofyll.json', 'klarhet.json', 'prognos.json'];
const path = (name) => new URL(`../data/${name}`, import.meta.url);
const exists = (name) => access(path(name)).then(() => true, () => false);

async function upload(name, body) {
  const blob = await put(`oresund/${name}`, body, {
    access: 'public',
    addRandomSuffix: false,
    allowOverwrite: true,
    cacheControlMaxAge: 300,
    contentType: 'application/json',
  });
  console.log(`Uppladdad: ${blob.url}`);
}

const current = JSON.parse(await readFile(path('current.json')));
if (await exists('vind.json')) current.vind = JSON.parse(await readFile(path('vind.json')));
else console.log('Ingen vind i denna körning');
await upload('current.json', JSON.stringify(current));

for (const name of process.argv.slice(2)) {
  if (!ALLOWED.includes(name)) throw new Error(`Okänd fil: ${name}`);
  if (!(await exists(name))) { console.log(`Hoppar över ${name}, filen finns inte`); continue; }
  const body = await readFile(path(name));
  JSON.parse(body); // avbryt hellre än att ladda upp trasig JSON
  await upload(name, body);
}
