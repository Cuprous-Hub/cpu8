module ram16x8 (
    input        clk,
    input        we,
    input  [3:0] addr,
    input  [7:0] din,
    output reg[7:0] dout
);

   
    reg[7:0]mem[15:0];
    
    always @(posedge clk)
        if(we)
        mem[addr]<=din;
    always @(*)
        dout= mem[addr];



endmodule
