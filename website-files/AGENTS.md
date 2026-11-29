# Werkafspraken voor AI-agents

Codex leest dit bestand rechtstreeks, Claude Code via `CLAUDE.md`. De technische keuzes van de docent staan in `README.md`: volg die. Wil je ervan afwijken, leg dan eerst uit waarom en vraag akkoord.

## De gebruiker

- Student, geen programmeur. Antwoord in het Nederlands, kort en in gewone taal.
- Leg een vakterm uit de eerste keer dat je hem gebruikt.

## Werkwijze

- Begin een grotere taak met een plan van hoogstens tien stappen en wacht op akkoord.
- Werk in kleine stappen. Vraag akkoord voor je een pakket of een externe dienst toevoegt.
- Zeg pas dat iets klaar is als `npm run build` slaagt en de pagina werkt op `http://localhost:3000`.
- Commit en push alleen als de gebruiker erom vraagt.

## Merk

- De merkkeuzes staan in `docs/merk.md`: naam, slogan, onderwerp, doelpubliek, rubrieken, kleuren, fonts en sfeer. Logo's en favicon staan in `public/brand`.
- Lees `docs/merk.md` en bekijk `public/brand` aan het begin van elke taak opnieuw. Ga niet uit van wat je eerder zag: de gebruiker kan intussen bestanden toegevoegd hebben.
- Vraag niet naar wat daar al staat. Ontbreekt er iets, vraag dan alleen dat en zet het antwoord in `docs/merk.md`.

## Mappenstructuur

Houd je aan deze indeling. Maak geen andere mappen en geen losse bestanden in de hoofdmap zonder akkoord.

| Plaats | Wat er komt |
| --- | --- |
| hoofdmap | Alleen `README.md`, `AGENTS.md`, `CLAUDE.md` en configuratie, zoals `package.json`, `next.config.*`, `keystatic.config.*`, `.env.example` en `.gitignore`. |
| `docs/` | Documentatie voor mensen: `merk.md` en `logboek.md`. |
| `public/brand/` | Logo's en favicon. |
| `public/images/` | Afbeeldingen bij artikels. |
| `content/` | Artikels en pagina's die Keystatic beheert. |
| `src/app/` | Alleen routes: `page`, `layout`, `not-found` en route handlers. De publieke site in `src/app/(site)/`, Keystatic in `src/app/keystatic/` en `src/app/api/keystatic/`. |
| `src/components/` | Herbruikbare onderdelen, één per bestand, met een naam in PascalCase, zoals `ArtikelKaart`. |
| `src/lib/` | Hulpfuncties en het ophalen van content. |

## Geheimen

- Zet nooit API-keys, wachtwoorden of tokens in code, in Git of in het logboek. Lokaal horen ze in `.env`, online in de environment variables van Vercel.
- Controleer voor elke commit dat er geen `.env`-bestand meegaat.

## Keystatic

- Lokaal: `storage: { kind: 'local' }`, zonder login. Online: GitHub-modus met een eigen GitHub App, zoals `README.md` beschrijft.
- Voorzie een eenvoudige manier om de site lokaal tijdelijk in GitHub-modus te starten. Die is nodig om de GitHub App aan te maken.

## Logboek

- Het logboek staat in `docs/logboek.md`. Voeg na elke taak één rij toe aan de tabel, ook als de taak mislukte: de datum, de stap, de prompt van de gebruiker letterlijk, wat je deed, en de fouten die opdoken met hun oplossing.
- Brengt de gebruiker iets mee uit een chat, zoals merkkeuzes uit ChatGPT of Claude, noteer dan ook de prompts die hij daar gebruikte. Vraag ernaar als hij ze niet meegeeft.

Next.js voegt onderaan dit bestand soms zelf een blok met afspraken toe. Laat dat staan.
