`timescale 1ns/1ps

module tb_up_counter_4bit;

    logic clk;
    logic reset;
    logic [3:0] q;

    up_counter_4bit uut (
        .clk(clk),
        .reset(reset),
        .q(q)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;

        #10;
        reset = 0;

        #180;

        $finish;
    end

endmodule