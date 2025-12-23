`timescale 1ns / 1ps
module decode_cycle(

    // Declaring I/O
    input         clk, rst, RegWriteW,flush,
    input  [ 4:0] RD_WB,
    input  [31:0] Instruction_Decode, PC_Decode, SeqPC_Decode, RegSave_WB,

    output        RegWriteE,ALUSrcE,MemWriteE,BranchE,JumpE,
    output [ 1:0] ResultSrcE,
    output [ 2:0] ALUControlE,
    output [31:0] ReadReg1_Execute, ReadReg2_Execute, Imm_Execute,
    output [ 4:0] RS1_Execute, RS2_Execute, RD_Execute,
    output [31:0] PC_Execute, SeqPC_Execute,
    output [31:0] RegisterPeek_3,
    output [31:0] RegisterPeek_2,
    output [31:0] RegisterPeek_1,
    output [31:0] RegisterPeek_0
);
    // Declare Interim Wires
    logic        RegWriteD,ALUSrcD,MemWriteD,BranchD,JumpD;
    logic [ 1:0] ImmSrcD,ResultSrcD;
    logic [ 2:0] ALUControlD;
    logic [31:0] ReadReg1_Decode, ReadReg2_Decode, Imm_out_Decode;

    // Declaration of Interim Register
    reg        RegWriteD_r,ALUSrcD_r,MemWriteD_r,BranchD_r,JumpD_r;
    reg [ 1:0] ResultSrcD_r;
    reg [ 2:0] ALUControlD_r;
    reg [31:0] ReadReg1_Decode_reg, ReadReg2_Decode_reg, Imm_out_Decode_reg;
    reg [ 4:0] RD_Decode_reg, RS1_Decode_reg,RS2_Decode_reg;
    reg [31:0] PC_Decode_reg, SeqPC_Decode_reg;


    // Initiate the modules
    // Control Unit
    Control_Unit_Top control (
                            .Op(Instruction_Decode[6:0]),
                            .RegWrite(RegWriteD),
                            .ImmSrc(ImmSrcD),
                            .ALUSrc(ALUSrcD),
                            .MemWrite(MemWriteD),
                            .ResultSrc(ResultSrcD),
                            .Branch(BranchD),
                            .funct3(Instruction_Decode[14:12]),
                            .funct7(Instruction_Decode[31:25]),
                            .ALUControl(ALUControlD),
                            .Jump(JumpD)
                            );

    // Register File
    Register_File Register_File (
                        .clk(clk),
                        .rst(rst),
                        .WE3(RegWriteW),
                        .WD3(RegSave_WB),
                        .R_Address1(Instruction_Decode[19:15]),
                        .R_Address2(Instruction_Decode[24:20]),
                        .W_Address3(RD_WB),
                        .ReadReg1(ReadReg1_Decode),
                        .ReadReg2(ReadReg2_Decode),
                        .RegisterPeek_0(RegisterPeek_0),
                        .RegisterPeek_1(RegisterPeek_1),
                        .RegisterPeek_2(RegisterPeek_2),
                        .RegisterPeek_3(RegisterPeek_3)
                        );

    // Sign Extension
    Sign_Extend Sign_Extend (
                        .In(Instruction_Decode[31:0]),
                        .Imm_Ext(Imm_out_Decode),
                        .ImmSrc(ImmSrcD)
                        );

    // Declaring Register Logic
    always @(posedge clk or negedge rst) begin
        if(rst == 1'b0 | flush == 1'b1) begin
            RegWriteD_r         <= 1'b0;
            ALUSrcD_r           <= 1'b0;
            MemWriteD_r         <= 1'b0;
            ResultSrcD_r        <= 2'b00;
            BranchD_r           <= 1'b0;
            ALUControlD_r       <= 3'b000;
            ReadReg1_Decode_reg <= 32'h00000000; 
            ReadReg2_Decode_reg <= 32'h00000000; 
            Imm_out_Decode_reg  <= 32'h00000000;
            RD_Decode_reg       <= 5'h00;
            PC_Decode_reg       <= 32'h00000000; 
            SeqPC_Decode_reg    <= 32'h00000000;
            RS1_Decode_reg      <= 5'h00;
            RS2_Decode_reg      <= 5'h00;
            JumpD_r             <= 1'b0;
        end
        else begin
            RegWriteD_r         <= RegWriteD;
            ALUSrcD_r           <= ALUSrcD;
            MemWriteD_r         <= MemWriteD;
            ResultSrcD_r        <= ResultSrcD;
            BranchD_r           <= BranchD;
            ALUControlD_r       <= ALUControlD;
            ReadReg1_Decode_reg <= ReadReg1_Decode; 
            ReadReg2_Decode_reg <= ReadReg2_Decode; 
            Imm_out_Decode_reg  <= Imm_out_Decode;
            RD_Decode_reg       <= Instruction_Decode[11:7];
            PC_Decode_reg       <= PC_Decode; 
            SeqPC_Decode_reg    <= SeqPC_Decode;
            RS1_Decode_reg      <= Instruction_Decode[19:15];
            RS2_Decode_reg      <= Instruction_Decode[24:20];
            JumpD_r             <= JumpD;
        end
    end

    // Output asssign statements
    assign RegWriteE        = RegWriteD_r;
    assign ALUSrcE          = ALUSrcD_r;
    assign MemWriteE        = MemWriteD_r;
    assign ResultSrcE       = ResultSrcD_r;
    assign BranchE          = BranchD_r;
    assign ALUControlE      = ALUControlD_r;
    assign ReadReg1_Execute = ReadReg1_Decode_reg;
    assign ReadReg2_Execute = ReadReg2_Decode_reg;
    assign Imm_Execute      = Imm_out_Decode_reg;
    assign RD_Execute       = RD_Decode_reg;
    assign PC_Execute       = PC_Decode_reg;
    assign SeqPC_Execute    = SeqPC_Decode_reg;
    assign RS1_Execute      = RS1_Decode_reg;
    assign RS2_Execute      = RS2_Decode_reg;
    assign JumpE            = JumpD_r;

endmodule
