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

    a = 8'd10;
    b = 8'd15;

    $monitor("a=%d b=%d sel=%b c=%d zf=%b cf=%b of=%b",
              a,b,sel,c,zf,cf,of);

    sel = 3'b000; #10;
    sel = 3'b001; #10;
    sel = 3'b010; #10;
    sel = 3'b011; #10;
    sel = 3'b100; #10;
    sel = 3'b101; #10;
    sel = 3'b110; #10;
    sel = 3'b111; #10;

    $finish;

end

initial begin
    $dumpfile("alu.vcd");
    $dumpvars(0,tb);
end

endmodule
