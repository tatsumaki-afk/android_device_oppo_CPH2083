#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
KERN_ROOT="$REPO_ROOT/../android_kernel_oppo_mt6765"
REPACK_DIR="$HOME/CPH2083_Repack"
VENDOR_DIR="/sdcard/CPH2083_Tree/vendor/oppo/CPH2083"

DEV_HEAD="$(git -C "$REPO_ROOT" rev-parse --short HEAD 2>/dev/null || echo 'N/A')"
DEV_DIRTY="$(git -C "$REPO_ROOT" status -s 2>/dev/null | wc -l | tr -d ' ')"
KERN_HEAD="$(git -C "$KERN_ROOT" rev-parse --short HEAD 2>/dev/null || echo 'N/A')"
KERN_DIRTY="$(git -C "$KERN_ROOT" status -s 2>/dev/null | wc -l | tr -d ' ')"

if su -c "[ -d '$VENDOR_DIR' ]" >/dev/null 2>&1; then
  VENDOR_STATE="ADA ($VENDOR_DIR)"
else
  VENDOR_STATE="BELUM TERDETEKSI"
fi

OUT_FILES="$(ls -lh "$REPACK_DIR/out" 2>/dev/null | awk 'NR>1 {printf "%s (%s) ", $9, $5}' || true)"
[ -z "$OUT_FILES" ] && OUT_FILES="kosong"

echo "=== RINGKASAN PROYEK OPPO A12 (CPH2083 / MT6765) ==="
echo "[Device Repo] $DEV_HEAD ($DEV_DIRTY untracked/modified)"
echo "[Kernel Repo] $KERN_HEAD ($KERN_DIRTY untracked/modified)"
echo "[Vendor Loc ] $VENDOR_STATE"
echo "[Repack Out ] $OUT_FILES"
echo ""
