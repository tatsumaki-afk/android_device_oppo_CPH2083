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

# 1. Salin init.cph2083.rc & skrip routing hotspot ap0 <-> ccmni0 ke payload
[ -f "$REPO_ROOT/rootdir/init.cph2083.rc" ] && cp -a "$REPO_ROOT/rootdir/init.cph2083.rc" "$STAGE_PAYLOAD/system/etc/init/init.cph2083.rc"
[ -f "$REPO_ROOT/configs/scripts/cph2083_hotspot_route.sh" ] && cp -a "$REPO_ROOT/configs/scripts/cph2083_hotspot_route.sh" "$STAGE_PAYLOAD/system/bin/cph2083_hotspot_route.sh"
chmod 0755 "$STAGE_PAYLOAD/system/bin/cph2083_hotspot_route.sh" 2>/dev/null || true

# 2. Salin cuplikan properti CPH2083 & policy fingerprint/netd untuk referensi payload
[ -f "$REPO_ROOT/cph2083.prop" ] && cp -a "$REPO_ROOT/cph2083.prop" "$STAGE_PAYLOAD/system/etc/cph2083_build.prop"
[ -f "$REPO_ROOT/sepolicy/private/fingerprint.te" ] && cp -a "$REPO_ROOT/sepolicy/private/fingerprint.te" "$STAGE_PAYLOAD/vendor/etc/sepolicy/fingerprint.te"
[ -f "$REPO_ROOT/sepolicy/private/netd.te" ] && cp -a "$REPO_ROOT/sepolicy/private/netd.te" "$STAGE_PAYLOAD/vendor/etc/sepolicy/netd.te"

# 3. Cek string/referensi Silead fingerprint HAL jika file tersedia di sistem/vendor
FP_SO=$(su -c "find /system /vendor /product -name 'fingerprint.silead.default.so' 2>/dev/null | head -n 1" || true)
if [ -n "${FP_SO:-}" ]; then
  echo "[*] Terdeteksi fingerprint HAL: $FP_SO"
  su -c "strings '$FP_SO' 2>/dev/null | grep -iE 'silead|fp|tee|uhid' | head -n 10" || true
else
  echo "[i] fingerprint.silead.default.so belum terdeteksi di path sistem aktif (normal saat di-stage di Termux)."
fi

echo "[+] Payload perbaikan level ROM siap dikemas menjadi ZIP."
