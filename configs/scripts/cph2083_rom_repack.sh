#!/usr/bin/env bash
set -euo pipefail

WORK_DIR="${1:-/sdcard/CPH2083_Repack}"
mkdir -p "$WORK_DIR/backup" "$WORK_DIR/out"

echo "[*] Direktori kerja ROM repack CPH2083: $WORK_DIR"
echo "    - Backup : $WORK_DIR/backup"
echo "    - Output : $WORK_DIR/out"

if [ -e /dev/block/platform/bootdevice/by-name/boot ] && [ ! -f "$WORK_DIR/backup/boot.img" ]; then
  su -c "dd if=/dev/block/platform/bootdevice/by-name/boot of='$WORK_DIR/backup/boot.img' bs=4M 2>/dev/null"
  echo "[+] Backup boot.img tersimpan."
fi

if [ -e /dev/block/platform/bootdevice/by-name/dtbo ] && [ ! -f "$WORK_DIR/backup/dtbo.img" ]; then
  su -c "dd if=/dev/block/platform/bootdevice/by-name/dtbo of='$WORK_DIR/backup/dtbo.img' bs=4M 2>/dev/null"
  echo "[+] Backup dtbo.img tersimpan."
fi
