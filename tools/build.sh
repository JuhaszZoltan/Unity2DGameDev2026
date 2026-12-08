#!/bin/sh
# A jegyzet PDF-jének elkészítése.
# használat: sh tools/build.sh
set -e
cd "$(dirname "$0")/.."
sh tools/pdf/build_collection.sh unity-notes.md \
  "Unity 2D játékfejlesztés" "Egy platformer felépítése az első sprite-tól a kész játékig" "Unity 2D játékfejlesztés"
echo "kész: unity-notes.pdf"
