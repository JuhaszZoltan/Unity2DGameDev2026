#!/bin/sh
# használat: build_collection.sh <jegyzet.md> "<cím>" "<alcím>" "<lábléc>" [nyelv]
# Markdown -> HTML (pandoc, a képek beágyazva) -> PDF (Chromium/Playwright, build_pdf.js)
set -e
export LC_ALL=C.UTF-8 LANG=C.UTF-8
DIR=$(cd "$(dirname "$0")" && pwd)
IN="$1"; OUT="${IN%.md}.pdf"; SRC="${IN%.md}.tmp.md"; TMP="${IN%.md}.tmp.html"
python3 "$DIR/collection_preprocess.py" "$IN" "$SRC"
pandoc "$SRC" -s --embed-resources --resource-path="$(dirname "$IN")" \
  --css "$DIR/test_sheet.css" --css "$DIR/task_collection.css" --css "$DIR/notes.css" --css "$DIR/unity.css" \
  --metadata title="$2" --metadata subtitle="$3" --metadata lang="${5:-hu}" -o "$TMP"
node "$DIR/build_pdf.js" "$TMP" "$OUT" "$4"
rm -f "$SRC" "$TMP"
