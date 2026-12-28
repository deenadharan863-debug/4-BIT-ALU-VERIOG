module alu(
    input [7:0] a,b,
    input [2:0] sel,
    output reg [7:0] c,
    output reg zf,cf,of
);

reg [8:0] temp;

always @(*) begin

    c = 8'b0;
    zf = 1'b0;
    cf = 1'b0;
    of = 1'b0;
    temp = 9'b0;

    case(sel)

        // Addition
        3'b000: begin
            temp = {1'b0,a} + {1'b0,b};
            c = temp[7:0];
            cf = temp[8];
            of = (~(a[7]^b[7])) & (c[7]^a[7]);
        end

        // Subtraction using 2's complement
        3'b001: begin
            temp = {1'b0,a} + {1'b0,~b} + 9'd1;
            c = temp[7:0];
            cf = ~temp[8];
            of = (a[7]^b[7]) & (c[7]^a[7]);
        end

        // AND
        3'b010: begin
            c = a & b;
        end

        // OR
        3'b011: begin
            c = a | b;
        end

        // XOR
        3'b100: begin
            c = a ^ b;
        end

        // Shift Left
        3'b101: begin
            c = a << 1;
            cf = a[7];
        end

        // Shift Right
        3'b110: begin
            c = a >> 1;
            cf = a[0];
        end

        default: begin
            c = 8'b0;
        end

    endcase

    // Zero flag
    if(c == 0)
        zf = 1'b1;

end

endmodule
