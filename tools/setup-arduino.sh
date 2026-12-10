#!/usr/bin/env bash
# Optional: installiert arduino-cli, den ESP32-Core 3.0.7 und die geprüften
# Bibliotheken. Nicht nötig, um nur das PDF zu bauen.
set -euo pipefail

ARDUINO_CLI_VERSION="1.6.0"
ESP32_CORE_VERSION="3.0.7"
ESP32_BOARD_URL="https://raw.githubusercontent.com/espressif/arduino-esp32/gh-pages/package_esp32_index.json"
LIBS=(
  "IRremote@4.4.1"
  "Adafruit SSD1306@2.5.13"
  "Adafruit GFX Library@1.11.11"
  "Adafruit BusIO@1.16.2"
)

if [[ "${EUID}" -eq 0 ]]; then SUDO=(); else SUDO=(sudo); fi
TMP_DIR="$(mktemp -d "${TMPDIR:-/tmp}/lasertag-arduino.XXXXXX")"
trap 'rm -rf "$TMP_DIR"' EXIT

log() { printf '[arduino] %s\n' "$*"; }
die() { printf '[arduino] ERROR: %s\n' "$*" >&2; exit 1; }
need() { command -v "$1" >/dev/null 2>&1 || die "missing command: $1"; }

need curl
need tar
need jq

install_arduino_cli() {
  if command -v arduino-cli >/dev/null 2>&1 \
     && arduino-cli version 2>/dev/null | grep -q "Version: ${ARDUINO_CLI_VERSION}"; then
    log "arduino-cli ${ARDUINO_CLI_VERSION} already installed"
    return
  fi
  local asset="arduino-cli_${ARDUINO_CLI_VERSION}_Linux_64bit.tar.gz"
  local base="https://github.com/arduino/arduino-cli/releases/download/v${ARDUINO_CLI_VERSION}"
  log "downloading arduino-cli ${ARDUINO_CLI_VERSION}"
  curl -fsSL -o "$TMP_DIR/$asset" "$base/$asset"
  curl -fsSL -o "$TMP_DIR/checksums.txt" "$base/${ARDUINO_CLI_VERSION}-checksums.txt"
  grep "  $asset\$" "$TMP_DIR/checksums.txt" | (cd "$TMP_DIR" && sha256sum -c -) \
    || die "checksum mismatch for $asset"
  tar -xzf "$TMP_DIR/$asset" -C "$TMP_DIR" arduino-cli
  "${SUDO[@]}" install -m 0755 "$TMP_DIR/arduino-cli" /usr/local/bin/arduino-cli
}

install_arduino_cli

if [[ ! -f "$HOME/.arduino15/arduino-cli.yaml" ]]; then
  log "initializing arduino-cli config"
  arduino-cli config init
fi

urls="$(arduino-cli config get board_manager.additional_urls 2>/dev/null || true)"
if ! grep -qF "$ESP32_BOARD_URL" <<<"$urls"; then
  log "registering ESP32 board manager URL"
  arduino-cli config add board_manager.additional_urls "$ESP32_BOARD_URL"
fi
arduino-cli core update-index

if arduino-cli core list --format json \
     | jq -e --arg id "esp32:esp32" --arg v "$ESP32_CORE_VERSION" \
       '.platforms[] | select(.id==$id and .installed_version==$v)' >/dev/null; then
  log "esp32:esp32 ${ESP32_CORE_VERSION} already installed"
else
  log "installing esp32:esp32 ${ESP32_CORE_VERSION}"
  python3 -c 'import serial' >/dev/null 2>&1 \
    || "${SUDO[@]}" apt-get install -y python3-serial >/dev/null
  arduino-cli core install "esp32:esp32@${ESP32_CORE_VERSION}"
fi

for lib in "${LIBS[@]}"; do
  arduino-cli lib install "$lib"
done

log "done"
