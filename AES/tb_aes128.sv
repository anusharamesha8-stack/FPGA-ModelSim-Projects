`timescale 1ns/1ps

module tb_aes128;

    // ---------------------------------------------------------
    // Testbench signals
    // ---------------------------------------------------------

    logic         clk;
    logic         reset;
    logic         start;

    logic [127:0] plaintext;
    logic [127:0] key;

    logic [127:0] ciphertext;

    logic         done;
    logic         busy;


    // ---------------------------------------------------------
    // Instantiate AES-128 Core
    // ---------------------------------------------------------

    aes128_core dut (

        .clk        (clk),
        .reset      (reset),
        .start      (start),

        .plaintext  (plaintext),
        .key        (key),

        .ciphertext (ciphertext),

        .done       (done),
        .busy       (busy)

    );


    // ---------------------------------------------------------
    // Clock generation
    // 10 ns clock period
    // ---------------------------------------------------------

    always #5 clk = ~clk;


    // ---------------------------------------------------------
    // TEST
    // ---------------------------------------------------------

    initial begin

        // Initial values
        clk       = 1'b0;
        reset     = 1'b1;
        start     = 1'b0;

        plaintext = 128'h00112233445566778899AABBCCDDEEFF;

        key       = 128'h000102030405060708090A0B0C0D0E0F;


        // -----------------------------------------------------
        // RESET
        // -----------------------------------------------------

        #20;

        reset = 1'b0;


        // -----------------------------------------------------
        // START AES ENCRYPTION
        // -----------------------------------------------------

        #10;

        start = 1'b1;

        #10;

        start = 1'b0;


        // -----------------------------------------------------
        // WAIT FOR ENCRYPTION TO FINISH
        // -----------------------------------------------------

        wait(done == 1'b1);


        // Give simulator a tiny amount of time
        #1;


        // -----------------------------------------------------
        // DISPLAY RESULT
        // -----------------------------------------------------

        $display("---------------------------------------------");
        $display("AES-128 ENCRYPTION TEST");
        $display("---------------------------------------------");

        $display("Plaintext  = %032h", plaintext);
        $display("Key        = %032h", key);
        $display("Ciphertext = %032h", ciphertext);

        $display("---------------------------------------------");


        // -----------------------------------------------------
        // CHECK EXPECTED RESULT
        // -----------------------------------------------------

        if (ciphertext == 128'h69C4E0D86A7B0430D8CDB78070B4C55A) begin

            $display("RESULT = PASS");
            $display("AES-128 encryption is working correctly.");

        end

        else begin

            $display("RESULT = FAIL");

            $display("Expected = 69C4E0D86A7B0430D8CDB78070B4C55A");

        end


        $display("---------------------------------------------");


        #20;

        

    end

endmodule