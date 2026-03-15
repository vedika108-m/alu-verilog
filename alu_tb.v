`timescale 1ns/1ps

module alu_tb;

reg [7:0] A,B;
reg [3:0] ALU_Sel;

wire [7:0] Result;
wire Carry;
wire Zero;

alu uut(
.A(A),
.B(B),
.ALU_Sel(ALU_Sel),
.Result(Result),
.Carry(Carry),
.Zero(Zero)
);

initial begin

A = 8'd10;
B = 8'd5;

ALU_Sel = 0; #10;
ALU_Sel = 1; #10;
ALU_Sel = 2; #10;
ALU_Sel = 3; #10;
ALU_Sel = 4; #10;
ALU_Sel = 5; #10;
ALU_Sel = 6; #10;
ALU_Sel = 7; #10;
ALU_Sel = 8; #10;

$stop;

end

endmodule