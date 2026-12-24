module decade_counter (
    input clk,
    output reg [3:0] count = 4'b0000 // Initialized to 0
);

    always @(posedge clk) begin
        if (count >= 4'b1001) begin // Reset to 0 once 9 is reached
            count <= 4'b0000;
        end else begin
            count <= count + 1'b1;
        end
    end

endmodule