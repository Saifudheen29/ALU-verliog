module alu_tb;

reg [7:0] A, B;
reg [2:0] opcode;

wire [7:0] result;
wire zero;

alu uut (
    .A(A),
    .B(B),
    .opcode(opcode),
    .result(result),
    .zero(zero)
);

initial begin
    $dumpfile("alu.vcd");
    $dumpvars(0, alu_tb);

    A = 8'h0F;
    B = 8'h03;

    opcode = 3'b000; #10;
    $display("ADD: %h", result);

    opcode = 3'b001; #10;
    $display("SUB: %h", result);

    opcode = 3'b010; #10;
    $display("AND: %h", result);

    opcode = 3'b011; #10;
    $display("OR: %h", result);

    opcode = 3'b100; #10;
    $display("XOR: %h", result);

    opcode = 3'b101; #10;
    $display("NOT: %h", result);

    opcode = 3'b110; #10;
    $display("NAND: %h", result);

    opcode = 3'b111; #10;
    $display("NOR: %h", result);

    A = 8'h05;
    B = 8'h05;
    opcode = 3'b001; #10;
    $display("SUB zero test: %h, zero=%b", result, zero);

    $finish;
end

endmodule