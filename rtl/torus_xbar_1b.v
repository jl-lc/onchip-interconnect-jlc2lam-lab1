module torus_xbar_1b 
(
	input wire w2e,
	input wire w2s,
	input wire n2s,
  /* verilator lint_off UNUSEDSIGNAL */ 
	input wire p2e,
	input wire p2s,
  /* verilator lint_on UNUSEDSIGNAL */ 
	input wire ni,
	input wire wi,
	input wire pi,
	output wire so,
	output wire eo
);

  // YOUR CODE HERE
  // not sv >:(

  assign eo = w2e ? wi : pi;
  assign so = n2s ? ni : w2s ? wi : pi;

endmodule

