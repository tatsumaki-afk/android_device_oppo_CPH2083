#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
KERN_ROOT="$REPO_ROOT/../android_kernel_oppo_mt6765"
REPACK_DIR="$HOME/CPH2083_Repack"

echo "=== RINGKASAN PROYEK OPPO A12 (CPH2083 / MT6765) ==="
echo "[Device Repo] $(git -C "$REPO_ROOT" rev-parse --short HEAD 2>/dev/null || echo 'N/A') ($(git -C "$REPO_ROOT" status -s 2>/dev/null | wc -l) untracked/modified)"
echo "[Kernel Repo] $(git -C "$KERN_ROOT" rev-parse --short HEAD 2>/dev/null || echo 'N/A') ($(git -C "$KERN_ROOT" status -s 2>/dev/null | wc -l) untracked/modified)"
echo "[Vendor Loc ] $(su -c '[ -d /sdcard/CPH2083_Tree/vendor/oppo/CPH2083 ] && echo ADA || echo BELUM'" 2>/dev/null || echo "CEK_SU")"
echo "[Repack Out ] $(ls -lh "$REPACK_DIR/out" 2>/dev/null | awk 'NR>1 {print $9 " (" $5 ")"}' | tr '\n' ' ' || echo 'kosong')"
echo ""
