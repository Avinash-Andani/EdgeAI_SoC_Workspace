module bram_4kb (
    input clk,
    input mem_valid,
    output reg mem_ready,
    input [31:0] mem_addr,
    input [31:0] mem_wdata,
    input [3:0] mem_wstrb,
    output reg [31:0] mem_rdata
);

    // 4KB is exactly 1024 words (32 bits per word)
    reg [31:0] memory [0:1023];

    // Load the compiled C firmware into BRAM at simulation start
    // The path is relative to the sim/ folder where we will run GTKWave
    initial begin
        $readmemh("../sw/firmware/firmware.hex", memory);
    end

    // PicoRV32 addresses by bytes, but our memory array is by words (4 bytes).
    // Discard bits [1:0] to convert the byte address to a word index.
    wire [9:0] word_addr = mem_addr[11:2];

    always @(posedge clk) begin
        // The ready signal must pulse for exactly one clock cycle when data is read/written
        mem_ready <= 0;

        if (mem_valid && !mem_ready) begin
            // Handle Byte-Enabled Writes (mem_wstrb acts as a mask)
            if (mem_wstrb[0]) memory[word_addr][7:0]   <= mem_wdata[7:0];
            if (mem_wstrb[1]) memory[word_addr][15:8]  <= mem_wdata[15:8];
            if (mem_wstrb[2]) memory[word_addr][23:16] <= mem_wdata[23:16];
            if (mem_wstrb[3]) memory[word_addr][31:24] <= mem_wdata[31:24];

            // Handle Reads
            mem_rdata <= memory[word_addr];

            // Acknowledge the transaction
            mem_ready <= 1;
        end
    end
endmodule