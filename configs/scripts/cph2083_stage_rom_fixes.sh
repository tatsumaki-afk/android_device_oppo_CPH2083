#!/usr/bin/env bash
set -euo pipefail

WORK_DIR="${1:-$HOME/CPH2083_Repack}"
STAGE_PAYLOAD="$WORK_DIR/work/payload_files"
REPO_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"

mkdir -p \
  "$STAGE_PAYLOAD/system/etc/init" \
  "$STAGE_PAYLOAD/system/bin" \
  "$STAGE_PAYLOAD/vendor/etc/sepolicy"

echo "[*] Menyiapkan payload perbaikan level ROM CPH2083 di: $STAGE_PAYLOAD"

[ -f "$REPO_ROOT/rootdir/init.cph2083.rc" ] && cp -a "$REPO_ROOT/rootdir/init.cph2083.rc" "$STAGE_PAYLOAD/system/etc/init/init.cph2083.rc"
[ -f "$REPO_ROOT/configs/scripts/cph2083_hotspot_route.sh" ] && cp -a "$REPO_ROOT/configs/scripts/cph2083_hotspot_route.sh" "$STAGE_PAYLOAD/system/bin/cph2083_hotspot_route.sh"
chmod 0755 "$STAGE_PAYLOAD/system/bin/cph2083_hotspot_route.sh" 2>/dev/null || true

[ -f "$REPO_ROOT/cph2083.prop" ] && cp -a "$REPO_ROOT/cph2083.prop" "$STAGE_PAYLOAD/system/etc/cph2083_build.prop"
[ -f "$REPO_ROOT/sepolicy/private/fingerprint.te" ] && cp -a "$REPO_ROOT/sepolicy/private/fingerprint.te" "$STAGE_PAYLOAD/vendor/etc/sepolicy/fingerprint.te"
[ -f "$REPO_ROOT/sepolicy/private/netd.te" ] && cp -a "$REPO_ROOT/sepolicy/private/netd.te" "$STAGE_PAYLOAD/vendor/etc/sepolicy/netd.te"

# Validasi keberadaan file konteks SELinux utama agar tidak ada path hilang
for ctx in "$REPO_ROOT/sepolicy/private/file_contexts" "$REPO_ROOT/sepolicy/private/property_contexts" "$REPO_ROOT/prebuilt/dtbo.img"; do
  if [ -e "$ctx" ]; then
    echo "[+] Valid: $ctx"
  else
    echo "[!] Hilang: $ctx"
  fi
done

FP_SO=$(su -c "find /system /vendor /product -name 'fingerprint.silead.default.so' 2>/dev/null | head -n 1" || true)
if [ -n "${FP_SO:-}" ]; then
  echo "[*] Terdeteksi fingerprint HAL: $FP_SO"
fi

# 4. Sertakan boot_ksu.img ke payload ROM jika sudah tersedia
if [ -f "$WORK_DIR/work/boot_ksu.img" ]; then
  cp -a "$WORK_DIR/work/boot_ksu.img" "$STAGE_PAYLOAD/boot.img"
  echo "[+] boot_ksu.img disertakan sebagai payload_files/boot.img"
fi

echo "[+] Payload perbaikan level ROM siap dikemas menjadi ZIP."
