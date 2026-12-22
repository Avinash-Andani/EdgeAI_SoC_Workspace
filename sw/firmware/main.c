// Forward declaration of main
void main();

// The Boot Routine: Executed the moment resetn goes high
__attribute__((section(".text.init"), naked)) void _start() {
    // 1. Initialize the Stack Pointer to the top of our 4KB BRAM (0x1000)
    __asm__ volatile("li sp, 0x1000"); 
    
    // 2. Jump to our C main loop
    __asm__ volatile("j main");
}

void main() {
    // We use 'volatile' so the compiler doesn't optimize these away.
    // This ensures we can physically see the memory transactions in GTKWave.
    volatile int a = 15;
    volatile int b = 25;
    volatile int c = 0;
    
    while (1) {
        c = a + b;
        a++;
    }
}