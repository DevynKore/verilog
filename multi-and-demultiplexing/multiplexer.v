//`timescale 1ns / 1ps

module multiplexer(
    input [3:0]A, [3:0]B, [3:0]C, [3:0]D, 
    input Enable,
    input [1:0]Sel,
    output [3:0]Y
    );
    
    assign Y = Enable ? (Sel[1] ? (Sel[0] ? D : C) : (Sel[0] ? B : A)): 1'h0; //sel=00 Y =1001 & 1 =1
   
    
endmodule
