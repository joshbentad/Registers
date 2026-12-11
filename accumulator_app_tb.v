`timescale 1ns / 1ps

module accumulator_app_tb;

    reg clk;
    reg reset_n;
    reg [15:0] sw;
    reg btnD;
    wire [6:0] seg;
    wire [7:0] an;

    // Instantiate UUT
    accumulator_app uut (
        .clk(clk),
        .reset_n(reset_n),
        .sw(sw),
        .btnD(btnD),
        .seg(seg),
        .an(an)
    );

    // Clock Generation
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset_n = 0; // Assert Active-Low Reset
        sw = 16'h0000;
        btnD = 0;

        #20;
        reset_n = 1; // Release Reset (Accumulator starts at 0)
        #20;

        // --- Addition Test: Add 3 ---
        sw[15] = 1'b0; // SW15 = 0 for ADD
        sw[3:0] = 4'd3; // X = 3
        
        // Pulse Load button
        btnD = 1;
        #100; // Hold for debouncer
        btnD = 0;
        #50;

        // --- Addition Test: Add 5 (Accumulator should become 3 + 5 = 8) ---
        sw[3:0] = 4'd5; // X = 5
        
        btnD = 1;
        #100;
        btnD = 0;
        #50;

        // --- Subtraction Test: Subtract 2 (Accumulator should become 8 - 2 = 6) ---
        sw[15] = 1'b1; // SW15 = 1 for SUB
        sw[3:0] = 4'd2; // X = 2
        
        btnD = 1;
        #100;
        btnD = 0;
        #50;

        // Test Reset
        reset_n = 0;
        #20;
        reset_n = 1;
        #20;

        $finish;
    end

endmodule