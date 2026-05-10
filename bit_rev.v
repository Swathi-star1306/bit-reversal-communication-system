module tx(
input clk,
input rst,
input [7:0] data_in,
input [6:0] count,
output reg [7:0] tx_out
);

always @(posedge clk or posedge rst)
begin

if(rst)
tx_out <= 8'b00000000;

else
begin

if(count >= 50)
begin
tx_out[7] <= data_in[0];
tx_out[6] <= data_in[1];
tx_out[5] <= data_in[2];
tx_out[4] <= data_in[3];
tx_out[3] <= data_in[4];
tx_out[2] <= data_in[5];
tx_out[1] <= data_in[6];
tx_out[0] <= data_in[7];
end

else
tx_out <= data_in;

end

end

endmodule



module rx(
input clk,
input rst,
input [7:0] rx_in,
input [6:0] count,
output reg [7:0] data_out
);

always @(posedge clk or posedge rst)
begin

if(rst)
data_out <= 8'b00000000;

else
begin

if(count >= 50)
begin
data_out[7] <= rx_in[0];
data_out[6] <= rx_in[1];
data_out[5] <= rx_in[2];
data_out[4] <= rx_in[3];
data_out[3] <= rx_in[4];
data_out[2] <= rx_in[5];
data_out[1] <= rx_in[6];
data_out[0] <= rx_in[7];
end

else
data_out <= rx_in;

end

end

endmodule



module bit_rev(
input clk,
input rst,
input [7:0] data_in,
input [6:0] count,
output [7:0] data_out
);

wire [7:0] channel;

tx tx1(
.clk(clk),
.rst(rst),
.data_in(data_in),
.count(count),
.tx_out(channel)
);

rx rx1(
.clk(clk),
.rst(rst),
.rx_in(channel),
.count(count),
.data_out(data_out)
);

endmodule
