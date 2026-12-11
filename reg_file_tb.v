`timescale 1ns / 1ps

module reg_file_tb;

    parameter N = 3;       // 2^3 = 8 registers for quick testing
    parameter BITS = 4;

    reg clk;
    reg WE;
    reg [N-1:0] address_w;
    reg [BITS-1:0] data_w;
    reg [N-1:0] address_r;
    wire [BITS-1:0] data_r;

    // Instantiate Unit Under Test (UUT)
    reg_file #(
        .N(N),
        .BITS(BITS)
    ) uut (
        .clk(clk),
        .WE(WE),
        .address_w(address_w),
        .data_w(data_w),
        .address_r(address_r),
        .data_r(data_r)
    );

    // Clock Generation (100 MHz)
    always #5 clk = ~clk;

    initial begin
        // Initialize Inputs
        clk = 0;
        WE = 0;
        address_w = 0;
        data_w = 0;
        address_r = 0;

        #10;

        // 1. Write 4'b1010 into Address 2
        WE = 1;
        address_w = 3'd2;
        data_w = 4'b1010;
        #10;

        // 2. Write 4'b1100 into Address 5
        address_w = 3'd5;
        data_w = 4'b1100;
        #10;

        // Disable Write
        WE = 0;
        #10;

        // 3. Read back from Address 2 (Should output 1010)
        address_r = 3'd2;
        #10;

        // 4. Read back from Address 5 (Should output 1100)
        address_r = 3'd5;
        #10;

        // 5. Read from unwritten Address 0
        address_r = 3'd0;
        #10;

        $finish;
    end

endmodule