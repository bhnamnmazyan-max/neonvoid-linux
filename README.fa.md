<div align="center">

# 🌌 NeonVoid Linux

[English](README.md) · **فارسی**

</div>


یک توزیع زنده (Live) بر پایه‌ی **Arch Linux** با میزکار **COSMIC** (ساخته‌ی System76)،
تم تاریک **هکری/نئونی**، و **تایلینگ** فعال به‌صورت پیش‌فرض.

Arch-based live ISO with the COSMIC Wayland desktop, a neon-green "hacker" dark
theme, and global auto-tiling enabled out of the box.

---

## چه چیزی داخلش هست؟

| بخش | توضیح |
| --- | --- |
| سیستم پایه | Arch Linux، هسته‌ی `linux`، microcode اینتل/AMD، NetworkManager |
| میزکار | گروه کامل `cosmic` روی Wayland (compositor: `cosmic-comp`) |
| تایلینگ | `autotile = true` و `autotile_behavior = Global` — همه‌ی پنجره‌ها در همه‌ی ورک‌اسپیس‌ها کاشی می‌شوند |
| تم | `NeonVoid Dark`: پس‌زمینه‌ی مشکی‌مایل‌به‌سبز، اکسنت نئون `#00FF9C`، گوشه‌های نرم، شیشه‌ی مات (frosted) |
| والپیپر | ماتریکس/سایبری تیره در `/usr/share/backgrounds/neonvoid/neonvoid-dark.jpg` |
| شل | پرامپت نئونی bash + `fastfetch` + `btop` + `rg`/`fd`/`fzf` |
| ورود | `greetd` با autologin مستقیم به سشن COSMIC (فقط روی لایو) |

## ساخت ISO

فقط روی **Arch Linux** (یا کانتینر archiso) و با دسترسی root قابل ساخت است:

```bash
sudo pacman -S archiso
sudo ./build.sh
```

خروجی: `out/neonvoid-<تاریخ>-x86_64.iso`

بدون اسکریپت هم می‌شود:

```bash
sudo mkarchiso -v -w work -o out .
```

### اجرا در QEMU (تست)

```bash
qemu-system-x86_64 -enable-kvm -m 4G -smp 4 \
  -drive file=out/neonvoid-*.iso,media=cdrom,readonly=on \
  -boot d -vga virtio -display gtk
```

برای UEFI به‌جای `-boot d` از فایل OVMF استفاده کنید.

## ورود به سیستم لایو

```
user:     neonvoid
password: neonvoid     (sudo بدون رمز)
```

بلافاصله بعد از بالا آمدن، سشن COSMIC با تم NeonVoid بالا می‌آید.

### کلیدهای تایلینگ

| کلید | کار |
| --- | --- |
| `Super` + جهت‌ها | جابه‌جایی فوکوس بین پنجره‌های کاشی‌شده |
| `Super` + `Shift` + جهت‌ها | جابه‌جایی/تعویض پنجره |
| `Super` + `Y` | روشن/خاموش کردن auto-tiling |
| `Super` + `Q` | بستن پنجره |
| `Super` + `T` | ترمینال |
| `Super` + `Enter` | لانچر برنامه‌ها |

## نصب روی دیسک

۱) روی لایو، نصب‌کننده‌ی رسمی Arch را اجرا کنید:

```bash
sudo archinstall
```

در بخش Desktop گزینه‌ی **COSMIC** را انتخاب کنید (یا بدون دیسکتاپ نصب کنید و بعداً
`sudo pacman -S cosmic` بزنید).

۲) بعد از پایان نصب، برندینگ و تم را داخل سیستم نصب‌شده کپی کنید:

```bash
sudo neonvoid-post-install /mnt
```

این کار تم، والپیپر، اسکریپت تم و کانفیگ‌های `skel` (برای کاربرهای جدید و موجود)
را منتقل می‌کند. با اولین ورود، تم خودکار اعمال می‌شود.

## شخصی‌سازی تم

- فایل تم: `airootfs/usr/share/neonvoid/theme/neonvoid-dark.ron` (فرمت RON مخصوص COSMIC)
- رنگ‌ها: بخش `palette` — اکسنت اصلی `accent` و `accent_green`، پس‌زمینه `bg_color`،
  فاصله‌ی بین پنجره‌های کاشی `gaps`، شیشه‌ی مات `is_frosted`.
- اعمال دستی بعد از ویرایش:

```bash
cosmic-settings appearance import /usr/share/neonvoid/theme/neonvoid-dark.ron
```

- والپیپر: تصویر را جایگزین کنید و مسیرش را در
  `airootfs/etc/skel/.config/cosmic/com.system76.CosmicBackground/v1/all` عوض کنید.

## ساختار پروژه

```
profiledef.sh              مشخصات ISO (نام، بوت‌مودها، پرمیشن‌ها)
packages.x86_64            بسته‌های داخل ایمیج
pacman.conf                کانفیگ pacman برای بیلد
build.sh                   اسکریپت ساخت ISO
efiboot/                   ورودی‌های systemd-boot (UEFI)
syslinux/                  منوی بوت BIOS
airootfs/                  فایل‌هایی که داخل ایمیج کپی می‌شوند
  root/customize_airootfs.sh   اجرا داخل chroot هنگام بیلد (یوزر، سرویس‌ها، locale)
  etc/greetd/config.toml       autologin به COSMIC
  etc/xdg/autostart/           اعمال تم در اولین ورود
  etc/skel/                    کانفیگ پیش‌فرض کاربر (تم، تایلینگ، والپیپر، شل)
  usr/local/bin/               اسکریپت‌های neonvoid
  usr/share/neonvoid/theme/    فایل تم
  usr/share/backgrounds/       والپیپر
```

## محدودیت‌ها

- ساخت ISO فقط روی لینوکس/آرچ امکان‌پذیر است؛ این پروژه روی ویندوز فقط نوشته و
  از نظر syntax بررسی شده و **بیلد نشده است**.
- autologin بدون رمز فقط برای رسانه‌ی لایو است. سیستم نصب‌شده روی دیسک از
  `cosmic-greeter` معمولی استفاده می‌کند.
- تم از طریق CLI رسمی COSMIC (`cosmic-settings appearance import`) وارد می‌شود؛
  فرمت RON بین نسخه‌های COSMIC ممکن است تغییر کند.
