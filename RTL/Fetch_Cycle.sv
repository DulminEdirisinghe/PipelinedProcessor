
module fetch_cycle(

    // Declare input & outputs
    input        clk, rst,
    input        PCSrcE,
    output       flush,
    input  [31:0] JMPPC_Execute,
    output [31:0] Instruction_Decode,
    output [31:0] PC_Decode, SeqPC_Decode
    );

    // Declaring interim wires
    logic [31:0] Next_PC, PC_Fetch, SeqPC_Fetch;
    logic [31:0] Instruction_Fetch;
   
    // Declaration of Register
    reg [31:0] Instruction_Fetch_reg;
    reg [31:0] PC_Fetch_reg, SeqPC_Fetch_reg;


    // Initiation of Modules
    // Declare PC Mux
    Mux PCMux (.a(SeqPC_Fetch),
                .b(JMPPC_Execute),
                .s(PCSrcE),
                .c(Next_PC)
                );

    // Declare PC Counter
    PC_Module Program_Counter (
                .clk(clk),
                .rst(rst),
                .PC(PC_Fetch),
                .PC_Next(Next_PC)
                );

    // Declare Instruction Memory
    Instruction_Memory Instruction_Memory (
                .clk(clk),
                .rst(rst),
                .A(PC_Fetch),
                .Instruction_Fetch(Instruction_Fetch)
                );

    // Declare PC adder
    PC_Adder PC_ALU (
                .a(PC_Fetch),
                .b(32'h00000004),
                .c(SeqPC_Fetch)
                );
    
    
    //pipelinefush upon detecting a jump or branch
    
    pipeline_flush pipeline_flush(
        .PCSrcE(PCSrcE),
        .flush(flush)
        );
    
    
    // Fetch Cycle Register Logic
    always @(posedge clk or negedge rst ) begin  
        if(!rst | flush == 1'b1) begin
            
            Instruction_Fetch_reg <='0;
            PC_Fetch_reg          <= 32'h00000000;
            SeqPC_Fetch_reg       <= 32'h00000000;
        end
        else begin
            Instruction_Fetch_reg <= Instruction_Fetch;
            PC_Fetch_reg          <= PC_Fetch;
            SeqPC_Fetch_reg       <= SeqPC_Fetch;
        end
    end


    // Assigning Registers Value to the Output port
    assign  Instruction_Decode = (rst == 1'b0) ? 32'h00000000 : Instruction_Fetch_reg;
    assign  PC_Decode          = (rst == 1'b0) ? 32'h00000000 : PC_Fetch_reg;
    assign  SeqPC_Decode       = (rst == 1'b0) ? 32'h00000000 : SeqPC_Fetch_reg;


endmodule
