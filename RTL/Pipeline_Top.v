module Pipeline_top(
    // Declaration of I/O
    input         clk, 
    input         rst,
    output [31:0] RegisterPeek_0,
    output [31:0] RegisterPeek_1,
    output [31:0] RegisterPeek_2,
    output [31:0] RegisterPeek_3
);
    
    // Declaration of Interim Wires
    wire        PCSrcE, RegWriteW, RegWriteE, ALUSrcE, MemWriteE, BranchE,JumpE,flush;
    wire        RegWriteM, MemWriteM;
    wire [ 1:0] ResultSrcM, ResultSrcW , ResultSrcE;
    wire [ 2:0] ALUControlE;
    wire [ 4:0] RD_Execute, RD_Memory, RD_WB;
    wire [31:0] JMPPC_Execute, Instruction_Decode, PC_Decode;
    wire [31:0] SeqPC_Decode, RegSave_WB, ReadReg1_Execute;
    wire [31:0] ReadReg2_Execute, Imm_Execute, PC_Execute, SeqPC_Execute;
    wire [31:0] SeqPC_Memory, WriteData_Memory, ALUResult_Memory;
    wire [31:0] SeqPC_WB, ALUResult_WB, ReadData_WB;
    wire [ 4:0] RS1_Execute, RS2_Execute;
    wire [ 1:0] ForwardBE, ForwardAE;

    // Module Instantiations

    // Fetch Stage
    fetch_cycle Fetch (
        .clk(clk), 
        .rst(rst), 
        .flush(flush),
        .PCSrcE(PCSrcE), 
        .JMPPC_Execute(JMPPC_Execute), 
        .Instruction_Decode(Instruction_Decode), 
        .PC_Decode(PC_Decode), 
        .SeqPC_Decode(SeqPC_Decode)
    );

    // Decode Stage
    decode_cycle Decode (
        .clk(clk), 
        .rst(rst), 
        .flush(flush),
        .Instruction_Decode(Instruction_Decode), 
        .PC_Decode(PC_Decode), 
        .SeqPC_Decode(SeqPC_Decode), 
        .RegWriteW(RegWriteW), 
        .RD_WB(RD_WB), 
        .RegSave_WB(RegSave_WB),
        .RegWriteE(RegWriteE), 
        .ALUSrcE(ALUSrcE), 
        .MemWriteE(MemWriteE), 
        .ResultSrcE(ResultSrcE),
        .BranchE(BranchE),
        .JumpE(JumpE),  
        .ALUControlE(ALUControlE), 
        .ReadReg1_Execute(ReadReg1_Execute), 
        .ReadReg2_Execute(ReadReg2_Execute),  
        .Imm_Execute(Imm_Execute), 
        .RD_Execute(RD_Execute), 
        .PC_Execute(PC_Execute), 
        .SeqPC_Execute(SeqPC_Execute),
        .RS1_Execute(RS1_Execute),
        .RS2_Execute(RS2_Execute),
        .RegisterPeek_0(RegisterPeek_0),
        .RegisterPeek_1(RegisterPeek_1),
        .RegisterPeek_2(RegisterPeek_2),
        .RegisterPeek_3(RegisterPeek_3)
    );

    // Execute Stage
    execute_cycle Execute (
        .clk(clk), 
        .rst(rst), 
        .RegWriteE(RegWriteE), 
        .ALUSrcE(ALUSrcE), 
        .MemWriteE(MemWriteE), 
        .ResultSrcE(ResultSrcE), 
        .BranchE(BranchE), 
        .JumpE(JumpE),
        .ALUControlE(ALUControlE), 
        .ReadReg1_Execute(ReadReg1_Execute), 
        .ReadReg2_Execute(ReadReg2_Execute), 
        .Imm_Execute(Imm_Execute), 
        .RD_Execute(RD_Execute), 
        .PC_Execute(PC_Execute), 
        .SeqPC_Execute(SeqPC_Execute), 
        .PCSrcE(PCSrcE), 
        .JMPPC_Execute(JMPPC_Execute), 
        .RegWriteM(RegWriteM), 
        .MemWriteM(MemWriteM), 
        .ResultSrcM(ResultSrcM), 
        .RD_Memory(RD_Memory), 
        .SeqPC_Memory(SeqPC_Memory), 
        .WriteData_Memory(WriteData_Memory), 
        .ALUResult_Memory(ALUResult_Memory),
        .RegSave_WB(RegSave_WB),
        .ForwardA_E(ForwardAE),
        .ForwardB_E(ForwardBE)
    );

    // Memory Stage
    memory_cycle Memory (
        .clk(clk), 
        .rst(rst), 
        .RegWriteM(RegWriteM), 
        .MemWriteM(MemWriteM), 
        .ResultSrcM(ResultSrcM), 
        .RD_Memory(RD_Memory), 
        .SeqPC_Memory(SeqPC_Memory), 
        .WriteData_Memory(WriteData_Memory), 
        .ALUResult_Memory(ALUResult_Memory), 
        .RegWriteW(RegWriteW), 
        .ResultSrcW(ResultSrcW), 
        .RD_WB(RD_WB), 
        .SeqPC_WB(SeqPC_WB), 
        .ALUResult_WB(ALUResult_WB), 
        .ReadData_WB(ReadData_WB)
    );

    // Write Back Stage
    writeback_cycle WriteBack (
        .clk(clk), 
        .rst(rst), 
        .ResultSrcW(ResultSrcW), 
        .SeqPC_WB(SeqPC_WB), 
        .ALUResult_WB(ALUResult_WB), 
        .ReadData_WB(ReadData_WB), 
        .RegSave_WB(RegSave_WB)
    );

    // Hazard Unit
    hazard_unit Forwarding_block (
        .rst(rst), 
        .RegWriteM(RegWriteM), 
        .RegWriteW(RegWriteW), 
        .RD_Memory(RD_Memory), 
        .RD_WB(RD_WB), 
        .RS1_Execute(RS1_Execute), 
        .RS2_Execute(RS2_Execute), 
        .ForwardAE(ForwardAE), 
        .ForwardBE(ForwardBE)
    );

endmodule
