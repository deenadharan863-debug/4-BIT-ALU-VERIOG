module alu(
    input [7:0] a,b,
    input [2:0] sel,
    output reg [7:0] c,
    output reg zf,cf,of
);

reg [8:0] temp;
reg [15:0] product;

always @(*) begin

    c = 8'b0;
    zf = 1'b0;
    cf = 1'b0;
    of = 1'b0;
    temp = 9'b0;
    product = 16'b0;

    case(sel)

        // Addition
        3'b000: begin
            temp = {1'b0,a} + {1'b0,b};
            c = temp[7:0];
            cf = temp[8];
            of = (~(a[7]^b[7])) & (c[7]^a[7]);
        end

        // Subtraction
        3'b001: begin
            c = a - b;
            cf = (a < b);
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

        // Modulus
        3'b101: begin
            if(b != 0)
                c = a % b;
            else
                c = 8'b0;
        end

        // Division
        3'b110: begin
            if(b != 0)
                c = a / b;
            else
                c = 8'b0;
        end

        // Multiplication
        3'b111: begin
            product = {8'b0,a} * {8'b0,b};
            c = product[7:0];
            cf = |product[15:8];
            of = |product[15:8];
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
