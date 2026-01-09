FREAX-PC Core

FREAX-PC Core is the base kernel for FREAX computer operating systems.
It provides minimal low-level functionality for booting and running
FREAX-based PC distributions.

The kernel runs on ARM64 systems in a bare-metal environment
without any existing OS support.

Main characteristics:
- Standalone ARM64 kernel
- Custom boot sequence and memory layout
- Assembly to C kernel transition
- Early console output via UART
- Foundation for all FREAX PC distributions

Current implementation:
- Boots on QEMU (ARM64 virt machine)
- Single-core execution
- No multitasking, no MMU, no drivers beyond early output

FREAX-PC Core is intended to be extended with device drivers,
keyboard input, and PC-oriented system components.

