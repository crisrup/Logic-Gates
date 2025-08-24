// Verilog code for basic logic gates

module and_gate(
    input a,
    input b,
    output y
);
    assign y = a & b;
endmodule

module or_gate(
    input a,
    input b,
    output y
);
    assign y = a | b;
endmodule

module not_gate(
    input a,
    output y
);
    assign y = ~a;
endmodule

module nand_gate(
    input a,
    input b,
    output y
);
    assign y = ~(a & b);
endmodule

module nor_gate(
    input a,
    input b,
    output y
);
    assign y = ~(a | b);
endmodule

module xor_gate(
    input a,
    input b,
    output y
);
    assign y = a ^ b;
endmodule

module xnor_gate(
    input a,
    input b,
    output y
);
    assign y = ~(a ^ b);
endmodule

// Example testbench for AND gate
module testbench;
    reg a, b;
    wire y;

    and_gate uut (
        .a(a),
        .b(b),
        .y(y)
    );

    initial begin
        $display("A B | Y");
        $display("------");
        a = 0; b = 0; #10; $display("%b %b | %b", a, b, y);
        a = 0; b = 1; #10; $display("%b %b | %b", a, b, y);
        a = 1; b = 0; #10; $display("%b %b | %b", a, b, y);
        a = 1; b = 1; #10; $display("%b %b | %b", a, b, y);
        $finish;
    end
endmodule