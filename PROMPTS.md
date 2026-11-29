# Prompts om te kopiëren

Vervang alles tussen [haakjes] door je eigen gegevens. Prompt 1 en 2 gebruik je in de gewone chat van ChatGPT of Claude; zo spaar je je Codex-limiet. De rest gebruik je in Codex of Claude Code, geopend in de map `Vibecoding/website`.

## 1. Namen en slogan (chat)

```text
Ik maak voor school een nieuwssite over [afbakening, bv. de Vlaamse DIY-punk- en hardcorescene]. Mijn publiek is [publiek]. Bedenk tien namen voor de site: kort en makkelijk uit te spreken. Geef bij elke naam een slogan van maximaal zes woorden en één zin over waarom de naam past. Stel daarna vijf rubrieken voor.
```

## 2. Stijl en logo (chat)

```text
Mijn nieuwssite heet [naam], met als slogan [slogan]. Ze gaat over [onderwerp] en is bedoeld voor [publiek]. Stel drie stijlrichtingen voor, elk met vier kleuren met hexcodes en een titelfont en tekstfont van Google Fonts. Maak daarna voor de richting die ik kies een eenvoudig logo als SVG-code: letters plus één vorm, leesbaar op een lichte en een donkere achtergrond. Maak ook een aparte vierkante favicon als SVG die herkenbaar blijft op 32 × 32 pixels.
```

Heb je alleen SVG-bestanden? Zet ze in `public/brand` en vraag je agent om er transparante PNG's van te maken.

## 3. Controle bij de start (agent)

```text
Controleer in welke projectmap je werkt en of je AGENTS.md hebt gelezen. Verander nog niets.
```

## 4. De basisopdracht (agent)

```text
Lees eerst README.md en volg die technische keuzes.

Bouw een eenvoudige nieuwssite met Next.js en Keystatic, klaar om later op Vercel te publiceren.
- Naam: [naam]
- Slogan: [slogan]
- Onderwerp: [afbakening]
- Doelpubliek: [publiek]
- Rubrieken: [rubriek 1, rubriek 2, ...]
- Logo, transparant logo en favicon staan in public/brand
- Kleuren: [hexcodes met hun rol: achtergrond, tekst, accent]
- Fonts: [titelfont] voor titels, [tekstfont] voor lopende tekst
- Sfeer: [drie woorden, bv. rauw, donker, leesbaar]

De site heeft een header met logo en navigatie, een homepage met een hoofdverhaal en artikelkaarten, een artikeloverzicht, leesbare artikelpagina's, een About-pagina over het doel van de site en de Keystatic-redactieomgeving op /keystatic. Voeg drie duidelijk fictieve voorbeeldartikels toe. De site moet goed leesbaar zijn op smartphone en laptop.

Schrijf nog geen code. Geef eerst een kort plan in maximaal tien stappen en zeg wat ik zelf moet doen. Wacht op mijn akkoord.
```

Na het plan: *"Akkoord. Voer het plan uit en test lokaal voor je zegt dat het klaar is."*

## 5. Lokaal starten (agent)

```text
Installeer wat nodig is en start de website lokaal. Geef me het adres dat ik in mijn browser moet openen.
```

## 6. Eén probleem oplossen (agent)

```text
Op [pagina, bv. de homepage op smartphoneformaat] zie ik [wat je ziet]. Ik verwacht [wat je wil]. Los alleen dit op en verander verder niets.
```

## 7. Bewaren op GitHub (agent)

```text
Controleer of er geen geheime bestanden meegaan. Commit daarna alle wijzigingen met een korte, duidelijke beschrijving en push naar GitHub. Toon me wat er gecommit werd.
```

## 8. Keystatic online (agent)

```text
Zet Keystatic voor de gepubliceerde site in GitHub-modus voor mijn repository website, met een eigen GitHub App, zoals README.md beschrijft. Mijn site staat op [jouw-site].vercel.app. Leg stap voor stap uit wat ik zelf moet doen in GitHub en Vercel.
```

## 9. Bij een foutmelding (agent of chat)

```text
Ik krijg deze foutmelding toen ik [wat je deed]:

[plak de volledige foutmelding]

Onderzoek alleen dit probleem. Leg in gewone taal uit wat de oorzaak is en wat je wil aanpassen, voor je iets wijzigt.
```
