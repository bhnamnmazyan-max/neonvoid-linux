#!/usr/bin/env bash
# Runs INSIDE the Arch WSL distro: prefetch all ISO packages (with retries)
# and then build the ISO. Usage: wsl -d archlinux -u root -- /work/build-wsl.sh
set -uo pipefail

[ -f /var/lib/pacman/db.lck ] && ! pgrep -x pacman >/dev/null && rm -f /var/lib/pacman/db.lck

mapfile -t pkgs < <(grep -vE '^[[:space:]]*(#|$)' /work/neonvoid/packages.x86_64)
echo "== packages: ${#pkgs[@]} =="

for i in 1 2 3 4 5; do
  echo "== package download attempt $i =="
  if pacman -Syuw --noconfirm --needed "${pkgs[@]}"; then
    echo "== download complete =="
    break
  fi
  sleep 10
done

if [ "${KEEP:-0}" = "1" ] && [ -d /work/work/x86_64/airootfs ]; then
  echo "== reusing existing chroot (KEEP=1) =="
  rm -rf /work/out
  mkdir -p /work/out
else
  echo "== cleaning previous build =="
  rm -rf /work/work /work/out
  mkdir -p /work/out
fi

echo "== mkarchiso =="
mkarchiso -v -w /work/work -o /work/out /work/neonvoid 2>&1 | tee /work/build.log
rc=${PIPESTATUS[0]}
echo "BUILD_EXIT=$rc"
exit "$rc"
