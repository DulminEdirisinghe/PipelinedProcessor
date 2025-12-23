
module Register_File(

    input         clk,rst,WE3,
    input  [ 4:0] R_Address1,R_Address2,W_Address3,
    input  [31:0] WD3,
    output [31:0] ReadReg1,ReadReg2,
    
    output [31:0] RegisterPeek_3,
    output [31:0] RegisterPeek_0,
    output [31:0] RegisterPeek_1,
    output [31:0] RegisterPeek_2
    );

    reg [31:0] Register [31:0];

    always @ (posedge clk)
    begin
        if(WE3 & (W_Address3 != 5'h00))
            Register[W_Address3] <= WD3;
    end

    assign ReadReg1       = (rst==1'b0) ? 32'd0 : Register[R_Address1];
    assign ReadReg2       = (rst==1'b0) ? 32'd0 : Register[R_Address2];
    assign RegisterPeek_0 = Register[0];
    assign RegisterPeek_1 = Register[1];
    assign RegisterPeek_2 = Register[2];
    assign RegisterPeek_3 = Register[3];
    
    initial begin
        Register[0] = 32'h00000003;
        Register[1] = 32'h00000005;
        Register[2] = 32'h00000007;
        Register[3] = 32'h00000000;
        Register[4] = 32'h00000000;
        
    end

endmodule
