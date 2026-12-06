const fs = require('node:fs/promises');

function isDate(value) {
  if (typeof value !== 'string' || !/^\d{4}-\d{2}-\d{2}$/.test(value)) return false;
  const date = new Date(value);
  return !Number.isNaN(date.getTime()) && date.toISOString().slice(0, 10) === value;
}

function validateFeed(feed) {
  const tournaments = new Set();
  const writes = [];
  const collections = ['tournaments', 'teams', 'standings', 'matches'];
  for (const collection of collections) {
    const records = feed[collection] ?? [];
    if (!Array.isArray(records)) throw new Error(collection + ' must be an array');
    const ids = new Set();

    for (const record of records) {
      const { id, ...data } = record;
      if (typeof id !== 'string' || !/^[a-zA-Z0-9_-]+$/.test(id) || ids.has(id)) {
        throw new Error('Invalid or duplicate ' + collection + ' ID: ' + id);
      }
      ids.add(id);

      if (collection === 'tournaments') {
        if (!data.name || !Number.isInteger(data.year) ||
            !['LIVE', 'ONGOING', 'UPCOMING', 'COMPLETED'].includes(data.status) ||
            !isDate(data.start_date) || !isDate(data.end_date) ||
            data.start_date > data.end_date ||
            typeof data.source_url !== 'string' || !data.source_url.startsWith('https://')) {
          throw new Error('Invalid tournament metadata: ' + id);
        }
        tournaments.add(id);
      } else if (collection === 'teams') {
        if (!data.team_name || typeof data.source_url !== 'string' ||
            !data.source_url.startsWith('https://') ||
            (data.logo_url && !data.logo_url.startsWith('https://'))) {
          throw new Error('Invalid team metadata: ' + id);
        }
      } else if (!tournaments.has(data.tournament_id)) {
        throw new Error('Include the tournament for ' + collection + '/' + id);
      } else if (collection === 'matches') {
        if (!Number.isInteger(data.match_number) || data.match_number < 1 ||
            !data.map_name || !Number.isFinite(Date.parse(data.start_time)) ||
            typeof data.is_live !== 'boolean') {
          throw new Error('Invalid match: ' + id);
        }
      } else if (!data.team_name || ![
        data.matches_played, data.wwcd_count, data.placement_points, data.kill_points,
      ].every(value => Number.isInteger(value) && value >= 0)) {
        throw new Error('Invalid standing: ' + id);
      } else {
        data.total_points = data.placement_points + data.kill_points;
      }

      writes.push({ collection, id, data });
    }
  }
  if (writes.length === 0 || writes.length > 500) {
    throw new Error('Supply between 1 and 500 records for an atomic Firestore batch');
  }
  return writes;
}

async function main() {
  const [source, ...flags] = process.argv.slice(2);
  if (!source || source === '--help') {
    console.log('Usage: node bgmi_live_sync.js <feed.json | https://feed-url> [--publish]');
    console.log('Feed keys: tournaments, teams, standings, matches. Each record uses its Firestore fields plus id.');
    console.log('Without --publish, validates only. Publishing uses Google Application Default Credentials.');
    return;
  }
  if (flags.length > 1 || (flags.length === 1 && flags[0] !== '--publish')) {
    throw new Error('Unrecognized flag');
  }

  let input;
  if (source.startsWith('https://')) {
    const response = await fetch(source, { signal: AbortSignal.timeout(15000) });
    if (!response.ok) throw new Error('Feed returned HTTP ' + response.status);
    input = await response.text();
  } else {
    input = await fs.readFile(source, 'utf8');
  }

  const writes = validateFeed(JSON.parse(input.replace(/^\uFEFF/, '')));
  if (!flags.includes('--publish')) {
    console.log('Validated ' + writes.length + ' records. Firestore was not changed.');
    return;
  }

  const admin = require('firebase-admin');
  admin.initializeApp({
    credential: admin.credential.applicationDefault(),
    projectId: process.env.GOOGLE_CLOUD_PROJECT,
  });
  const db = admin.firestore();
  const batch = db.batch();
  for (const { collection, id, data } of writes) {
    batch.set(db.collection(collection).doc(id), data, { merge: true });
  }
  await batch.commit();
  console.log('Published ' + writes.length + ' records to Firestore.');
}

main().catch(error => {
  console.error(error.message);
  process.exitCode = 1;
});
