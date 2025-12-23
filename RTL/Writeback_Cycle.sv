
module writeback_cycle(

    // Declaration of IOs
    input        clk, rst,
    input [ 1:0] ResultSrcW,
    input [31:0] SeqPC_WB, ALUResult_WB, ReadData_WB,
    
    output [31:0] RegSave_WB
);
// Declaration of Module
 Mux_3_by_1 result_mux (    
                .a(ALUResult_WB),
                .b(ReadData_WB),
                .c(SeqPC_WB),
                .s(ResultSrcW),
                .d(RegSave_WB)
                );
endmodule