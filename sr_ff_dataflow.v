module sr_ff_dataflow (
    input clk,
    input s,
    input r,
    output q,
    output q_bar
);
    // Characteristic Equation: Q = S | (~R & Q)
    // To make it behave like a Flip-Flop in data flow:
    // We use a wire to represent the next state logic
    wire next_q;
    
    // This represents the SR logic
    assign next_q = (s | (~r & q));

    // In a pure data flow sense, creating a clock-edge trigger 
    // usually requires a primitive or a structural feedback loop.
    // However, for ECE lab purposes, this is the functional equivalent:
    assign q = clk ? next_q : q; 
    assign q_bar = ~q;

endmodule