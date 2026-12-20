module tb;
reg a,b,c;
wire sum,carry;
fulladder dut(.a(a),.b(b),.c(c),.sum(sum),.carry(carry));
initial
begin
  $monitor("a=%d,b=%d,c=%d,sum=%d,carry=%d ",a,b,c,sum,carry);
a=0;b=0;c=0;#10;
a=0;b=0;c=1;#10;
a=0;b=0;c=0;#10;
a=0;b=0;c=1;#10;
a=0;b=1;c=0;#10;
a=0;b=1;c=1;#10;
a=0;b=1;c=0;#10;
a=0;b=1;c=1;#10;
a=1;b=0;c=0;#10;
a=1;b=0;c=1;#10;
a=1;b=0;c=0;#10;
a=1;b=0;c=1;#10;
a=1;b=1;c=0;#10;
a=1;b=1;c=1;#10;
a=1;b=1;c=0;#10;
a=1;b=1;c=1;#10;
$finish;
end
initial
begin
$dumpfile("fulladder.vcd");
$dumpvars(0,tb);
end
endmodule


