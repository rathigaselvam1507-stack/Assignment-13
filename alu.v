module alu (
input [31:0] in1,
input [31:0] in2,
input [3:0] alu_ctr1,
output reg [31:0] rs1t,
output zero);

assign zero = (rs1t == 32'b0);

always @(*) begin
case (alu_ctr1)
4'b0000: rs1t = in1 + in2;
4'b0001: rs1t = in1 - in2;
4'b0010: rs1t = in1 & in2;
4'b0011: rs1t = in1 | in2;
4'b0100: rs1t = in1 ^ in2;
4'b0101: rs1t = in1 << in2[4:0];
4'b0110: rs1t = in1 >> in2[4:0];
default: rs1t = 32'b0;
endcase
end

endmodule

