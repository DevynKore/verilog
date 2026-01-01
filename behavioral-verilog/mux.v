module mux4to1 (
    input wire A, B, C, D, Enable,
    input [1:0] Sel,
    output reg Y
);

    always @(*) begin
        if(Enable) begin
            case(Sel)
                2'b00:  Y = D;
                2'b01:  Y = D | C;
                2'b10:  Y = D;
                2'b11:  Y = D;
            endcase
        end
    end


endmodule
