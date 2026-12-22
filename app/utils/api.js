const JSONAPI = 'application/vnd.api+json';

export async function haal(pad) {
  const antwoord = await fetch(pad, {
    headers: { Accept: JSONAPI },
    signal: AbortSignal.timeout(8000),
  });
  if (!antwoord.ok) throw new Error(`HTTP ${antwoord.status}`);
  const { data } = await antwoord.json();
  return data.map((d) => ({ id: d.id, ...d.attributes }));
}

// Voor routes: een storing in de backend mag de pagina niet breken.
export async function haalVeilig(pad) {
  try {
    return { items: await haal(pad), mislukt: false };
  } catch (e) {
    console.error(`Laden van ${pad} mislukt`, e);
    return { items: [], mislukt: true };
  }
}

export async function verstuurAanvraag(attributes) {
  let antwoord;
  try {
    antwoord = await fetch('/aanvragen', {
      method: 'POST',
      headers: { 'Content-Type': JSONAPI, Accept: JSONAPI },
      body: JSON.stringify({ data: { type: 'aanvragen', attributes } }),
      signal: AbortSignal.timeout(15000),
    });
  } catch {
    throw new Error(
      'Je aanvraag kon niet verstuurd worden. Controleer je verbinding en probeer opnieuw.',
    );
  }
  if (!antwoord.ok) {
    const inhoud = await antwoord.json().catch(() => null);
    throw new Error(
      inhoud?.errors?.[0]?.title ??
        'De server gaf een fout. Probeer het straks opnieuw.',
    );
  }
}
