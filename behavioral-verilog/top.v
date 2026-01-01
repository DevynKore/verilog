module top(
input [3:0] sw,  // Sw 
output [0] led
);

assign [1:0] sel = {sw[3], sw[2]}

mux mux4to1 {
    .A(sw[3])
    .B(sw[2])
    .C(sw[1])
    .D(sw[0])
    .Y(led[0])
}