`timescale 1ns/1ps

module tb_rca_4bit;

    reg  [3:0] A, B;
    reg        Cin;
    wire [3:0] Sum;
    wire       Cout;

    rca_4bit dut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_rca_4bit);

        $monitor("Time=%0t | A=%b (%0d) B=%b (%0d) Cin=%b | Sum=%b (%0d) Cout=%b",
                 $time, A, A, B, B, Cin, Sum, Sum, Cout);

        // Test without carry-in
        A = 4'b0000; B = 4'b0000; Cin = 0; #10;
        A = 4'b0011; B = 4'b0101; Cin = 0; #10; // 3 + 5 = 8
        A = 4'b0111; B = 4'b0010; Cin = 0; #10; // 7 + 2 = 9
        A = 4'b1010; B = 4'b0101; Cin = 0; #10; // 10 + 5 = 15

        // Test with carry propagation & carry-out overflow
        A = 4'b1111; B = 4'b0001; Cin = 0; #10; // 15 + 1 = 16 (Cout = 1)
        A = 4'b1001; B = 4'b1011; Cin = 1; #10; // 9 + 11 + 1 = 21 (Cout = 1)
        A = 4'b1111; B = 4'b1111; Cin = 1; #10; // 15 + 15 + 1 = 31 (Cout = 1)

        #10 $finish;
    end

endmodule
