module tb_jk_ff;
    reg clk, j, k;
    wire q;

    jk_ff dut (.clk(clk), .j(j), .k(k), .q(q));

    initial begin
        // GTKWave VCD generation
        $dumpfile("jk_ff.vcd");
        $dumpvars(0, tb_jk_ff);
        
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        j = 0; k = 0; #12; // Start with hold (will output X initially)
        j = 1; k = 0; #10; // Set to 1
        j = 0; k = 0; #10; // Hold the 1
        j = 0; k = 1; #10; // Reset to 0
        j = 1; k = 1; #10; // Toggle to 1
        j = 1; k = 1; #10; // Toggle to 0
        $finish;
    end
endmodule