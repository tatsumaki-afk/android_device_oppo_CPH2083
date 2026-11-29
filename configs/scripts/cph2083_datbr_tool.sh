#!/usr/bin/env bash
set -euo pipefail

MODE="${1:-}"
PREFIX="${2:-system}"
WORK_DIR="${3:-$HOME/CPH2083_Repack/work}"

mkdir -p "$WORK_DIR"

usage() {
  echo "Penggunaan:"
  echo "  $0 unpack <prefix: system|vendor> [work_dir]"
  echo "  $0 pack   <prefix: system|vendor> [work_dir]"
}

case "$MODE" in
  unpack)
    BR_FILE="$WORK_DIR/${PREFIX}.new.dat.br"
    DAT_FILE="$WORK_DIR/${PREFIX}.new.dat"
    [ -f "$BR_FILE" ] || { echo "[!] File tidak ditemukan: $BR_FILE"; exit 1; }
    echo "[*] Mendekompresi $BR_FILE -> $DAT_FILE ..."
    brotli -d "$BR_FILE" -o "$DAT_FILE"
    echo "[+] Selesai: $DAT_FILE"
    ;;
  pack)
    DAT_FILE="$WORK_DIR/${PREFIX}.new.dat"
    BR_FILE="$WORK_DIR/${PREFIX}.new.dat.br"
    [ -f "$DAT_FILE" ] || { echo "[!] File tidak ditemukan: $DAT_FILE"; exit 1; }
    echo "[*] Mengompresi $DAT_FILE -> $BR_FILE (level 6) ..."
    brotli -q 6 -f "$DAT_FILE" -o "$BR_FILE"
    echo "[+] Selesai: $BR_FILE"
    ;;
  *)
    usage
    exit 1
    ;;
esac
