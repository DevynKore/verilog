module top(

    input [15:0]sw,
    input btnL, btnU, btnD, btnR, btnC,
    output [15:0]led
    
 );
    wire[3:0] outputMux;
    
    
    multiplexer mux(
        .A(sw[3:0]),
        .B(sw[7:4]),
        .C(sw[11:8]),
        .D(sw[15:12]),
        .Enable(1'b1),
        .Sel({btnU,btnL}),
        .Y(outputMux)
        
        
    );

    
   demultiplexer demux(
        .In(outputMux),
        .Enable(1'b1),
        .Sel({btnR,btnD}),
        
        .Y1(led[3:0]),
        .Y2(led[7:4]),
        .Y3(led[11:8]),
        .Y4(led[15:12])
    );
    
    
    
endmodule
