module register8 (
    input        clk,
    input        load,
    input  [7:0] d,
    output reg [7:0] q
);
    always @(posedge clk) begin   // runs once at each 0->1 jump of clk
        if (load)
            q <= d;               // q takes the value of d
    end
endmodule
