#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "[*] 1/3 Validasi sintaks seluruh skrip..."
for s in "$SCRIPT_DIR"/*.sh; do
  bash -n "$s"
done
echo "[+] Semua skrip valid secara sintaks."

echo "[*] 2/3 Menjalankan tree doctor..."
"$SCRIPT_DIR/cph2083_tree_doctor.sh"

echo "[*] 3/3 Menjalankan build preflight..."
"$SCRIPT_DIR/cph2083_build_preflight.sh"

echo "[+] Seluruh pemeriksaan CPH2083 lolos dengan 0 error."
