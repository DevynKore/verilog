module top(
input [3:0] sw,  // Sw 
output [0:0] led
);



mux4to1 mux (
    .A(sw[3]),
    .B(sw[2]),
    .C(sw[1]),
    .D(sw[0]),
    .Y(led[0]),
    .Sel({sw[3], sw[2]}),
    .Enable(1'b1)
);
endmodule