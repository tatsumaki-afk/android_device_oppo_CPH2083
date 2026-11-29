#!/usr/bin/env bash
set -euo pipefail

WORK_DIR="${1:-$HOME/CPH2083_Repack}"
SRC_BOOT="${2:-$WORK_DIR/work/boot_ksu.img}"
STAGE_DIR="$WORK_DIR/ksu_zip_stage"
OUT_ZIP="$WORK_DIR/out/KernelSU_CPH2083_MT6765_TWRP.zip"

if [ ! -f "$SRC_BOOT" ]; then
  echo "[!] File boot_ksu.img belum ditemukan di: $SRC_BOOT"
  echo "[i] Taruh boot.img hasil kompilasi KernelSU di $SRC_BOOT lalu jalankan ulang."
  exit 1
fi

mkdir -p "$STAGE_DIR/META-INF/com/google/android" "$(dirname "$OUT_ZIP")"
cp -a "$SRC_BOOT" "$STAGE_DIR/boot_ksu.img"

cat << 'UPD_EOF' > "$STAGE_DIR/META-INF/com/google/android/update-binary"
#!/sbin/sh
OUTFD=$2
ZIPFILE=$3

ui_print() {
  echo "ui_print $1" >> /proc/self/fd/$OUTFD
  echo "ui_print" >> /proc/self/fd/$OUTFD
}

ui_print "=========================================="
ui_print " KernelSU Boot Flasher - OPPO A12 (CPH2083)"
ui_print "=========================================="

BOOT_DEV=""
for p in /dev/block/by-name/boot /dev/block/platform/*/by-name/boot; do
  if [ -e "$p" ]; then
    BOOT_DEV="$p"
    break
  fi
done

if [ -z "$BOOT_DEV" ]; then
  ui_print "[!] Partisi boot tidak ditemukan!"
  exit 1
fi

ui_print "[*] Target partisi: $BOOT_DEV"
mkdir -p /sdcard
dd if="$BOOT_DEV" of=/sdcard/CPH2083_Boot_Stock.img bs=1M 2>/dev/null || true
ui_print "[+] Backup boot lama: /sdcard/CPH2083_Boot_Stock.img"

unzip -o "$ZIPFILE" "boot_ksu.img" -d /tmp/ksu_flash >/dev/null 2>&1 || {
  ui_print "[!] Gagal mengekstrak boot_ksu.img"
  exit 1
}

dd if=/tmp/ksu_flash/boot_ksu.img of="$BOOT_DEV" bs=1M conv=fsync 2>/dev/null || {
  ui_print "[!] Gagal menulis boot_ksu.img ke partisi boot"
  exit 1
}
sync
ui_print "[+] Flash KernelSU boot.img selesai tanpa error."
exit 0
UPD_EOF
chmod 0755 "$STAGE_DIR/META-INF/com/google/android/update-binary"

printf "#!/sbin/sh\nexit 0\n" > "$STAGE_DIR/META-INF/com/google/android/updater-script"
chmod 0644 "$STAGE_DIR/META-INF/com/google/android/updater-script"

cd "$STAGE_DIR"
rm -f "$OUT_ZIP"
zip -r9 "$OUT_ZIP" . >/dev/null
echo "[+] Flashable ZIP TWRP KernelSU siap: $OUT_ZIP"
ls -lh "$OUT_ZIP"
