`timescale 1ns/1ps

module tb_alu;
reg [31:0] in1;
reg [31:0] in2;
reg [3:0] alu_ctr1;
wire [31:0] rs1t;
wire zero;

alu dut(.in1(in1),.in2(in2),.alu_ctr1(alu_ctr1),.rs1t(rs1t),.zero(zero));

initial begin
in1 = 32'd1; in2 = 32'd2; alu_ctr1=4'b0000; #10;
in1 = 32'd4; in2 = 32'd2; alu_ctr1=4'b0001; #10;
in1 = 32'd2; in2 = 32'd2; alu_ctr1=4'b0010; #10;
in1 = 32'd1; in2 = 32'd2; alu_ctr1=4'b0011; #10;
in1 = 32'd5; in2 = 32'd2; alu_ctr1=4'b0101; #10;
#200; $finish;
end
endmodule
