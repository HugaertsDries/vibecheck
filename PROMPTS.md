# Prompts om te kopiëren

Vervang alles tussen [haakjes] door je eigen gegevens. Prompt 1 en 2 gebruik je in de gewone chat van ChatGPT of Claude; zo spaar je je Codex-limiet. De rest gebruik je in Codex of Claude Code, geopend in de map `Vibecoding/website`.

## In volgorde

Prompt 1 tot 5 gebruik je één keer, na elkaar.

### 1. Namen en slogan (chat)

```text
Ik maak voor school een nieuwssite over [afbakening, bv. de Vlaamse DIY-punk- en hardcorescene]. Mijn publiek is [publiek]. Bedenk tien namen voor de site: kort en makkelijk uit te spreken. Geef bij elke naam een slogan van maximaal zes woorden en één zin over waarom de naam past. Stel daarna vijf rubrieken voor.
```

### 2. Stijl, logo en samenvatting (chat)

Gebruik dit in dezelfde chat als prompt 1.

```text
Ik kies de naam [naam] met de slogan [slogan]. Stel drie stijlrichtingen voor, elk met vier kleuren met hexcodes en een titelfont en tekstfont van Google Fonts. Maak daarna voor de richting die ik kies een eenvoudig logo als SVG-code: letters plus één vorm, leesbaar op een lichte en een donkere achtergrond. Maak ook een aparte vierkante favicon als SVG die herkenbaar blijft op 32 × 32 pixels.

Vat tot slot al mijn keuzes samen in precies dit formaat:
- Naam:
- Slogan:
- Onderwerp:
- Doelpubliek:
- Rubrieken:
- Kleuren (hexcode en rol): achtergrond, tekst, accent
- Titelfont:
- Tekstfont:
- Sfeer (drie woorden):
```

Kopieer de SVG-code van het logo en de favicon: die plak je in prompt 4. Maakte je je logo in Canva of een ander programma? Zet de bestanden dan zelf in `Vibecoding/website/public/brand`.

### 3. Controle bij de start (agent)

```text
Controleer in welke projectmap je werkt en of je AGENTS.md hebt gelezen. Vertel wat er in docs/merk.md en public/brand staat. Verander nog niets aan het project, behalve het logboek.
```

### 4. Merk vastleggen (agent)

```text
Zet deze merkkeuzes in docs/merk.md:

[plak de samenvatting uit prompt 2]

Bewaar deze SVG-code als public/brand/logo.svg en public/brand/favicon.svg, en maak er transparante PNG's van: logo.png en favicon.png. Staan mijn logo-bestanden al in public/brand, gebruik dan die.

[plak de SVG-code van het logo en de favicon]

Noteer in het logboek ook de prompts die ik in de chat gebruikte:

[plak prompt 1 en prompt 2]
```

### 5. De basisopdracht (agent)

```text
Lees README.md en docs/merk.md en volg die keuzes.

Bouw een eenvoudige nieuwssite met Next.js en Keystatic, klaar om later op Vercel te publiceren. De site heeft een header met logo en navigatie, een homepage met een hoofdverhaal en artikelkaarten, een artikeloverzicht, leesbare artikelpagina's, een About-pagina over het doel van de site en de Keystatic-redactieomgeving op /keystatic. Voeg drie duidelijk fictieve voorbeeldartikels toe. De site moet goed leesbaar zijn op smartphone en laptop.

Schrijf nog geen code. Geef eerst een kort plan in maximaal tien stappen en zeg wat ik zelf moet doen. Wacht op mijn akkoord.
```

Na het plan: *"Akkoord. Voer het plan uit en test lokaal voor je zegt dat het klaar is."*

## Wanneer nodig

Prompt 6 tot 10 gebruik je wanneer de situatie zich voordoet, zo vaak als nodig.

### 6. Lokaal starten (agent)

Als de site niet draait, bijvoorbeeld na een herstart van je laptop. Na prompt 5 start je agent de site meestal zelf.

```text
Installeer wat nodig is en start de website lokaal. Geef me het adres dat ik in mijn browser moet openen.
```

### 7. Eén probleem oplossen (agent)

Telkens je iets ziet dat niet klopt. Eén probleem per keer.

```text
Op [pagina, bv. de homepage op smartphoneformaat] zie ik [wat je ziet]. Ik verwacht [wat je wil]. Los alleen dit op en verander verder niets.
```

### 8. Bewaren op GitHub (agent)

Telkens iets werkt.

```text
Controleer of er geen geheime bestanden meegaan. Commit daarna alle wijzigingen met een korte, duidelijke beschrijving en push naar GitHub. Toon me wat er gecommit werd.
```

### 9. Keystatic online (agent)

Eén keer, nadat je site op Vercel staat.

```text
Zet Keystatic voor de gepubliceerde site in GitHub-modus voor mijn repository website, met een eigen GitHub App, zoals README.md beschrijft. Mijn site staat op [jouw-site].vercel.app. Leg stap voor stap uit wat ik zelf moet doen in GitHub en Vercel.
```

### 10. Bij een foutmelding (agent of chat)

Bij elke foutmelding die je niet begrijpt.

```text
Ik krijg deze foutmelding toen ik [wat je deed]:

[plak de volledige foutmelding]

Onderzoek alleen dit probleem. Leg in gewone taal uit wat de oorzaak is en wat je wil aanpassen, voor je iets wijzigt.
```
