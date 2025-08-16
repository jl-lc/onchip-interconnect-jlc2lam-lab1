/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : V-2023.12-SP2
// Date      : Thu May 22 00:23:41 2025
/////////////////////////////////////////////////////////////


module torus_xbar_1b ( w2e, w2s, n2s, p2e, p2s, ni, wi, pi, so, eo );
  input w2e, w2s, n2s, p2e, p2s, ni, wi, pi;
  output so, eo;


  MUX3D0 U5 ( .I0(pi), .I1(wi), .I2(ni), .S0(w2s), .S1(n2s), .Z(so) );
  MUX2D0 U6 ( .I0(pi), .I1(wi), .S(w2e), .Z(eo) );
endmodule

