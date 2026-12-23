# redstone-linux
Redstone linux - lightweight console linux distributive that is maintained by 11-year old boy(yeah its me)

# 🔴 Redstone Linux

![Version](https://img.shields.io/badge/version-1.0.0-green?style=for-the-badge)
![Kernel](https://img.shields.io/badge/kernel-Linux%207.0-yellow?style=for-the-badge)
![Shell](https://img.shields.io/badge/shell-GNU%20Bash%20%2B%20BusyBox-orange?style=for-the-badge)
![Architecture](https://img.shields.io/badge/arch-x86__64-blue?style=for-the-badge)

**Redstone Linux** is a minimalist, ultra-fast, custom-built `x86_64` Linux distribution engineered from scratch. Built around a pure **Linux Kernel 7.0 + GNU Bash + BusyBox** stack, it boots straight into an interactive shell in seconds with zero bloated packages or heavy GUI overhead ⚡️🐧

---

## ✨ Key Features

- **⚡ Instant Boot:** Boots straight from a GRUB-powered ISO into a custom `/init` script.
- **🎛️ Full Job Control:** Proper TTY session handling via `setsid cttyhack` (`Ctrl+C`, background jobs, clean terminal).
- **🛠️ Custom Built-in CLI Utilities:**
  - `sysinfo` 💻 — displays real-time kernel version, CPU model, and available RAM.
  - `calc` 🧮 — fast command-line arithmetic calculator (e.g. `calc 2+2`).
  - `madeby` 🏷️ — displays developer credits and system build info.
- **💿 Bootable GRUB ISO:** Includes both standard (`quiet`) and `Verbose Boot Logs` modes for debugging.

---

## 🚀 Quick Start (QEMU)

1. Download the latest **`redstone-linux.iso`** from the **Releases** section on the right.
2. Boot it directly in QEMU:

```bash
qemu-system-x86_64 -cdrom redstone-linux.iso -m 1024M -nographic
```

*(You can also boot `redstone-linux.iso` in VirtualBox, UTM, 86Box, or flash it onto a USB drive for bare-metal testing).*

---

## 🏗️ Project Structure

```text
redstone-linux/
├── build.sh          # Automated initramfs & GRUB ISO build script
├── README.md         # Documentation
└── rootfs/
    ├── init          # Custom PID 1 startup script (GNU Bash)
    └── bin/
        ├── calc      # CLI calculator utility
        └── madeby    # System credits command
```

---

## 🔧 Building from Source

To build your own custom ISO image from the repository source:

1. Place your compiled `x86_64` Linux kernel (`bzImage`) into the project root.
2. Put static binaries of `bash` and `busybox` (along with BusyBox symlinks) into `rootfs/bin/`.
3. Run the automated build script:

```bash
chmod +x build.sh rootfs/init rootfs/bin/*
./build.sh
```

The resulting **`redstone-linux.iso`** will be generated in the root directory.

---

## 👨‍💻 Author

Created from scratch by **Ruslan Aldan** — check out more projects on [GitHub](https://github.com/Zhenis) 🚀
