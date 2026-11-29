# Werkafspraken voor AI-agents

Codex leest dit bestand rechtstreeks, Claude Code via `CLAUDE.md`. De technische keuzes van de docent staan in `README.md`: volg die. Wil je ervan afwijken, leg dan eerst uit waarom en vraag akkoord.

## De gebruiker

- Student, geen programmeur. Antwoord in het Nederlands, kort en in gewone taal.
- Leg een vakterm uit de eerste keer dat je hem gebruikt.

## Werkwijze

- Begin een grotere taak met een plan van hoogstens tien stappen en wacht op akkoord.
- Werk in kleine stappen. Vraag akkoord voor je een pakket of een externe dienst toevoegt.
- Overschrijf nooit `README.md`, `AGENTS.md`, `CLAUDE.md`, `.gitignore` of de bestanden in `docs/`. Maak je het Next.js-project in een tijdelijke map aan, neem dan alleen over wat ontbreekt en voeg `.gitignore` samen. `README.md` is van de docent: wijzig het alleen met akkoord.
- Zeg pas dat iets klaar is als `npm run build` slaagt in lokale modus en de pagina werkt op het adres dat `npm run dev` toont. Kon je het resultaat niet zelf bekijken, zeg dat dan.
- Commit en push alleen als de gebruiker erom vraagt.

## Merk

- De merkkeuzes staan in `docs/merk.md`: naam, slogan, onderwerp, doelpubliek, rubrieken, kleuren, fonts en sfeer. Logo's en favicon staan in `public/brand`.
- Lees `docs/merk.md` en bekijk `public/brand` aan het begin van elke taak opnieuw. Ga niet uit van wat je eerder zag: de gebruiker kan intussen bestanden toegevoegd hebben.
- Alles in `public/brand` mag je gebruiken. Vraag niet naar wat in `docs/merk.md` of `public/brand` staat.
- Ontbreekt er iets, vraag dan eerst alleen dat. Zet het antwoord in `docs/merk.md` en maak pas daarna een plan.
- PNG's maak je van de SVG's met het npm-pakket `sharp`; vraag eerst akkoord om het te installeren. Bevat een logo-SVG `<text>`, zet de letters dan om naar paden, zodat het logo overal hetzelfde toont. Lukt dat niet, meld dan dat het font kan afwijken.

## Mappenstructuur

Maak in de hoofdmap geen andere mappen of losse bestanden dan hieronder, tenzij de gebruiker akkoord gaat. Binnen deze mappen mag je vrij submappen maken.

| Plaats | Wat er komt |
| --- | --- |
| hoofdmap | `README.md`, `AGENTS.md`, `CLAUDE.md` en configuratie, zoals `package.json`, `next.config.*`, `keystatic.config.*`, `tsconfig.json`, `.env.example` en `.gitignore`. |
| `docs/` | Projectdocumentatie: `merk.md`, `logboek.md` en eventueel het brand board (`merk-bord.png` of `merk-bord.html`). |
| `public/brand/` | Logo's en favicon. |
| `public/images/` | Afbeeldingen bij artikels. |
| `content/` | Artikels en pagina's die Keystatic beheert. |
| `src/app/` | Routes. `src/app/layout.*` bevat alleen `<html>` en `<body>`. De publieke site staat in `src/app/(site)/`, met een eigen layout voor header, footer, fonts en `globals.css`. Keystatic staat in `src/app/keystatic/` en `src/app/api/keystatic/`, zoals de Keystatic-handleiding het toont. |
| `src/components/` | Herbruikbare onderdelen, één per bestand, met een naam in PascalCase, zoals `ArtikelKaart`. |
| `src/lib/` | Hulpfuncties en het ophalen van content. |

`keystatic.config.*` blijft in de hoofdmap. De importsnelkoppeling `@/` wijst naar `src/`; importeer `keystatic.config` daarom met een relatief pad.

## Geheimen

- Zet nooit API-keys, wachtwoorden of tokens in code, in Git of in het logboek. Lokaal horen ze in `.env`, online in de environment variables van Vercel.
- Controleer voor elke commit dat er geen `.env`-bestand meegaat.

## Keystatic

- Lokaal: `storage: { kind: 'local' }`, zonder login. Online: GitHub-modus met een eigen GitHub App, zoals `README.md` beschrijft.
- Voorzie een eenvoudige manier om de site lokaal tijdelijk in GitHub-modus te starten. Die is nodig om de GitHub App aan te maken.

## Logboek

- Het logboek staat in `docs/logboek.md`. Voeg na elke prompt van de gebruiker één rij toe, ook als je alleen een plan maakte, een vraag beantwoordde of om meer informatie vroeg.
- Vul per rij in: de datum van vandaag, de stap, de prompt van de gebruiker volledig en letterlijk (niet samenvatten, ook als hij lang is of tekst bevat die al elders in het logboek staat), wat je deed, en de fouten die opdoken met hun oplossing.
- Brengt de gebruiker prompts mee uit een chat, zoals voor het merk, zet die dan in de bestaande rijen "Merk: …", met de datum van vandaag. Vraag ernaar als hij ze niet meegeeft.

Next.js voegt onderaan dit bestand soms zelf een blok met afspraken toe. Laat dat staan; het mag mee in een commit.
