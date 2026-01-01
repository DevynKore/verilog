//`timescale 1ns / 1ps

module demultiplexer(
    input [3:0]In,
    input [1:0]Sel,
    input Enable,
    output [3:0] Y1, [3:0] Y2, [3:0] Y3, [3:0] Y4
);

    assign Y1 = Enable ? (Sel[1] == 1'b0 ? (Sel[0] == 1'b0 ? In : 1'b0) : 1'b0) : 1'b0;
    assign Y2 = Enable ? (Sel[1] == 1'b0 ? (Sel[0] == 1'b1 ? In : 1'b0) : 1'b0) : 1'b0;
    assign Y3 = Enable ? (Sel[1] == 1'b1 ? (Sel[0] == 1'b0 ? In : 1'b0) : 1'b0) : 1'b0;
    assign Y4 = Enable ? (Sel[1] == 1'b1 ? (Sel[0] == 1'b1 ? In : 1'b0) : 1'b0) : 1'b0;
    
//    assign Y1 = ((Sel[0] == 1'b0 ? In : 0)) & Enable;
//    assign Y2 = ((Sel[0] == 1'b1 ? In : 0)) & Enable;
//    assign Y3 = ((Sel[1] == 1'b0 ? In : 0)) & Enable;
//    assign Y4 = ((Sel[1] == 1'b1 ? In : 0)) & Enable;

endmodule
