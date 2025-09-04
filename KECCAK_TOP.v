module KECCAK_TOP(
    input clk, 
    input n_rst, 
    input [63:0] data_in, 
    input data_valid, 
    input data_finish, 
    input [2:0] last_data_len, 
    output buffer_full, 
    output [511:0] data_out, 
    output reg data_out_ready
    );

reg state;
wire [575:0] padder_out, padder_out_1;
wire padder_out_ready;
wire f_accept;
wire [1599:0] f_out;
wire [511:0] data_out_wire;
reg [10:0] i;
wire f_busy;

function [575:0] byte_swap_576(input [575:0] data_in);
    integer w, b;
    for(w=0; w<9; w=w+1) begin
        for(b=0; b<8; b=b+1) begin
            byte_swap_576[w*64 + b*8 +: 8] = data_in[w*64 + (7-b)*8 +: 8];
        end
    end
endfunction

function [511:0] byte_swap_512(input [511:0] data_in);
    integer w, b;
    for(w=0; w<8; w=w+1) begin
        for(b=0; b<8; b=b+1) begin
            byte_swap_512[w*64 + b*8 +: 8] = data_in[w*64 + (7-b)*8 +: 8];
        end
    end
endfunction

assign data_out_wire = f_out[1599:1599-511];
assign padder_out = byte_swap_576(padder_out_1);
assign data_out = byte_swap_512(data_out_wire);

always @ (posedge clk or negedge n_rst)
    if (!n_rst)
        i <= 0;
    else
        i <= {i[9:0], state & f_accept};

always @ (posedge clk or negedge n_rst)
    if (!n_rst)
        state <= 0;
    else if (data_finish)
        state <= 1;
    else if (data_out_ready)
        state <= 0;

always @ (posedge clk or negedge n_rst)
    if (!n_rst)
        data_out_ready <= 0;
    else if (i[10])
        data_out_ready <= 1;
    else
        data_out_ready <= 0;

padder u_padder (.clk(clk), .n_rst(n_rst), .data_in(data_in), .data_valid(data_valid), 
                .data_finish(data_finish), .last_data_len(last_data_len), .buffer_full(buffer_full), 
                .padder_out(padder_out_1), .padder_ready(padder_out_ready), .f_accept(f_accept), .f_busy(f_busy));

f_permutation u_f_permutation (.clk(clk), .n_rst(n_rst), .data_in(padder_out), .data_valid(padder_out_ready), 
                                .accept(f_accept), .f_permutation_out(f_out), .busy(f_busy), .f_out_ready(data_out_ready));

endmodule