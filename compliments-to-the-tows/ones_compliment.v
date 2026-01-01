module ones_compliment(
    input[3:0] A,
    input [3:0] B,
    output [3:0] Y
    
);
     
    wire [3:0] APlusB;
    wire [3:0] carry; // carry[3] gets added to the second addition
    wire [3:0] carryTwo;
    
    full_adder add_bit0(
        .A(A[0]),
        .B(~B[0]),
        .Cin(1'b0),
        .Y(APlusB[0]),
        .Cout(carry[0])
    );
    
    full_adder add_bit1(
        .A(A[1]),
        .B(~B[1]),
        .Cin(carry[0]),
        .Y(APlusB[1]),
        .Cout(carry[1])
    );
    
    full_adder add_bit2(
        .A(A[2]),
        .B(~B[2]),
        .Cin(carry[1]),
        .Y(APlusB[2]),
        .Cout(carry[2])
    );
    
    full_adder add_bit3(
        .A(A[3]),
        .B(~B[3]),
        .Cin(carry[2]),
        .Y(APlusB[3]),
        .Cout(carry[3])
    );
    
    // Second addition: Adding the carry out from the MSB of the first addition
    full_adder second_add1(
        .A(APlusB[0]),
        .B(1'b0),
        .Cin(carry[3]),
        .Y(Y[0]),
        .Cout(carryTwo[0])
    );
    
    full_adder second_add2(
        .A(APlusB[1]),
        .B(1'b0),
        .Cin(carryTwo[0]),
        .Y(Y[1]),
        .Cout(carryTwo[1])
    );
    
    full_adder second_add3(
        .A(APlusB[2]),
        .B(1'b0),
        .Cin(carryTwo[1]),
        .Y(Y[2]),
        .Cout(carryTwo[2])
    );
    
    full_adder second_add4(
        .A(APlusB[3]),
        .B(1'b0),
        .Cin(carryTwo[2]),
        .Y(Y[3]),
        .Cout(carryTwo[3])
    );
   

endmodule
