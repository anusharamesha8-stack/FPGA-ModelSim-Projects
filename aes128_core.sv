module aes128_core (
    input  logic         clk,
    input  logic         reset,
    input  logic         start,

    input  logic [127:0] plaintext,
    input  logic [127:0] key,

    output logic [127:0] ciphertext,
    output logic         done,
    output logic         busy
);

    import aes_pkg::*;

    // ---------------------------------------------------------
    // Internal registers
    // ---------------------------------------------------------

    logic [127:0] state_reg;
    logic [127:0] round_key_reg;

    logic [3:0] round_reg;

    logic [127:0] next_key;
    logic [127:0] next_state;


    // ---------------------------------------------------------
    // AES Round Constant
    // ---------------------------------------------------------

    function automatic logic [7:0] rcon(
        input logic [3:0] round
    );

        case (round)

            4'd1:  rcon = 8'h01;
            4'd2:  rcon = 8'h02;
            4'd3:  rcon = 8'h04;
            4'd4:  rcon = 8'h08;
            4'd5:  rcon = 8'h10;
            4'd6:  rcon = 8'h20;
            4'd7:  rcon = 8'h40;
            4'd8:  rcon = 8'h80;
            4'd9:  rcon = 8'h1B;
            4'd10: rcon = 8'h36;

            default:
                rcon = 8'h00;

        endcase

    endfunction


    // ---------------------------------------------------------
    // AES-128 KEY EXPANSION
    // Generates the next 128-bit round key
    // ---------------------------------------------------------

    function automatic logic [127:0] next_round_key(
        input logic [127:0] current_key,
        input logic [3:0] round
    );

        logic [31:0] w0;
        logic [31:0] w1;
        logic [31:0] w2;
        logic [31:0] w3;

        logic [31:0] n0;
        logic [31:0] n1;
        logic [31:0] n2;
        logic [31:0] n3;

        logic [31:0] temp;

        begin

            // Split 128-bit key into four 32-bit words

            w0 = current_key[127:96];
            w1 = current_key[95:64];
            w2 = current_key[63:32];
            w3 = current_key[31:0];


            // RotWord
            temp = {
                w3[23:16],
                w3[15:8],
                w3[7:0],
                w3[31:24]
            };


            // SubWord
            temp[31:24] = SBOX[temp[31:24]];
            temp[23:16] = SBOX[temp[23:16]];
            temp[15:8]  = SBOX[temp[15:8]];
            temp[7:0]   = SBOX[temp[7:0]];


            // Add round constant
            temp[31:24] = temp[31:24] ^ rcon(round);


            // Generate new words

            n0 = w0 ^ temp;
            n1 = w1 ^ n0;
            n2 = w2 ^ n1;
            n3 = w3 ^ n2;


            // Combine into 128-bit round key

            next_round_key = {
                n0,
                n1,
                n2,
                n3
            };

        end

    endfunction


    // ---------------------------------------------------------
    // ONE AES ROUND
    // ---------------------------------------------------------

    function automatic logic [127:0] aes_round(
        input logic [127:0] state,
        input logic [127:0] round_key,
        input logic final_round
    );

        logic [127:0] temp;

        begin

            // 1. SubBytes
            temp = sub_bytes(state);

            // 2. ShiftRows
            temp = shift_rows(temp);

            // 3. MixColumns
            //    Not performed in final round
            if (!final_round)
                temp = mix_columns(temp);

            // 4. AddRoundKey
            temp = temp ^ round_key;

            aes_round = temp;

        end

    endfunction


    // ---------------------------------------------------------
    // Combinational calculation of next key and next state
    // ---------------------------------------------------------

    always_comb begin

        next_key = next_round_key(
            round_key_reg,
            round_reg
        );

        if (round_reg == 4'd10)

            next_state = aes_round(
                state_reg,
                next_key,
                1'b1
            );

        else

            next_state = aes_round(
                state_reg,
                next_key,
                1'b0
            );

    end


    // ---------------------------------------------------------
    // MAIN AES CONTROL
    // ---------------------------------------------------------

    always_ff @(posedge clk) begin

        if (reset) begin

            state_reg     <= 128'b0;
            round_key_reg <= 128'b0;
            round_reg     <= 4'b0;

            ciphertext    <= 128'b0;

            done          <= 1'b0;
            busy          <= 1'b0;

        end

        else begin

            // done is normally LOW
            done <= 1'b0;


            // -------------------------------------------------
            // START ENCRYPTION
            // -------------------------------------------------

            if (start && !busy) begin

                // Initial AddRoundKey

                state_reg <= plaintext ^ key;

                round_key_reg <= key;

                round_reg <= 4'd1;

                busy <= 1'b1;

            end


            // -------------------------------------------------
            // AES ROUND PROCESSING
            // -------------------------------------------------

            else if (busy) begin

                state_reg <= next_state;

                round_key_reg <= next_key;


                // Final round

                if (round_reg == 4'd10) begin

                    ciphertext <= next_state;

                    done <= 1'b1;

                    busy <= 1'b0;

                end


                // Continue to next round

                else begin

                    round_reg <= round_reg + 1'b1;

                end

            end

        end

    end

endmodule