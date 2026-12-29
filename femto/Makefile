SFILES := $(wildcard *.s)
BINFILES := $(SFILES:.s=.bin)
INSTFILES := $(SFILES:%.s=img/%.inst) # Empty files, just function as a specifier that the file was installed

all: $(BINFILES) mkimg

%.bin: %.s
	@nasm -f bin $< -o $@

img/%.inst: img/%.spec %.bin
	@echo Installing $*
	@bash $<
	@touch $@

femto.img:
	@dd bs=512 if=/dev/zero of=femto.img count=2x40x9 conv=noerror,sync

mkimg: femto.img $(INSTFILES)

clean:
	@rm -rf img/*.inst
	@rm -rf *.bin
	@rm -rf femto.img

qemu:
	qemu-system-i386 -machine pc-i440fx-2.10 -drive file=femto.img,format=raw
