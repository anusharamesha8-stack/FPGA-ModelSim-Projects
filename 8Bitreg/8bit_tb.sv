module tb;

logic clk;
logic reset;
logic clear;
logic load;
logic [7:0] d;
logic [7:0] q;

register_8bit uut (
    .clk(clk),
    .reset(reset),
    .clear(clear),
    .load(load),
    .d(d),
    .q(q)
);

always #5 clk = ~clk;

initial begin
    clk = 0;
    reset = 1;
    clear = 0;
    load = 0;
    d = 8'b00000000;

    #10;
    reset = 0;

    // Load first value
    load = 1;
    d = 8'b10101010;

    #10;

    // Load second value
    d = 8'b11001100;

    #10;

    // Hold value
    load = 0;
    d = 8'b11110000;

    #10;

    // Clear register
    clear = 1;

    #10;
    clear = 0;

    #10;

    $finish;
end

endmodule
