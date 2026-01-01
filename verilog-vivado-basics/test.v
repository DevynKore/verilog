`timescale 10ns/1ns

module test;

    reg [15:0] sw;
    wire [15:0] led;

    top dut(
        .sw(sw),
        .led(led)
    );

    initial begin
        $dumpvars(0, test);
        sw[0] = 0;
        #20;
        sw[0] = 1;
        #20;
        $finish;
    end
endmodule