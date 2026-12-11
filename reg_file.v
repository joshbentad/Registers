`timescale 1ns / 1ps

module reg_file #(
    parameter N = 3,       
    parameter BITS = 4     
)(
    input  wire                  clk,
    input  wire                  WE,         
    input  wire [N-1:0]          address_w,  
    input  wire [BITS-1:0]       data_w,     
    input  wire [N-1:0]          address_r,  
    output wire [BITS-1:0]       data_r     
);

    localparam NUM_REGS = 1 << N; 


    wire [NUM_REGS-1:0] write_enables;
    wire [NUM_REGS-1:0] read_enables;


    wire [BITS-1:0] reg_out [NUM_REGS-1:0];

  
    decoder_generic #(
        .N(N)
    ) write_decoder (
        .w(address_w),
        .en(WE),
        .y(write_enables)
    );


    decoder_generic #(
        .N(N)
    ) read_decoder (
        .w(address_r),
        .en(1'b1), 
        .y(read_enables)
    );


    genvar i;
    generate
        for (i = 0; i < NUM_REGS; i = i + 1) begin : REG_ARRAY
        
            simple_register_load #(
                .N(BITS)
            ) base_reg (
                .clk(clk),
                .load(write_enables[i]),
                .I(data_w),
                .Q(reg_out[i])
            );


            assign data_r = (read_enables[i]) ? reg_out[i] : {BITS{1'bz}};
        end
    endgenerate

endmodule
