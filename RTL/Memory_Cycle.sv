
module memory_cycle(
    
    // Declaration of I/Os
    input         clk, rst, RegWriteM, MemWriteM,
    input  [ 4:0] RD_Memory,
    input  [31:0] SeqPC_Memory, WriteData_Memory, ALUResult_Memory,
    input  [ 1:0] ResultSrcM, ResultSrcW, 
    output        RegWriteW,
    output [ 4:0] RD_WB,
    output [31:0] SeqPC_WB, ALUResult_WB, ReadData_WB
    );
    // Declaration of Interim Wires
    logic [31:0] ReadData_Memory;

    // Declaration of Interim Registers
    reg        RegWriteM_r;
    reg [ 1:0] ResultSrcM_r;
    reg [ 4:0] RD_Memory_reg;
    reg [31:0] SeqPC_Memory_reg, ALUResult_Memory_reg, ReadData_Memory_reg;

    // Declaration of Module Initiation
    Data_Memory dmem (
                        .clk(clk),
                        .rst(rst),
                        .WE(MemWriteM),
                        .WD(WriteData_Memory),
                        .A(ALUResult_Memory),
                        .RD(ReadData_Memory)
                    );

    // Memory Stage Register Logic
    always @(posedge clk or negedge rst) begin
        if (rst == 1'b0) begin
            RegWriteM_r          <= 1'b0; 
            ResultSrcM_r         <= 2'b00;
            RD_Memory_reg        <= 5'h00;
            SeqPC_Memory_reg     <= 32'h00000000; 
            ALUResult_Memory_reg <= 32'h00000000; 
            ReadData_Memory_reg  <= 32'h00000000;
        end
        else begin
            RegWriteM_r          <= RegWriteM; 
            ResultSrcM_r         <= ResultSrcM;
            RD_Memory_reg        <= RD_Memory;
            SeqPC_Memory_reg     <= SeqPC_Memory; 
            ALUResult_Memory_reg <= ALUResult_Memory; 
            ReadData_Memory_reg  <= ReadData_Memory;
        end
    end 

    // Declaration of output assignments
    assign RegWriteW    = RegWriteM_r;
    assign ResultSrcW   = ResultSrcM_r;
    assign RD_WB        = RD_Memory_reg;
    assign SeqPC_WB     = SeqPC_Memory_reg;
    assign ALUResult_WB = ALUResult_Memory_reg;
    assign ReadData_WB  = ReadData_Memory_reg;

endmodule
