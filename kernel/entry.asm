BITS 32
SECTION .multiboot
align 4
    dd 0x1BADB002
    dd 0x00
    dd -(0x1BADB002)

SECTION .text
extern kernel_main
global _start

_start:
    cli
    call kernel_main
.hang:
    hlt
    jmp .hang
