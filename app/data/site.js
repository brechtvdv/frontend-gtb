// Alle vaste gegevens van de gîte op een plek.
// Tekst tussen [vierkante haken] is nog in te vullen en wordt op de site
// zichtbaar gemarkeerd. Zoek met: npm run invullen
export const site = {
  naam: "'t Goed tussen Beken",
  plaats: 'Sint-Goriks-Oudenhove',
  gemeente: 'Zottegem',
  adres: '[straat en nummer], 9620 Sint-Goriks-Oudenhove (Zottegem)',
  email: '', // bv. 'hallo@jouwdomein.be'
  telefoon: '', // bv. '+32 4xx xx xx xx'
  instagram: 'https://www.instagram.com/tgoedtussenbeken/',
  airbnb: 'https://airbnb.be/h/gtb',
  registratie: '[registratienummer Toerisme Vlaanderen]',
  uitbater: '[naam en ondernemingsnummer]',
};

export const praktisch = [
  ['Personen', 'Tot 4 personen'],
  ['Slapen', '1 slaapkamer met [type bed], en een slaapzetel van 1,33 bij 2 m'],
  ['Badkamer', '1 badkamer met [douche of bad], haardroger'],
  ['Koken', 'Keuken met koelkast en [kookplaat, oven, vaatwasser]'],
  ['Met een baby', 'Babybedje aanwezig'],
  ['Wifi en televisie', 'Allebei inbegrepen'],
  ['Parkeren', 'Gratis, op het terrein'],
  ['Aankomst en vertrek', 'Aankomst vanaf [uur], vertrek voor [uur]'],
  ['Huisdieren', '[welkom of niet]'],
  ['Prijs', '[prijs per nacht, minimumverblijf, schoonmaak]'],
];

// Zet een foto in public/fotos/ en vul bestand in, bv. '/fotos/binnenkoer.jpg'.
export const fotos = [
  { bestand: null, alt: 'De binnenkoer van de hoeve', breed: true },
  { bestand: null, alt: 'De leefruimte van de gîte' },
  { bestand: null, alt: 'De slaapkamer' },
];
export const fotoHoning = { bestand: null, alt: 'Potten honing van de hoeve' };
