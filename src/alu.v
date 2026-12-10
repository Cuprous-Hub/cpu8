module alu (
    input  [7:0] a,
    input  [7:0] b,
    input        sub,
    output [7:0] result,
    output       carry,
    output       zero
);
    wire [8:0] full;


  assign full = sub ? ({1'b0, a} - {1'b0, b}) : ({1'b0, a} + {1'b0, b} );// this is where the calculation goes 
  assign result =full[7:0];
  assign carry=  full[8];// it carries 1 when it passes 8 bits 
  assign zero = ( result ==0);

endmodule
