
module hazard_unit(

    // Declaration of I/Os
    input        rst, RegWriteM, RegWriteW,
    input  [4:0] RD_Memory, RD_WB, RS1_Execute, RS2_Execute,
    output [1:0] ForwardAE, ForwardBE
    );
    assign ForwardAE = (rst == 1'b0) ? 2'b00 : 
                       ((RegWriteM == 1'b1) & (RD_Memory != 5'h00) & (RD_Memory == RS1_Execute)) ? 2'b10 :
                       ((RegWriteW == 1'b1) & (RD_WB != 5'h00) & (RD_WB == RS1_Execute)) ? 2'b01 : 2'b00;
                       
    assign ForwardBE = (rst == 1'b0) ? 2'b00 : 
                       ((RegWriteM == 1'b1) & (RD_Memory != 5'h00) & (RD_Memory == RS2_Execute)) ? 2'b10 :
                       ((RegWriteW == 1'b1) & (RD_WB != 5'h00) & (RD_WB == RS2_Execute)) ? 2'b01 : 2'b00;

endmodule
