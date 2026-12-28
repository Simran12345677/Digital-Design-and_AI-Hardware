module tb_alu_16bit_simple;
    reg [15:0] A, B;
    reg [3:0] ALU_Sel;
    wire [31:0] ALU_Out;
    integer pass_count = 0;
    integer fail_count = 0;

    alu_16bit uut (
        .A(A),
        .B(B),
        .ALU_Sel(ALU_Sel),
        .ALU_Out(ALU_Out)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_alu_16bit_simple);

        A = 16'd170; B = 16'd15; // using same A and B for all

        // Test 0: Addition
        ALU_Sel = 4'b0000; #10;
        check(A + B, "Addition");

        // Test 1: Subtraction
        ALU_Sel = 4'b0001; #10;
        check(A - B, "Subtraction");

        // Test 2: Multiplication
        ALU_Sel = 4'b0010; #10;
        check(A * B, "Multiplication");

        // Test 3: Division
        ALU_Sel = 4'b0011; #10;
        check(A / B, "Division");

        // Test 4: Shift Left
        ALU_Sel = 4'b0100; #10;
        check(A << 1, "Shift Left");

        // Test 5: Shift Right
        ALU_Sel = 4'b0101; #10;
        check(A >> 1, "Shift Right");

        // Test 6: Rotate Left
        ALU_Sel = 4'b0110; #10;
        check({A[14:0], A[15]}, "Rotate Left");

        // Test 7: Rotate Right
        ALU_Sel = 4'b0111; #10;
        check({A[0], A[15:1]}, "Rotate Right");

        // Test 8: AND
        ALU_Sel = 4'b1000; #10;
        check(A & B, "AND");

        // Test 9: OR
        ALU_Sel = 4'b1001; #10;
        check(A | B, "OR");

        // Test 10: XOR
        ALU_Sel = 4'b1010; #10;
        check(A ^ B, "XOR");

        // Test 11: NOR
        ALU_Sel = 4'b1011; #10;
        check({16'b0, ~(A | B)}, "NOR");

        // Test 12: NAND
        ALU_Sel = 4'b1100; #10;
        check({16'b0, ~(A & B)}, "NAND");

        // Test 13: XNOR
        ALU_Sel = 4'b1101; #10;
        check({16'b0, ~(A ^ B)}, "XNOR");

        // Test 14: Greater Than
        ALU_Sel = 4'b1110; #10;
        check((A > B) ? 32'd1 : 32'd0, "Greater Than");

        // Test 15: Equal To
        ALU_Sel = 4'b1111; #10;
        check((A == B) ? 32'd1 : 32'd0, "Equal To");

        $display("----------------------------------------");
        $display("TOTAL: %0d PASSED, %0d FAILED", pass_count, fail_count);
        $finish;
    end

    // Reusable task for every test
    task check(input [31:0] expected, input [127:0] op_name);
        begin
            if (ALU_Out !== expected) begin
                $display("FAIL: %0s | A=%d B=%d Expected=%d Got=%d", op_name, A, B, expected, ALU_Out);
                fail_count = fail_count + 1;
            end else begin
                $display("PASS: %0s | Got=%d", op_name, ALU_Out);
                pass_count = pass_count + 1;
            end
        end
    endtask

endmodule
