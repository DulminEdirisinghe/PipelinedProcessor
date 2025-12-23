
module execute_cycle(

    // Declaration I/Os
    input        clk, rst, RegWriteE,ALUSrcE,MemWriteE,BranchE,JumpE,
    input      [ 2:0] ALUControlE,
    input      [31:0] ReadReg1_Execute, ReadReg2_Execute, 
    input  reg [31:0] Imm_Execute,
    input      [ 4:0] RD_Execute,
    input      [31:0]  SeqPC_Execute,
    input  reg [31:0] PC_Execute,
    input      [31:0] RegSave_WB,
    input      [ 1:0] ForwardA_E, ForwardB_E,ResultSrcE,

    output            PCSrcE, RegWriteM, MemWriteM,
    output     [ 1:0] ResultSrcM,
    output     [ 4:0] RD_Memory,
    output     [31:0] SeqPC_Memory, WriteData_Memory, ALUResult_Memory,
    output reg [31:0] JMPPC_Execute
    );
    // Declaration of Interim Wires
    logic [31:0] Entry1, WriteData_Execute, Entry2;
    logic [31:0] ALUResult_Execute;
    logic        ZeroE;

    // Declaration of Register
    reg        RegWriteE_r, MemWriteE_r;
    reg [ 1:0] ResultSrcE_r;
    reg [ 4:0] RD_Execute_reg;
    reg [31:0] SeqPC_Execute_reg, WriteData_Execute_reg, ALUResult_Execute_reg;

    // Declaration of Modules
    // 3 by 1 Mux for Source A
    Mux_3_by_1 srca_mux (
                        .a(ReadReg1_Execute),
                        .b(RegSave_WB),
                        .c(ALUResult_Memory),
                        .s(ForwardA_E),
                        .d(Entry1)
                        );

    // 3 by 1 Mux for Source B
    Mux_3_by_1 srcb_mux (
                        .a(ReadReg2_Execute),
                        .b(RegSave_WB),
                        .c(ALUResult_Memory),
                        .s(ForwardB_E),
                        .d(WriteData_Execute)
                        );
    // ALU Src Mux
    Mux alu_src_mux (
            .a(WriteData_Execute),
            .b(Imm_Execute),
            .s(ALUSrcE),
            .c(Entry2)
            );

    // ALU Unit
    ALU alu (
            .A(Entry1),
            .B(Entry2),
            .Result(ALUResult_Execute),
            .ALUControl(ALUControlE),
            .OverFlow(),
            .Carry(),
            .Zero(ZeroE),
            .Negative()
            );

    // Adder
    PC_Adder branch_adder (
            .a(PC_Execute),
            .b(Imm_Execute),
            .c(JMPPC_Execute)
            );

    // Register Logic
    always @(posedge clk or negedge rst) begin
        if(rst == 1'b0) begin
            Imm_Execute           <='0;
            PC_Execute            <='0;
            JMPPC_Execute         <= '0;
            RegWriteE_r           <= 1'b0; 
            MemWriteE_r           <= 1'b0; 
            ResultSrcE_r          <= 2'b00; 
            RD_Execute_reg        <= 5'h00;
            SeqPC_Execute_reg     <= 32'h00000000; 
            WriteData_Execute_reg <= 32'h00000000; 
            ALUResult_Execute_reg <= 32'h00000000;
        end
        else begin
            RegWriteE_r           <= RegWriteE; 
            MemWriteE_r           <= MemWriteE; 
            ResultSrcE_r          <= ResultSrcE;
            RD_Execute_reg        <= RD_Execute;
            SeqPC_Execute_reg     <= SeqPC_Execute; 
            WriteData_Execute_reg <= WriteData_Execute; 
            ALUResult_Execute_reg <= ALUResult_Execute;
            
        end
    end

    // Output Assignments
    assign PCSrcE           = JumpE|(ZeroE &  BranchE);
    assign RegWriteM        = RegWriteE_r;
    assign MemWriteM        = MemWriteE_r;
    assign ResultSrcM       = ResultSrcE_r;
    assign RD_Memory        = RD_Execute_reg;
    assign SeqPC_Memory     = SeqPC_Execute_reg;
    assign WriteData_Memory = WriteData_Execute_reg;
    assign ALUResult_Memory = ALUResult_Execute_reg;

endmodule
