#!/usr/bin/env bash
# Runs inside the ISO chroot while mkarchiso builds the image.
set -euo pipefail

# Live user, passwordless sudo (live media only).
if ! id neonvoid >/dev/null 2>&1; then
  useradd -m -G wheel,video,render,audio,input -s /bin/bash -c "NeonVoid Live" neonvoid
  echo 'neonvoid:neonvoid' | chpasswd
fi
if ! grep -q '^%wheel ALL=(ALL:ALL) NOPASSWD: ALL' /etc/sudoers.d/10-neonvoid 2>/dev/null; then
  echo '%wheel ALL=(ALL:ALL) NOPASSWD: ALL' > /etc/sudoers.d/10-neonvoid
  chmod 440 /etc/sudoers.d/10-neonvoid
fi

# Locales: keep English as default, ship Persian for later use.
locale-gen

# Services.
systemctl enable NetworkManager.service
systemctl enable greetd.service
systemctl enable fstrim.timer
# greetd owns tty1; free it from the default getty.
systemctl mask getty@tty1.service

# Live media must not stop on the interactive systemd-firstboot wizard.
systemctl mask systemd-firstboot.service
systemd-machine-id-setup || true

# COSMIC defaults for the live session: dark mode, tiling, wallpaper.
install -d /home/neonvoid/.config
cp -a /etc/skel/.config/. /home/neonvoid/.config/
chown -R neonvoid:neonvoid /home/neonvoid

# Apply the theme once the session comes up (greetd autologin).
echo "NeonVoid image prepared: $(date -u +%FT%TZ)" > /etc/neonvoid-build-stamp
