#!/usr/bin/env bash
set -euo pipefail

echo "[*] Cek kesehatan sistem & HAL OPPO A12 (CPH2083 / MT6765)..."
echo "    - Build prop  : $(getprop ro.build.type 2>/dev/null || echo 'N/A') / $(getprop ro.build.tags 2>/dev/null || echo 'N/A')"
echo "    - Debug/ADB   : debuggable=$(getprop ro.debuggable 2>/dev/null || echo 'N/A'), adb.secure=$(getprop ro.adb.secure 2>/dev/null || echo 'N/A')"
echo "    - Fingerprint : $(getprop ro.hardware.fingerprint 2>/dev/null || echo 'default/silead')"
echo "    - SELinux     : $(su -c 'getenforce' 2>/dev/null || echo 'N/A')"

echo "[*] Cek layanan fingerprint & jaringan:"
su -c "ps -A | grep -iE 'fingerprint|silead|netd|dnsmasq|hostapd' | head -n 15" 2>/dev/null || true

echo "[*] Cek error terbaru (dmesg/logcat):"
su -c "dmesg | grep -iE 'silead|ap0|ccmni|sepolicy|avc:' | tail -n 10" 2>/dev/null || true
