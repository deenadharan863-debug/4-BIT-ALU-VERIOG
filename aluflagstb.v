module tb;

reg [7:0] a,b;
reg [2:0] sel;

wire [7:0] c;
wire zf,cf,of;

alu dut(
    .a(a),
    .b(b),
    .sel(sel),
    .c(c),
    .zf(zf),
    .cf(cf),
    .of(of)
);

initial begin

    a = 8'h91;
    b = 8'h71;

    $monitor("a=%h b=%h sel=%b c=%h ZF=%b CF=%b OF=%b",
              a,b,sel,c,zf,cf,of);

    sel = 3'b000; #10;  // Addition
    sel = 3'b001; #10;  // Subtraction
    sel = 3'b010; #10;  // AND
    sel = 3'b011; #10;  // OR
    sel = 3'b100; #10;  // XOR
    sel = 3'b101; #10;  // Shift Left
    sel = 3'b110; #10;  // Shift Right

    // Test zero flag
    a = 8'h0F;
    b = 8'hF0;
    sel = 3'b010;
    #10;

    // Test subtraction borrow
    a = 8'h20;
    b = 8'h71;
    sel = 3'b001;
    #10;

    $finish;

end

initial begin
    $dumpfile("alu.vcd");
    $dumpvars(0,tb);
end

endmodule
