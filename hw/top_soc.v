module top_soc (
    input clk,
    input resetn
);

    // Internal Memory Bus Wires
    wire        mem_valid;
    wire        mem_ready;
    wire [31:0] mem_addr;
    wire [31:0] mem_wdata;
    wire [3:0]  mem_wstrb;
    wire [31:0] mem_rdata;

    // 1. Instantiate the PicoRV32 Soft-Core
    picorv32 #(
        .COMPRESSED_ISA(1), // Enable 16-bit compressed instructions (C)
        .ENABLE_MUL(1),     // Enable hardware multiply (M)
        .ENABLE_DIV(1),     // Enable hardware divide (M)
        .BARREL_SHIFTER(1), // Speed up shift operations
        .PROGADDR_RESET(32'h0000_0000) // Boot address
    ) cpu (
        .clk      (clk      ),
        .resetn   (resetn   ),
        
        // Connect CPU memory ports to our internal bus wires
        .mem_valid(mem_valid),
        .mem_ready(mem_ready),
        .mem_addr (mem_addr ),
        .mem_wdata(mem_wdata),
        .mem_wstrb(mem_wstrb),
        .mem_rdata(mem_rdata)
    );

    // 2. Instantiate the 4KB Block RAM
    bram_4kb ram (
        .clk      (clk      ),
        
        // Connect RAM ports to the exact same internal bus wires
        .mem_valid(mem_valid),
        .mem_ready(mem_ready),
        .mem_addr (mem_addr ),
        .mem_wdata(mem_wdata),
        .mem_wstrb(mem_wstrb),
        .mem_rdata(mem_rdata)
    );

endmodule