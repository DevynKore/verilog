module test();
    reg [3:0] sw;
    wire [2:0] led;
    integer i;
    
    top uut(
        .sw(sw),
        .led(led)
    );
    
    initial begin
    $dumpvars(0, test);
    for (i = 0; i < 16; i = i + 1) begin
        sw = i;
        #20;
    end
    $finish;
    end
endmodule
