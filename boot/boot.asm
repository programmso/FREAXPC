[BITS 16]
[ORG 0x7C00]

start:
    cli
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00

    mov ax, 0xB800
    mov es, ax
    xor di, di
    mov si, msg

.print:
    lodsb
    test al, al
    jz .halt
    mov ah, 0x0F
    stosw
    jmp .print

.halt:
    hlt
    jmp .halt

msg db "FREAX kernel booted",0

times 510-($-$$) db 0
dw 0xAA55
