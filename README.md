# frontend-gtb

De website van 't Goed tussen Beken, in EmberJS. De backend staat in
[app-gtb-website](https://github.com/brechtvdv/app-gtb-website).

## Lokaal werken

    npm install
    npm start            # http://localhost:5173

API-aanroepen gaan naar `http://localhost:8080`. Zet `BACKEND=...` voor een ander adres.

## Inhoud aanpassen

| Wat                                         | Waar                                                  |
| ------------------------------------------- | ----------------------------------------------------- |
| Adres, e-mail, telefoon, prijs, uren        | `app/data/site.js`                                    |
| Foto's                                      | bestand in `public/fotos/`, pad in `app/data/site.js` |
| Teksten op de hoofdpagina                   | `app/templates/index.gjs`                             |
| Privacy                                     | `app/templates/privacy.gjs`                           |
| Nieuws                                      | `/beheer` op de site                                  |
| Geschiedenis, honing, toekomst, in de buurt | databank, zie app-gtb-website                         |

Tekst tussen `[vierkante haken]` is nog in te vullen en wordt op de site gemarkeerd.
`npm run invullen` toont wat er nog openstaat. Schaal foto's vooraf tot ongeveer 2000 pixels breed.

## Testen

    npm test
    npm run lint
