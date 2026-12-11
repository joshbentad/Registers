`timescale 1ns / 1ps

module reg_file_application_tb;

    reg clk;
    reg reset_n;
    reg [15:0] sw;
    reg btnD;
    wire [6:0] seg;
    wire [7:0] an;

    // Instantiate UUT
    reg_file_application uut (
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
        reset_n = 0;
        sw = 16'h0000;
        btnD = 0;

        #20 reset_n = 1;

        // --- Write Operation ---
        // SW[15] = 0 (Write Addr Mode)
        // SW[10:4] = Address 7'd10
        // SW[3:0]  = Data 4'hA
        sw[15] = 1'b0;
        sw[10:4] = 7'd10;
        sw[3:0]  = 4'hA;
        #20;

        // Pulse btnD to trigger WE write
        btnD = 1;
        #100; // Hold long enough for debouncer circuit
        btnD = 0;
        #50;

        // --- Read Operation ---
        // SW[15] = 1 (Read Addr Mode)
        // SW[10:4] = Address 7'd10
        sw[15] = 1'b1;
        sw[10:4] = 7'd10;
        #100;

        $finish;
    end

endmodule
