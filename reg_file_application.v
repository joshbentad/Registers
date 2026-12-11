`timescale 1ns / 1ps

module accumulator_app (
    input  wire        clk,
    input  wire        reset_n, 
    input  wire [15:0] sw,      
    input  wire        btnD,    
    output wire [6:0]  seg,
    output wire [7:0]  an
);

    wire clean_load;
    button debouncer_load (
        .clk(clk),
        .in(btnD),
        .out(clean_load)
    );

    wire [3:0] x_val   = sw[3:0];
    wire       add_sub = sw[15];
    wire [3:0] accum_q;
    wire [3:0] sum_out;

    // FIXED INSTANTIATION HERE:
    adder_subtractor #(
        .n(4)                  // 1. Parameter name updated from BITS to n
    ) adder_sub_unit (
        .x(accum_q),           // 2. Port name updated from a to x
        .y(x_val),             // 3. Port name updated from b to y
        .add_n(add_sub),       // 4. Port name updated from add_sub to add_n
        .s(sum_out),           // 5. Port name updated from result to s
        .c_out(),              // Unconnected carry-out line
        .overflow()            // Unconnected overflow line
    );

    reg [3:0] q_reg;
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            q_reg <= 4'b0000;
        else if (clean_load)
            q_reg <= sum_out;
    end

    assign accum_q = q_reg;

    assign an = 8'b1111_1110;

    hex2sseg display_inst (
        .hex(accum_q),
        .sseg(seg)
    );

endmodule