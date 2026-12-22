@echo off
echo --- 1. Compiling Firmware ---
cd ..\sw\firmware

:: Compile the C code using the RV32IMC instruction set
riscv64-unknown-elf-gcc -march=rv32imc -mabi=ilp32 -nostdlib -O2 -T ..\linker.ld main.c -o firmware.elf

:: Strip away metadata to create a pure flat binary
riscv64-unknown-elf-objcopy -O binary firmware.elf firmware.bin

:: Convert to 32-bit word Hex format for Verilog
python makehex.py firmware.bin firmware.hex

echo --- 2. Running Hardware Simulation ---
cd ..\..\sim

:: Compile the Verilog SoC
iverilog -o sim.vvp tb_soc.v ..\hw\top_soc.v ..\hw\cpu\picorv32.v ..\hw\memory\bram_4kb.v

:: Execute the Simulation (This generates waves.vcd)
vvp sim.vvp

echo --- Done ---
pause