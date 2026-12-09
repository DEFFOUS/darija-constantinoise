#!/usr/bin/env bash
# Installe le skill darija-constantinoise pour Claude Code.
# Usage : curl -fsSL https://raw.githubusercontent.com/DEFFOUS/darija-constantinoise/main/install.sh | bash
#   ou, pour un seul projet : ... | bash -s -- --project
set -euo pipefail

REPO="https://github.com/DEFFOUS/darija-constantinoise.git"
NAME="darija-constantinoise"
DEST="${HOME}/.claude/skills"
[ "${1:-}" = "--project" ] && DEST="$(pwd)/.claude/skills"

command -v git >/dev/null || { echo "git est requis."; exit 1; }

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
git clone --depth 1 --quiet "$REPO" "$TMP/repo"

mkdir -p "$DEST"
rm -rf "${DEST:?}/${NAME}"
cp -R "$TMP/repo/skills/${NAME}" "$DEST/"

echo "✅ Skill installé dans ${DEST}/${NAME}"
echo "   Relance Claude Code, puis écris-lui en darija. Saha !"
