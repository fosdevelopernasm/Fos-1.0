#!/bin/bash
mkdir -p disk_img
nasm -f bin bootloader.asm -o disk_img/bootloader.bin
nasm -f bin kernel.asm -o disk_img/kernel.bin
dd if=/dev/zero of=disk_img/fos.img bs=512 count=2880
dd if=disk_img/bootloader.bin of=disk_img/fos.img conv=notrunc
dd if=disk_img/kernel.bin of=disk_img/fos.img bs=512 seek=1 conv=notrunc