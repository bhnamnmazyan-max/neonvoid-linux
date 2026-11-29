#!/usr/bin/env bash
# Build the NeonVoid ISO. Must run on Arch Linux (or an archiso container)
# as root, because mkarchiso creates loop devices and a chroot.
set -euo pipefail
cd "${BASH_SOURCE[0]%/*}"

if ! command -v mkarchiso >/dev/null 2>&1; then
  echo "error: mkarchiso not found. Install it with: pacman -S archiso" >&2
  exit 1
fi
if [ "$(id -u)" -ne 0 ]; then
  echo "error: run as root (sudo ./build.sh)" >&2
  exit 1
fi

# Keep the scripts executable even when the project was checked out on a
# filesystem without Unix permissions (e.g. Windows).
chmod 755 airootfs/root/customize_airootfs.sh \
          airootfs/usr/local/bin/neonvoid-apply-theme \
          airootfs/usr/local/bin/neonvoid-post-install

rm -rf work out
mkdir -p out
mkarchiso -v -w work -o out .

echo
echo "ISO ready:"
ls -lh out/*.iso
