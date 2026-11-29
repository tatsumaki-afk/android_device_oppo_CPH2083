#!/usr/bin/env bash
set -euo pipefail

MODE="${1:-}"
PREFIX="${2:-system}"
WORK_DIR="${3:-$HOME/CPH2083_Repack/work}"

mkdir -p "$WORK_DIR"

usage() {
  echo "Penggunaan:"
  echo "  $0 to-raw    <prefix: system|vendor> [work_dir]"
  echo "  $0 to-sparse <prefix: system|vendor> [work_dir]"
}

case "$MODE" in
  to-raw)
    IN_IMG="$WORK_DIR/${PREFIX}.img"
    OUT_RAW="$WORK_DIR/${PREFIX}.raw.img"
    [ -f "$IN_IMG" ] || { echo "[!] File tidak ditemukan: $IN_IMG"; exit 1; }
    echo "[*] Mengonversi sparse -> raw: $IN_IMG -> $OUT_RAW ..."
    simg2img "$IN_IMG" "$OUT_RAW"
    echo "[+] Selesai: $OUT_RAW"
    ;;
  to-sparse)
    IN_RAW="$WORK_DIR/${PREFIX}.raw.img"
    OUT_IMG="$WORK_DIR/${PREFIX}.img"
    [ -f "$IN_RAW" ] || { echo "[!] File tidak ditemukan: $IN_RAW"; exit 1; }
    echo "[*] Mengonversi raw -> sparse: $IN_RAW -> $OUT_IMG ..."
    img2simg "$IN_RAW" "$OUT_IMG"
    echo "[+] Selesai: $OUT_IMG"
    ;;
  *)
    usage
    exit 1
    ;;
esac
