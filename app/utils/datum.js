// Datums zijn overal 'JJJJ-MM-DD' en worden in UTC gerekend, zodat
// zomer- en winteruur geen dag kunnen verschuiven.
const alsDate = (iso) => new Date(`${iso}T00:00:00Z`);
const alsIso = (d) => d.toISOString().slice(0, 10);
const opmaak = (opties) =>
  new Intl.DateTimeFormat('nl-BE', { timeZone: 'UTC', ...opties });
const LANG = opmaak({ day: 'numeric', month: 'long', year: 'numeric' });
const DAG = opmaak({
  weekday: 'long',
  day: 'numeric',
  month: 'long',
  year: 'numeric',
});
const MAAND = opmaak({ month: 'long', year: 'numeric' });

export const toonDatum = (iso) => (iso ? LANG.format(alsDate(iso)) : '');
export const toonDag = (iso) => DAG.format(alsDate(iso));

export function vandaag() {
  return new Intl.DateTimeFormat('en-CA', {
    timeZone: 'Europe/Brussels',
  }).format(new Date());
}

export function aantalNachten(van, tot) {
  return Math.round((alsDate(tot) - alsDate(van)) / 86400000);
}

// Is de nacht die op deze dag begint bezet?
export function nachtBezet(iso, bezet) {
  return bezet.some((p) => iso >= p.van && iso < p.tot);
}

export function periodeVrij(van, tot, bezet) {
  return !bezet.some((p) => van < p.tot && p.van < tot);
}

// Maandrooster dat op maandag begint; lege vakjes zijn null.
export function maandRooster(startIso, verschuiving) {
  const s = alsDate(startIso);
  const eerste = new Date(
    Date.UTC(s.getUTCFullYear(), s.getUTCMonth() + verschuiving, 1),
  );
  const aantal = new Date(
    Date.UTC(eerste.getUTCFullYear(), eerste.getUTCMonth() + 1, 0),
  ).getUTCDate();
  const leeg = (eerste.getUTCDay() + 6) % 7;
  const dagen = Array(leeg).fill(null);
  for (let i = 1; i <= aantal; i++) {
    dagen.push(
      alsIso(
        new Date(Date.UTC(eerste.getUTCFullYear(), eerste.getUTCMonth(), i)),
      ),
    );
  }
  return { titel: MAAND.format(eerste), dagen };
}
