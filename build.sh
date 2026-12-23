#!/bin/bash
set -e

echo "=== [1/3] Packing initramfs.cpio.gz ==="
rm -f rootfs/initramfs.cpio.gz
(cd rootfs && find . -print0 | cpio --null -ov --format=newc | gzip -9 > ../initramfs.cpio.gz)

echo "=== [2/3] Preparing GRUB ISO layout ==="
mkdir -p iso/boot/grub
cp bzImage initramfs.cpio.gz iso/boot/

cat << 'GRUBEOF' > iso/boot/grub/grub.cfg
set timeout=3
set default=0

menuentry "Redstone Linux 1.0 (Bash + BusyBox)" {
    linux /boot/bzImage console=ttyS0
    initrd /boot/initramfs.cpio.gz
}

menuentry "Redstone Linux 1.0 (Verbose Boot Logs)" {
    linux /boot/bzImage console=ttyS0
    initrd /boot/initramfs.cpio.gz
}
GRUBEOF

echo "=== [3/3] Building redstone-linux.iso ==="
grub-mkrescue -o redstone-linux.iso iso

echo ""
ls -lh redstone-linux.iso
echo "Build complete!"
