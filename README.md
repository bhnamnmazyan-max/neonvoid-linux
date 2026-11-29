<div align="center">

# 🌌 NeonVoid Linux

**An Arch-based live ISO with the COSMIC Wayland desktop, a neon “hacker” theme,
and global auto-tiling out of the box.**

[![Base](https://img.shields.io/badge/base-Arch%20Linux-1793d1?logo=archlinux&logoColor=white)](https://archlinux.org/)
[![Desktop](https://img.shields.io/badge/desktop-COSMIC%20Wayland-8957e5)](#)
[![Arch](https://img.shields.io/badge/arch-x86__64-4c8eda)](#)
[![Theme](https://img.shields.io/badge/accent-%2300FF9C-00ff9c)](#)

[English](README.md) · [فارسی](README.fa.md)

</div>

---

## 🧩 What's inside

| Part | Detail |
|---|---|
| **Base** | Arch Linux, `linux` kernel, Intel/AMD microcode, NetworkManager |
| **Desktop** | Full `cosmic` group on Wayland (compositor: `cosmic-comp`) |
| **Tiling** | `autotile = true` and `autotile_behavior = Global` — every window tiles on every workspace |
| **Theme** | `NeonVoid Dark`: near-black background, `#00FF9C` neon accent, soft corners, frosted glass |
| **Wallpaper** | Dark matrix/cyber artwork at `/usr/share/backgrounds/neonvoid/neonvoid-dark.jpg` |
| **Shell** | Neon bash prompt + `fastfetch` + `btop` + `rg`/`fd`/`fzf` |
| **Login** | `greetd` with direct autologin into COSMIC (live media only) |

## 🚀 Build

Only buildable on **Arch Linux** (or an `archiso` container) with root:

```bash
sudo pacman -S archiso
sudo ./build.sh
```

Output: `out/neonvoid-<date>-x86_64.iso`

Without the script:

```bash
sudo mkarchiso -v -w work -o out .
```

### Test in QEMU

```bash
qemu-system-x86_64 -enable-kvm -m 4G -smp 4 \
  -drive file=out/neonvoid-*.iso,media=cdrom,readonly=on \
  -boot d -vga virtio -display gtk
```

For UEFI, use an OVMF firmware file instead of `-boot d`.

## 🔑 Live session login

```
user:     neonvoid
password: neonvoid     (sudo without password)
```

The COSMIC session with the NeonVoid theme starts immediately.

### Tiling keys

| Key | Action |
|---|---|
| `Super` + arrows | Move focus between tiled windows |
| `Super` + `Shift` + arrows | Move/swap windows |
| `Super` + `Y` | Toggle auto-tiling |
| `Super` + `Q` | Close window |
| `Super` + `T` | Terminal |
| `Super` + `Enter` | App launcher |

## 💾 Install to disk

1. On the live system, run the official Arch installer:

   ```bash
   sudo archinstall
   ```

   Pick **COSMIC** under Desktop (or install without a desktop and run
   `sudo pacman -S cosmic` later).

2. After installation, copy the branding and theme into the installed system:

   ```bash
   sudo neonvoid-post-install /mnt
   ```

   This transfers the theme, wallpaper, theme script, and `skel` configs. The theme is
   applied automatically on first login.

## 🎨 Customizing the theme

- Theme file: `airootfs/usr/share/neonvoid/theme/neonvoid-dark.ron` (COSMIC's RON format)
- Colors: the `palette` section — `accent`, `accent_green`, `bg_color`, tiling `gaps`,
  `is_frosted`.
- Apply manually after editing:

  ```bash
  cosmic-settings appearance import /usr/share/neonvoid/theme/neonvoid-dark.ron
  ```

- Wallpaper: replace the image and update its path in
  `airootfs/etc/skel/.config/cosmic/com.system76.CosmicBackground/v1/all`.

## 🗂 Project layout

```
profiledef.sh              ISO definition (name, boot modes, permissions)
packages.x86_64            packages in the image
pacman.conf                pacman config used for the build
build.sh                   ISO build script
efiboot/                   systemd-boot entries (UEFI)
syslinux/                  BIOS boot menu
airootfs/                  files copied into the image
  root/customize_airootfs.sh   runs in chroot during build (user, services, locale)
  etc/greetd/config.toml       autologin into COSMIC
  etc/xdg/autostart/           applies the theme on first login
  etc/skel/                    default user config (theme, tiling, wallpaper, shell)
  usr/local/bin/               neonvoid scripts
  usr/share/neonvoid/theme/    theme file
  usr/share/backgrounds/       wallpaper
```

## ⚠️ Limitations

- The ISO can only be built on Linux/Arch; this project was authored on Windows and is
  **syntax-checked but not built**.
- Passwordless autologin is for live media only. An installed system uses the normal
  `cosmic-greeter`.
- The theme is imported via COSMIC's official CLI (`cosmic-settings appearance import`);
  the RON format may change between COSMIC releases.

## 📄 License

No license file yet — add one before publishing.
