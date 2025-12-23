
module Instruction_Memory(
  input clk,
  input rst,
  input [31:0]A,
  output reg [31:0]Instruction_Fetch
  );

  reg [31:0] mem [31:0];//[1023:0]
  
  assign Instruction_Fetch = (rst == 1'b0) ? {32{1'b0}} : mem[A[31:2]];
  
  //initial begin
    //$readmemh("memfile.hex",mem);
 // end



  initial begin
    mem[0] = 32'h00100093; // ADDI x1, x0, 1   
    mem[1] = 32'h00208133; // ADD x2, x1, x2   (x2 = x1 + x2)
    mem[2] = 32'h003101b3; // ADD x3, x2, x3   (x3 = x2 + x3)
    mem[3] = 32'h00418233; //(x4 = x3 + x4)
  end

endmodule
