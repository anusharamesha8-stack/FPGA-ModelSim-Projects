'timescale 150ns

module tb_fuad;

    reg[3:0]a;
    reg[3:0]b;
    reg cin;
    wire [3:0]sum;
    wire cout;


faud uut(
    
    .a(a)
    .b(b)
    .cin(cin)
    .sum(sum)
    .cout(cout)
);

initial begin
a=4'b0000;
b=4'b0001;
cin=0;
#10

a=4'b0000;
b=4'b0001;
cin=1;
#10

a=4'b0000;
b=4'b0001;
cin=0;
#10

a=4'b0000;
b=4'b0001;
cin=0;
#10

a=4'b0000;
b=4'b0001;
cin=1;
#10

#finish;
end
endmodule