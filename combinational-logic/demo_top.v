module demo1(
    input B, D,
    output A, C
);

    assign C = ~A;
    assign A = ~B & D;

endmodule

module top(
    input [1:0] sw,
    output [1:0] led
);
    demo1 uut(
        .B(sw[0]),
        .D(sw[1]),
        .A(led[0]),
        .C(led[1])
    );

endmodule