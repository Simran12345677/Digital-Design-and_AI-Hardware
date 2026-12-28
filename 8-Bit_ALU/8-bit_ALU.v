// Code your design here
module alu_16bit (
    input  [15:0] A, B,          // 16-bit inputs
    input  [3:0]  ALU_Sel,       // 4-bit operation select
    output reg [31:0] ALU_Out    // 32-bit output (16 x 16 multiply ke liye)
);

    always @(*) begin
        case (ALU_Sel)
            4'b0000: ALU_Out = A + B;                  // Addition
            4'b0001: ALU_Out = A - B;                  // Subtraction
            4'b0010: ALU_Out = A * B;                  // Multiplication
            4'b0011: ALU_Out = (B == 0) ? 32'hFFFFFFFF : A / B;  // Division (B=0 par error value)
            4'b0100: ALU_Out = A << 1;                 // Shift Left
            4'b0101: ALU_Out = A >> 1;                 // Shift Right
            4'b0110: ALU_Out = {A[14:0], A[15]};       // Rotate Left
            4'b0111: ALU_Out = {A[0], A[15:1]};        // Rotate Right
            4'b1000: ALU_Out = A & B;                  // AND
            4'b1001: ALU_Out = A | B;                  // OR
            4'b1010: ALU_Out = A ^ B;                  // XOR
            4'b1011: ALU_Out = {16'b0, ~(A | B)};      // NOR (upar ke 16 bits 0)
            4'b1100: ALU_Out = {16'b0, ~(A & B)};      // NAND
            4'b1101: ALU_Out = {16'b0, ~(A ^ B)};      // XNOR
            4'b1110: ALU_Out = (A > B) ? 32'd1 : 32'd0;   // Greater than
            4'b1111: ALU_Out = (A == B) ? 32'd1 : 32'd0;  // Equal to
            default: ALU_Out = 32'd0;
        endcase
    end
endmodule
