// Run with: node --test tests/parser.test.js
const test = require('node:test'), assert = require('node:assert'), fs = require('node:fs'), path = require('node:path');
const page = fs.readFileSync(path.join(__dirname, '../src/index.html'), 'utf8');
const parse = new Function(page.split('/*PARSER*/')[1].split('/*END*/')[0] + ';return parseLocal')();
const now = new Date(2026, 11, 22, 12, 31); // Tuesday 22 December 2026
const cases = [
  ['Friday 2-3 pm lab review with Sara', { date: '2026-12-25', start: '14:00', end: '15:00', title: 'Lab review with Sara' }],
  ['Tomorrow 10h30 réunion avec Karim à Benguerir', { date: '2026-12-23', start: '10:30', location: 'Benguerir', title: 'Réunion avec Karim' }],
  ['jeudi prochain à 14h rdv dentiste', { date: '2026-12-24', start: '14:00', title: 'Rdv dentiste' }],
  ['15 January at 9 am shift meeting in Building 40 for 2 hours', { date: '2027-01-15', start: '09:00', end: '11:00', location: 'Building 40' }],
  ['call mom 24/12 18:00', { date: '2026-12-24', start: '18:00', end: '19:00' }],
  ['meeting with Sara tomorrow 4 pm https://zoom.us/j/123', { date: '2026-12-23', start: '16:00', link: 'https://zoom.us/j/123' }],
  ['lunch with Omar', { date: '', start: '' }],
];
for (const [note, want] of cases) test(note, () => { const got = parse(note, now); for (const k in want) assert.equal(got[k], want[k], k); });
test('an unclear day offers the other dates', () => {
  const got = parse('next tursay at 2 pm meeting', now);
  assert.equal(got.date, '2026-12-24'); assert.ok(got.alts.includes('2026-12-29'));
});
