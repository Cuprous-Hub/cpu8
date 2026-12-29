module cpu (
    input        clk,
    input        rst,
    output [7:0] out,
    output       out_valid,
    output       halted
);
    reg [3:0] pc;
    reg [7:0] ir;
    reg [7:0] a;
    reg       phase;
    reg       carry_flag;
    reg       zero_flag;

    wire [3:0] op   = ir[7:4];   // instruction code
    wire [3:0] addr = phase ? ir[3:0] : pc;
    wire [7:0] dout;
    wire       we   = phase && (op == 4'h4);   // STA

    ram16x8 RAM (
        .clk(clk),
        .we(we),
        .addr(addr),
        .din(a),
        .dout(dout)
    );

    wire [7:0] result;
    wire       carry;
    wire       zero;

    alu ALU (
        .a(a),
        .b(dout),
        .sub(op == 4'h3),
        .result(result),
        .carry(carry),
        .zero(zero)
    );

    assign out       = a;
    assign out_valid = phase && (op == 4'hE);
    assign halted    = phase && (op == 4'hF);

    always @(posedge clk) begin
        if (rst) begin
            pc         <= 0;
            phase      <= 0;
            a          <= 0;
            carry_flag <= 0;
            zero_flag  <= 0;
        end else if (phase == 0) begin        // fetch
            ir    <= dout;
            pc    <= pc + 1;
            phase <= 1;
        end else if (op != 4'hF) begin        // execute (HLT stays here)
            case (op)
                4'h1: a <= dout;              // LDA
                4'h2, 4'h3: begin             // ADD, SUB
                    a          <= result;
                    carry_flag <= carry;
                    zero_flag  <= zero;
                end
                4'h5: a <= ir[3:0];           // LDI
                4'h6: pc <= ir[3:0];          // JMP
                4'h7: if (!carry_flag) pc <= ir[3:0];   // JNB
                4'h8: if (zero_flag)   pc <= ir[3:0];   // JZ
            endcase
            phase <= 0;
        end
    end
endmodule
