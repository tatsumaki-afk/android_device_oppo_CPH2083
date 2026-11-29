#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
ERR=0

echo "[*] Menjalankan pre-flight check build untuk OPPO A12 (CPH2083 / MT6765)..."

# 1. Cek duplikasi kunci properti antara cph2083.prop dan vendor.prop
if [ -f "$REPO_ROOT/cph2083.prop" ] && [ -f "$REPO_ROOT/vendor.prop" ]; then
  DUP_KEYS=$(comm -12 \
    <(awk -F= '/^[[:space:]]*[a-zA-Z0-9._-]+=/ {print $1}' "$REPO_ROOT/cph2083.prop" | sort -u) \
    <(awk -F= '/^[[:space:]]*[a-zA-Z0-9._-]+=/ {print $1}' "$REPO_ROOT/vendor.prop" | sort -u) || true)
  if [ -n "$DUP_KEYS" ]; then
    echo "[!] Kunci properti sama di cph2083.prop & vendor.prop:"
    echo "$DUP_KEYS" | sed 's/^/    - /'
  else
    echo "[+] Tidak ada kunci properti bentrok antara cph2083.prop dan vendor.prop."
  fi
fi

# 2. Cek definisi modul rootdir di rootdir/Android.mk (termasuk loop init*.rc)
if [ -f "$REPO_ROOT/rootdir/Android.mk" ]; then
  for mod in fstab.mt6765 init.rc init.cph2083.rc init.usb.rc init.zygote64_32.rc; do
    if grep -qE "LOCAL_MODULE[[:space:]]*:=[[:space:]]*${mod}([[:space:]]|$)" "$REPO_ROOT/rootdir/Android.mk"; then
      echo "[+] Modul rootdir terdefinisi: $mod"
    elif [[ "$mod" == init*.rc ]] && grep -q "init\*\.rc" "$REPO_ROOT/rootdir/Android.mk" && [ -f "$REPO_ROOT/rootdir/$mod" ]; then
      echo "[+] Modul rootdir terdefinisi via init*.rc: $mod"
    else
      echo "[!] Modul rootdir tidak ditemukan di rootdir/Android.mk: $mod"
      ERR=$((ERR + 1))
    fi
  done
else
  echo "[!] rootdir/Android.mk tidak ditemukan."
  ERR=$((ERR + 1))
fi

# 3. Cek konfigurasi VINTF & SELinux di BoardConfig.mk
grep -q "BOARD_SEPOLICY_DIRS" "$REPO_ROOT/BoardConfig.mk" && echo "[+] BOARD_SEPOLICY_DIRS aktif." || { echo "[!] BOARD_SEPOLICY_DIRS hilang."; ERR=$((ERR + 1)); }
grep -q "BOARD_PREBUILT_DTBOIMAGE" "$REPO_ROOT/BoardConfig.mk" && echo "[+] BOARD_PREBUILT_DTBOIMAGE aktif." || { echo "[!] BOARD_PREBUILT_DTBOIMAGE hilang."; ERR=$((ERR + 1)); }

if [ "$ERR" -eq 0 ]; then
  echo "[+] Pre-flight check selesai: 0 error."
  exit 0
else
  echo "[!] Pre-flight check selesai dengan $ERR error."
  exit 1
fi
