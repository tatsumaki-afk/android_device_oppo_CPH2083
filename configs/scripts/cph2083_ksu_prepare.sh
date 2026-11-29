#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
KERN_ROOT="$REPO_ROOT/../android_kernel_oppo_mt6765"
WORK_DIR="${1:-$HOME/CPH2083_Repack}"
NOTES_DIR="$WORK_DIR/work/ksu_patch_notes"

mkdir -p "$NOTES_DIR"

echo "[*] Menyiapkan panduan & checklist patch KernelSU untuk OPPO A12 (CPH2083 / MT6765, 4.9.117)..."

cat << 'NOTE_EOF' > "$NOTES_DIR/README_MT6765_KSU.txt"
Target Perangkat : OPPO A12 (CPH2083 / MT6765)
Kernel Target   : Linux 4.9.117 (arch/arm64/configs/cph2083_defconfig)

1. Defconfig yang sudah disiapkan:
   - CONFIG_KSU=y
   - CONFIG_KPROBES=y
   - CONFIG_HAVE_KPROBES=y
   - CONFIG_KPROBE_EVENTS=y
   - CONFIG_OVERLAY_FS=y
   - CONFIG_KALLSYMS=y
   - CONFIG_KALLSYMS_ALL=y

2. Penautan source KernelSU saat full source kernel MT6765 tersedia:
   - Tempatkan sumber KernelSU di: $KERN_ROOT/drivers/kernelsu
   - Pastikan drivers/Makefile & drivers/Kconfig memuat kernelsu.

3. Manual hooks (jika kprobes mengalami panic pada kernel 4.9.117 MT6765):
   - fs/exec.c
   - fs/open.c
   - fs/read_write.c
   - fs/stat.c
   - drivers/input/input.c

4. Pengemasan hasil boot.img ber-KernelSU:
   - Simpan boot.img hasil build/repack sebagai: $WORK_DIR/work/boot_ksu.img
   - Buat flashable ZIP TWRP: ./configs/scripts/cph2083_build_ksu_zip.sh
   - Masukkan ke payload ROM: ./configs/scripts/cph2083_stage_rom_fixes.sh && ./configs/scripts/cph2083_build_rom_zip.sh
NOTE_EOF

echo "[+] Catatan & checklist patch KernelSU siap di: $NOTES_DIR/README_MT6765_KSU.txt"
