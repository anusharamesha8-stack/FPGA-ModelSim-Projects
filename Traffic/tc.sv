module traffic_light(
    input clk,
    input reset,
    output reg red,
    output reg yellow,
    output reg green
);

reg [1:0] state;
reg [2:0] count;

always @(posedge clk) begin

    if (reset) begin
        state <= 0;
        count <= 0;
    end

    else begin

        if (state == 0) begin          
            if (count == 4) begin
                state <= 1;
                count <= 0;
            end
            else
                count <= count + 1;
        end

        else if (state == 1) begin     
            if (count == 4) begin
                state <= 2;
                count <= 0;
            end
            else
                count <= count + 1;
        end

        else begin                      
            if (count == 1) begin
                state <= 0;
                count <= 0;
            end
            else
                count <= count + 1;
        end
    end
end

always @(*) begin

    red = 0;
    yellow = 0;
    green = 0;

    if (state == 0)
        red = 1;

    else if (state == 1)
        green = 1;

    else
        yellow = 1;

end

endmodule