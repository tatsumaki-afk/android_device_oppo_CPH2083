#!/usr/bin/env bash
set -euo pipefail

WAN_IF="${1:-ccmni0}"
AP_IF="${2:-ap0}"

echo "[*] Mengaktifkan IPv4 forwarding dan aturan NAT ($AP_IF <-> $WAN_IF)..."
su -c "sysctl -w net.ipv4.ip_forward=1 >/dev/null"
su -c "iptables -t nat -C POSTROUTING -o '$WAN_IF' -j MASQUERADE 2>/dev/null || iptables -t nat -A POSTROUTING -o '$WAN_IF' -j MASQUERADE"
su -c "iptables -C FORWARD -i '$AP_IF' -o '$WAN_IF' -j ACCEPT 2>/dev/null || iptables -A FORWARD -i '$AP_IF' -o '$WAN_IF' -j ACCEPT"
su -c "iptables -C FORWARD -i '$WAN_IF' -o '$AP_IF' -m state --state RELATED,ESTABLISHED -j ACCEPT 2>/dev/null || iptables -A FORWARD -i '$WAN_IF' -o '$AP_IF' -m state --state RELATED,ESTABLISHED -j ACCEPT"

if su -c "ip link show '$AP_IF' >/dev/null 2>&1"; then
  echo "[*] Status antarmuka $AP_IF:"
  su -c "ip -4 addr show '$AP_IF' | awk '/inet / {print \"    IPv4: \" \$2}'"
fi

if su -c "pgrep -f dnsmasq >/dev/null 2>&1"; then
  echo "[+] Layanan dnsmasq terdeteksi aktif."
else
  echo "[!] Layanan dnsmasq belum berjalan; cek DHCP/DNS hotspot jika perangkat klien gagal dapat IP/DNS."
fi

echo "[+] Aturan forwarding $AP_IF <-> $WAN_IF aktif."
