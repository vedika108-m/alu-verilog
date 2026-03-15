module alu(
    input [7:0] A,
    input [7:0] B,
    input [3:0] ALU_Sel,
    output reg [7:0] Result,
    output reg Carry,
    output Zero
);

always @(*) begin
    case(ALU_Sel)
        4'b0000: Result = A + B;
        4'b0001: Result = A - B;
        4'b0010: Result = A & B;
        4'b0011: Result = A | B;
        4'b0100: Result = A ^ B;
        4'b0101: Result = ~A;
        4'b0110: Result = A << 1;
        4'b0111: Result = A >> 1;
        4'b1000: Result = A * B;
        default: Result = 8'b0;
    endcase
end

assign Zero = (Result == 0);

endmodule