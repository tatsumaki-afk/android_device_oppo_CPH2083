#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
KERN_ROOT="$REPO_ROOT/../android_kernel_oppo_mt6765"
VENDOR_LOCAL="/sdcard/CPH2083_Tree/vendor/oppo/CPH2083"

echo "[*] Cek vendor lokal (tanpa push GitHub):"
if [ -d "$VENDOR_LOCAL" ]; then
  echo "[+] Direktori vendor lokal ditemukan: $VENDOR_LOCAL"
  find "$VENDOR_LOCAL" -maxdepth 3 | head -n 15
else
  echo "[i] Direktori $VENDOR_LOCAL belum ditemukan di path tersebut (cek jalur vendor lokal jika berbeda)."
fi

echo ""
echo "[*] Cek ukuran & tipe file DTBO dan boot.img:"
for img in "$REPO_ROOT/prebuilt/dtbo.img" "$KERN_ROOT/extracted/boot.img" "$KERN_ROOT/extracted/out/kernel"; do
  if [ -e "$img" ]; then
    ls -lh "$img"
    file "$img" 2>/dev/null || true
  else
    echo "[!] File tidak ada: $img"
  fi
done
