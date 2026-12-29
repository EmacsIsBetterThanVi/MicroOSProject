dd bs=512 if=femto.bin count=1 of=femto.img conv=notrunc,noerror,sync
dd bs=512 if=femto.bin of=femto.img oseek=5 iseek=1 conv=notrunc,noerror,sync
