# Device Tree for OPPO A12 (CPH2083 / MediaTek MT6765)

## Hardware Overview
- **Device**: OPPO A12 (`CPH2083` / `OP4BFB`)
- **SoC**: MediaTek Helio P35 (`MT6765`)
- **Kernel**: Linux `4.9.117` (`arch/arm64/configs/cph2083_defconfig`)
- **Display**: 6.22" IPS LCD, `720 x 1520` (`320 dpi`)
- **Fingerprint**: Silead (`fingerprint.silead.default.so`)
- **Connectivity**: Dual SIM VoLTE (`ccmni0`), Wi-Fi & Hotspot (`ap0` / `wmtWifi`)

## Lunch Targets
- `aosp_CPH2083-user` / `aosp_CPH2083-userdebug`
- `lineage_CPH2083-user` / `lineage_CPH2083-userdebug`
- `cph2083-user` / `cph2083-userdebug`

## Local Scripts (`configs/scripts/`)
- `cph2083_tree_doctor.sh`: Verifies device/kernel tree structure, SELinux contexts, DTBO, and release-keys properties.
- `cph2083_rom_repack.sh`: Initializes local repack workspace and backs up `boot.img` / `dtbo.img`.
- `cph2083_datbr_tool.sh`: Decompresses and recompresses `*.new.dat.br` partition images via `brotli`.
- `cph2083_sparse_tool.sh`: Converts sparse images (`*.img`) to raw ext4 (`*.raw.img`) and back (`simg2img` / `img2simg`).
- `cph2083_stage_rom_fixes.sh`: Stages ROM-level `init.cph2083.rc`, hotspot routing script, properties, and SELinux references.
- `cph2083_build_rom_zip.sh`: Packages staged ROM payload files into a flashable local ZIP archive.
- `cph2083_hotspot_route.sh`: Configures IPv4 forwarding, NAT masquerading, and TCP MSS clamping (`ap0` <-> `ccmni0`).
- `cph2083_net_diag.sh`: Inspects `ip_forward`, `ccmni`/`ap0` interfaces, NAT rules, and `dnsmasq`.
- `cph2083_rom_health.sh`: Checks runtime build properties, SELinux enforcement, fingerprint/network services, and `dmesg`.
- `cph2083_services_check.sh`: Audits `services.jar`, arm64 OAT files, and `system_server`.
