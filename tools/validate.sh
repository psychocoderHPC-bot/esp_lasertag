#!/usr/bin/env bash
# Kompiliert alle Sketches unter code/ für den ESP32 und schreibt einen Bericht.
# Voraussetzung: tools/setup-arduino.sh wurde ausgeführt.
set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(dirname "$SCRIPT_DIR")"
CODE_DIR="$ROOT/code"
DIST_DIR="$ROOT/dist"
LOG_DIR="$DIST_DIR/build-logs"
REPORT="$DIST_DIR/build-report.md"
FQBN="esp32:esp32:esp32"

command -v arduino-cli >/dev/null 2>&1 || {
  printf 'ERROR: arduino-cli not found on PATH (run tools/setup-arduino.sh)\n' >&2
  exit 2
}

rm -rf "$LOG_DIR"
mkdir -p "$LOG_DIR"
BUILD_BASE="$(mktemp -d "${TMPDIR:-/tmp}/lasertag-build.XXXXXX")"
TMP_REPORT="$(mktemp "${TMPDIR:-/tmp}/lasertag-report.XXXXXX")"
trap 'rm -rf "$BUILD_BASE" "$TMP_REPORT"' EXIT

printf '| Sketch | Board | Status | Flash bytes | Flash %% | RAM bytes | RAM %% | Warnings |\n' > "$TMP_REPORT"
printf '|---|---|---|---:|---:|---:|---:|---:|\n' >> "$TMP_REPORT"

failed=0
total=0

for dir in "$CODE_DIR"/*/; do
  [[ -f "$dir$(basename "$dir").ino" ]] || continue
  total=$((total + 1))
  name="$(basename "$dir")"
  log="$LOG_DIR/${name}.log"
  build="$BUILD_BASE/$name"
  printf '[validate] compiling %s\n' "$name"
  if arduino-cli compile --fqbn "$FQBN" --warnings all --build-path "$build" "$dir" \
      >"$log" 2>&1; then
    status="PASS"
  else
    status="FAIL"
    failed=$((failed + 1))
  fi
  flash="$(grep -oE 'Sketch uses [0-9]+ bytes \([0-9]+%\)' "$log" | tail -n1 || true)"
  ram="$(grep -oE 'Global variables use [0-9]+ bytes \([0-9]+%\)' "$log" | tail -n1 || true)"
  flash_bytes="-" flash_pct="-" ram_bytes="-" ram_pct="-"
  if [[ -n "$flash" ]]; then
    flash_bytes="$(sed -E 's/.*uses ([0-9]+) bytes.*/\1/' <<<"$flash")"
    flash_pct="$(sed -E 's/.*\(([0-9]+)%\).*/\1/' <<<"$flash")"
  fi
  if [[ -n "$ram" ]]; then
    ram_bytes="$(sed -E 's/.*use ([0-9]+) bytes.*/\1/' <<<"$ram")"
    ram_pct="$(sed -E 's/.*\(([0-9]+)%\).*/\1/' <<<"$ram")"
  fi
  warnings="$(grep -c 'warning:' "$log" 2>/dev/null || true)"
  warnings="${warnings:-0}"
  printf '| %s | esp32 | %s | %s | %s | %s | %s | %s |\n' \
    "$name" "$status" "$flash_bytes" "$flash_pct" "$ram_bytes" "$ram_pct" "$warnings" >> "$TMP_REPORT"
done

mv "$TMP_REPORT" "$REPORT"
printf '[validate] %d sketch(es), %d failed; report: %s\n' "$total" "$failed" "$REPORT"
[[ "$failed" -eq 0 ]] || exit 1
