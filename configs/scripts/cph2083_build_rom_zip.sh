#!/usr/bin/env bash
set -euo pipefail

WORK_DIR="${1:-$HOME/CPH2083_Repack}"
STAGE_DIR="$WORK_DIR/zip_stage"
OUT_ZIP="${2:-$WORK_DIR/out/ROM_CPH2083_MT6765_LOCAL.zip}"

mkdir -p "$STAGE_DIR/META-INF/com/google/android" "$(dirname "$OUT_ZIP")"

cat << 'UPD_SCRIPT' > "$STAGE_DIR/META-INF/com/google/android/update-binary"
#!/sbin/sh
OUTFD=$2
ZIPFILE=$3

ui_print() {
  echo "ui_print $1" >> /proc/self/fd/$OUTFD
  echo "ui_print" >> /proc/self/fd/$OUTFD
}

ui_print "=========================================="
ui_print " OPPO A12 (CPH2083 / MT6765) ROM Package "
ui_print "=========================================="
unzip -o "$ZIPFILE" "payload/*" -d /tmp/cph2083_pkg >/dev/null 2>&1
ui_print "[+] Paket diekstrak ke /tmp/cph2083_pkg"
exit 0
UPD_SCRIPT
chmod 0755 "$STAGE_DIR/META-INF/com/google/android/update-binary"

printf "#!/sbin/sh\nexit 0\n" > "$STAGE_DIR/META-INF/com/google/android/updater-script"
chmod 0644 "$STAGE_DIR/META-INF/com/google/android/updater-script"

mkdir -p "$STAGE_DIR/payload"
if [ -d "$WORK_DIR/work/payload_files" ]; then
  cp -a "$WORK_DIR/work/payload_files/." "$STAGE_DIR/payload/"
fi

cd "$STAGE_DIR"
rm -f "$OUT_ZIP"
zip -r9 "$OUT_ZIP" . >/dev/null

echo "[+] Paket ROM ZIP lokal berhasil dibuat: $OUT_ZIP"
ls -lh "$OUT_ZIP"
