void kernel_main(void) {
    char* vga = (char*)0xB8000;
    const char* msg = "FREAX kernel booted";

    for (int i = 0; msg[i]; i++) {
        vga[i*2] = msg[i];
        vga[i*2+1] = 0x0F;
    }

    while(1) {}
}
