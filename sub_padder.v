module sub_padder(
    input [63:0] data_in,
    input [2:0] last_data_len,
    output reg [63:0] sub_padder_out
    );

always @ (*)
    case (last_data_len)
        0: sub_padder_out = 64'h0100000000000000;
        1: sub_padder_out = {data_in[63:56], 56'h01000000000000};
        2: sub_padder_out = {data_in[63:48], 48'h010000000000};
        3: sub_padder_out = {data_in[63:40], 40'h0100000000};
        4: sub_padder_out = {data_in[63:32], 32'h01000000};
        5: sub_padder_out = {data_in[63:24], 24'h010000};
        6: sub_padder_out = {data_in[63:16], 16'h0100};
        7: sub_padder_out = {data_in[63:8],  8'h01};
    endcase
endmodule