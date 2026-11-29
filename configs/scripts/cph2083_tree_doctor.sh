#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
KERN_ROOT="$REPO_ROOT/../android_kernel_oppo_mt6765"
ERR=0

check_path() {
  local target="$1"
  local label="$2"
  if [ -e "$target" ]; then
    echo "[OK] $label -> $target"
  else
    echo "[ERR] $label hilang -> $target"
    ERR=$((ERR + 1))
  fi
}

echo "[*] Menjalankan audit integritas tree OPPO A12 (CPH2083 / MT6765)..."

check_path "$REPO_ROOT/AndroidProducts.mk" "AndroidProducts.mk"
check_path "$REPO_ROOT/aosp_CPH2083.mk" "aosp_CPH2083.mk"
check_path "$REPO_ROOT/lineage_CPH2083.mk" "lineage_CPH2083.mk"
check_path "$REPO_ROOT/device_CPH2083.mk" "device_CPH2083.mk"
check_path "$REPO_ROOT/BoardConfig.mk" "BoardConfig.mk"
check_path "$REPO_ROOT/cph2083.prop" "cph2083.prop"
check_path "$REPO_ROOT/vendor.prop" "vendor.prop"
check_path "$REPO_ROOT/prebuilt/dtbo.img" "prebuilt/dtbo.img"
check_path "$REPO_ROOT/rootdir/init.cph2083.rc" "rootdir/init.cph2083.rc"
check_path "$REPO_ROOT/sepolicy/private/file_contexts" "sepolicy/private/file_contexts"
check_path "$REPO_ROOT/sepolicy/private/property_contexts" "sepolicy/private/property_contexts"
check_path "$REPO_ROOT/sepolicy/private/fingerprint.te" "sepolicy/private/fingerprint.te"
check_path "$REPO_ROOT/sepolicy/private/netd.te" "sepolicy/private/netd.te"
check_path "$REPO_ROOT/sepolicy/public/hal_light.te" "sepolicy/public/hal_light.te"
check_path "$REPO_ROOT/vintf/manifest.xml" "vintf/manifest.xml"
check_path "$REPO_ROOT/vintf/compatibility_matrix.xml" "vintf/compatibility_matrix.xml"
check_path "$KERN_ROOT/arch/arm64/configs/cph2083_defconfig" "Kernel cph2083_defconfig"
check_path "$KERN_ROOT/scripts/cph2083/attach_mt6765_source.sh" "Kernel attach_mt6765_source.sh"
check_path "$KERN_ROOT/extracted/out/kernel" "Kernel extracted/out/kernel"

echo "[*] Pemeriksaan properti bebas debug di cph2083.prop:"
grep -E "^(ro\.debuggable|ro\.adb\.secure|ro\.build\.type|ro\.build\.tags)=" "$REPO_ROOT/cph2083.prop" || true

if [ "$ERR" -eq 0 ]; then
  echo "[+] Audit selesai: 0 error, tree konsisten."
  exit 0
else
  echo "[!] Audit selesai dengan $ERR error."
  exit 1
fi
