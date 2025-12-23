module pipeline_flush
(
  input      PCSrcE,       // Input branch signal indicating a branch instruction
  output reg flush    // Output flush signal to control pipeline flushing
);

  // Initialize the flush signal to 0
  initial
    begin
      flush = 1'b0;
    end

  // Combinational logic to generate flush signal based on the branch condition
  always @(*)
    begin
      // If a branch instruction is detected, set the flush signal to 1
      if (PCSrcE == 1'b1)
        flush = 1'b1;
      else
        // Otherwise, keep the flush signal at 0.
        flush = 1'b0;
    end

endmodule
