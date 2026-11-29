#!/usr/bin/env bash
set -euo pipefail

DEFAULT_DIR="$HOME/CPH2083_Repack"
WORK_DIR="${1:-$DEFAULT_DIR}"

if ! mkdir -p "$WORK_DIR/backup" "$WORK_DIR/out" "$WORK_DIR/work" 2>/dev/null; then
  echo "[!] Akses ke '$WORK_DIR' ditolak, beralih ke '$DEFAULT_DIR'..."
  WORK_DIR="$DEFAULT_DIR"
  mkdir -p "$WORK_DIR/backup" "$WORK_DIR/out" "$WORK_DIR/work"
fi

echo "[*] Direktori kerja ROM repack CPH2083: $WORK_DIR"
echo "    - Backup : $WORK_DIR/backup"
echo "    - Work   : $WORK_DIR/work"
echo "    - Output : $WORK_DIR/out"

if [ -e /dev/block/platform/bootdevice/by-name/boot ] && [ ! -f "$WORK_DIR/backup/boot.img" ]; then
  su -c "dd if=/dev/block/platform/bootdevice/by-name/boot of='$WORK_DIR/backup/boot.img' bs=4M 2>/dev/null"
  echo "[+] Backup boot.img tersimpan."
fi

if [ -e /dev/block/platform/bootdevice/by-name/dtbo ] && [ ! -f "$WORK_DIR/backup/dtbo.img" ]; then
  su -c "dd if=/dev/block/platform/bootdevice/by-name/dtbo of='$WORK_DIR/backup/dtbo.img' bs=4M 2>/dev/null"
  echo "[+] Backup dtbo.img tersimpan."
fi

echo "[*] Cek utilitas repack tersedia:"
for cmd in brotli python3 simg2img img2simg zip; do
  if command -v "$cmd" >/dev/null 2>&1; then
    echo "    - $cmd: tersedia"
  else
    echo "    - $cmd: belum ada"
  fi
done
