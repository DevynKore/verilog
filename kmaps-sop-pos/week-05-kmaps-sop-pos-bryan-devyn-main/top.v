module top(
    input [3:0]sw,
    output [2:0]led
);

naive naive_one(
    .A(sw[3]),
    .B(sw[2]),
    .C(sw[1]),
    .D(sw[0]),
    .Y(led[0])
);

minterm min_one(
    .A(sw[3]),
    .B(sw[2]),
    .C(sw[1]),
    .D(sw[0]),
    .Y(led[1])
);

maxterm max_one(
    .A(sw[3]),
    .B(sw[2]),
    .C(sw[1]),
    .D(sw[0]),
    .Y(led[2])
);

endmodule

