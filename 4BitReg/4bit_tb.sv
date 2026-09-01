module tb_register_4bit;

logic clk;
logic reset;
logic en;
logic [3:0] d;
logic [3:0] q;

register_4bit dut (
    .clk(clk),
    .reset(reset),
    .en(en),
    .d(d),
    .q(q)
);

always #5 clk = ~clk;

initial begin

    clk = 0;
    reset = 1;
    en = 0;
    d = 4'b0000;

    #10;
    reset = 0;
    en = 1;
    d = 4'b1011;

    #10;
    d = 4'b1000;

    #10;
    en = 0;
    d = 4'b1111;

    #10;
    en = 1;
    d = 4'b0100;

    #10;
    reset = 1;

    #10;
    reset = 0;
    en = 0;
    d = 4'b0010;

    #10;

    $finish;

end

endmodule