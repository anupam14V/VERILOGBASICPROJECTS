`timescale 1ns / 1ps

module tb_decade_counter;
    reg clk;
    wire [3:0] count;

    // Instantiate the Unit Under Test (UUT)
    decade_counter uut (
        .clk(clk),
        .count(count)
    );

    // Clock generation: toggles every 5ns (100MHz)
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        // Setup GTKWave dumping
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_decade_counter);

        // Let it run for 200ns to see multiple cycles
        #200 $finish;
    end
endmodule