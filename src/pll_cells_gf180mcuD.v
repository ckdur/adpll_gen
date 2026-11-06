// Microdefinition of the cells
// Map the technology standard cells here
// Mapped using the GlobalFoundries gf180mcu_fd_sc_mcu7t5v0 cells (5 V). Generated, see CLAUDE.md (porting)

//`define YOSYS
//`define WITH_POWER

module PLL_CELL_INVX1(
`ifdef WITH_POWER
  VDD, VSS,
`endif
  input I,
  output ZN
);
  // INVX1 -> inv_1
  (* keep *) (* dont_touch = "true" *)
  gf180mcu_fd_sc_mcu7t5v0__inv_1 impl(
`ifdef WITH_POWER
    .VDD(VDD), .VSS(VSS), .VNW(VNW), .VPW(VPW),
`endif
    .I(I), .ZN(ZN)
  );
endmodule

module PLL_CELL_INVX2(
`ifdef WITH_POWER
  VDD, VSS,
`endif
  input I,
  output ZN
);
  // INVX2 -> inv_2
  (* keep *) (* dont_touch = "true" *)
  gf180mcu_fd_sc_mcu7t5v0__inv_2 impl(
`ifdef WITH_POWER
    .VDD(VDD), .VSS(VSS), .VNW(VNW), .VPW(VPW),
`endif
    .I(I), .ZN(ZN)
  );
endmodule

module PLL_CELL_INVX5(
`ifdef WITH_POWER
  VDD, VSS,
`endif
  input I,
  output ZN
);
  // INVX5 -> inv_5
  (* keep *) (* dont_touch = "true" *)
  gf180mcu_fd_sc_mcu7t5v0__inv_4 impl(
`ifdef WITH_POWER
    .VDD(VDD), .VSS(VSS), .VNW(VNW), .VPW(VPW),
`endif
    .I(I), .ZN(ZN)
  );
endmodule

module PLL_CELL_INVX9(
`ifdef WITH_POWER
  VDD, VSS,
`endif
  input I,
  output ZN
);
  // INVX9 -> inv_9
  (* keep *) (* dont_touch = "true" *)
  gf180mcu_fd_sc_mcu7t5v0__inv_8 impl(
`ifdef WITH_POWER
    .VDD(VDD), .VSS(VSS), .VNW(VNW), .VPW(VPW),
`endif
    .I(I), .ZN(ZN)
  );
endmodule

module PLL_CELL_NAND3X8(
`ifdef WITH_POWER
  VDD, VSS,
`endif
  input A0, A1, A2, // NOTE: A1 should be ALWAYS the middle one. Check it on the spice.
  output ZN
);
  // NAND3X8 -> nand3_1 x8 (A3 is the transistor next to ground: A0)
  (* keep *) (* dont_touch = "true" *)
  gf180mcu_fd_sc_mcu7t5v0__nand3_1 impl_0(
`ifdef WITH_POWER
    .VDD(VDD), .VSS(VSS), .VNW(VNW), .VPW(VPW),
`endif
    .A3(A0), .A2(A1), .A1(A2), .ZN(ZN)
  );
  (* keep *) (* dont_touch = "true" *)
  gf180mcu_fd_sc_mcu7t5v0__nand3_1 impl_1(
`ifdef WITH_POWER
    .VDD(VDD), .VSS(VSS), .VNW(VNW), .VPW(VPW),
`endif
    .A3(A0), .A2(A1), .A1(A2), .ZN(ZN)
  );
  (* keep *) (* dont_touch = "true" *)
  gf180mcu_fd_sc_mcu7t5v0__nand3_1 impl_2(
`ifdef WITH_POWER
    .VDD(VDD), .VSS(VSS), .VNW(VNW), .VPW(VPW),
`endif
    .A3(A0), .A2(A1), .A1(A2), .ZN(ZN)
  );
  (* keep *) (* dont_touch = "true" *)
  gf180mcu_fd_sc_mcu7t5v0__nand3_1 impl_3(
`ifdef WITH_POWER
    .VDD(VDD), .VSS(VSS), .VNW(VNW), .VPW(VPW),
`endif
    .A3(A0), .A2(A1), .A1(A2), .ZN(ZN)
  );
  (* keep *) (* dont_touch = "true" *)
  gf180mcu_fd_sc_mcu7t5v0__nand3_1 impl_4(
`ifdef WITH_POWER
    .VDD(VDD), .VSS(VSS), .VNW(VNW), .VPW(VPW),
`endif
    .A3(A0), .A2(A1), .A1(A2), .ZN(ZN)
  );
  (* keep *) (* dont_touch = "true" *)
  gf180mcu_fd_sc_mcu7t5v0__nand3_1 impl_5(
`ifdef WITH_POWER
    .VDD(VDD), .VSS(VSS), .VNW(VNW), .VPW(VPW),
`endif
    .A3(A0), .A2(A1), .A1(A2), .ZN(ZN)
  );
  (* keep *) (* dont_touch = "true" *)
  gf180mcu_fd_sc_mcu7t5v0__nand3_1 impl_6(
`ifdef WITH_POWER
    .VDD(VDD), .VSS(VSS), .VNW(VNW), .VPW(VPW),
`endif
    .A3(A0), .A2(A1), .A1(A2), .ZN(ZN)
  );
  (* keep *) (* dont_touch = "true" *)
  gf180mcu_fd_sc_mcu7t5v0__nand3_1 impl_7(
`ifdef WITH_POWER
    .VDD(VDD), .VSS(VSS), .VNW(VNW), .VPW(VPW),
`endif
    .A3(A0), .A2(A1), .A1(A2), .ZN(ZN)
  );
endmodule

module PLL_CELL_NAND3X1(
`ifdef WITH_POWER
  VDD, VSS,
`endif
  input A0, A1, A2,
  output ZN
);
  // NAND3X1 -> nand3_1
  (* keep *) (* dont_touch = "true" *)
  gf180mcu_fd_sc_mcu7t5v0__nand3_1 impl(
`ifdef WITH_POWER
    .VDD(VDD), .VSS(VSS), .VNW(VNW), .VPW(VPW),
`endif
    .A3(A0), .A2(A1), .A1(A2), .ZN(ZN)
  );
endmodule

module PLL_CELL_NAND2X1(
`ifdef WITH_POWER
  VDD, VSS,
`endif
  input A0, A1,
  output ZN
);
  // NAND2X1 -> nand2_1 (A2 is the NMOS next to ground: A1)
  (* keep *) (* dont_touch = "true" *)
  gf180mcu_fd_sc_mcu7t5v0__nand2_1 impl(
`ifdef WITH_POWER
    .VDD(VDD), .VSS(VSS), .VNW(VNW), .VPW(VPW),
`endif
    .A1(A0), .A2(A1), .ZN(ZN)
  );
endmodule

module PLL_CELL_NOR2X1(
`ifdef WITH_POWER
  VDD, VSS,
`endif
  input A0, A1,
  output ZN
);
  // NOR2X1 -> nor2_1
  (* keep *) (* dont_touch = "true" *)
  gf180mcu_fd_sc_mcu7t5v0__nor2_1 impl(
`ifdef WITH_POWER
    .VDD(VDD), .VSS(VSS), .VNW(VNW), .VPW(VPW),
`endif
    .A1(A0), .A2(A1), .ZN(ZN)
  );
endmodule

module PLL_CELL_NAND2BX1(
`ifdef WITH_POWER
  VDD, VSS,
`endif
  input A0, B0, // A0 is the negated one
  output ZN
);
  // NAND2BX1 -> inv_1 + nand2_1 (gf180 has no nand2b: the inverter drives A2, the NMOS next to ground)
  wire nA0;
  (* keep *) (* dont_touch = "true" *)
  gf180mcu_fd_sc_mcu7t5v0__inv_1 impl_inv(
`ifdef WITH_POWER
    .VDD(VDD), .VSS(VSS), .VNW(VNW), .VPW(VPW),
`endif
    .I(A0), .ZN(nA0)
  );
  (* keep *) (* dont_touch = "true" *)
  gf180mcu_fd_sc_mcu7t5v0__nand2_1 impl(
`ifdef WITH_POWER
    .VDD(VDD), .VSS(VSS), .VNW(VNW), .VPW(VPW),
`endif
    .A1(B0), .A2(nA0), .ZN(ZN)
  );
endmodule

module PLL_CELL_NOR2BX1(
`ifdef WITH_POWER
  VDD, VSS,
`endif
  input A0, B0, // A0 is the negated one
  output ZN
);
  // NOR2BX1 -> inv_1 + nor2_1 (gf180 has no nor2b)
  wire nA0;
  (* keep *) (* dont_touch = "true" *)
  gf180mcu_fd_sc_mcu7t5v0__inv_1 impl_inv(
`ifdef WITH_POWER
    .VDD(VDD), .VSS(VSS), .VNW(VNW), .VPW(VPW),
`endif
    .I(A0), .ZN(nA0)
  );
  (* keep *) (* dont_touch = "true" *)
  gf180mcu_fd_sc_mcu7t5v0__nor2_1 impl(
`ifdef WITH_POWER
    .VDD(VDD), .VSS(VSS), .VNW(VNW), .VPW(VPW),
`endif
    .A2(B0), .A1(nA0), .ZN(ZN)
  );
endmodule

module PLL_CELL_BUFFX0(
`ifdef WITH_POWER
  VDD, VSS,
`endif
  input I,
  output Z
);
  // BUFFX0 -> buf_1
  (* keep *) (* dont_touch = "true" *)
  gf180mcu_fd_sc_mcu7t5v0__buf_1 impl(
`ifdef WITH_POWER
    .VDD(VDD), .VSS(VSS), .VNW(VNW), .VPW(VPW),
`endif
    .I(I), .Z(Z)
  );
endmodule

module PLL_CELL_AND2X1(
`ifdef WITH_POWER
  VDD, VSS,
`endif
  input A0, A1,
  output Z
);
  // AND2X1 -> and2_1
  (* keep *) (* dont_touch = "true" *)
  gf180mcu_fd_sc_mcu7t5v0__and2_1 impl(
`ifdef WITH_POWER
    .VDD(VDD), .VSS(VSS), .VNW(VNW), .VPW(VPW),
`endif
    .A1(A0), .A2(A1), .Z(Z)
  );
endmodule

module PLL_CELL_CLKINVX1(
`ifdef WITH_POWER
  VDD, VSS,
`endif
  input I,
  output ZN
);
  // CLKINVX1 -> clkinv_1
  (* keep *) (* dont_touch = "true" *)
  gf180mcu_fd_sc_mcu7t5v0__clkinv_1 impl(
`ifdef WITH_POWER
    .VDD(VDD), .VSS(VSS), .VNW(VNW), .VPW(VPW),
`endif
    .I(I), .ZN(ZN)
  );
endmodule

module PLL_CELL_DFFNQX1(
`ifdef WITH_POWER
  VDD, VSS,
`endif
  input D, CKN,
  output Q
);
  // DFFNQX1 -> dffnq_1
  (* keep *) (* dont_touch = "true" *)
  gf180mcu_fd_sc_mcu7t5v0__dffnq_1 impl(
`ifdef WITH_POWER
    .VDD(VDD), .VSS(VSS), .VNW(VNW), .VPW(VPW),
`endif
    .D(D), .CLKN(CKN), .Q(Q)
  );
endmodule

module PLL_CELL_DFFQX1(
`ifdef WITH_POWER
  VDD, VSS,
`endif
  input D, CK,
  output Q
);
  // DFFQX1 -> dffq_1
  (* keep *) (* dont_touch = "true" *)
  gf180mcu_fd_sc_mcu7t5v0__dffq_1 impl(
`ifdef WITH_POWER
    .VDD(VDD), .VSS(VSS), .VNW(VNW), .VPW(VPW),
`endif
    .D(D), .CLK(CK), .Q(Q)
  );
endmodule

// We also define the used cells as blackboxes for yosys synthesis
`ifdef YOSYS
(* blackbox *)
module gf180mcu_fd_sc_mcu7t5v0__inv_1 (
`ifdef WITH_POWER
  VDD, VSS, VNW, VPW,
`endif
  I, ZN);
`ifdef WITH_POWER
  inout VDD, VSS, VNW, VPW;
`endif
  input I;
  output ZN;
endmodule
(* blackbox *)
module gf180mcu_fd_sc_mcu7t5v0__inv_2 (
`ifdef WITH_POWER
  VDD, VSS, VNW, VPW,
`endif
  I, ZN);
`ifdef WITH_POWER
  inout VDD, VSS, VNW, VPW;
`endif
  input I;
  output ZN;
endmodule
(* blackbox *)
module gf180mcu_fd_sc_mcu7t5v0__inv_4 (
`ifdef WITH_POWER
  VDD, VSS, VNW, VPW,
`endif
  I, ZN);
`ifdef WITH_POWER
  inout VDD, VSS, VNW, VPW;
`endif
  input I;
  output ZN;
endmodule
(* blackbox *)
module gf180mcu_fd_sc_mcu7t5v0__inv_8 (
`ifdef WITH_POWER
  VDD, VSS, VNW, VPW,
`endif
  I, ZN);
`ifdef WITH_POWER
  inout VDD, VSS, VNW, VPW;
`endif
  input I;
  output ZN;
endmodule
(* blackbox *)
module gf180mcu_fd_sc_mcu7t5v0__clkinv_1 (
`ifdef WITH_POWER
  VDD, VSS, VNW, VPW,
`endif
  I, ZN);
`ifdef WITH_POWER
  inout VDD, VSS, VNW, VPW;
`endif
  input I;
  output ZN;
endmodule
(* blackbox *)
module gf180mcu_fd_sc_mcu7t5v0__nand3_1 (
`ifdef WITH_POWER
  VDD, VSS, VNW, VPW,
`endif
  A3, ZN, A2, A1);
`ifdef WITH_POWER
  inout VDD, VSS, VNW, VPW;
`endif
  input A1, A2, A3;
  output ZN;
endmodule
(* blackbox *)
module gf180mcu_fd_sc_mcu7t5v0__nand2_1 (
`ifdef WITH_POWER
  VDD, VSS, VNW, VPW,
`endif
  A2, A1, ZN);
`ifdef WITH_POWER
  inout VDD, VSS, VNW, VPW;
`endif
  input A1, A2;
  output ZN;
endmodule
(* blackbox *)
module gf180mcu_fd_sc_mcu7t5v0__nor2_1 (
`ifdef WITH_POWER
  VDD, VSS, VNW, VPW,
`endif
  A2, ZN, A1);
`ifdef WITH_POWER
  inout VDD, VSS, VNW, VPW;
`endif
  input A1, A2;
  output ZN;
endmodule
(* blackbox *)
module gf180mcu_fd_sc_mcu7t5v0__buf_1 (
`ifdef WITH_POWER
  VDD, VSS, VNW, VPW,
`endif
  I, Z);
`ifdef WITH_POWER
  inout VDD, VSS, VNW, VPW;
`endif
  input I;
  output Z;
endmodule
(* blackbox *)
module gf180mcu_fd_sc_mcu7t5v0__and2_1 (
`ifdef WITH_POWER
  VDD, VSS, VNW, VPW,
`endif
  A1, A2, Z);
`ifdef WITH_POWER
  inout VDD, VSS, VNW, VPW;
`endif
  input A1, A2;
  output Z;
endmodule
(* blackbox *)
module gf180mcu_fd_sc_mcu7t5v0__dffq_1 (
`ifdef WITH_POWER
  VDD, VSS, VNW, VPW,
`endif
  CLK, D, Q);
`ifdef WITH_POWER
  inout VDD, VSS, VNW, VPW;
`endif
  input CLK, D;
  output Q;
endmodule
(* blackbox *)
module gf180mcu_fd_sc_mcu7t5v0__dffnq_1 (
`ifdef WITH_POWER
  VDD, VSS, VNW, VPW,
`endif
  CLKN, D, Q);
`ifdef WITH_POWER
  inout VDD, VSS, VNW, VPW;
`endif
  input CLKN, D;
  output Q;
endmodule
`endif
