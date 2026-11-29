#!/usr/bin/env bash
# vibecheck: zet een MacBook klaar om te vibecoden (nu: de nieuwssite-opdracht).
#
#   bash setup.sh           installeert wat ontbreekt en zet alles klaar
#   bash setup.sh --check   controleert alleen, verandert niets
#
# Je kan het script veilig opnieuw starten: wat al klaar is, wordt overgeslagen.

set -u

KIT_REPO="HugaertsDries/vibecheck"
KIT_URL="https://github.com/$KIT_REPO.git"
TEMPLATE_REPO="ddeckmyn/DD_newssite_template"
SITE_NAME="website"
WORK_DIR="$HOME/Vibecoding"
KIT_DIR="$WORK_DIR/vibecheck"
SITE_DIR="$WORK_DIR/$SITE_NAME"
MIN_NODE=20

CHECK=0
[ "${1:-}" = "--check" ] && CHECK=1
PROBLEMS=0
LOGIN=""

B=$'\033[1m'; G=$'\033[32m'; R=$'\033[31m'; Y=$'\033[33m'; N=$'\033[0m'
step() { printf '\n%s%s%s\n' "$B" "$*" "$N"; }
ok()   { printf '  %s✔%s %s\n' "$G" "$N" "$*"; }
warn() { printf '  %s!%s %s\n' "$Y" "$N" "$*"; }
miss() { printf '  %s✘%s %s\n' "$R" "$N" "$*"; PROBLEMS=$((PROBLEMS + 1)); }
info() { printf '    %s\n' "$*"; }
stop() {
  printf '\n%sGestopt:%s %s\n' "$R" "$N" "$*"
  info "Kopieer alles wat hierboven staat en stuur het door als je hulp nodig hebt."
  exit 1
}
has() { command -v "$1" >/dev/null 2>&1; }
git_ok() { xcode-select -p >/dev/null 2>&1; }   # zonder dit opent 'git' een installatievenster
node_major() { node --version 2>/dev/null | sed -E 's/^v([0-9]+).*/\1/'; }
open_url() { [ "${NO_OPEN:-0}" = 1 ] || open "$1"; }

# Downloadt en installeert een .pkg. Vraagt het wachtwoord van de Mac.
install_pkg() {
  local url="$1" name="$2" tmp
  tmp="$(mktemp -d)"
  info "$name downloaden..."
  curl -fL --progress-bar -o "$tmp/install.pkg" "$url" \
    || stop "Downloaden van $name lukte niet. Controleer je internetverbinding."
  info "Je Mac vraagt nu je wachtwoord om $name te installeren."
  info "Je ziet niets verschijnen terwijl je typt; dat is normaal. Druk daarna op Enter."
  sudo installer -pkg "$tmp/install.pkg" -target / >/dev/null \
    || stop "Installeren van $name lukte niet. Is je account beheerder op deze Mac?"
  rm -rf "$tmp"
  hash -r
}

printf '%svibecheck%s\n' "$B" "$N"
if [ "$CHECK" = 1 ]; then
  info "Controle: er wordt niets veranderd."
else
  info "Dit script installeert wat ontbreekt en zet je project klaar."
  info "Het vraagt onderweg je Mac-wachtwoord en laat je inloggen bij GitHub."
  if [ -t 0 ]; then read -r -p "    Druk op Enter om te beginnen, of Ctrl+C om te stoppen. " _; fi
fi

step "1. macOS"
MACOS="$(sw_vers -productVersion)"
if [ "${MACOS%%.*}" -ge 14 ]; then
  ok "macOS $MACOS"
else
  warn "macOS $MACOS: de ChatGPT-app vraagt macOS 14 of nieuwer."
  info "Gebruik dan VS Code met de Codex-extensie, of Claude Code."
fi

step "2. Git"
if git_ok; then
  ok "$(git --version)"
elif [ "$CHECK" = 1 ]; then
  miss "Git ontbreekt (het zit in de Command Line Tools van Apple)"
else
  info "Er verschijnt een venster van Apple. Klik op Installeer en wacht tot het klaar is."
  info "Dat kan even duren; dit script wacht zolang."
  xcode-select --install >/dev/null 2>&1
  until git_ok; do sleep 5; done
  ok "$(git --version)"
fi

step "3. Node.js"
nm="$(node_major)"
if [ -n "$nm" ] && [ "$nm" -ge "$MIN_NODE" ]; then
  ok "Node.js $(node --version)"
elif [ "$CHECK" = 1 ]; then
  if [ -n "$nm" ]; then miss "Node.js $(node --version) is te oud: minstens versie $MIN_NODE nodig"
  else miss "Node.js ontbreekt"; fi
else
  # De eerste LTS-versie in de lijst van nodejs.org is de nieuwste.
  v="$(curl -fsSL https://nodejs.org/dist/index.json | tr '{' '\n' | grep '"lts":"' | head -1 \
    | sed -E 's/.*"version":"(v[0-9.]+)".*/\1/')"
  [ -n "$v" ] || stop "Ik kon de nieuwste Node.js-versie niet opvragen. Controleer je internetverbinding."
  install_pkg "https://nodejs.org/dist/$v/node-$v.pkg" "Node.js $v"
  nm="$(node_major)"
  { [ -n "$nm" ] && [ "$nm" -ge "$MIN_NODE" ]; } \
    || stop "Node.js is geïnstalleerd, maar Terminal vindt het nog niet. Sluit Terminal, open het opnieuw en start het script nog eens."
  ok "Node.js $(node --version)"
fi

step "4. GitHub CLI"
if has gh; then
  ok "$(gh --version | head -1)"
elif [ "$CHECK" = 1 ]; then
  miss "GitHub CLI ontbreekt"
else
  url="$(curl -fsSL https://api.github.com/repos/cli/cli/releases/latest \
    | grep -o '"browser_download_url": *"[^"]*_macOS_universal\.pkg"' | head -1 \
    | sed -E 's/.*"(https[^"]+)"$/\1/')"
  [ -n "$url" ] || stop "Ik kon de nieuwste GitHub CLI niet vinden. Controleer je internetverbinding."
  install_pkg "$url" "GitHub CLI"
  has gh || stop "GitHub CLI is geïnstalleerd, maar Terminal vindt het nog niet. Sluit Terminal, open het opnieuw en start het script nog eens."
  ok "$(gh --version | head -1)"
fi

step "5. Aanmelden bij GitHub"
if ! has gh; then
  warn "Overgeslagen: GitHub CLI ontbreekt"
elif gh auth status -h github.com >/dev/null 2>&1; then
  LOGIN="$(gh api user --jq .login)"
  ok "Aangemeld als $LOGIN"
elif [ "$CHECK" = 1 ]; then
  miss "Nog niet aangemeld bij GitHub"
else
  info "Nog geen GitHub-account? Maak er eerst een op https://github.com/signup."
  info "GitHub CLI toont zo een code van acht tekens. Druk op Enter: je browser opent."
  info "Plak daar de code en geef toestemming."
  info "Vraagt het 'Authenticate Git with your GitHub credentials?', antwoord dan Y."
  gh auth login -h github.com -p https --web || stop "Aanmelden bij GitHub lukte niet."
  LOGIN="$(gh api user --jq .login)"
  ok "Aangemeld als $LOGIN"
fi
if [ -n "$LOGIN" ] && git_ok; then
  if git config --global --get-all credential.https://github.com.helper 2>/dev/null | grep -q 'auth git-credential'; then
    ok "Git gebruikt je GitHub-aanmelding"
  elif [ "$CHECK" = 1 ]; then
    miss "Git gebruikt je GitHub-aanmelding nog niet"
  else
    gh auth setup-git -h github.com || stop "Ik kon Git niet koppelen aan je GitHub-aanmelding."
    ok "Git gebruikt je GitHub-aanmelding"
  fi
fi

step "6. Je naam in Git"
if ! git_ok; then
  warn "Overgeslagen: Git ontbreekt"
else
  name="$(git config --global user.name)"
  email="$(git config --global user.email)"
  if [ -n "$name" ] && [ -n "$email" ]; then
    ok "$name <$email>"
  elif [ "$CHECK" = 1 ] || [ -z "$LOGIN" ]; then
    miss "Git weet nog niet wie je bent"
  else
    name="$(gh api user --jq '.name // .login')"
    email="$(gh api user --jq .id)+$LOGIN@users.noreply.github.com"
    git config --global user.name "$name"
    git config --global user.email "$email"
    ok "$name <$email>"
    info "Dat is een afschermadres van GitHub: zo komt je echte e-mailadres niet in je project."
  fi
fi

step "7. Map Vibecoding en vibecheck"
if [ -d "$WORK_DIR" ]; then
  ok "$WORK_DIR"
elif [ "$CHECK" = 1 ]; then
  miss "$WORK_DIR ontbreekt"
else
  mkdir -p "$WORK_DIR" && ok "$WORK_DIR aangemaakt"
fi
if [ -d "$KIT_DIR/.git" ]; then
  [ "$CHECK" = 1 ] || git -C "$KIT_DIR" pull -q --ff-only \
    || warn "vibecheck kon niet bijgewerkt worden; je werkt verder met de versie die je hebt."
  ok "$KIT_DIR"
elif [ "$CHECK" = 1 ]; then
  miss "vibecheck staat nog niet in $KIT_DIR"
else
  git clone -q "$KIT_URL" "$KIT_DIR" || stop "Ik kon vibecheck niet downloaden van $KIT_URL."
  ok "$KIT_DIR"
fi

step "8. Je repository $SITE_NAME"
if [ -z "$LOGIN" ]; then
  warn "Overgeslagen: eerst aanmelden bij GitHub"
else
  if gh repo view "$LOGIN/$SITE_NAME" >/dev/null 2>&1; then
    ok "Op GitHub: https://github.com/$LOGIN/$SITE_NAME"
  elif [ "$CHECK" = 1 ]; then
    miss "Nog geen repository $SITE_NAME op GitHub"
  else
    info "Private repository $SITE_NAME maken vanuit de template van de docent..."
    gh repo create "$SITE_NAME" --template "$TEMPLATE_REPO" --private >/dev/null \
      || stop "Ik kon de repository niet aanmaken op GitHub."
    # GitHub kopieert de template op de achtergrond: wacht tot README.md er staat.
    for _ in $(seq 30); do
      gh api "repos/$LOGIN/$SITE_NAME/contents/README.md" --silent >/dev/null 2>&1 && break
      sleep 2
    done
    ok "Op GitHub: https://github.com/$LOGIN/$SITE_NAME"
  fi
  if [ -d "$SITE_DIR/.git" ]; then
    ok "Op je laptop: $SITE_DIR"
  elif [ -e "$SITE_DIR" ]; then
    miss "$SITE_DIR bestaat al, maar is geen Git-repository. Geef die map een andere naam en start het script opnieuw."
  elif [ "$CHECK" = 1 ]; then
    miss "Nog niet op je laptop: $SITE_DIR"
  else
    git clone -q "https://github.com/$LOGIN/$SITE_NAME.git" "$SITE_DIR" \
      || stop "Ik kon de repository niet naar je laptop halen."
    ok "Op je laptop: $SITE_DIR"
  fi
fi

step "9. Afspraken voor Codex en Claude Code"
if [ ! -d "$SITE_DIR/.git" ]; then
  warn "Overgeslagen: je repository staat nog niet op je laptop"
else
  missing=()
  for f in AGENTS.md CLAUDE.md docs/merk.md docs/logboek.md .gitignore; do
    [ -e "$SITE_DIR/$f" ] || missing+=("$f")
  done
  if [ "${#missing[@]}" = 0 ]; then
    ok "AGENTS.md, CLAUDE.md, docs/merk.md, docs/logboek.md en .gitignore staan in $SITE_NAME"
  elif [ "$CHECK" = 1 ]; then
    miss "Ontbreekt in $SITE_NAME: ${missing[*]}"
  else
    for f in "${missing[@]}"; do
      mkdir -p "$(dirname "$SITE_DIR/$f")"
      cp "$KIT_DIR/website-files/$f" "$SITE_DIR/$f"
    done
    git -C "$SITE_DIR" add "${missing[@]}"
    git -C "$SITE_DIR" commit -q -m "Werkafspraken voor AI-agents, merk, logboek en .gitignore toegevoegd"
    git -C "$SITE_DIR" push -q || stop "De bestanden staan klaar, maar ik kon ze niet naar GitHub sturen."
    ok "Toegevoegd en naar GitHub gestuurd: ${missing[*]}"
  fi
  if [ -d "$SITE_DIR/public/brand" ]; then
    ok "Map voor je logo's: $SITE_DIR/public/brand"
  elif [ "$CHECK" = 1 ]; then
    warn "De map public/brand voor je logo's bestaat nog niet"
  else
    mkdir -p "$SITE_DIR/public/brand"
    ok "Map voor je logo's: $SITE_DIR/public/brand"
  fi
fi

step "10. AI-agent: Codex of Claude Code"
agent=0
if [ -d /Applications/ChatGPT.app ] || [ -d "$HOME/Applications/ChatGPT.app" ]; then
  ok "ChatGPT-app (met Codex)"; agent=1
fi
if [ -d /Applications/Claude.app ] || [ -d "$HOME/Applications/Claude.app" ] || has claude; then
  ok "Claude (app of Claude Code)"; agent=1
fi
if [ "$agent" = 0 ]; then
  miss "Geen ChatGPT-app en geen Claude gevonden"
  info "De les gebruikt Codex in de ChatGPT-app: https://chatgpt.com/download"
  info "Werk je liever met Claude Code? Neem dan de Claude-app: https://claude.ai/download"
  [ "$CHECK" = 1 ] || open_url "https://chatgpt.com/download"
fi

step "Samenvatting"
if [ "$PROBLEMS" = 0 ]; then
  ok "Alles staat klaar."
  info "Nog zelf te doen:"
  info "1. Maak een Vercel-account: https://vercel.com/signup (Continue with GitHub, gratis Hobby-plan)."
  info "2. Maak je merk met prompt 1 en 2 uit $KIT_DIR/PROMPTS.md, in de gewone chat."
  info "3. Open de map $SITE_DIR in Codex (Bestand > Map openen) of in Claude Code."
  info "4. Ga daar verder met prompt 3 en de volgende."
else
  printf '  %s✘%s Nog %s punt(en) in orde te brengen: zie de rode kruisjes hierboven.\n' "$R" "$N" "$PROBLEMS"
  if [ "$CHECK" = 1 ]; then info "Start het script zonder --check om ze op te lossen."
  else info "Los ze op en start het script opnieuw."; fi
fi
