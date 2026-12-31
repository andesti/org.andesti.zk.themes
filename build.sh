#!/usr/bin/env bash
# Genera dist/org.andesti.zk.themes_<version>.jar para subir por Felix Web Console.
# Requiere `jar` del JDK (17+).
set -euo pipefail
cd "$(dirname "$0")"
VERSION=$(sed -n 's/^Bundle-Version: *//p' META-INF/MANIFEST.MF | tr -d '\r')
mkdir -p dist
OUT="dist/org.andesti.zk.themes_${VERSION}.jar"
rm -f "$OUT"
jar --create --file "$OUT" --manifest META-INF/MANIFEST.MF metainfo web zul LICENSE
echo "OK: $OUT ($(du -h "$OUT" | cut -f1))"
