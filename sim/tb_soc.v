`timescale 1ns / 1ps

module tb_soc;

    // 1. Declare signals to drive the SoC
    reg clk;
    reg resetn;

    // 2. Instantiate the Top-Level SoC (Unit Under Test)
    top_soc uut (
        .clk(clk),
        .resetn(resetn)
    );

    // 3. Generate a 40 MHz Clock
    // 1 / 40,000,000 Hz = 25 ns period. We toggle the clock every 12.5 ns.
    initial begin
        clk = 0;
        forever #12.5 clk = ~clk;
    end

    // 4. Reset Sequence and Waveform Generation
    initial begin
        // Tell Icarus Verilog to dump all internal signals to a file for GTKWave
        $dumpfile("waves.vcd");
        $dumpvars(0, tb_soc);

        // Assert Reset (Active Low)
        resetn = 0;
        
        // Hold reset for 100 ns (4 clock cycles) to ensure the CPU stabilizes
        #100; 
        
        // Release Reset - The PicoRV32 boots and fetches Address 0x0000_0000
        resetn = 1;
        
        // Let the simulation run for 2000 ns to observe the memory transactions
        #2000;
        
        // Gracefully end the simulation
        $display("Simulation finished.");
        $finish;
    end

endmodule