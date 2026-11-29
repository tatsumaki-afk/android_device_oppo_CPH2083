#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
KERN_ROOT="$REPO_ROOT/../android_kernel_oppo_mt6765"

echo "[*] Audit manual hooks & modul KernelSU untuk OPPO A12 (CPH2083 / MT6765)..."

if [ -d "$KERN_ROOT/drivers/kernelsu" ]; then
  echo "[+] drivers/kernelsu ditemukan."
else
  echo "[i] drivers/kernelsu belum ada (tautkan saat full source kernel MT6765 dipasang)."
fi

for f in fs/exec.c fs/open.c fs/read_write.c fs/stat.c drivers/input/input.c; do
  if [ -f "$KERN_ROOT/$f" ]; then
    echo "[+] File target hook tersedia: $f"
  else
    echo "[i] File target hook belum ada di tree ringan: $f"
  fi
done
