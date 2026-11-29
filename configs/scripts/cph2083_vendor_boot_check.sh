#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
KERN_ROOT="$REPO_ROOT/../android_kernel_oppo_mt6765"
VENDOR_LOCAL="/sdcard/CPH2083_Tree/vendor/oppo/CPH2083"

echo "[*] Cek vendor lokal (tanpa push GitHub):"
if su -c "[ -d '$VENDOR_LOCAL' ]" 2>/dev/null; then
  echo "[+] Direktori vendor lokal ditemukan: $VENDOR_LOCAL"
  su -c "find '$VENDOR_LOCAL' -maxdepth 3 2>/dev/null | head -n 15" || true
else
  echo "[i] Direktori $VENDOR_LOCAL belum ditemukan atau belum dapat diakses."
fi

echo ""
echo "[*] Cek ukuran & magic header DTBO, boot.img, dan kernel:"
for img in "$REPO_ROOT/prebuilt/dtbo.img" "$KERN_ROOT/extracted/boot.img" "$KERN_ROOT/extracted/out/kernel"; do
  if [ -e "$img" ]; then
    ls -lh "$img"
    MAGIC_HEX=$(od -An -tx1 -N8 "$img" 2>/dev/null | xargs || true)
    MAGIC_ASC=$(LC_ALL=C od -An -ta -N8 "$img" 2>/dev/null | xargs || true)
    echo "    - Magic hex : ${MAGIC_HEX:-N/A}"
    echo "    - Magic asc : ${MAGIC_ASC:-N/A}"
  else
    echo "[!] File tidak ada: $img"
  fi
done
