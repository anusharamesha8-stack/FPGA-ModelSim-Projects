module d_ff_tb;

reg d;
reg clk;
wire q;

d_ff uut (
     .d(d),
     .clk(clk),
     .q(q)
);

initial begin
     clk = 0;
     d = 0;

#10 d = 1;
#10 d = 0;
#10 d = 1;
#10 d = 0;

#10 $finish;
end

always #5 clk = ~clk;

endmodule
