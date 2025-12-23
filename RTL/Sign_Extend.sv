`timescale 1ns / 1ps
module Sign_Extend (In,ImmSrc,Imm_Ext);
    input  [31:0] In;
    input  [ 1:0] ImmSrc;
    output [31:0] Imm_Ext;

    assign Imm_Ext = (ImmSrc == 2'b00) ? {{20{In[31]}},In[31:20]} : 
                     (ImmSrc == 2'b01 ) ? {{20{In[31]}},In[31:25],In[11:7]} :
                     ( ImmSrc == 2'b10)? {{10{In[31]}},In[20:12],In[20],In[31:21],3'b00}:
                     ( ImmSrc == 2'b11)? {{20{In[31]}},In[31],In[7],In[31:25],In[12:8]}:32'h00000000; 

endmodule
