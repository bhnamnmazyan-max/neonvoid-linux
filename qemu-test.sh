#!/usr/bin/env bash
# Boot the NeonVoid ISO in QEMU/KVM and capture screenshots through the
# QEMU monitor (works headless inside WSL).
#
#   ./qemu-test.sh [iso] [screenshot-dir]
#
# Requires: qemu-system-x86_64, socat, imagemagick.
set -uo pipefail

iso="${1:-$(ls /work/out/*.iso 2>/dev/null | head -1)}"
out="${2:-/work/shots}"
sock=/tmp/neonvoid-mon.sock

if [ ! -f "$iso" ]; then
  echo "ISO not found: $iso" >&2
  exit 1
fi
mkdir -p "$out"
rm -f "$sock" "$out"/*.png "$out"/*.ppm

qemu-system-x86_64 \
  -machine q35,accel=kvm -cpu host -m 4096 -smp 4 \
  -drive file="$iso",media=cdrom,readonly=on -boot d \
  -device virtio-vga -display none -vnc 127.0.0.1:1 \
  -monitor "unix:$sock,server,nowait" \
  -netdev user,id=n0 -device virtio-net-pci,netdev=n0 \
  -daemonize -pidfile /tmp/neonvoid-qemu.pid || exit 1

echo "QEMU pid: $(cat /tmp/neonvoid-qemu.pid)"

monitor() { printf '%s\n' "$1" | socat - "UNIX-CONNECT:$sock" >/dev/null 2>&1; }

shot() {
  printf 'screendump %s/%s.ppm\n' "$out" "$1" | socat - "UNIX-CONNECT:$sock" >/dev/null 2>&1
  sleep 2
  if [ -f "$out/$1.ppm" ]; then
    magick "$out/$1.ppm" "$out/$1.png" && rm -f "$out/$1.ppm"
    echo "captured $1"
  else
    echo "screendump failed for $1" >&2
  fi
}

sleep 11
shot 01-syslinux-menu
sleep 4
shot 01b-syslinux-menu

# Boot the highlighted entry right away instead of waiting for the timeout.
monitor "sendkey ret"

sleep 40
shot 02-kernel-boot
sleep 50
shot 03-session-start
sleep 70
shot 04-desktop

# Open the COSMIC launcher (Super) to show theme accents, then close it.
printf 'sendkey meta_l\n' | socat - "UNIX-CONNECT:$sock" >/dev/null 2>&1
sleep 4
shot 05-launcher
printf 'sendkey esc\n' | socat - "UNIX-CONNECT:$sock" >/dev/null 2>&1
sleep 5
shot 06-desktop-idle

echo "still running: $(kill -0 "$(cat /tmp/neonvoid-qemu.pid)" 2>/dev/null && echo yes || echo no)"
