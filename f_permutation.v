module f_permutation(
    input clk,
    input n_rst,
    input [575:0] data_in,
    input data_valid,
    input f_out_ready,
    output accept,
    output reg [1599:0] f_permutation_out,
    output reg busy
    );

reg [10:0] i;
wire [1599:0] round_in, round_out;
wire [63:0] rc1, rc2;
wire update;
reg calc;

assign accept = data_valid & (~ calc);

always @ (posedge clk or negedge n_rst)
    if (!n_rst) busy <= 0;
    else busy <= calc | accept;

always @ (posedge clk or negedge n_rst)
    if (!n_rst) i <= 0;
    else i <= {i[9:0], accept};

always @ (posedge clk or negedge n_rst)
    if (!n_rst) calc <= 0;
    else calc <= (calc & (~ i[10])) | accept;

assign update = calc | accept;
assign round_in = accept ? {data_in ^ f_permutation_out[1599:1599-575], f_permutation_out[1599-576:0]} : f_permutation_out;

round_const u_round_const (.i({i, accept}), .rc1(rc1), .rc2(rc2));

round u_round (.data_in(round_in), .round_const_1(rc1), .round_const_2(rc2), .round_out(round_out));

always @ (posedge clk or negedge n_rst)
    if (!n_rst) f_permutation_out <= 0;
    else if (update) f_permutation_out <= round_out;
    else if (f_out_ready == 1) f_permutation_out <= 0;
    else f_permutation_out <= f_permutation_out;

endmodule