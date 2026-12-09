#!/usr/bin/env bash
# Yinstalli el skill darija-constantinoise f Claude Code.
# Usage : curl -fsSL https://raw.githubusercontent.com/DEFFOUS/darija-constantinoise/main/install.sh | bash
#   wella ghir l projet wa7ed : ... | bash -s -- --project
set -euo pipefail

REPO="https://github.com/DEFFOUS/darija-constantinoise.git"
NAME="darija-constantinoise"
DEST="${HOME}/.claude/skills"
[ "${1:-}" = "--project" ] && DEST="$(pwd)/.claude/skills"

command -v git >/dev/null || { echo "Lazem git."; exit 1; }

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
git clone --depth 1 --quiet "$REPO" "$TMP/repo"

mkdir -p "$DEST"
rm -rf "${DEST:?}/${NAME}"
cp -R "$TMP/repo/skills/${NAME}" "$DEST/"

echo "✅ El skill tinstalla f ${DEST}/${NAME}"
echo "   Relanciw Claude Code, w ahdrou m3ah bel darija. Saha !"
