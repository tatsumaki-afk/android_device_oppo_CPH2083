#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
KERN_ROOT="$REPO_ROOT/../android_kernel_oppo_mt6765"
DEFCONFIG="$KERN_ROOT/arch/arm64/configs/cph2083_defconfig"

echo "[*] Memeriksa kesiapan KernelSU untuk OPPO A12 (CPH2083 / MT6765)..."

if [ -d "$KERN_ROOT/drivers/kernelsu" ]; then
  echo "[+] Direktori drivers/kernelsu terdeteksi."
else
  echo "[i] Direktori drivers/kernelsu belum ada (tautkan saat full source kernel MT6765 dipasang)."
fi

if [ -f "$DEFCONFIG" ]; then
  for opt in CONFIG_KSU CONFIG_KPROBES CONFIG_KPROBE_EVENTS CONFIG_OVERLAY_FS CONFIG_KALLSYMS CONFIG_KALLSYMS_ALL; do
    if grep -qE "^${opt}=(y|m)" "$DEFCONFIG"; then
      echo "[+] $opt aktif di cph2083_defconfig"
    else
      echo "[!] $opt belum aktif di cph2083_defconfig"
    fi
  done
else
  echo "[!] Defconfig tidak ditemukan: $DEFCONFIG"
fi
