module Counter4 (
    input        clk,
    input        load,
    input  [3:0] d,
    input  [0:0] rst,
    input  [0:0] inc,
    output reg [3:0] q
);
    always @(posedge clk) begin
    if (rst)
        q <= 0;
    else if (load)
        q <= d;
    else if (inc)
        q <= q+1;
end
endmodule
