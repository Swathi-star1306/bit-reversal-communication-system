
module tb_rev();

reg clk;
reg rst;
reg [7:0] data_in;
reg [6:0] count;

wire [7:0] data_out;

bit_rev dut(
.clk(clk),
.rst(rst),
.data_in(data_in),
.count(count),
.data_out(data_out)
);

always #5 clk = ~clk;

initial
begin

clk = 0;
rst = 1;

#10;
rst = 0;

count = 10;
data_in = 8'b11001100;
#10;

count = 50;
data_in = 8'b10110010;
#10;

count = 75;
data_in = 8'b11001010;
#10;

$finish;

end

endmodule
