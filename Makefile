AS=nasm

all: freax.img

freax.img:
	\$(AS) -f bin boot/boot.asm -o freax.img

run: freax.img
	qemu-system-i386 -drive format=raw,file=freax.img,if=ide -boot c -m 256M -serial stdio -no-reboot -no-shutdown

clean:
	rm -f freax.img
