#!/usr/bin/env bash
# Installiert typst und die gebündelten Schriften für den PDF-Bau.
# Idempotent, ohne interaktive Rückfragen. Linux x86-64.
set -euo pipefail

TYPST_VERSION="0.15.1"
TYPST_SHA256="a6d077d0a95eed5a2eba715b2dae06be954f624ccbf85758a03f389ded33118c"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(dirname "$SCRIPT_DIR")"
FONT_DIR="$ROOT/tutorial/assets/fonts"

if [[ "${EUID}" -eq 0 ]]; then SUDO=(); else SUDO=(sudo); fi
TMP_DIR="$(mktemp -d "${TMPDIR:-/tmp}/lasertag-setup.XXXXXX")"
trap 'rm -rf "$TMP_DIR"' EXIT

log() { printf '[setup] %s\n' "$*"; }
die() { printf '[setup] ERROR: %s\n' "$*" >&2; exit 1; }
need() { command -v "$1" >/dev/null 2>&1 || die "missing command: $1"; }

fetch_verify() { # url dest sha256
  curl -fsSL -o "$2" "$1"
  echo "$3  $2" | sha256sum -c - >/dev/null || die "checksum mismatch for $1"
}

need curl
need tar
need unzip

install_typst() {
  if command -v typst >/dev/null 2>&1 \
     && typst --version 2>/dev/null | grep -q "typst ${TYPST_VERSION}"; then
    log "typst ${TYPST_VERSION} already installed"
    return
  fi
  local url="https://github.com/typst/typst/releases/download/v${TYPST_VERSION}/typst-x86_64-unknown-linux-musl.tar.xz"
  log "downloading typst ${TYPST_VERSION}"
  fetch_verify "$url" "$TMP_DIR/typst.tar.xz" "$TYPST_SHA256"
  tar -xJf "$TMP_DIR/typst.tar.xz" -C "$TMP_DIR"
  "${SUDO[@]}" install -m 0755 \
    "$TMP_DIR/typst-x86_64-unknown-linux-musl/typst" /usr/local/bin/typst
}

install_fonts() {
  mkdir -p "$FONT_DIR"
  local base="https://raw.githubusercontent.com/google/fonts/main/ofl/atkinsonhyperlegible"
  local f name sha
  for f in \
    "AtkinsonHyperlegible-Regular.ttf:7fb917c89019896d0b52ee84b7cbb3304c18cb90b19a62f5e32712bd23e97669" \
    "AtkinsonHyperlegible-Bold.ttf:5a3b0c8cc8ca545155150b4512a1fa248298df121c50d6557e651e61fbdab92f" \
    "AtkinsonHyperlegible-Italic.ttf:021beda4d3c6edfc78872e436d74009f9a1bcb294331908fe5747c61d3dcc514" \
    "AtkinsonHyperlegible-BoldItalic.ttf:7a46f1b0ef2f64b61065c1a6b5a11fcb9b019b44062d88ba121a083cc39e86bf"; do
    name="${f%%:*}"; sha="${f##*:}"
    if [[ -f "$FONT_DIR/$name" ]] && echo "$sha  $FONT_DIR/$name" | sha256sum -c - >/dev/null 2>&1; then
      log "font $name already present"
    else
      log "font $name"
      fetch_verify "$base/$name" "$FONT_DIR/$name" "$sha"
    fi
  done

  if [[ ! -f "$FONT_DIR/JetBrainsMonoNL-Regular.ttf" || ! -f "$FONT_DIR/JetBrainsMonoNL-Bold.ttf" ]]; then
    log "font JetBrains Mono NL Regular/Bold (ohne Programmier-Ligaturen)"
    fetch_verify \
      "https://github.com/JetBrains/JetBrainsMono/releases/download/v2.304/JetBrainsMono-2.304.zip" \
      "$TMP_DIR/jetbrainsmono.zip" \
      "6f6376c6ed2960ea8a963cd7387ec9d76e3f629125bc33d1fdcd7eb7012f7bbf"
    local jb
    for jb in Regular Bold; do
      unzip -p "$TMP_DIR/jetbrainsmono.zip" "fonts/ttf/JetBrainsMonoNL-${jb}.ttf" \
        > "$FONT_DIR/JetBrainsMonoNL-${jb}.ttf"
    done
    unzip -p "$TMP_DIR/jetbrainsmono.zip" OFL.txt > "$FONT_DIR/OFL-JetBrainsMono.txt"
  else
    log "JetBrains Mono NL already present"
  fi

  if [[ ! -f "$FONT_DIR/OFL-AtkinsonHyperlegible.txt" ]]; then
    fetch_verify "$base/OFL.txt" "$FONT_DIR/OFL-AtkinsonHyperlegible.txt" \
      "f32d22b3908fcad2c86a74000614ec22e6a7f66ea7e867e616026a27aebdc143"
  fi

  local families
  families="$(typst fonts --font-path "$FONT_DIR")"
  grep -qx "Atkinson Hyperlegible" <<<"$families" \
    || die "font family 'Atkinson Hyperlegible' not found by typst"
  grep -qx "JetBrains Mono NL" <<<"$families" \
    || die "font family 'JetBrains Mono NL' not found by typst"
  log "typst sees both font families"
}

install_typst
install_fonts
log "done: $(typst --version)"
