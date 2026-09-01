module register_8bit (
    input  logic       clk,
    input  logic       reset,
    input  logic       clear,
    input  logic       load,
    input  logic [7:0] d,
    output logic [7:0] q
);

always_ff @(posedge clk) begin
    if (reset)
        q <= 8'b0;
    else if (clear)
        q <= 8'b0;
    else if (load)
        q <= d;
end

endmodule
