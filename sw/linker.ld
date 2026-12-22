/* Define our single memory block: 4KB of BRAM starting at 0x0000_0000 */
MEMORY {
    BRAM (rwx) : ORIGIN = 0x00000000, LENGTH = 0x1000
}

SECTIONS {
    /* The .text section holds our executable code */
    .text : {
        /* Force the startup code to be at the very beginning (Address 0x0) */
        *(.text.init)
        *(.text*)
        *(.rodata*)
    } > BRAM

    /* The .data section holds initialized variables */
    .data : {
        *(.data*)
    } > BRAM

    /* The .bss section holds uninitialized variables */
    .bss : {
        *(.bss*)
    } > BRAM
}