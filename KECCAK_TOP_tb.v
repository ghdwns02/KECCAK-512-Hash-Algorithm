`timescale 1ns / 1ps
`define P 20

module KECCAK_TOP_tb;

    reg clk;
    reg n_rst;
    reg [63:0] in;
    reg test_data_ready;
    reg test_data_finish;
    reg [2:0] last_data_len;


    wire buffer_full;
    wire [511:0] out_data;
    wire data_out_ready;

    integer i;

    // Instantiate the Unit Under Test (UUT)
    KECCAK_TOP u_KECCAK_TOP (
        .clk(clk),
        .n_rst(n_rst),
        .data_in(in),
        .data_valid(test_data_ready),
        .data_finish(test_data_finish),
        .last_data_len(last_data_len),
        .buffer_full(buffer_full),
        .data_out(out_data),
        .data_out_ready(data_out_ready)
    );

    initial begin
        // Initialize Inputs
        clk = 0;
        n_rst = 1;
        in = 0;
        test_data_ready = 0;
        test_data_finish = 0;
        last_data_len = 0;
        #(`P);
        // Add stimulus here
        @ (negedge clk);
        // SHA3-512("The quick brown fox jumps over the lazy dog")
        n_rst = 0; #(`P); n_rst = 1;
        $display("---Fisrt Test start---");
        test_data_ready = 1; test_data_finish = 0;
        in = "The quic"; #(`P);
        in = "k brown "; #(`P);
        in = "fox jump"; #(`P);
        in = "s over t"; #(`P);
        in = "he lazy "; #(`P);
        in = "dog     "; last_data_len = 3; test_data_finish = 1; #(`P);
        test_data_ready = 0; test_data_finish = 0;
        while (data_out_ready !== 1)
            #(`P);
        check(512'hd135bb84d0439dbac432247ee573a23ea7d3c9deb2a968eb31d47c4fb45f1ef4422d6c531b5b9bd6f449ebcc449ea94d0a8f05f62130fda612da53c79659f609);

        @ (negedge clk);
        test_data_ready = 1; test_data_finish = 0;
        $display("---Second Test start---");
        in = "ABCDEFGH"; #(`P);
        in = "IJKLMNOP"; #(`P);
        in = "ABCDEFGH"; #(`P);
        in = "IJKLMNOP"; #(`P);
        in = "ABCDEFGH"; #(`P);
        in = "IJKLMNOP"; #(`P);
        in = "ABCDEFGH"; #(`P);
        in = "IJKLMNOP"; #(`P);
        in = "ABCDEFGH"; #(`P);

        wait (buffer_full !== 1);

        @ (negedge clk);
        in = "IJKLMNOP"; #(`P);
        in = "ABCDEFGH"; #(`P);
        in = "IJKLMNOP"; #(`P);
        in = "ABCDEFGH"; #(`P);
        in = "IJKLMNOP"; #(`P);
        in = "ABCDEFGH"; #(`P);
        in = "IJKLMNOP"; #(`P);
        in = "ABCDEFGH"; #(`P);
        in = "IJKLMNOP"; #(`P);

        wait(!buffer_full);
        @ (negedge clk);

        in = "ABCDEFGH"; #(`P);
        in = "IJKLMNOP"; #(`P);
        in = "dog     "; last_data_len = 3; test_data_finish = 1; #(`P);

        test_data_ready = 0; test_data_finish = 0;
        while (data_out_ready !== 1)
            #(`P);
        check(512'hf3c8a7457a5219677e6a6ad2d97d9591244c4cea237c8c215124a2027caee20cc2e8ada2db49336a2fa0ef3ee43bde5026b44e976e13f203f115ebe57e71a02e);


        $display("Test Success!");
        $finish;
    end

    always #(`P/2) clk = ~ clk;

    task error;
        begin
              $display("Hash Error!");
              $finish;
        end
    endtask

    task check;
        input [511:0] hash_result;
        begin
          if (out_data !== hash_result)
            begin
              $display("Hash Error! \nYour Result: %h \nCorrect Result: %h", out_data, hash_result); error;
            end else begin
              $display("Hash Correct : %h", out_data);
            end
        end
    endtask

    initial begin
        $dumpfile("KECCAK-512.vcd");
        $dumpvars(0, KECCAK_TOP_tb);
    end
    
endmodule

`undef P
