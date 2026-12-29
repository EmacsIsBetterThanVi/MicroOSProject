#!/bin/bash
if [[ $1 == "nobuild" ]]; then
    shift
else
nasm -f bin femto.s -o femto.bin
nasm -f bin root.s -o root.bin
nasm -f bin Hello.s -o Hello.bin
nasm -f bin Clear.s -o Clear.bin
nasm -f bin help.s -o help.bin
dd bs=512 if=/dev/zero of=femto.img count=80 conv=noerror,sync
dd bs=512 if=femto.bin count=1 of=femto.img conv=notrunc,noerror,sync
dd bs=512 if=root.bin of=femto.img oseek=1 conv=notrunc,noerror,sync
dd bs=512 if=femto.bin of=femto.img oseek=5 iseek=1 conv=notrunc,noerror,sync
dd bs=512 if=Hello.bin of=femto.img oseek=14 conv=notrunc,noerror,sync
dd bs=512 if=Clear.bin of=femto.img oseek=15 conv=notrunc,noerror,sync
dd bs=512 if=help.bin of=femto.img oseek=16 conv=notrunc,noerror,sync
fi
[[ $1 == "qemu" ]] && qemu-system-i386 -machine pc-i440fx-2.10 femto.img
