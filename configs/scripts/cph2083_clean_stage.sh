#!/usr/bin/env bash
set -euo pipefail

WORK_DIR="${1:-$HOME/CPH2083_Repack}"
echo "[*] Membersihkan direktori staging sementara di: $WORK_DIR/work/zip_stage ..."
rm -rf "$WORK_DIR/work/zip_stage"
mkdir -p "$WORK_DIR/backup" "$WORK_DIR/out" "$WORK_DIR/work"
echo "[+] Staging dibersihkan (backup/ dan out/ tetap dipertahankan)."
