#!/usr/bin/env bash
# Instala o tidal-rat (tidal-dl-ng) localmente.
#   curl -fsSL https://raw.githubusercontent.com/anabastos/tidal-rat/main/install.sh | bash
#   ./install.sh            (a partir do clone)
set -euo pipefail

REPO="${TIDAL_RAT_REPO:-https://github.com/anabastos/tidal-rat}"

say() { printf '\033[38;5;114m[ tidal-rat ]\033[0m %s\n' "$*"; }
die() { printf '\033[38;5;203m[ tidal-rat ]\033[0m %s\n' "$*" >&2; exit 1; }

# 1) prefere o clone local quando o script esta dentro do repo
if [ -f "$(dirname "$0")/pyproject.toml" ]; then
  SOURCE="$(cd "$(dirname "$0")" && pwd)"
  MODE=local
else
  SOURCE="git+$REPO"
  MODE=git
fi

if command -v uv >/dev/null 2>&1; then
  say "instalando com uv ($MODE)…"
  uv tool install --force "$SOURCE"
elif command -v pipx >/dev/null 2>&1; then
  say "uv fora, usando pipx ($MODE)…"
  if [ "$MODE" = local ]; then
    pipx install --force "$SOURCE"
  else
    pipx install --force "tidal-dl-ng-for-dj @ $SOURCE"
  fi
else
  die "preciso de uv ou pipx. uv: curl -LsSf https://astral.sh/uv/install.sh | sh   ·   pipx: pip install --user pipx"
fi

BIN="$(command -v tdn || command -v tidal-dl-ng || true)"
[ -n "$BIN" ] || die "instalou mas o binario nao esta no PATH (abra um terminal novo)"
say "ok: $BIN"
say "primeiro uso pede login do Tidal: rode 'tdn' e abra o link que ele imprimir"
