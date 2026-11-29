#!/usr/bin/env bash
set -euo pipefail

echo "[*] Diagnostik jaringan CPH2083 (MT6765)..."
echo "    - ip_forward : $(su -c 'cat /proc/sys/net/ipv4/ip_forward' 2>/dev/null || echo 'N/A')"
echo "    - iface ccmni: $(su -c 'ip -o link show' 2>/dev/null | awk -F': ' '/ccmni/ {print $2}' | tr '\n' ' ')"
echo ""
echo "    - iface ap0  : $(su -c 'ip -o link show' 2>/dev/null | awk -F': ' '/ap0/ {print $2}' | tr '\n' ' ')"
echo ""
echo "    - NAT POSTROUTING:"
su -c "iptables -t nat -L POSTROUTING -n -v" 2>/dev/null | head -n 12 || true
echo "    - dnsmasq PID:"
su -c "pgrep -a dnsmasq" 2>/dev/null || echo "      (tidak aktif)"
