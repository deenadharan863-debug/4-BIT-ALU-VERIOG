module tb;
  reg [7:0]a,b;reg [2:0]sel;
  wire[7:0] c;
  alu dut(.a(a),.b(b),.c(c),.sel(sel));
  initial 
    begin
  a=10;b=15;
      $monitor("a=%d b=%d c=%d",a,b,c);
  sel=000;#10;
  sel=001;#10;
  sel=010;#10;
  sel=011;#10;
  sel=100;#10;
  sel=101;#10;
  sel=110;#10;
  sel=111;#10;
  $finish;
    end
  initial begin
    $dumpfile("alu.vcd");
    $dumpvars(0,tb);
  end
endmodule
  
  

