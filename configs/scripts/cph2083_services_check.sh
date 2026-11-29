#!/usr/bin/env bash
set -euo pipefail

echo "[*] Memeriksa services.jar, OAT arm64, dan system_server..."
for f in \
  /system/framework/services.jar \
  /system/framework/oat/arm64/services.art \
  /system/framework/oat/arm64/services.odex \
  /system/framework/oat/arm64/services.vdex
do
  su -c "ls -lh '$f'" 2>/dev/null || echo "    [!] Tidak ditemukan: $f"
done

echo "[*] Status proses system_server:"
su -c "ps -A | grep -E 'PID|system_server'" 2>/dev/null || true
