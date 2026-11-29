# vibecheck

Is je MacBook klaar om te vibecoden? Eén script installeert wat ontbreekt en zet je project klaar.

Nu ingesteld op de opdracht *Vibecoding 2 – een nieuwssite bouwen*. De site bouw je daarna zelf, met Codex of met Claude Code.

## 1. Start het script

Heb je nog geen GitHub-account? Maak er eerst een op [github.com/signup](https://github.com/signup).

Open Terminal (⌘ + spatie, typ *Terminal*, Enter), plak deze regel en druk op Enter:

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/HugaertsDries/vibecheck/main/setup.sh)"
```

Onderweg vraagt het script een paar dingen:

- een klik op *Installeer* in een venster van Apple, als Git nog ontbreekt;
- je Mac-wachtwoord om Node.js en GitHub CLI te installeren (je ziet niets terwijl je typt, dat is normaal);
- inloggen bij GitHub in je browser, met een code die het script toont.

## 2. Wat het script doet

1. Het installeert Git, Node.js (LTS) en GitHub CLI als die ontbreken.
2. Je logt in bij GitHub, en Git krijgt je GitHub-naam.
3. Het maakt de map `Vibecoding` in je thuismap, met daarin `vibecheck`.
4. Het maakt op GitHub je private repository `website` aan vanuit de template van de docent, en zet ze in `Vibecoding/website`.
5. Het zet daarin werkafspraken voor Codex en Claude Code (`AGENTS.md`, `CLAUDE.md`), een sjabloon voor je merkkeuzes (`docs/merk.md`), je logboek (`docs/logboek.md`) en een `.gitignore` die geheime bestanden van GitHub weghoudt. Het maakt ook de map `public/brand`.
6. Het kijkt of de ChatGPT-app of Claude op je laptop staat.

Wat al klaar is, slaat het script over: je kan het gerust opnieuw starten. Alleen controleren, zonder iets te veranderen:

```bash
bash ~/Vibecoding/vibecheck/setup.sh --check
```

## 3. Wat je daarna zelf doet

- [ ] Log in in de ChatGPT-app (Codex) of in Claude (Claude Code).
- [ ] Maak een Vercel-account via [vercel.com/signup](https://vercel.com/signup) met *Continue with GitHub* en het gratis Hobby-plan.
- [ ] Maak je merk met prompt 1 en 2 uit [PROMPTS.md](PROMPTS.md), in de gewone chat. Met prompt 4 zet je agent het in je project.
- [ ] Open de map `Vibecoding/website` in Codex (*Bestand* > *Map openen*) of in Claude Code.
- [ ] Werk met de prompts uit [PROMPTS.md](PROMPTS.md). Je agent zet je merkkeuzes in `docs/merk.md` en houdt `docs/logboek.md` bij; lees beide na.

## Wat er in deze map staat

| Bestand | Waarvoor |
| --- | --- |
| `setup.sh` | Het installatiescript |
| `PROMPTS.md` | Opdrachten om te kopiëren naar de chat, Codex of Claude Code |
| `website-files/` | Wat het script in je map `website` zet: `AGENTS.md`, `CLAUDE.md`, `docs/merk.md`, `docs/logboek.md`, `.gitignore` |

## Loopt er iets mis?

Kopieer de volledige uitvoer van het script en stuur ze door. Of plak ze in ChatGPT of Claude met prompt 10 uit `PROMPTS.md`.
