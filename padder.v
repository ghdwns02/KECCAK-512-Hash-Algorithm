module padder(
    input clk,
    input n_rst,
    input [63:0] data_in,
    input data_valid,
    input data_finish,
    input [2:0] last_data_len,
    output buffer_full,
    output reg [575:0] padder_out,
    output padder_ready,
    input f_accept,
    input f_busy
    );


reg state;
reg done;
reg [8:0] i;
wire [63:0] padder_wire;
reg [63:0] padder_reg;
wire accept, update;

assign buffer_full = i[8];
assign padder_ready = (!f_busy) & buffer_full;
assign accept = (~ state) & data_valid & (~ buffer_full);
assign update = (accept | (state & (~ buffer_full))) & (~ done);

always @ (posedge clk or negedge n_rst)
    if (!n_rst) state <= 0;
    else if (data_finish) state <= 1;
    else if (f_accept) state <= 0;

always @ (posedge clk or negedge n_rst)
    if (!n_rst) done <= 0;
    else if (state & padder_ready) done <= 1;
    else done <= 0;

always @ (posedge clk or negedge n_rst)
    if (!n_rst) padder_out <= 0;
    else if (update) padder_out <= {padder_out[575-64:0], padder_reg};
    else if (padder_ready) padder_out <= 0;
    else padder_out <= padder_out;

always @ (posedge clk or negedge n_rst)
    if (!n_rst) i <= 0;
    else if (f_busy & buffer_full) i <= i;
    else if (update) i <= {i[7:0], 1'b1};
    else if (f_accept) i <= 0;
    else i <= i;

sub_padder u_sub_padder1 (.data_in(data_in), .last_data_len(last_data_len), .sub_padder_out(padder_wire));

always @ (*) begin
    if (state) begin
        padder_reg = 0;
        padder_reg[7] = padder_reg[7] | i[7]; 
    end
    else if (data_finish == 0)
        padder_reg = data_in;
    else begin
        padder_reg = padder_wire;
        padder_reg[7] = padder_reg[7] | i[7];
    end
end
endmodule