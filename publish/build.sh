#!/usr/bin/env bash
# Builds the CurseForge upload: publish/dist/ForeverRotations-<version>.zip
# Only the files the game loads go in (the .toc, every file it lists, Bindings.xml), under one
# top-level ForeverRotations/ folder. Developer files (.luacheckrc, the long README, tools/) never ship.
set -euo pipefail
cd "$(dirname "$0")/.."
A=ForeverRotations
TOC=$A/$A.toc
VER=$(sed -n 's/^## Version: *//p' "$TOC" | tr -d '\r')
[ -n "$VER" ] || { echo "no ## Version in $TOC" >&2; exit 1; }
FILES=("$TOC" "$A/Bindings.xml")
while IFS= read -r f; do
    f=${f%$'\r'}
    case "$f" in ''|'#'*) continue ;; esac
    [ -f "$A/$f" ] || { echo "$TOC lists $f, which does not exist" >&2; exit 1; }
    FILES+=("$A/$f")
done < "$TOC"
OUT=publish/dist/$A-$VER.zip
mkdir -p publish/dist
rm -f "$OUT"
zip -q -X "$OUT" "${FILES[@]}"
echo "$OUT"
unzip -l "$OUT" | tail -n +4 | head -n -2
