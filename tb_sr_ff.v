module tb_sr_ff;
    reg clk, s, r;
    wire q, q_bar;

    // Correct instantiation matching the module above
    sr_ff_dataflow dut (
        .clk(clk), 
        .s(s), 
        .r(r), 
        .q(q), 
        .q_bar(q_bar)
    );

    initial begin
        // GTKWave VCD generation
        $dumpfile("sr_ff_dataflow.vcd");
        $dumpvars(0, tb_sr_ff);
        
        clk = 0;
        forever #5 clk = ~clk; // 10ns clock period
    end

    initial begin
        s = 0; r = 0; #12; // Wait for first clock edge
        s = 1; r = 0; #10; // Set: Q=1
        s = 0; r = 0; #10; // Hold: Q=1
        s = 0; r = 1; #10; // Reset: Q=0
        s = 1; r = 1; #10; // Invalid State
        $finish;
    end
endmodule