# Werkafspraken voor AI-agents

Codex leest dit bestand rechtstreeks, Claude Code via `CLAUDE.md`. De technische keuzes van de docent staan in `README.md`: volg die. Wil je ervan afwijken, leg dan eerst uit waarom en vraag akkoord.

## De gebruiker

- Student, geen programmeur. Antwoord in het Nederlands, kort en in gewone taal.
- Leg een vakterm uit de eerste keer dat je hem gebruikt.

## Werkwijze

- Begin een grotere taak met een plan van hoogstens tien stappen en wacht op akkoord.
- Werk in kleine stappen. Vraag akkoord voor je een pakket of een externe dienst toevoegt.
- Logo, transparant logo en favicon staan in `public/brand`.
- Zeg pas dat iets klaar is als `npm run build` slaagt en de pagina werkt op `http://localhost:3000`.
- Commit en push alleen als de gebruiker erom vraagt.

## Geheimen

- Zet nooit API-keys, wachtwoorden of tokens in code, in Git of in het logboek. Lokaal horen ze in `.env`, online in de environment variables van Vercel.
- Controleer voor elke commit dat er geen `.env`-bestand meegaat.

## Keystatic

- Lokaal: `storage: { kind: 'local' }`, zonder login. Online: GitHub-modus met een eigen GitHub App, zoals `README.md` beschrijft.
- Voorzie een eenvoudige manier om de site lokaal tijdelijk in GitHub-modus te starten. Die is nodig om de GitHub App aan te maken.

## Logboek

De gebruiker moet voor school een logboek bijhouden in `LOGBOEK.md`. Voeg na elke taak één rij toe aan de tabel: de datum, de stap, de prompt van de gebruiker letterlijk, wat je deed, en de fouten die opdoken met hun oplossing.
