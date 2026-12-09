/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : W-2024.09-SP1
// Date      : Wed Dec  9 15:35:02 2026
/////////////////////////////////////////////////////////////


module controller_PRESCALE_DIV1000_DW01_inc_0_DW01_inc_7 ( A, SUM );
  input [9:0] A;
  output [9:0] SUM;

  wire   [9:2] carry;

  ah01d1 U1_1_8 ( .A(A[8]), .B(carry[8]), .CO(carry[9]), .S(SUM[8]) );
  ah01d1 U1_1_7 ( .A(A[7]), .B(carry[7]), .CO(carry[8]), .S(SUM[7]) );
  ah01d1 U1_1_6 ( .A(A[6]), .B(carry[6]), .CO(carry[7]), .S(SUM[6]) );
  ah01d1 U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  ah01d1 U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  ah01d1 U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  ah01d1 U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  ah01d1 U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  inv0d0 U1 ( .I(A[0]), .ZN(SUM[0]) );
  xr02d1 U2 ( .A1(carry[9]), .A2(A[9]), .Z(SUM[9]) );
endmodule


module controller_PRESCALE_DIV1000 ( clk, rst, cfg_wr, lane_sel, f_sel, 
        mode_wr, mode_in, mode_out, freeze, lane_tick_en );
  input [1:0] lane_sel;
  input [1:0] f_sel;
  output [3:0] lane_tick_en;
  input clk, rst, cfg_wr, mode_wr, mode_in, freeze;
  output mode_out;
  wire   N24, N25, N26, N27, N28, N29, N30, N31, N32, N33, N34, N35, N36, N37,
         N38, N39, N40, N41, N42, N43, n2, n3, n5, n7, n10, n16, n18, n20, n21,
         n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35,
         n36, n37, n38, n39, n40, n42, n43, n44, n45, n46, n47, n48, n49, n50,
         n51, n52, n53, n54, n55, n56, n57, n1, n4, n6, n8, n9, n11, n12, n13,
         n14, n15, n17, n19, n41;
  wire   [9:0] prescale_cnt;
  wire   [3:0] clk_div_cnt;

  aor22d1 U3 ( .A1(n19), .A2(mode_out), .B1(mode_wr), .B2(mode_in), .Z(n36) );
  xr02d1 U5 ( .A1(clk_div_cnt[3]), .A2(n2), .Z(n37) );
  xr02d1 U7 ( .A1(n6), .A2(n3), .Z(n38) );
  xr02d1 U9 ( .A1(clk_div_cnt[1]), .A2(n5), .Z(n39) );
  oaim21d1 U12 ( .B1(n7), .B2(clk_div_cnt[0]), .A(n1), .ZN(n40) );
  oai22d1 U14 ( .A1(n49), .A2(n8), .B1(n10), .B2(n17), .ZN(n50) );
  oai22d1 U15 ( .A1(n48), .A2(n8), .B1(n10), .B2(n15), .ZN(n51) );
  oai22d1 U18 ( .A1(n47), .A2(n9), .B1(n17), .B2(n16), .ZN(n52) );
  oai22d1 U19 ( .A1(n46), .A2(n9), .B1(n15), .B2(n16), .ZN(n53) );
  oai22d1 U23 ( .A1(n45), .A2(n11), .B1(n17), .B2(n18), .ZN(n54) );
  oai22d1 U24 ( .A1(n44), .A2(n11), .B1(n15), .B2(n18), .ZN(n55) );
  oai22d1 U28 ( .A1(n43), .A2(n12), .B1(n17), .B2(n20), .ZN(n56) );
  oai22d1 U30 ( .A1(n42), .A2(n12), .B1(n15), .B2(n20), .ZN(n57) );
  aon211d1 U36 ( .C1(n43), .C2(n25), .B(n26), .A(n42), .ZN(n21) );
  aon211d1 U39 ( .C1(n45), .C2(n25), .B(n26), .A(n44), .ZN(n27) );
  aon211d1 U42 ( .C1(n47), .C2(n25), .B(n26), .A(n46), .ZN(n29) );
  aon211d1 U48 ( .C1(n49), .C2(n25), .B(n26), .A(n48), .ZN(n31) );
  an02d1 U46 ( .A1(n26), .A2(n6), .Z(n24) );
  an02d1 U52 ( .A1(N33), .A2(n7), .Z(N43) );
  an02d1 U53 ( .A1(N32), .A2(n7), .Z(N42) );
  an02d1 U54 ( .A1(N31), .A2(n7), .Z(N41) );
  an02d1 U55 ( .A1(N30), .A2(n7), .Z(N40) );
  an02d1 U56 ( .A1(N29), .A2(n7), .Z(N39) );
  an02d1 U57 ( .A1(N28), .A2(n7), .Z(N38) );
  an02d1 U58 ( .A1(N27), .A2(n7), .Z(N37) );
  an02d1 U59 ( .A1(N26), .A2(n7), .Z(N36) );
  an02d1 U60 ( .A1(N25), .A2(n7), .Z(N35) );
  an02d1 U61 ( .A1(N24), .A2(n7), .Z(N34) );
  an04d1 U63 ( .A1(prescale_cnt[2]), .A2(prescale_cnt[1]), .A3(n35), .A4(
        prescale_cnt[0]), .Z(n34) );
  controller_PRESCALE_DIV1000_DW01_inc_0_DW01_inc_7 add_110 ( .A(prescale_cnt), 
        .SUM({N33, N32, N31, N30, N29, N28, N27, N26, N25, N24}) );
  dfcrn1 sel_reg_1_reg_1_ ( .D(n53), .CP(clk), .CDN(n41), .QN(n46) );
  dfcrn1 sel_reg_0_reg_1_ ( .D(n51), .CP(clk), .CDN(n41), .QN(n48) );
  dfcrn1 sel_reg_3_reg_1_ ( .D(n57), .CP(clk), .CDN(n41), .QN(n42) );
  dfcrn1 sel_reg_2_reg_1_ ( .D(n55), .CP(clk), .CDN(n41), .QN(n44) );
  dfcrn1 sel_reg_3_reg_0_ ( .D(n56), .CP(clk), .CDN(n41), .QN(n43) );
  dfcrn1 sel_reg_2_reg_0_ ( .D(n54), .CP(clk), .CDN(n41), .QN(n45) );
  dfcrn1 sel_reg_1_reg_0_ ( .D(n52), .CP(clk), .CDN(n41), .QN(n47) );
  dfcrn1 sel_reg_0_reg_0_ ( .D(n50), .CP(clk), .CDN(n41), .QN(n49) );
  dfcrq1 clk_div_cnt_reg_3_ ( .D(n37), .CP(clk), .CDN(n41), .Q(clk_div_cnt[3])
         );
  dfcrq1 clk_div_cnt_reg_2_ ( .D(n38), .CP(clk), .CDN(n41), .Q(clk_div_cnt[2])
         );
  dfcrq1 clk_div_cnt_reg_1_ ( .D(n39), .CP(clk), .CDN(n41), .Q(clk_div_cnt[1])
         );
  dfcrq1 clk_div_cnt_reg_0_ ( .D(n40), .CP(clk), .CDN(n41), .Q(clk_div_cnt[0])
         );
  dfcrq1 mode_out_reg ( .D(n36), .CP(clk), .CDN(n41), .Q(mode_out) );
  dfcrq1 prescale_cnt_reg_8_ ( .D(N42), .CP(clk), .CDN(n41), .Q(
        prescale_cnt[8]) );
  dfcrq1 prescale_cnt_reg_9_ ( .D(N43), .CP(clk), .CDN(n41), .Q(
        prescale_cnt[9]) );
  dfcrq1 prescale_cnt_reg_6_ ( .D(N40), .CP(clk), .CDN(n41), .Q(
        prescale_cnt[6]) );
  dfcrq1 prescale_cnt_reg_5_ ( .D(N39), .CP(clk), .CDN(n41), .Q(
        prescale_cnt[5]) );
  dfcrq1 prescale_cnt_reg_7_ ( .D(N41), .CP(clk), .CDN(n41), .Q(
        prescale_cnt[7]) );
  dfcrq1 prescale_cnt_reg_2_ ( .D(N36), .CP(clk), .CDN(n41), .Q(
        prescale_cnt[2]) );
  dfcrq1 prescale_cnt_reg_1_ ( .D(N35), .CP(clk), .CDN(n41), .Q(
        prescale_cnt[1]) );
  dfcrq1 prescale_cnt_reg_0_ ( .D(N34), .CP(clk), .CDN(n41), .Q(
        prescale_cnt[0]) );
  dfcrq1 prescale_cnt_reg_4_ ( .D(N38), .CP(clk), .CDN(n41), .Q(
        prescale_cnt[4]) );
  dfcrq1 prescale_cnt_reg_3_ ( .D(N37), .CP(clk), .CDN(n41), .Q(
        prescale_cnt[3]) );
  nr02d1 U4 ( .A1(n7), .A2(clk_div_cnt[0]), .ZN(n25) );
  aoi311d2 U6 ( .C1(n21), .C2(n22), .C3(n23), .A(mode_out), .B(freeze), .ZN(
        lane_tick_en[3]) );
  aoi311d2 U8 ( .C1(n27), .C2(n22), .C3(n28), .A(mode_out), .B(freeze), .ZN(
        lane_tick_en[2]) );
  invbd4 U10 ( .I(rst), .ZN(n41) );
  inv0d0 U11 ( .I(lane_sel[1]), .ZN(n13) );
  inv0d0 U13 ( .I(lane_sel[0]), .ZN(n14) );
  inv0d0 U16 ( .I(n25), .ZN(n1) );
  inv0d0 U17 ( .I(n10), .ZN(n8) );
  inv0d0 U20 ( .I(n18), .ZN(n11) );
  inv0d0 U21 ( .I(n16), .ZN(n9) );
  inv0d0 U22 ( .I(n20), .ZN(n12) );
  nd02d1 U25 ( .A1(n45), .A2(n24), .ZN(n28) );
  nd02d1 U26 ( .A1(n43), .A2(n24), .ZN(n23) );
  nr02d1 U27 ( .A1(n1), .A2(clk_div_cnt[1]), .ZN(n26) );
  nd04d2 U29 ( .A1(prescale_cnt[9]), .A2(prescale_cnt[8]), .A3(n33), .A4(n34), 
        .ZN(n7) );
  an03d1 U31 ( .A1(prescale_cnt[6]), .A2(prescale_cnt[5]), .A3(prescale_cnt[7]), .Z(n33) );
  nr02d1 U32 ( .A1(prescale_cnt[4]), .A2(prescale_cnt[3]), .ZN(n35) );
  nd12d1 U33 ( .A1(clk_div_cnt[3]), .A2(n24), .ZN(n22) );
  aoi31d2 U34 ( .B1(n29), .B2(n22), .B3(n30), .A(freeze), .ZN(lane_tick_en[1])
         );
  nd02d1 U35 ( .A1(n47), .A2(n24), .ZN(n30) );
  aoi31d2 U37 ( .B1(n31), .B2(n22), .B3(n32), .A(freeze), .ZN(lane_tick_en[0])
         );
  nd02d1 U38 ( .A1(n49), .A2(n24), .ZN(n32) );
  inv0d1 U40 ( .I(clk_div_cnt[2]), .ZN(n6) );
  nd03d1 U41 ( .A1(cfg_wr), .A2(n14), .A3(lane_sel[1]), .ZN(n18) );
  nd03d1 U43 ( .A1(cfg_wr), .A2(n13), .A3(lane_sel[0]), .ZN(n16) );
  nd03d1 U44 ( .A1(n14), .A2(n13), .A3(cfg_wr), .ZN(n10) );
  nd03d1 U45 ( .A1(lane_sel[0]), .A2(cfg_wr), .A3(lane_sel[1]), .ZN(n20) );
  inv0d1 U47 ( .I(f_sel[0]), .ZN(n17) );
  inv0d1 U49 ( .I(f_sel[1]), .ZN(n15) );
  nr02d1 U50 ( .A1(n4), .A2(n7), .ZN(n5) );
  inv0d0 U51 ( .I(clk_div_cnt[0]), .ZN(n4) );
  nd02d1 U62 ( .A1(clk_div_cnt[1]), .A2(n5), .ZN(n3) );
  nr02d1 U64 ( .A1(n3), .A2(n6), .ZN(n2) );
  inv0d0 U65 ( .I(mode_wr), .ZN(n19) );
endmodule


module addr_counter_WIDTH2_MAX_COUNT3_0 ( clk, rst, mode_en, tick_en, 
        sensor_sel );
  output [3:0] sensor_sel;
  input clk, rst, mode_en, tick_en;
  wire   n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20, n1,
         n2, n3, n4, n5;
  wire   [1:0] cnt;

  oai31d1 U15 ( .B1(n7), .B2(cnt[1]), .B3(cnt[0]), .A(n8), .ZN(n15) );
  aor21d1 U16 ( .B1(sensor_sel[1]), .B2(n9), .A(n10), .Z(n16) );
  oai31d1 U17 ( .B1(n4), .B2(cnt[0]), .B3(n7), .A(n11), .ZN(n17) );
  oai31d1 U18 ( .B1(n4), .B2(n7), .B3(n3), .A(n12), .ZN(n18) );
  aor31d1 U19 ( .B1(n1), .B2(n13), .B3(cnt[1]), .A(n10), .Z(n19) );
  xr02d1 U20 ( .A1(n3), .A2(tick_en), .Z(n14) );
  dfcrq1 cnt_reg_1_ ( .D(n19), .CP(clk), .CDN(n5), .Q(cnt[1]) );
  dfcrq1 cnt_reg_0_ ( .D(n20), .CP(clk), .CDN(n5), .Q(cnt[0]) );
  dfcrq1 sensor_sel_reg_1_ ( .D(n16), .CP(clk), .CDN(n5), .Q(sensor_sel[1]) );
  dfcrq1 sensor_sel_reg_3_ ( .D(n18), .CP(clk), .CDN(n5), .Q(sensor_sel[3]) );
  dfcrq1 sensor_sel_reg_2_ ( .D(n17), .CP(clk), .CDN(n5), .Q(sensor_sel[2]) );
  dfcrq1 sensor_sel_reg_0_ ( .D(n15), .CP(clk), .CDN(n5), .Q(sensor_sel[0]) );
  buffd1 U3 ( .I(mode_en), .Z(n1) );
  inv0d1 U4 ( .I(n1), .ZN(n2) );
  nr02d1 U5 ( .A1(n14), .A2(n2), .ZN(n20) );
  nd02d1 U6 ( .A1(tick_en), .A2(n1), .ZN(n7) );
  nr02d1 U7 ( .A1(n2), .A2(tick_en), .ZN(n9) );
  nd02d1 U8 ( .A1(cnt[0]), .A2(tick_en), .ZN(n13) );
  nr03d1 U9 ( .A1(n2), .A2(cnt[1]), .A3(n13), .ZN(n10) );
  nd02d1 U10 ( .A1(sensor_sel[2]), .A2(n9), .ZN(n11) );
  nd02d1 U11 ( .A1(sensor_sel[3]), .A2(n9), .ZN(n12) );
  nd02d1 U12 ( .A1(sensor_sel[0]), .A2(n9), .ZN(n8) );
  inv0d0 U13 ( .I(cnt[0]), .ZN(n3) );
  inv0d0 U14 ( .I(cnt[1]), .ZN(n4) );
  inv0d1 U21 ( .I(rst), .ZN(n5) );
endmodule


module addr_counter_WIDTH2_MAX_COUNT3_3 ( clk, rst, mode_en, tick_en, 
        sensor_sel );
  output [3:0] sensor_sel;
  input clk, rst, mode_en, tick_en;
  wire   n1, n2, n3, n4, n5, n6, n20, n21, n22, n23, n24, n25, n26, n27, n28,
         n29, n30, n31, n32;
  wire   [1:0] cnt;

  oai31d1 U15 ( .B1(n32), .B2(cnt[1]), .B3(cnt[0]), .A(n31), .ZN(n24) );
  aor21d1 U16 ( .B1(sensor_sel[1]), .B2(n30), .A(n29), .Z(n23) );
  oai31d1 U17 ( .B1(n4), .B2(cnt[0]), .B3(n32), .A(n28), .ZN(n22) );
  oai31d1 U18 ( .B1(n4), .B2(n32), .B3(n3), .A(n27), .ZN(n21) );
  aor31d1 U19 ( .B1(n1), .B2(n26), .B3(cnt[1]), .A(n29), .Z(n20) );
  xr02d1 U20 ( .A1(n3), .A2(tick_en), .Z(n25) );
  dfcrq1 cnt_reg_1_ ( .D(n20), .CP(clk), .CDN(n5), .Q(cnt[1]) );
  dfcrq1 cnt_reg_0_ ( .D(n6), .CP(clk), .CDN(n5), .Q(cnt[0]) );
  dfcrq1 sensor_sel_reg_1_ ( .D(n23), .CP(clk), .CDN(n5), .Q(sensor_sel[1]) );
  dfcrq1 sensor_sel_reg_3_ ( .D(n21), .CP(clk), .CDN(n5), .Q(sensor_sel[3]) );
  dfcrq1 sensor_sel_reg_2_ ( .D(n22), .CP(clk), .CDN(n5), .Q(sensor_sel[2]) );
  dfcrq1 sensor_sel_reg_0_ ( .D(n24), .CP(clk), .CDN(n5), .Q(sensor_sel[0]) );
  buffd1 U3 ( .I(mode_en), .Z(n1) );
  inv0d1 U4 ( .I(n1), .ZN(n2) );
  nr02d1 U5 ( .A1(n25), .A2(n2), .ZN(n6) );
  nd02d1 U6 ( .A1(tick_en), .A2(n1), .ZN(n32) );
  nr02d1 U7 ( .A1(n2), .A2(tick_en), .ZN(n30) );
  nd02d1 U8 ( .A1(cnt[0]), .A2(tick_en), .ZN(n26) );
  nr03d1 U9 ( .A1(n2), .A2(cnt[1]), .A3(n26), .ZN(n29) );
  nd02d1 U10 ( .A1(sensor_sel[2]), .A2(n30), .ZN(n28) );
  nd02d1 U11 ( .A1(sensor_sel[3]), .A2(n30), .ZN(n27) );
  nd02d1 U12 ( .A1(sensor_sel[0]), .A2(n30), .ZN(n31) );
  inv0d0 U13 ( .I(cnt[0]), .ZN(n3) );
  inv0d0 U14 ( .I(cnt[1]), .ZN(n4) );
  inv0d1 U21 ( .I(rst), .ZN(n5) );
endmodule


module addr_counter_WIDTH2_MAX_COUNT3_2 ( clk, rst, mode_en, tick_en, 
        sensor_sel );
  output [3:0] sensor_sel;
  input clk, rst, mode_en, tick_en;
  wire   n1, n2, n3, n4, n5, n6, n20, n21, n22, n23, n24, n25, n26, n27, n28,
         n29, n30, n31, n32;
  wire   [1:0] cnt;

  oai31d1 U15 ( .B1(n32), .B2(cnt[1]), .B3(cnt[0]), .A(n31), .ZN(n24) );
  aor21d1 U16 ( .B1(sensor_sel[1]), .B2(n30), .A(n29), .Z(n23) );
  oai31d1 U17 ( .B1(n4), .B2(cnt[0]), .B3(n32), .A(n28), .ZN(n22) );
  oai31d1 U18 ( .B1(n4), .B2(n32), .B3(n3), .A(n27), .ZN(n21) );
  aor31d1 U19 ( .B1(n1), .B2(n26), .B3(cnt[1]), .A(n29), .Z(n20) );
  xr02d1 U20 ( .A1(n3), .A2(tick_en), .Z(n25) );
  dfcrq1 cnt_reg_1_ ( .D(n20), .CP(clk), .CDN(n5), .Q(cnt[1]) );
  dfcrq1 cnt_reg_0_ ( .D(n6), .CP(clk), .CDN(n5), .Q(cnt[0]) );
  dfcrq1 sensor_sel_reg_1_ ( .D(n23), .CP(clk), .CDN(n5), .Q(sensor_sel[1]) );
  dfcrq1 sensor_sel_reg_3_ ( .D(n21), .CP(clk), .CDN(n5), .Q(sensor_sel[3]) );
  dfcrq1 sensor_sel_reg_2_ ( .D(n22), .CP(clk), .CDN(n5), .Q(sensor_sel[2]) );
  dfcrq1 sensor_sel_reg_0_ ( .D(n24), .CP(clk), .CDN(n5), .Q(sensor_sel[0]) );
  buffd1 U3 ( .I(mode_en), .Z(n1) );
  inv0d1 U4 ( .I(n1), .ZN(n2) );
  nd02d0 U5 ( .A1(tick_en), .A2(n1), .ZN(n32) );
  nr02d1 U6 ( .A1(n25), .A2(n2), .ZN(n6) );
  nr02d1 U7 ( .A1(n2), .A2(tick_en), .ZN(n30) );
  nd02d0 U8 ( .A1(cnt[0]), .A2(tick_en), .ZN(n26) );
  nr03d1 U9 ( .A1(n2), .A2(cnt[1]), .A3(n26), .ZN(n29) );
  nd02d1 U10 ( .A1(sensor_sel[2]), .A2(n30), .ZN(n28) );
  nd02d1 U11 ( .A1(sensor_sel[3]), .A2(n30), .ZN(n27) );
  nd02d1 U12 ( .A1(sensor_sel[0]), .A2(n30), .ZN(n31) );
  inv0d0 U13 ( .I(cnt[0]), .ZN(n3) );
  inv0d0 U14 ( .I(cnt[1]), .ZN(n4) );
  inv0d1 U21 ( .I(rst), .ZN(n5) );
endmodule


module addr_counter_WIDTH2_MAX_COUNT3_1 ( clk, rst, mode_en, tick_en, 
        sensor_sel );
  output [3:0] sensor_sel;
  input clk, rst, mode_en, tick_en;
  wire   n1, n2, n3, n4, n5, n6, n20, n21, n22, n23, n24, n25, n26, n27, n28,
         n29, n30, n31, n32;
  wire   [1:0] cnt;

  oai31d1 U15 ( .B1(n32), .B2(cnt[1]), .B3(cnt[0]), .A(n31), .ZN(n24) );
  aor21d1 U16 ( .B1(sensor_sel[1]), .B2(n30), .A(n29), .Z(n23) );
  oai31d1 U17 ( .B1(n4), .B2(cnt[0]), .B3(n32), .A(n28), .ZN(n22) );
  oai31d1 U18 ( .B1(n4), .B2(n32), .B3(n3), .A(n27), .ZN(n21) );
  aor31d1 U19 ( .B1(n1), .B2(n26), .B3(cnt[1]), .A(n29), .Z(n20) );
  xr02d1 U20 ( .A1(n3), .A2(tick_en), .Z(n25) );
  dfcrq1 cnt_reg_1_ ( .D(n20), .CP(clk), .CDN(n5), .Q(cnt[1]) );
  dfcrq1 cnt_reg_0_ ( .D(n6), .CP(clk), .CDN(n5), .Q(cnt[0]) );
  dfcrq1 sensor_sel_reg_1_ ( .D(n23), .CP(clk), .CDN(n5), .Q(sensor_sel[1]) );
  dfcrq1 sensor_sel_reg_3_ ( .D(n21), .CP(clk), .CDN(n5), .Q(sensor_sel[3]) );
  dfcrq1 sensor_sel_reg_2_ ( .D(n22), .CP(clk), .CDN(n5), .Q(sensor_sel[2]) );
  dfcrq1 sensor_sel_reg_0_ ( .D(n24), .CP(clk), .CDN(n5), .Q(sensor_sel[0]) );
  buffd1 U3 ( .I(mode_en), .Z(n1) );
  inv0d1 U4 ( .I(n1), .ZN(n2) );
  nd02d0 U5 ( .A1(tick_en), .A2(n1), .ZN(n32) );
  nr02d1 U6 ( .A1(n25), .A2(n2), .ZN(n6) );
  nr02d1 U7 ( .A1(n2), .A2(tick_en), .ZN(n30) );
  nd02d0 U8 ( .A1(cnt[0]), .A2(tick_en), .ZN(n26) );
  nr03d1 U9 ( .A1(n2), .A2(cnt[1]), .A3(n26), .ZN(n29) );
  nd02d1 U10 ( .A1(sensor_sel[2]), .A2(n30), .ZN(n28) );
  nd02d1 U11 ( .A1(sensor_sel[3]), .A2(n30), .ZN(n27) );
  nd02d1 U12 ( .A1(sensor_sel[0]), .A2(n30), .ZN(n31) );
  inv0d0 U13 ( .I(cnt[0]), .ZN(n3) );
  inv0d0 U14 ( .I(cnt[1]), .ZN(n4) );
  inv0d1 U21 ( .I(rst), .ZN(n5) );
endmodule


module addr_counter_WIDTH3_MAX_COUNT7_0 ( clk, rst, mode_en, tick_en, 
        sensor_sel );
  output [7:0] sensor_sel;
  input clk, rst, mode_en, tick_en;
  wire   n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19,
         n20, n21, n22, sll_264_ML_int_3__0_, sll_264_ML_int_3__1_,
         sll_264_ML_int_3__2_, sll_264_ML_int_3__3_, sll_264_ML_int_2__0_,
         sll_264_ML_int_2__1_, n1, n2, n3, n4, n23, n24, n25, n26, n27, n28,
         n29, n30;
  wire   [2:0] cnt;

  nr02d2 U4 ( .A1(n25), .A2(n6), .ZN(n5) );
  aor22d1 U13 ( .A1(sensor_sel[0]), .A2(n5), .B1(sll_264_ML_int_3__0_), .B2(n6), .Z(n12) );
  aor22d1 U14 ( .A1(sensor_sel[1]), .A2(n5), .B1(sll_264_ML_int_3__1_), .B2(n6), .Z(n13) );
  aor22d1 U15 ( .A1(sensor_sel[2]), .A2(n5), .B1(sll_264_ML_int_3__2_), .B2(n6), .Z(n14) );
  aor22d1 U16 ( .A1(sensor_sel[3]), .A2(n5), .B1(sll_264_ML_int_3__3_), .B2(n6), .Z(n15) );
  aor22d1 U17 ( .A1(sensor_sel[4]), .A2(n5), .B1(n1), .B2(n6), .Z(n16) );
  aor22d1 U18 ( .A1(sensor_sel[5]), .A2(n5), .B1(n2), .B2(n6), .Z(n17) );
  aor22d1 U19 ( .A1(sensor_sel[6]), .A2(n5), .B1(n3), .B2(n6), .Z(n18) );
  aor22d1 U20 ( .A1(sensor_sel[7]), .A2(n5), .B1(n4), .B2(n6), .Z(n19) );
  xr02d1 U21 ( .A1(n8), .A2(cnt[2]), .Z(n7) );
  xr02d1 U22 ( .A1(n10), .A2(cnt[1]), .Z(n9) );
  xn02d1 U23 ( .A1(cnt[0]), .A2(tick_en), .ZN(n11) );
  dfcrq1 cnt_reg_2_ ( .D(n20), .CP(clk), .CDN(n30), .Q(cnt[2]) );
  dfcrq1 cnt_reg_1_ ( .D(n21), .CP(clk), .CDN(n30), .Q(cnt[1]) );
  dfcrq1 cnt_reg_0_ ( .D(n22), .CP(clk), .CDN(n30), .Q(cnt[0]) );
  dfcrq1 sensor_sel_reg_7_ ( .D(n19), .CP(clk), .CDN(n30), .Q(sensor_sel[7])
         );
  dfcrq1 sensor_sel_reg_6_ ( .D(n18), .CP(clk), .CDN(n30), .Q(sensor_sel[6])
         );
  dfcrq1 sensor_sel_reg_5_ ( .D(n17), .CP(clk), .CDN(n30), .Q(sensor_sel[5])
         );
  dfcrq1 sensor_sel_reg_4_ ( .D(n16), .CP(clk), .CDN(n30), .Q(sensor_sel[4])
         );
  dfcrq1 sensor_sel_reg_3_ ( .D(n15), .CP(clk), .CDN(n30), .Q(sensor_sel[3])
         );
  dfcrq1 sensor_sel_reg_2_ ( .D(n14), .CP(clk), .CDN(n30), .Q(sensor_sel[2])
         );
  dfcrq1 sensor_sel_reg_1_ ( .D(n13), .CP(clk), .CDN(n30), .Q(sensor_sel[1])
         );
  dfcrq1 sensor_sel_reg_0_ ( .D(n12), .CP(clk), .CDN(n30), .Q(sensor_sel[0])
         );
  inv0d0 U3 ( .I(n27), .ZN(n26) );
  inv0d1 U5 ( .I(n26), .ZN(n25) );
  inv0d0 U6 ( .I(mode_en), .ZN(n27) );
  an02d2 U7 ( .A1(tick_en), .A2(n26), .Z(n6) );
  an02d1 U8 ( .A1(cnt[2]), .A2(sll_264_ML_int_2__0_), .Z(n1) );
  an02d1 U9 ( .A1(cnt[2]), .A2(sll_264_ML_int_2__1_), .Z(n2) );
  an02d1 U10 ( .A1(cnt[2]), .A2(n23), .Z(n3) );
  an02d1 U11 ( .A1(cnt[2]), .A2(n24), .Z(n4) );
  nr02d1 U12 ( .A1(n7), .A2(n25), .ZN(n20) );
  nd03d1 U24 ( .A1(cnt[0]), .A2(tick_en), .A3(cnt[1]), .ZN(n8) );
  nr02d1 U25 ( .A1(n11), .A2(n25), .ZN(n22) );
  nr02d1 U26 ( .A1(n9), .A2(n25), .ZN(n21) );
  nd02d1 U27 ( .A1(cnt[0]), .A2(tick_en), .ZN(n10) );
  inv0d0 U28 ( .I(cnt[0]), .ZN(n28) );
  an02d1 U29 ( .A1(cnt[1]), .A2(n28), .Z(n23) );
  nr02d1 U30 ( .A1(n28), .A2(cnt[1]), .ZN(sll_264_ML_int_2__1_) );
  an02d1 U31 ( .A1(cnt[1]), .A2(cnt[0]), .Z(n24) );
  nr02d1 U32 ( .A1(cnt[0]), .A2(cnt[1]), .ZN(sll_264_ML_int_2__0_) );
  inv0d1 U33 ( .I(cnt[2]), .ZN(n29) );
  inv0d2 U34 ( .I(rst), .ZN(n30) );
  an02d1 U35 ( .A1(n29), .A2(sll_264_ML_int_2__0_), .Z(sll_264_ML_int_3__0_)
         );
  an02d1 U36 ( .A1(n29), .A2(sll_264_ML_int_2__1_), .Z(sll_264_ML_int_3__1_)
         );
  an02d1 U37 ( .A1(n23), .A2(n29), .Z(sll_264_ML_int_3__2_) );
  an02d1 U38 ( .A1(n24), .A2(n29), .Z(sll_264_ML_int_3__3_) );
endmodule


module addr_counter_WIDTH3_MAX_COUNT7_1 ( clk, rst, mode_en, tick_en, 
        sensor_sel );
  output [7:0] sensor_sel;
  input clk, rst, mode_en, tick_en;
  wire   sll_264_ML_int_3__0_, sll_264_ML_int_3__1_, sll_264_ML_int_3__2_,
         sll_264_ML_int_3__3_, sll_264_ML_int_2__0_, sll_264_ML_int_2__1_, n1,
         n2, n3, n4, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33,
         n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47,
         n48;
  wire   [2:0] cnt;

  nr02d2 U4 ( .A1(n25), .A2(n47), .ZN(n48) );
  aor22d1 U13 ( .A1(sensor_sel[0]), .A2(n48), .B1(sll_264_ML_int_3__0_), .B2(
        n47), .Z(n41) );
  aor22d1 U14 ( .A1(sensor_sel[1]), .A2(n48), .B1(sll_264_ML_int_3__1_), .B2(
        n47), .Z(n40) );
  aor22d1 U15 ( .A1(sensor_sel[2]), .A2(n48), .B1(sll_264_ML_int_3__2_), .B2(
        n47), .Z(n39) );
  aor22d1 U16 ( .A1(sensor_sel[3]), .A2(n48), .B1(sll_264_ML_int_3__3_), .B2(
        n47), .Z(n38) );
  aor22d1 U17 ( .A1(sensor_sel[4]), .A2(n48), .B1(n1), .B2(n47), .Z(n37) );
  aor22d1 U18 ( .A1(sensor_sel[5]), .A2(n48), .B1(n2), .B2(n47), .Z(n36) );
  aor22d1 U19 ( .A1(sensor_sel[6]), .A2(n48), .B1(n3), .B2(n47), .Z(n35) );
  aor22d1 U20 ( .A1(sensor_sel[7]), .A2(n48), .B1(n4), .B2(n47), .Z(n34) );
  xr02d1 U21 ( .A1(n45), .A2(cnt[2]), .Z(n46) );
  xr02d1 U22 ( .A1(n43), .A2(cnt[1]), .Z(n44) );
  xn02d1 U23 ( .A1(cnt[0]), .A2(tick_en), .ZN(n42) );
  dfcrq1 cnt_reg_2_ ( .D(n33), .CP(clk), .CDN(n30), .Q(cnt[2]) );
  dfcrq1 cnt_reg_1_ ( .D(n32), .CP(clk), .CDN(n30), .Q(cnt[1]) );
  dfcrq1 cnt_reg_0_ ( .D(n31), .CP(clk), .CDN(n30), .Q(cnt[0]) );
  dfcrq1 sensor_sel_reg_7_ ( .D(n34), .CP(clk), .CDN(n30), .Q(sensor_sel[7])
         );
  dfcrq1 sensor_sel_reg_6_ ( .D(n35), .CP(clk), .CDN(n30), .Q(sensor_sel[6])
         );
  dfcrq1 sensor_sel_reg_5_ ( .D(n36), .CP(clk), .CDN(n30), .Q(sensor_sel[5])
         );
  dfcrq1 sensor_sel_reg_4_ ( .D(n37), .CP(clk), .CDN(n30), .Q(sensor_sel[4])
         );
  dfcrq1 sensor_sel_reg_3_ ( .D(n38), .CP(clk), .CDN(n30), .Q(sensor_sel[3])
         );
  dfcrq1 sensor_sel_reg_2_ ( .D(n39), .CP(clk), .CDN(n30), .Q(sensor_sel[2])
         );
  dfcrq1 sensor_sel_reg_1_ ( .D(n40), .CP(clk), .CDN(n30), .Q(sensor_sel[1])
         );
  dfcrq1 sensor_sel_reg_0_ ( .D(n41), .CP(clk), .CDN(n30), .Q(sensor_sel[0])
         );
  inv0d0 U3 ( .I(n27), .ZN(n26) );
  inv0d1 U5 ( .I(n26), .ZN(n25) );
  inv0d0 U6 ( .I(mode_en), .ZN(n27) );
  an02d2 U7 ( .A1(tick_en), .A2(n26), .Z(n47) );
  an02d1 U8 ( .A1(cnt[2]), .A2(sll_264_ML_int_2__0_), .Z(n1) );
  an02d1 U9 ( .A1(cnt[2]), .A2(sll_264_ML_int_2__1_), .Z(n2) );
  an02d1 U10 ( .A1(cnt[2]), .A2(n23), .Z(n3) );
  an02d1 U11 ( .A1(cnt[2]), .A2(n24), .Z(n4) );
  nr02d1 U12 ( .A1(n46), .A2(n25), .ZN(n33) );
  nd03d1 U24 ( .A1(cnt[0]), .A2(tick_en), .A3(cnt[1]), .ZN(n45) );
  nr02d1 U25 ( .A1(n42), .A2(n25), .ZN(n31) );
  nr02d1 U26 ( .A1(n44), .A2(n25), .ZN(n32) );
  nd02d1 U27 ( .A1(cnt[0]), .A2(tick_en), .ZN(n43) );
  inv0d0 U28 ( .I(cnt[0]), .ZN(n28) );
  an02d1 U29 ( .A1(cnt[1]), .A2(n28), .Z(n23) );
  nr02d1 U30 ( .A1(n28), .A2(cnt[1]), .ZN(sll_264_ML_int_2__1_) );
  an02d1 U31 ( .A1(cnt[1]), .A2(cnt[0]), .Z(n24) );
  nr02d1 U32 ( .A1(cnt[0]), .A2(cnt[1]), .ZN(sll_264_ML_int_2__0_) );
  inv0d1 U33 ( .I(cnt[2]), .ZN(n29) );
  inv0d2 U34 ( .I(rst), .ZN(n30) );
  an02d1 U35 ( .A1(n29), .A2(sll_264_ML_int_2__0_), .Z(sll_264_ML_int_3__0_)
         );
  an02d1 U36 ( .A1(n29), .A2(sll_264_ML_int_2__1_), .Z(sll_264_ML_int_3__1_)
         );
  an02d1 U37 ( .A1(n23), .A2(n29), .Z(sll_264_ML_int_3__2_) );
  an02d1 U38 ( .A1(n24), .A2(n29), .Z(sll_264_ML_int_3__3_) );
endmodule


module reconfigurable_sensor_system_16 ( clk, rst, mode, lane_tick_en, 
        sensor_sel );
  input [3:0] lane_tick_en;
  output [15:0] sensor_sel;
  input clk, rst, mode;
  wire   n1, n2, n3, n4;
  wire   [3:0] G0_0__sel_local;
  wire   [3:0] G0_1__sel_local;
  wire   [3:0] G0_2__sel_local;
  wire   [3:0] G0_3__sel_local;
  wire   [7:0] G1_0__sel_local;
  wire   [7:0] G1_1__sel_local;

  aor22d1 U2 ( .A1(G1_0__sel_local[3]), .A2(n3), .B1(G0_2__sel_local[1]), .B2(
        n1), .Z(sensor_sel[9]) );
  aor22d1 U3 ( .A1(G1_0__sel_local[1]), .A2(n3), .B1(G0_2__sel_local[0]), .B2(
        n1), .Z(sensor_sel[8]) );
  aor22d1 U4 ( .A1(G1_1__sel_local[6]), .A2(n3), .B1(G0_1__sel_local[3]), .B2(
        n1), .Z(sensor_sel[7]) );
  aor22d1 U5 ( .A1(G1_1__sel_local[4]), .A2(n3), .B1(G0_1__sel_local[2]), .B2(
        n1), .Z(sensor_sel[6]) );
  aor22d1 U6 ( .A1(G1_1__sel_local[2]), .A2(n3), .B1(G0_1__sel_local[1]), .B2(
        n1), .Z(sensor_sel[5]) );
  aor22d1 U7 ( .A1(G1_1__sel_local[0]), .A2(n3), .B1(G0_1__sel_local[0]), .B2(
        n1), .Z(sensor_sel[4]) );
  aor22d1 U8 ( .A1(G1_0__sel_local[6]), .A2(n3), .B1(G0_0__sel_local[3]), .B2(
        n1), .Z(sensor_sel[3]) );
  aor22d1 U9 ( .A1(G1_0__sel_local[4]), .A2(n3), .B1(G0_0__sel_local[2]), .B2(
        n1), .Z(sensor_sel[2]) );
  aor22d1 U10 ( .A1(G1_0__sel_local[2]), .A2(n4), .B1(G0_0__sel_local[1]), 
        .B2(n1), .Z(sensor_sel[1]) );
  aor22d1 U11 ( .A1(G1_1__sel_local[7]), .A2(n4), .B1(G0_3__sel_local[3]), 
        .B2(n1), .Z(sensor_sel[15]) );
  aor22d1 U12 ( .A1(G1_1__sel_local[5]), .A2(n4), .B1(G0_3__sel_local[2]), 
        .B2(n1), .Z(sensor_sel[14]) );
  aor22d1 U13 ( .A1(G1_1__sel_local[3]), .A2(n4), .B1(G0_3__sel_local[1]), 
        .B2(n1), .Z(sensor_sel[13]) );
  aor22d1 U14 ( .A1(G1_1__sel_local[1]), .A2(n4), .B1(G0_3__sel_local[0]), 
        .B2(n1), .Z(sensor_sel[12]) );
  aor22d1 U15 ( .A1(G1_0__sel_local[7]), .A2(n4), .B1(G0_2__sel_local[3]), 
        .B2(n1), .Z(sensor_sel[11]) );
  aor22d1 U16 ( .A1(G1_0__sel_local[5]), .A2(n4), .B1(G0_2__sel_local[2]), 
        .B2(n1), .Z(sensor_sel[10]) );
  aor22d1 U17 ( .A1(G1_0__sel_local[0]), .A2(n4), .B1(G0_0__sel_local[0]), 
        .B2(n1), .Z(sensor_sel[0]) );
  addr_counter_WIDTH2_MAX_COUNT3_0 G0_0__U0 ( .clk(clk), .rst(rst), .mode_en(
        n1), .tick_en(lane_tick_en[0]), .sensor_sel(G0_0__sel_local) );
  addr_counter_WIDTH2_MAX_COUNT3_3 G0_1__U0 ( .clk(clk), .rst(rst), .mode_en(
        n1), .tick_en(lane_tick_en[1]), .sensor_sel(G0_1__sel_local) );
  addr_counter_WIDTH2_MAX_COUNT3_2 G0_2__U0 ( .clk(clk), .rst(rst), .mode_en(
        n1), .tick_en(lane_tick_en[2]), .sensor_sel(G0_2__sel_local) );
  addr_counter_WIDTH2_MAX_COUNT3_1 G0_3__U0 ( .clk(clk), .rst(rst), .mode_en(
        n1), .tick_en(lane_tick_en[3]), .sensor_sel(G0_3__sel_local) );
  addr_counter_WIDTH3_MAX_COUNT7_0 G1_0__U1 ( .clk(clk), .rst(rst), .mode_en(
        n3), .tick_en(lane_tick_en[0]), .sensor_sel(G1_0__sel_local) );
  addr_counter_WIDTH3_MAX_COUNT7_1 G1_1__U1 ( .clk(clk), .rst(rst), .mode_en(
        n2), .tick_en(lane_tick_en[1]), .sensor_sel(G1_1__sel_local) );
  invbd2 U1 ( .I(n2), .ZN(n1) );
  buffd1 U18 ( .I(mode), .Z(n2) );
  buffd3 U19 ( .I(mode), .Z(n3) );
  buffd1 U20 ( .I(mode), .Z(n4) );
endmodule


module actuator_pwm_gen_0_DW01_inc_0_DW01_inc_6 ( A, SUM );
  input [7:0] A;
  output [7:0] SUM;

  wire   [7:2] carry;

  ah01d1 U1_1_6 ( .A(A[6]), .B(carry[6]), .CO(carry[7]), .S(SUM[6]) );
  ah01d1 U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  ah01d1 U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  ah01d1 U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  ah01d1 U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  ah01d1 U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  inv0d0 U1 ( .I(A[0]), .ZN(SUM[0]) );
  xr02d1 U2 ( .A1(carry[7]), .A2(A[7]), .Z(SUM[7]) );
endmodule


module actuator_pwm_gen_0 ( clk, rst, duty_cycle_in, freeze, active, pwm_out
 );
  input [7:0] duty_cycle_in;
  input clk, rst, freeze, active;
  output pwm_out;
  wire   pwm_out_reg, N5, N6, N7, N8, N9, N10, N11, N12, N13, N15, n4, n6, n11,
         n12, n13, n14, n15, n16, n17, n19, n20, n21, n22, n23, n24, n25, n26,
         n27, n1, n2, n3, n5, n7, n8, n9, n10, n18, n28, n29, n30, n31, n32,
         n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44;
  wire   [7:0] pwm_counter;
  wire   [7:0] pwm_duty;

  aor22d1 U4 ( .A1(n3), .A2(pwm_counter[7]), .B1(N13), .B2(n43), .Z(n11) );
  aor22d1 U6 ( .A1(n3), .A2(pwm_counter[6]), .B1(N12), .B2(n43), .Z(n12) );
  aor22d1 U7 ( .A1(n3), .A2(pwm_counter[5]), .B1(N11), .B2(n43), .Z(n13) );
  aor22d1 U8 ( .A1(n3), .A2(pwm_counter[4]), .B1(N10), .B2(n43), .Z(n14) );
  aor22d1 U9 ( .A1(n3), .A2(pwm_counter[3]), .B1(N9), .B2(n43), .Z(n15) );
  aor22d1 U10 ( .A1(n3), .A2(pwm_counter[2]), .B1(N8), .B2(n43), .Z(n16) );
  aor22d1 U11 ( .A1(n3), .A2(pwm_counter[1]), .B1(N7), .B2(n43), .Z(n17) );
  aor22d1 U13 ( .A1(n3), .A2(pwm_counter[0]), .B1(N6), .B2(n43), .Z(n19) );
  aor22d1 U14 ( .A1(pwm_duty[1]), .A2(n42), .B1(duty_cycle_in[1]), .B2(n6), 
        .Z(n20) );
  aor22d1 U15 ( .A1(pwm_duty[2]), .A2(n42), .B1(duty_cycle_in[2]), .B2(n6), 
        .Z(n21) );
  aor22d1 U16 ( .A1(pwm_duty[3]), .A2(n42), .B1(duty_cycle_in[3]), .B2(n6), 
        .Z(n22) );
  aor22d1 U17 ( .A1(pwm_duty[4]), .A2(n42), .B1(duty_cycle_in[4]), .B2(n6), 
        .Z(n23) );
  aor22d1 U18 ( .A1(pwm_duty[5]), .A2(n42), .B1(duty_cycle_in[5]), .B2(n6), 
        .Z(n24) );
  aor22d1 U19 ( .A1(pwm_duty[6]), .A2(n42), .B1(duty_cycle_in[6]), .B2(n6), 
        .Z(n25) );
  aor22d1 U20 ( .A1(pwm_duty[7]), .A2(n42), .B1(duty_cycle_in[7]), .B2(n6), 
        .Z(n26) );
  aor22d1 U21 ( .A1(pwm_duty[0]), .A2(n42), .B1(duty_cycle_in[0]), .B2(n6), 
        .Z(n27) );
  an02d1 U3 ( .A1(pwm_out_reg), .A2(n43), .Z(pwm_out) );
  an02d1 U28 ( .A1(N5), .A2(n43), .Z(N15) );
  actuator_pwm_gen_0_DW01_inc_0_DW01_inc_6 add_367 ( .A(pwm_counter), .SUM({
        N13, N12, N11, N10, N9, N8, N7, N6}) );
  dfcrq1 pwm_duty_reg_7_ ( .D(n26), .CP(clk), .CDN(n44), .Q(pwm_duty[7]) );
  dfcrq1 pwm_duty_reg_6_ ( .D(n25), .CP(clk), .CDN(n44), .Q(pwm_duty[6]) );
  dfcrq1 pwm_duty_reg_5_ ( .D(n24), .CP(clk), .CDN(n44), .Q(pwm_duty[5]) );
  dfcrq1 pwm_duty_reg_4_ ( .D(n23), .CP(clk), .CDN(n44), .Q(pwm_duty[4]) );
  dfcrq1 pwm_duty_reg_3_ ( .D(n22), .CP(clk), .CDN(n44), .Q(pwm_duty[3]) );
  dfcrq1 pwm_duty_reg_1_ ( .D(n20), .CP(clk), .CDN(n44), .Q(pwm_duty[1]) );
  dfcrq1 pwm_duty_reg_2_ ( .D(n21), .CP(clk), .CDN(n44), .Q(pwm_duty[2]) );
  dfcrq1 pwm_counter_reg_5_ ( .D(n13), .CP(clk), .CDN(n44), .Q(pwm_counter[5])
         );
  dfcrq1 pwm_counter_reg_7_ ( .D(n11), .CP(clk), .CDN(n44), .Q(pwm_counter[7])
         );
  dfcrq1 pwm_counter_reg_6_ ( .D(n12), .CP(clk), .CDN(n44), .Q(pwm_counter[6])
         );
  dfcrq1 pwm_counter_reg_4_ ( .D(n14), .CP(clk), .CDN(n44), .Q(pwm_counter[4])
         );
  dfcrq1 pwm_duty_reg_0_ ( .D(n27), .CP(clk), .CDN(n44), .Q(pwm_duty[0]) );
  dfcrq1 pwm_counter_reg_3_ ( .D(n15), .CP(clk), .CDN(n44), .Q(pwm_counter[3])
         );
  dfcrq1 pwm_out_reg_reg ( .D(N15), .CP(clk), .CDN(n44), .Q(pwm_out_reg) );
  dfcrq1 pwm_counter_reg_2_ ( .D(n16), .CP(clk), .CDN(n44), .Q(pwm_counter[2])
         );
  dfcrq1 pwm_counter_reg_1_ ( .D(n17), .CP(clk), .CDN(n44), .Q(pwm_counter[1])
         );
  dfcrq1 pwm_counter_reg_0_ ( .D(n19), .CP(clk), .CDN(n44), .Q(pwm_counter[0])
         );
  or04d1 U5 ( .A1(pwm_counter[2]), .A2(pwm_counter[1]), .A3(pwm_counter[0]), 
        .A4(n3), .Z(n1) );
  or03d0 U12 ( .A1(pwm_counter[5]), .A2(pwm_counter[7]), .A3(pwm_counter[6]), 
        .Z(n2) );
  inv0d2 U22 ( .I(n3), .ZN(n43) );
  inv0d2 U23 ( .I(n6), .ZN(n42) );
  buffd3 U24 ( .I(n4), .Z(n3) );
  nd12d1 U25 ( .A1(freeze), .A2(active), .ZN(n4) );
  nr04d2 U26 ( .A1(pwm_counter[3]), .A2(pwm_counter[4]), .A3(n2), .A4(n1), 
        .ZN(n6) );
  inv0d0 U27 ( .I(pwm_counter[6]), .ZN(n37) );
  inv0d0 U29 ( .I(pwm_duty[6]), .ZN(n35) );
  inv0d0 U30 ( .I(pwm_duty[5]), .ZN(n34) );
  inv0d0 U31 ( .I(pwm_duty[4]), .ZN(n33) );
  inv0d0 U32 ( .I(pwm_duty[3]), .ZN(n32) );
  inv0d0 U33 ( .I(pwm_duty[2]), .ZN(n31) );
  inv0d0 U34 ( .I(pwm_counter[2]), .ZN(n41) );
  inv0d0 U35 ( .I(pwm_counter[3]), .ZN(n40) );
  inv0d0 U36 ( .I(pwm_counter[4]), .ZN(n39) );
  inv0d0 U37 ( .I(pwm_counter[5]), .ZN(n38) );
  inv0d0 U38 ( .I(pwm_duty[7]), .ZN(n36) );
  nd12d0 U39 ( .A1(pwm_counter[0]), .A2(pwm_duty[0]), .ZN(n7) );
  aoim21d1 U40 ( .B1(n7), .B2(pwm_counter[1]), .A(pwm_duty[1]), .ZN(n5) );
  aoi221d1 U41 ( .B1(pwm_counter[2]), .B2(n31), .C1(pwm_counter[1]), .C2(n7), 
        .A(n5), .ZN(n8) );
  aoi221d1 U42 ( .B1(pwm_duty[3]), .B2(n40), .C1(pwm_duty[2]), .C2(n41), .A(n8), .ZN(n9) );
  aoi221d1 U43 ( .B1(pwm_counter[4]), .B2(n33), .C1(pwm_counter[3]), .C2(n32), 
        .A(n9), .ZN(n10) );
  aoi221d1 U44 ( .B1(pwm_duty[5]), .B2(n38), .C1(pwm_duty[4]), .C2(n39), .A(
        n10), .ZN(n18) );
  aoi221d1 U45 ( .B1(pwm_counter[6]), .B2(n35), .C1(pwm_counter[5]), .C2(n34), 
        .A(n18), .ZN(n29) );
  nd02d0 U46 ( .A1(pwm_counter[7]), .A2(n36), .ZN(n28) );
  aon211d1 U47 ( .C1(pwm_duty[6]), .C2(n37), .B(n29), .A(n28), .ZN(n30) );
  oai21d1 U48 ( .B1(pwm_counter[7]), .B2(n36), .A(n30), .ZN(N5) );
  invbd2 U49 ( .I(rst), .ZN(n44) );
endmodule


module actuator_pwm_gen_3_DW01_inc_0_DW01_inc_5 ( A, SUM );
  input [7:0] A;
  output [7:0] SUM;

  wire   [7:2] carry;

  ah01d1 U1_1_6 ( .A(A[6]), .B(carry[6]), .CO(carry[7]), .S(SUM[6]) );
  ah01d1 U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  ah01d1 U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  ah01d1 U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  ah01d1 U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  ah01d1 U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  inv0d0 U1 ( .I(A[0]), .ZN(SUM[0]) );
  xr02d1 U2 ( .A1(carry[7]), .A2(A[7]), .Z(SUM[7]) );
endmodule


module actuator_pwm_gen_3 ( clk, rst, duty_cycle_in, freeze, active, pwm_out
 );
  input [7:0] duty_cycle_in;
  input clk, rst, freeze, active;
  output pwm_out;
  wire   pwm_out_reg, N5, N6, N7, N8, N9, N10, N11, N12, N13, N15, n1, n2, n3,
         n5, n7, n8, n9, n10, n18, n28, n29, n30, n31, n32, n33, n34, n35, n36,
         n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47, n48, n49, n50,
         n51, n52, n53, n54, n55, n56, n57, n58, n59, n60, n61, n62;
  wire   [7:0] pwm_counter;
  wire   [7:0] pwm_duty;

  aor22d1 U4 ( .A1(n3), .A2(pwm_counter[7]), .B1(N13), .B2(n43), .Z(n60) );
  aor22d1 U6 ( .A1(n3), .A2(pwm_counter[6]), .B1(N12), .B2(n43), .Z(n59) );
  aor22d1 U7 ( .A1(n3), .A2(pwm_counter[5]), .B1(N11), .B2(n43), .Z(n58) );
  aor22d1 U8 ( .A1(n3), .A2(pwm_counter[4]), .B1(N10), .B2(n43), .Z(n57) );
  aor22d1 U9 ( .A1(n3), .A2(pwm_counter[3]), .B1(N9), .B2(n43), .Z(n56) );
  aor22d1 U10 ( .A1(n3), .A2(pwm_counter[2]), .B1(N8), .B2(n43), .Z(n55) );
  aor22d1 U11 ( .A1(n3), .A2(pwm_counter[1]), .B1(N7), .B2(n43), .Z(n54) );
  aor22d1 U13 ( .A1(n3), .A2(pwm_counter[0]), .B1(N6), .B2(n43), .Z(n53) );
  aor22d1 U14 ( .A1(pwm_duty[1]), .A2(n42), .B1(duty_cycle_in[1]), .B2(n61), 
        .Z(n52) );
  aor22d1 U15 ( .A1(pwm_duty[2]), .A2(n42), .B1(duty_cycle_in[2]), .B2(n61), 
        .Z(n51) );
  aor22d1 U16 ( .A1(pwm_duty[3]), .A2(n42), .B1(duty_cycle_in[3]), .B2(n61), 
        .Z(n50) );
  aor22d1 U17 ( .A1(pwm_duty[4]), .A2(n42), .B1(duty_cycle_in[4]), .B2(n61), 
        .Z(n49) );
  aor22d1 U18 ( .A1(pwm_duty[5]), .A2(n42), .B1(duty_cycle_in[5]), .B2(n61), 
        .Z(n48) );
  aor22d1 U19 ( .A1(pwm_duty[6]), .A2(n42), .B1(duty_cycle_in[6]), .B2(n61), 
        .Z(n47) );
  aor22d1 U20 ( .A1(pwm_duty[7]), .A2(n42), .B1(duty_cycle_in[7]), .B2(n61), 
        .Z(n46) );
  aor22d1 U21 ( .A1(pwm_duty[0]), .A2(n42), .B1(duty_cycle_in[0]), .B2(n61), 
        .Z(n45) );
  an02d1 U3 ( .A1(pwm_out_reg), .A2(n43), .Z(pwm_out) );
  an02d1 U28 ( .A1(N5), .A2(n43), .Z(N15) );
  actuator_pwm_gen_3_DW01_inc_0_DW01_inc_5 add_367 ( .A(pwm_counter), .SUM({
        N13, N12, N11, N10, N9, N8, N7, N6}) );
  dfcrq1 pwm_duty_reg_7_ ( .D(n46), .CP(clk), .CDN(n44), .Q(pwm_duty[7]) );
  dfcrq1 pwm_duty_reg_6_ ( .D(n47), .CP(clk), .CDN(n44), .Q(pwm_duty[6]) );
  dfcrq1 pwm_duty_reg_5_ ( .D(n48), .CP(clk), .CDN(n44), .Q(pwm_duty[5]) );
  dfcrq1 pwm_duty_reg_4_ ( .D(n49), .CP(clk), .CDN(n44), .Q(pwm_duty[4]) );
  dfcrq1 pwm_duty_reg_3_ ( .D(n50), .CP(clk), .CDN(n44), .Q(pwm_duty[3]) );
  dfcrq1 pwm_duty_reg_1_ ( .D(n52), .CP(clk), .CDN(n44), .Q(pwm_duty[1]) );
  dfcrq1 pwm_duty_reg_2_ ( .D(n51), .CP(clk), .CDN(n44), .Q(pwm_duty[2]) );
  dfcrq1 pwm_counter_reg_5_ ( .D(n58), .CP(clk), .CDN(n44), .Q(pwm_counter[5])
         );
  dfcrq1 pwm_counter_reg_7_ ( .D(n60), .CP(clk), .CDN(n44), .Q(pwm_counter[7])
         );
  dfcrq1 pwm_counter_reg_6_ ( .D(n59), .CP(clk), .CDN(n44), .Q(pwm_counter[6])
         );
  dfcrq1 pwm_counter_reg_4_ ( .D(n57), .CP(clk), .CDN(n44), .Q(pwm_counter[4])
         );
  dfcrq1 pwm_duty_reg_0_ ( .D(n45), .CP(clk), .CDN(n44), .Q(pwm_duty[0]) );
  dfcrq1 pwm_counter_reg_3_ ( .D(n56), .CP(clk), .CDN(n44), .Q(pwm_counter[3])
         );
  dfcrq1 pwm_out_reg_reg ( .D(N15), .CP(clk), .CDN(n44), .Q(pwm_out_reg) );
  dfcrq1 pwm_counter_reg_2_ ( .D(n55), .CP(clk), .CDN(n44), .Q(pwm_counter[2])
         );
  dfcrq1 pwm_counter_reg_1_ ( .D(n54), .CP(clk), .CDN(n44), .Q(pwm_counter[1])
         );
  dfcrq1 pwm_counter_reg_0_ ( .D(n53), .CP(clk), .CDN(n44), .Q(pwm_counter[0])
         );
  or04d1 U5 ( .A1(pwm_counter[2]), .A2(pwm_counter[1]), .A3(pwm_counter[0]), 
        .A4(n3), .Z(n1) );
  or03d0 U12 ( .A1(pwm_counter[5]), .A2(pwm_counter[7]), .A3(pwm_counter[6]), 
        .Z(n2) );
  inv0d2 U22 ( .I(n3), .ZN(n43) );
  inv0d2 U23 ( .I(n61), .ZN(n42) );
  buffd3 U24 ( .I(n62), .Z(n3) );
  nd12d1 U25 ( .A1(freeze), .A2(active), .ZN(n62) );
  nr04d2 U26 ( .A1(pwm_counter[3]), .A2(pwm_counter[4]), .A3(n2), .A4(n1), 
        .ZN(n61) );
  inv0d0 U27 ( .I(pwm_counter[6]), .ZN(n37) );
  inv0d0 U29 ( .I(pwm_duty[6]), .ZN(n35) );
  inv0d0 U30 ( .I(pwm_duty[5]), .ZN(n34) );
  inv0d0 U31 ( .I(pwm_duty[4]), .ZN(n33) );
  inv0d0 U32 ( .I(pwm_duty[3]), .ZN(n32) );
  inv0d0 U33 ( .I(pwm_duty[2]), .ZN(n31) );
  inv0d0 U34 ( .I(pwm_counter[2]), .ZN(n41) );
  inv0d0 U35 ( .I(pwm_counter[3]), .ZN(n40) );
  inv0d0 U36 ( .I(pwm_counter[4]), .ZN(n39) );
  inv0d0 U37 ( .I(pwm_counter[5]), .ZN(n38) );
  inv0d0 U38 ( .I(pwm_duty[7]), .ZN(n36) );
  nd12d0 U39 ( .A1(pwm_counter[0]), .A2(pwm_duty[0]), .ZN(n7) );
  aoim21d1 U40 ( .B1(n7), .B2(pwm_counter[1]), .A(pwm_duty[1]), .ZN(n5) );
  aoi221d1 U41 ( .B1(pwm_counter[2]), .B2(n31), .C1(pwm_counter[1]), .C2(n7), 
        .A(n5), .ZN(n8) );
  aoi221d1 U42 ( .B1(pwm_duty[3]), .B2(n40), .C1(pwm_duty[2]), .C2(n41), .A(n8), .ZN(n9) );
  aoi221d1 U43 ( .B1(pwm_counter[4]), .B2(n33), .C1(pwm_counter[3]), .C2(n32), 
        .A(n9), .ZN(n10) );
  aoi221d1 U44 ( .B1(pwm_duty[5]), .B2(n38), .C1(pwm_duty[4]), .C2(n39), .A(
        n10), .ZN(n18) );
  aoi221d1 U45 ( .B1(pwm_counter[6]), .B2(n35), .C1(pwm_counter[5]), .C2(n34), 
        .A(n18), .ZN(n29) );
  nd02d0 U46 ( .A1(pwm_counter[7]), .A2(n36), .ZN(n28) );
  aon211d1 U47 ( .C1(pwm_duty[6]), .C2(n37), .B(n29), .A(n28), .ZN(n30) );
  oai21d1 U48 ( .B1(pwm_counter[7]), .B2(n36), .A(n30), .ZN(N5) );
  invbd2 U49 ( .I(rst), .ZN(n44) );
endmodule


module actuator_pwm_gen_2_DW01_inc_0_DW01_inc_4 ( A, SUM );
  input [7:0] A;
  output [7:0] SUM;

  wire   [7:2] carry;

  ah01d1 U1_1_6 ( .A(A[6]), .B(carry[6]), .CO(carry[7]), .S(SUM[6]) );
  ah01d1 U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  ah01d1 U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  ah01d1 U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  ah01d1 U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  ah01d1 U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  inv0d0 U1 ( .I(A[0]), .ZN(SUM[0]) );
  xr02d1 U2 ( .A1(carry[7]), .A2(A[7]), .Z(SUM[7]) );
endmodule


module actuator_pwm_gen_2 ( clk, rst, duty_cycle_in, freeze, active, pwm_out
 );
  input [7:0] duty_cycle_in;
  input clk, rst, freeze, active;
  output pwm_out;
  wire   pwm_out_reg, N5, N6, N7, N8, N9, N10, N11, N12, N13, N15, n1, n2, n3,
         n5, n7, n8, n9, n10, n18, n28, n29, n30, n31, n32, n33, n34, n35, n36,
         n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47, n48, n49, n50,
         n51, n52, n53, n54, n55, n56, n57, n58, n59, n60, n61, n62;
  wire   [7:0] pwm_counter;
  wire   [7:0] pwm_duty;

  aor22d1 U4 ( .A1(n3), .A2(pwm_counter[7]), .B1(N13), .B2(n43), .Z(n60) );
  aor22d1 U6 ( .A1(n3), .A2(pwm_counter[6]), .B1(N12), .B2(n43), .Z(n59) );
  aor22d1 U7 ( .A1(n3), .A2(pwm_counter[5]), .B1(N11), .B2(n43), .Z(n58) );
  aor22d1 U8 ( .A1(n3), .A2(pwm_counter[4]), .B1(N10), .B2(n43), .Z(n57) );
  aor22d1 U9 ( .A1(n3), .A2(pwm_counter[3]), .B1(N9), .B2(n43), .Z(n56) );
  aor22d1 U10 ( .A1(n3), .A2(pwm_counter[2]), .B1(N8), .B2(n43), .Z(n55) );
  aor22d1 U11 ( .A1(n3), .A2(pwm_counter[1]), .B1(N7), .B2(n43), .Z(n54) );
  aor22d1 U13 ( .A1(n3), .A2(pwm_counter[0]), .B1(N6), .B2(n43), .Z(n53) );
  aor22d1 U14 ( .A1(pwm_duty[1]), .A2(n42), .B1(duty_cycle_in[1]), .B2(n61), 
        .Z(n52) );
  aor22d1 U15 ( .A1(pwm_duty[2]), .A2(n42), .B1(duty_cycle_in[2]), .B2(n61), 
        .Z(n51) );
  aor22d1 U16 ( .A1(pwm_duty[3]), .A2(n42), .B1(duty_cycle_in[3]), .B2(n61), 
        .Z(n50) );
  aor22d1 U17 ( .A1(pwm_duty[4]), .A2(n42), .B1(duty_cycle_in[4]), .B2(n61), 
        .Z(n49) );
  aor22d1 U18 ( .A1(pwm_duty[5]), .A2(n42), .B1(duty_cycle_in[5]), .B2(n61), 
        .Z(n48) );
  aor22d1 U19 ( .A1(pwm_duty[6]), .A2(n42), .B1(duty_cycle_in[6]), .B2(n61), 
        .Z(n47) );
  aor22d1 U20 ( .A1(pwm_duty[7]), .A2(n42), .B1(duty_cycle_in[7]), .B2(n61), 
        .Z(n46) );
  aor22d1 U21 ( .A1(pwm_duty[0]), .A2(n42), .B1(duty_cycle_in[0]), .B2(n61), 
        .Z(n45) );
  an02d1 U3 ( .A1(pwm_out_reg), .A2(n43), .Z(pwm_out) );
  an02d1 U28 ( .A1(N5), .A2(n43), .Z(N15) );
  actuator_pwm_gen_2_DW01_inc_0_DW01_inc_4 add_367 ( .A(pwm_counter), .SUM({
        N13, N12, N11, N10, N9, N8, N7, N6}) );
  dfcrq1 pwm_duty_reg_7_ ( .D(n46), .CP(clk), .CDN(n44), .Q(pwm_duty[7]) );
  dfcrq1 pwm_duty_reg_6_ ( .D(n47), .CP(clk), .CDN(n44), .Q(pwm_duty[6]) );
  dfcrq1 pwm_duty_reg_5_ ( .D(n48), .CP(clk), .CDN(n44), .Q(pwm_duty[5]) );
  dfcrq1 pwm_duty_reg_4_ ( .D(n49), .CP(clk), .CDN(n44), .Q(pwm_duty[4]) );
  dfcrq1 pwm_duty_reg_3_ ( .D(n50), .CP(clk), .CDN(n44), .Q(pwm_duty[3]) );
  dfcrq1 pwm_duty_reg_1_ ( .D(n52), .CP(clk), .CDN(n44), .Q(pwm_duty[1]) );
  dfcrq1 pwm_duty_reg_2_ ( .D(n51), .CP(clk), .CDN(n44), .Q(pwm_duty[2]) );
  dfcrq1 pwm_counter_reg_5_ ( .D(n58), .CP(clk), .CDN(n44), .Q(pwm_counter[5])
         );
  dfcrq1 pwm_counter_reg_7_ ( .D(n60), .CP(clk), .CDN(n44), .Q(pwm_counter[7])
         );
  dfcrq1 pwm_counter_reg_6_ ( .D(n59), .CP(clk), .CDN(n44), .Q(pwm_counter[6])
         );
  dfcrq1 pwm_counter_reg_4_ ( .D(n57), .CP(clk), .CDN(n44), .Q(pwm_counter[4])
         );
  dfcrq1 pwm_duty_reg_0_ ( .D(n45), .CP(clk), .CDN(n44), .Q(pwm_duty[0]) );
  dfcrq1 pwm_counter_reg_3_ ( .D(n56), .CP(clk), .CDN(n44), .Q(pwm_counter[3])
         );
  dfcrq1 pwm_out_reg_reg ( .D(N15), .CP(clk), .CDN(n44), .Q(pwm_out_reg) );
  dfcrq1 pwm_counter_reg_2_ ( .D(n55), .CP(clk), .CDN(n44), .Q(pwm_counter[2])
         );
  dfcrq1 pwm_counter_reg_1_ ( .D(n54), .CP(clk), .CDN(n44), .Q(pwm_counter[1])
         );
  dfcrq1 pwm_counter_reg_0_ ( .D(n53), .CP(clk), .CDN(n44), .Q(pwm_counter[0])
         );
  or04d1 U5 ( .A1(pwm_counter[2]), .A2(pwm_counter[1]), .A3(pwm_counter[0]), 
        .A4(n3), .Z(n1) );
  or03d0 U12 ( .A1(pwm_counter[5]), .A2(pwm_counter[7]), .A3(pwm_counter[6]), 
        .Z(n2) );
  inv0d2 U22 ( .I(n3), .ZN(n43) );
  inv0d2 U23 ( .I(n61), .ZN(n42) );
  buffd3 U24 ( .I(n62), .Z(n3) );
  nd12d1 U25 ( .A1(freeze), .A2(active), .ZN(n62) );
  nr04d2 U26 ( .A1(pwm_counter[3]), .A2(pwm_counter[4]), .A3(n2), .A4(n1), 
        .ZN(n61) );
  inv0d0 U27 ( .I(pwm_counter[6]), .ZN(n37) );
  inv0d0 U29 ( .I(pwm_duty[6]), .ZN(n35) );
  inv0d0 U30 ( .I(pwm_duty[5]), .ZN(n34) );
  inv0d0 U31 ( .I(pwm_duty[4]), .ZN(n33) );
  inv0d0 U32 ( .I(pwm_duty[3]), .ZN(n32) );
  inv0d0 U33 ( .I(pwm_duty[2]), .ZN(n31) );
  inv0d0 U34 ( .I(pwm_counter[2]), .ZN(n41) );
  inv0d0 U35 ( .I(pwm_counter[3]), .ZN(n40) );
  inv0d0 U36 ( .I(pwm_counter[4]), .ZN(n39) );
  inv0d0 U37 ( .I(pwm_counter[5]), .ZN(n38) );
  inv0d0 U38 ( .I(pwm_duty[7]), .ZN(n36) );
  nd12d0 U39 ( .A1(pwm_counter[0]), .A2(pwm_duty[0]), .ZN(n7) );
  aoim21d1 U40 ( .B1(n7), .B2(pwm_counter[1]), .A(pwm_duty[1]), .ZN(n5) );
  aoi221d1 U41 ( .B1(pwm_counter[2]), .B2(n31), .C1(pwm_counter[1]), .C2(n7), 
        .A(n5), .ZN(n8) );
  aoi221d1 U42 ( .B1(pwm_duty[3]), .B2(n40), .C1(pwm_duty[2]), .C2(n41), .A(n8), .ZN(n9) );
  aoi221d1 U43 ( .B1(pwm_counter[4]), .B2(n33), .C1(pwm_counter[3]), .C2(n32), 
        .A(n9), .ZN(n10) );
  aoi221d1 U44 ( .B1(pwm_duty[5]), .B2(n38), .C1(pwm_duty[4]), .C2(n39), .A(
        n10), .ZN(n18) );
  aoi221d1 U45 ( .B1(pwm_counter[6]), .B2(n35), .C1(pwm_counter[5]), .C2(n34), 
        .A(n18), .ZN(n29) );
  nd02d0 U46 ( .A1(pwm_counter[7]), .A2(n36), .ZN(n28) );
  aon211d1 U47 ( .C1(pwm_duty[6]), .C2(n37), .B(n29), .A(n28), .ZN(n30) );
  oai21d1 U48 ( .B1(pwm_counter[7]), .B2(n36), .A(n30), .ZN(N5) );
  invbd2 U49 ( .I(rst), .ZN(n44) );
endmodule


module actuator_pwm_gen_1_DW01_inc_0_DW01_inc_3 ( A, SUM );
  input [7:0] A;
  output [7:0] SUM;

  wire   [7:2] carry;

  ah01d1 U1_1_6 ( .A(A[6]), .B(carry[6]), .CO(carry[7]), .S(SUM[6]) );
  ah01d1 U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  ah01d1 U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  ah01d1 U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  ah01d1 U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  ah01d1 U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  inv0d0 U1 ( .I(A[0]), .ZN(SUM[0]) );
  xr02d1 U2 ( .A1(carry[7]), .A2(A[7]), .Z(SUM[7]) );
endmodule


module actuator_pwm_gen_1 ( clk, rst, duty_cycle_in, freeze, active, pwm_out
 );
  input [7:0] duty_cycle_in;
  input clk, rst, freeze, active;
  output pwm_out;
  wire   pwm_out_reg, N5, N6, N7, N8, N9, N10, N11, N12, N13, N15, n1, n2, n3,
         n5, n7, n8, n9, n10, n18, n28, n29, n30, n31, n32, n33, n34, n35, n36,
         n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47, n48, n49, n50,
         n51, n52, n53, n54, n55, n56, n57, n58, n59, n60, n61, n62;
  wire   [7:0] pwm_counter;
  wire   [7:0] pwm_duty;

  aor22d1 U4 ( .A1(n3), .A2(pwm_counter[7]), .B1(N13), .B2(n43), .Z(n60) );
  aor22d1 U6 ( .A1(n3), .A2(pwm_counter[6]), .B1(N12), .B2(n43), .Z(n59) );
  aor22d1 U7 ( .A1(n3), .A2(pwm_counter[5]), .B1(N11), .B2(n43), .Z(n58) );
  aor22d1 U8 ( .A1(n3), .A2(pwm_counter[4]), .B1(N10), .B2(n43), .Z(n57) );
  aor22d1 U9 ( .A1(n3), .A2(pwm_counter[3]), .B1(N9), .B2(n43), .Z(n56) );
  aor22d1 U10 ( .A1(n3), .A2(pwm_counter[2]), .B1(N8), .B2(n43), .Z(n55) );
  aor22d1 U11 ( .A1(n3), .A2(pwm_counter[1]), .B1(N7), .B2(n43), .Z(n54) );
  aor22d1 U13 ( .A1(n3), .A2(pwm_counter[0]), .B1(N6), .B2(n43), .Z(n53) );
  aor22d1 U14 ( .A1(pwm_duty[1]), .A2(n42), .B1(duty_cycle_in[1]), .B2(n61), 
        .Z(n52) );
  aor22d1 U15 ( .A1(pwm_duty[2]), .A2(n42), .B1(duty_cycle_in[2]), .B2(n61), 
        .Z(n51) );
  aor22d1 U16 ( .A1(pwm_duty[3]), .A2(n42), .B1(duty_cycle_in[3]), .B2(n61), 
        .Z(n50) );
  aor22d1 U17 ( .A1(pwm_duty[4]), .A2(n42), .B1(duty_cycle_in[4]), .B2(n61), 
        .Z(n49) );
  aor22d1 U18 ( .A1(pwm_duty[5]), .A2(n42), .B1(duty_cycle_in[5]), .B2(n61), 
        .Z(n48) );
  aor22d1 U19 ( .A1(pwm_duty[6]), .A2(n42), .B1(duty_cycle_in[6]), .B2(n61), 
        .Z(n47) );
  aor22d1 U20 ( .A1(pwm_duty[7]), .A2(n42), .B1(duty_cycle_in[7]), .B2(n61), 
        .Z(n46) );
  aor22d1 U21 ( .A1(pwm_duty[0]), .A2(n42), .B1(duty_cycle_in[0]), .B2(n61), 
        .Z(n45) );
  an02d1 U3 ( .A1(pwm_out_reg), .A2(n43), .Z(pwm_out) );
  an02d1 U28 ( .A1(N5), .A2(n43), .Z(N15) );
  actuator_pwm_gen_1_DW01_inc_0_DW01_inc_3 add_367 ( .A(pwm_counter), .SUM({
        N13, N12, N11, N10, N9, N8, N7, N6}) );
  dfcrq1 pwm_duty_reg_7_ ( .D(n46), .CP(clk), .CDN(n44), .Q(pwm_duty[7]) );
  dfcrq1 pwm_duty_reg_6_ ( .D(n47), .CP(clk), .CDN(n44), .Q(pwm_duty[6]) );
  dfcrq1 pwm_duty_reg_5_ ( .D(n48), .CP(clk), .CDN(n44), .Q(pwm_duty[5]) );
  dfcrq1 pwm_duty_reg_4_ ( .D(n49), .CP(clk), .CDN(n44), .Q(pwm_duty[4]) );
  dfcrq1 pwm_duty_reg_3_ ( .D(n50), .CP(clk), .CDN(n44), .Q(pwm_duty[3]) );
  dfcrq1 pwm_duty_reg_1_ ( .D(n52), .CP(clk), .CDN(n44), .Q(pwm_duty[1]) );
  dfcrq1 pwm_duty_reg_2_ ( .D(n51), .CP(clk), .CDN(n44), .Q(pwm_duty[2]) );
  dfcrq1 pwm_counter_reg_5_ ( .D(n58), .CP(clk), .CDN(n44), .Q(pwm_counter[5])
         );
  dfcrq1 pwm_counter_reg_7_ ( .D(n60), .CP(clk), .CDN(n44), .Q(pwm_counter[7])
         );
  dfcrq1 pwm_counter_reg_6_ ( .D(n59), .CP(clk), .CDN(n44), .Q(pwm_counter[6])
         );
  dfcrq1 pwm_counter_reg_4_ ( .D(n57), .CP(clk), .CDN(n44), .Q(pwm_counter[4])
         );
  dfcrq1 pwm_duty_reg_0_ ( .D(n45), .CP(clk), .CDN(n44), .Q(pwm_duty[0]) );
  dfcrq1 pwm_counter_reg_3_ ( .D(n56), .CP(clk), .CDN(n44), .Q(pwm_counter[3])
         );
  dfcrq1 pwm_out_reg_reg ( .D(N15), .CP(clk), .CDN(n44), .Q(pwm_out_reg) );
  dfcrq1 pwm_counter_reg_2_ ( .D(n55), .CP(clk), .CDN(n44), .Q(pwm_counter[2])
         );
  dfcrq1 pwm_counter_reg_1_ ( .D(n54), .CP(clk), .CDN(n44), .Q(pwm_counter[1])
         );
  dfcrq1 pwm_counter_reg_0_ ( .D(n53), .CP(clk), .CDN(n44), .Q(pwm_counter[0])
         );
  or04d1 U5 ( .A1(pwm_counter[2]), .A2(pwm_counter[1]), .A3(pwm_counter[0]), 
        .A4(n3), .Z(n1) );
  or03d0 U12 ( .A1(pwm_counter[5]), .A2(pwm_counter[7]), .A3(pwm_counter[6]), 
        .Z(n2) );
  inv0d2 U22 ( .I(n3), .ZN(n43) );
  inv0d2 U23 ( .I(n61), .ZN(n42) );
  buffd3 U24 ( .I(n62), .Z(n3) );
  nd12d1 U25 ( .A1(freeze), .A2(active), .ZN(n62) );
  nr04d2 U26 ( .A1(pwm_counter[3]), .A2(pwm_counter[4]), .A3(n2), .A4(n1), 
        .ZN(n61) );
  inv0d0 U27 ( .I(pwm_counter[6]), .ZN(n37) );
  inv0d0 U29 ( .I(pwm_duty[6]), .ZN(n35) );
  inv0d0 U30 ( .I(pwm_duty[5]), .ZN(n34) );
  inv0d0 U31 ( .I(pwm_duty[4]), .ZN(n33) );
  inv0d0 U32 ( .I(pwm_duty[3]), .ZN(n32) );
  inv0d0 U33 ( .I(pwm_duty[2]), .ZN(n31) );
  inv0d0 U34 ( .I(pwm_counter[2]), .ZN(n41) );
  inv0d0 U35 ( .I(pwm_counter[3]), .ZN(n40) );
  inv0d0 U36 ( .I(pwm_counter[4]), .ZN(n39) );
  inv0d0 U37 ( .I(pwm_counter[5]), .ZN(n38) );
  inv0d0 U38 ( .I(pwm_duty[7]), .ZN(n36) );
  nd12d0 U39 ( .A1(pwm_counter[0]), .A2(pwm_duty[0]), .ZN(n7) );
  aoim21d1 U40 ( .B1(n7), .B2(pwm_counter[1]), .A(pwm_duty[1]), .ZN(n5) );
  aoi221d1 U41 ( .B1(pwm_counter[2]), .B2(n31), .C1(pwm_counter[1]), .C2(n7), 
        .A(n5), .ZN(n8) );
  aoi221d1 U42 ( .B1(pwm_duty[3]), .B2(n40), .C1(pwm_duty[2]), .C2(n41), .A(n8), .ZN(n9) );
  aoi221d1 U43 ( .B1(pwm_counter[4]), .B2(n33), .C1(pwm_counter[3]), .C2(n32), 
        .A(n9), .ZN(n10) );
  aoi221d1 U44 ( .B1(pwm_duty[5]), .B2(n38), .C1(pwm_duty[4]), .C2(n39), .A(
        n10), .ZN(n18) );
  aoi221d1 U45 ( .B1(pwm_counter[6]), .B2(n35), .C1(pwm_counter[5]), .C2(n34), 
        .A(n18), .ZN(n29) );
  nd02d0 U46 ( .A1(pwm_counter[7]), .A2(n36), .ZN(n28) );
  aon211d1 U47 ( .C1(pwm_duty[6]), .C2(n37), .B(n29), .A(n28), .ZN(n30) );
  oai21d1 U48 ( .B1(pwm_counter[7]), .B2(n36), .A(n30), .ZN(N5) );
  invbd2 U49 ( .I(rst), .ZN(n44) );
endmodule


module reconfigurable_signal_fixed_actuators ( clk, rst, mode, data_valid, 
        digital_data, freeze, pwm_out );
  input [31:0] digital_data;
  output [3:0] pwm_out;
  input clk, rst, mode, data_valid, freeze;
  wire   bank, actuator_active_mask_1_, n1, n3, n5, n6, n8, n25, n26, n28, n29,
         n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43,
         n44, n46, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58, n59,
         n60, n61, n62, n63, n64, n65, n66, n67, n68, n69, n70, n71, n72, n73,
         n74, n75, n76, n77, n78, n79, n2, n4, n7, n9, n10, n11, n12, n13, n14,
         n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n27, n45, n47, n80,
         n81, n82, n83, n84, n85, n86, n87, n88, n89, n90, n91, n92, n93, n94,
         n95, n96, n97, n98, n99, n100, n101, n102, n103;
  wire   [15:0] actuator_duty_cycles;

  aor22d1 U4 ( .A1(n1), .A2(n86), .B1(n3), .B2(bank), .Z(n46) );
  aor22d1 U6 ( .A1(actuator_duty_cycles[0]), .A2(n16), .B1(digital_data[24]), 
        .B2(n4), .Z(n48) );
  aor22d1 U7 ( .A1(actuator_duty_cycles[1]), .A2(n16), .B1(digital_data[25]), 
        .B2(n4), .Z(n49) );
  aor22d1 U8 ( .A1(actuator_duty_cycles[2]), .A2(n16), .B1(digital_data[26]), 
        .B2(n4), .Z(n50) );
  aor22d1 U9 ( .A1(actuator_duty_cycles[3]), .A2(n16), .B1(digital_data[27]), 
        .B2(n4), .Z(n51) );
  aor22d1 U10 ( .A1(actuator_duty_cycles[4]), .A2(n16), .B1(digital_data[28]), 
        .B2(n4), .Z(n52) );
  aor22d1 U11 ( .A1(actuator_duty_cycles[5]), .A2(n16), .B1(digital_data[29]), 
        .B2(n4), .Z(n53) );
  aor22d1 U12 ( .A1(actuator_duty_cycles[6]), .A2(n16), .B1(digital_data[30]), 
        .B2(n4), .Z(n54) );
  aor22d1 U13 ( .A1(actuator_duty_cycles[7]), .A2(n16), .B1(digital_data[31]), 
        .B2(n4), .Z(n55) );
  oai222d1 U15 ( .A1(n6), .A2(n94), .B1(n8), .B2(n102), .C1(n29), .C2(n4), 
        .ZN(n56) );
  oai222d1 U16 ( .A1(n6), .A2(n93), .B1(n8), .B2(n101), .C1(n30), .C2(n4), 
        .ZN(n57) );
  oai222d1 U17 ( .A1(n6), .A2(n92), .B1(n8), .B2(n100), .C1(n31), .C2(n4), 
        .ZN(n58) );
  oai222d1 U18 ( .A1(n6), .A2(n91), .B1(n8), .B2(n99), .C1(n32), .C2(n4), .ZN(
        n59) );
  oai222d1 U19 ( .A1(n6), .A2(n90), .B1(n8), .B2(n98), .C1(n33), .C2(n4), .ZN(
        n60) );
  oai222d1 U20 ( .A1(n6), .A2(n89), .B1(n8), .B2(n97), .C1(n34), .C2(n4), .ZN(
        n61) );
  oai222d1 U21 ( .A1(n6), .A2(n88), .B1(n8), .B2(n96), .C1(n35), .C2(n4), .ZN(
        n62) );
  oai222d1 U22 ( .A1(n6), .A2(n87), .B1(n8), .B2(n95), .C1(n36), .C2(n4), .ZN(
        n63) );
  oai222d1 U26 ( .A1(n102), .A2(n25), .B1(n94), .B2(n26), .C1(n37), .C2(n17), 
        .ZN(n64) );
  oai222d1 U29 ( .A1(n101), .A2(n25), .B1(n93), .B2(n26), .C1(n38), .C2(n17), 
        .ZN(n65) );
  oai222d1 U32 ( .A1(n100), .A2(n25), .B1(n92), .B2(n26), .C1(n39), .C2(n17), 
        .ZN(n66) );
  oai222d1 U35 ( .A1(n99), .A2(n25), .B1(n91), .B2(n26), .C1(n40), .C2(n17), 
        .ZN(n67) );
  oai222d1 U38 ( .A1(n98), .A2(n25), .B1(n90), .B2(n26), .C1(n41), .C2(n17), 
        .ZN(n68) );
  oai222d1 U41 ( .A1(n97), .A2(n25), .B1(n89), .B2(n26), .C1(n42), .C2(n17), 
        .ZN(n69) );
  oai222d1 U44 ( .A1(n96), .A2(n25), .B1(n88), .B2(n26), .C1(n43), .C2(n17), 
        .ZN(n70) );
  oai222d1 U47 ( .A1(n95), .A2(n25), .B1(n87), .B2(n26), .C1(n44), .C2(n17), 
        .ZN(n71) );
  aor22d1 U54 ( .A1(actuator_duty_cycles[8]), .A2(n2), .B1(digital_data[0]), 
        .B2(n17), .Z(n72) );
  aor22d1 U55 ( .A1(actuator_duty_cycles[9]), .A2(n2), .B1(digital_data[1]), 
        .B2(n17), .Z(n73) );
  aor22d1 U56 ( .A1(actuator_duty_cycles[10]), .A2(n2), .B1(digital_data[2]), 
        .B2(n17), .Z(n74) );
  aor22d1 U57 ( .A1(actuator_duty_cycles[11]), .A2(n2), .B1(digital_data[3]), 
        .B2(n17), .Z(n75) );
  aor22d1 U58 ( .A1(actuator_duty_cycles[12]), .A2(n2), .B1(digital_data[4]), 
        .B2(n17), .Z(n76) );
  aor22d1 U59 ( .A1(actuator_duty_cycles[13]), .A2(n2), .B1(digital_data[5]), 
        .B2(n17), .Z(n77) );
  aor22d1 U60 ( .A1(actuator_duty_cycles[14]), .A2(n2), .B1(digital_data[6]), 
        .B2(n17), .Z(n78) );
  aor22d1 U61 ( .A1(actuator_duty_cycles[15]), .A2(n2), .B1(digital_data[7]), 
        .B2(n17), .Z(n79) );
  nd12d2 U23 ( .A1(actuator_active_mask_1_), .A2(n4), .ZN(n8) );
  nd02d2 U24 ( .A1(n4), .A2(n12), .ZN(n6) );
  nd02d2 U48 ( .A1(n17), .A2(n1), .ZN(n26) );
  nd02d2 U51 ( .A1(n17), .A2(n12), .ZN(n25) );
  actuator_pwm_gen_0 PWM_GEN_0__pwm_inst ( .clk(clk), .rst(rst), 
        .duty_cycle_in(actuator_duty_cycles[15:8]), .freeze(freeze), .active(
        actuator_active_mask_1_), .pwm_out(pwm_out[0]) );
  actuator_pwm_gen_3 PWM_GEN_1__pwm_inst ( .clk(clk), .rst(rst), 
        .duty_cycle_in({n18, n19, n20, n21, n22, n23, n24, n27}), .freeze(
        freeze), .active(actuator_active_mask_1_), .pwm_out(pwm_out[1]) );
  actuator_pwm_gen_2 PWM_GEN_2__pwm_inst ( .clk(clk), .rst(rst), 
        .duty_cycle_in({n45, n47, n80, n81, n82, n83, n84, n85}), .freeze(
        freeze), .active(n15), .pwm_out(pwm_out[2]) );
  actuator_pwm_gen_1 PWM_GEN_3__pwm_inst ( .clk(clk), .rst(rst), 
        .duty_cycle_in(actuator_duty_cycles[7:0]), .freeze(freeze), .active(
        n15), .pwm_out(pwm_out[3]) );
  dfcrq1 actuator_duty_cycles_reg_0__7_ ( .D(n79), .CP(clk), .CDN(n11), .Q(
        actuator_duty_cycles[15]) );
  dfcrq1 actuator_duty_cycles_reg_0__6_ ( .D(n78), .CP(clk), .CDN(n11), .Q(
        actuator_duty_cycles[14]) );
  dfcrq1 actuator_duty_cycles_reg_0__5_ ( .D(n77), .CP(clk), .CDN(n11), .Q(
        actuator_duty_cycles[13]) );
  dfcrq1 actuator_duty_cycles_reg_0__4_ ( .D(n76), .CP(clk), .CDN(n10), .Q(
        actuator_duty_cycles[12]) );
  dfcrq1 actuator_duty_cycles_reg_0__3_ ( .D(n75), .CP(clk), .CDN(n10), .Q(
        actuator_duty_cycles[11]) );
  dfcrq1 actuator_duty_cycles_reg_0__2_ ( .D(n74), .CP(clk), .CDN(n10), .Q(
        actuator_duty_cycles[10]) );
  dfcrq1 actuator_duty_cycles_reg_0__1_ ( .D(n73), .CP(clk), .CDN(n10), .Q(
        actuator_duty_cycles[9]) );
  dfcrq1 actuator_duty_cycles_reg_0__0_ ( .D(n72), .CP(clk), .CDN(n10), .Q(
        actuator_duty_cycles[8]) );
  dfcrq1 actuator_duty_cycles_reg_3__7_ ( .D(n55), .CP(clk), .CDN(n10), .Q(
        actuator_duty_cycles[7]) );
  dfcrq1 actuator_duty_cycles_reg_3__6_ ( .D(n54), .CP(clk), .CDN(n10), .Q(
        actuator_duty_cycles[6]) );
  dfcrq1 actuator_duty_cycles_reg_3__5_ ( .D(n53), .CP(clk), .CDN(n10), .Q(
        actuator_duty_cycles[5]) );
  dfcrq1 actuator_duty_cycles_reg_3__4_ ( .D(n52), .CP(clk), .CDN(n9), .Q(
        actuator_duty_cycles[4]) );
  dfcrq1 actuator_duty_cycles_reg_3__3_ ( .D(n51), .CP(clk), .CDN(n10), .Q(
        actuator_duty_cycles[3]) );
  dfcrq1 actuator_duty_cycles_reg_3__2_ ( .D(n50), .CP(clk), .CDN(n9), .Q(
        actuator_duty_cycles[2]) );
  dfcrq1 actuator_duty_cycles_reg_3__1_ ( .D(n49), .CP(clk), .CDN(n9), .Q(
        actuator_duty_cycles[1]) );
  dfcrq1 actuator_duty_cycles_reg_3__0_ ( .D(n48), .CP(clk), .CDN(n10), .Q(
        actuator_duty_cycles[0]) );
  dfcrn1 actuator_duty_cycles_reg_1__7_ ( .D(n71), .CP(clk), .CDN(n7), .QN(n44) );
  dfcrn1 actuator_duty_cycles_reg_1__6_ ( .D(n70), .CP(clk), .CDN(n7), .QN(n43) );
  dfcrn1 actuator_duty_cycles_reg_1__5_ ( .D(n69), .CP(clk), .CDN(n7), .QN(n42) );
  dfcrn1 actuator_duty_cycles_reg_1__4_ ( .D(n68), .CP(clk), .CDN(n7), .QN(n41) );
  dfcrn1 actuator_duty_cycles_reg_1__3_ ( .D(n67), .CP(clk), .CDN(n7), .QN(n40) );
  dfcrn1 actuator_duty_cycles_reg_1__2_ ( .D(n66), .CP(clk), .CDN(n7), .QN(n39) );
  dfcrn1 actuator_duty_cycles_reg_1__1_ ( .D(n65), .CP(clk), .CDN(n7), .QN(n38) );
  dfcrn1 actuator_duty_cycles_reg_1__0_ ( .D(n64), .CP(clk), .CDN(n9), .QN(n37) );
  dfcrn1 actuator_duty_cycles_reg_2__7_ ( .D(n63), .CP(clk), .CDN(n9), .QN(n36) );
  dfcrn1 actuator_duty_cycles_reg_2__6_ ( .D(n62), .CP(clk), .CDN(n9), .QN(n35) );
  dfcrn1 actuator_duty_cycles_reg_2__5_ ( .D(n61), .CP(clk), .CDN(n7), .QN(n34) );
  dfcrn1 actuator_duty_cycles_reg_2__4_ ( .D(n60), .CP(clk), .CDN(n9), .QN(n33) );
  dfcrn1 actuator_duty_cycles_reg_2__3_ ( .D(n59), .CP(clk), .CDN(n9), .QN(n32) );
  dfcrn1 actuator_duty_cycles_reg_2__2_ ( .D(n58), .CP(clk), .CDN(n9), .QN(n31) );
  dfcrn1 actuator_duty_cycles_reg_2__1_ ( .D(n57), .CP(clk), .CDN(n7), .QN(n30) );
  dfcrn1 actuator_duty_cycles_reg_2__0_ ( .D(n56), .CP(clk), .CDN(n7), .QN(n29) );
  dfcrq1 bank_reg ( .D(n46), .CP(clk), .CDN(n9), .Q(bank) );
  nr02d1 U3 ( .A1(n12), .A2(bank), .ZN(n1) );
  inv0d0 U5 ( .I(n14), .ZN(n13) );
  inv0d1 U14 ( .I(n13), .ZN(n12) );
  invbd2 U25 ( .I(n2), .ZN(n17) );
  inv0d2 U27 ( .I(n4), .ZN(n16) );
  inv0d0 U28 ( .I(n1), .ZN(n15) );
  inv0d0 U30 ( .I(mode), .ZN(n14) );
  buffd3 U31 ( .I(n28), .Z(n2) );
  nd02d1 U33 ( .A1(n86), .A2(actuator_active_mask_1_), .ZN(n28) );
  inv0d0 U34 ( .I(n3), .ZN(n86) );
  buffd3 U36 ( .I(n5), .Z(n4) );
  nr02d1 U37 ( .A1(n3), .A2(n1), .ZN(n5) );
  buffd3 U39 ( .I(n103), .Z(n7) );
  buffd3 U40 ( .I(n103), .Z(n9) );
  buffd3 U42 ( .I(n103), .Z(n10) );
  buffd1 U43 ( .I(n103), .Z(n11) );
  inv0d0 U45 ( .I(n38), .ZN(n24) );
  inv0d0 U46 ( .I(n39), .ZN(n23) );
  inv0d0 U49 ( .I(n40), .ZN(n22) );
  inv0d0 U50 ( .I(n41), .ZN(n21) );
  inv0d0 U52 ( .I(n42), .ZN(n20) );
  inv0d0 U53 ( .I(n43), .ZN(n19) );
  inv0d0 U62 ( .I(n44), .ZN(n18) );
  inv0d0 U63 ( .I(n37), .ZN(n27) );
  inv0d0 U64 ( .I(n30), .ZN(n84) );
  inv0d0 U65 ( .I(n31), .ZN(n83) );
  inv0d0 U66 ( .I(n32), .ZN(n82) );
  inv0d0 U67 ( .I(n33), .ZN(n81) );
  inv0d0 U68 ( .I(n34), .ZN(n80) );
  inv0d0 U69 ( .I(n35), .ZN(n47) );
  inv0d0 U70 ( .I(n36), .ZN(n45) );
  inv0d0 U71 ( .I(n29), .ZN(n85) );
  nd12d1 U72 ( .A1(freeze), .A2(data_valid), .ZN(n3) );
  nd02d1 U73 ( .A1(bank), .A2(n13), .ZN(actuator_active_mask_1_) );
  inv0d0 U74 ( .I(digital_data[8]), .ZN(n102) );
  inv0d0 U75 ( .I(digital_data[9]), .ZN(n101) );
  inv0d0 U76 ( .I(digital_data[10]), .ZN(n100) );
  inv0d0 U77 ( .I(digital_data[11]), .ZN(n99) );
  inv0d0 U78 ( .I(digital_data[12]), .ZN(n98) );
  inv0d0 U79 ( .I(digital_data[13]), .ZN(n97) );
  inv0d0 U80 ( .I(digital_data[14]), .ZN(n96) );
  inv0d0 U81 ( .I(digital_data[15]), .ZN(n95) );
  inv0d0 U82 ( .I(digital_data[16]), .ZN(n94) );
  inv0d0 U83 ( .I(digital_data[17]), .ZN(n93) );
  inv0d0 U84 ( .I(digital_data[18]), .ZN(n92) );
  inv0d0 U85 ( .I(digital_data[19]), .ZN(n91) );
  inv0d0 U86 ( .I(digital_data[20]), .ZN(n90) );
  inv0d0 U87 ( .I(digital_data[21]), .ZN(n89) );
  inv0d0 U88 ( .I(digital_data[22]), .ZN(n88) );
  inv0d0 U89 ( .I(digital_data[23]), .ZN(n87) );
  inv0d1 U90 ( .I(rst), .ZN(n103) );
endmodule


module asic ( clk, rst, cfg_wr, lane_sel, f_sel, mode_wr, mode_in, data_valid, 
        digital_data, freeze, sensor_sel, pwm_out );
  input [1:0] lane_sel;
  input [1:0] f_sel;
  input [31:0] digital_data;
  output [15:0] sensor_sel;
  output [3:0] pwm_out;
  input clk, rst, cfg_wr, mode_wr, mode_in, data_valid, freeze;
  wire   rst_clk_sync2, rst_clk_sync1, mode_out_w, n2, n3, n4;
  wire   [3:0] lane_tick_en_w;

  dfprb1 rst_clk_sync1_reg ( .D(1'b0), .CP(clk), .SDN(n4), .Q(rst_clk_sync1)
         );
  controller_PRESCALE_DIV1000 u_ctrl ( .clk(clk), .rst(rst_clk_sync2), 
        .cfg_wr(cfg_wr), .lane_sel(lane_sel), .f_sel(f_sel), .mode_wr(mode_wr), 
        .mode_in(mode_in), .mode_out(mode_out_w), .freeze(freeze), 
        .lane_tick_en(lane_tick_en_w) );
  reconfigurable_sensor_system_16 u_sensor ( .clk(clk), .rst(rst_clk_sync2), 
        .mode(n2), .lane_tick_en(lane_tick_en_w), .sensor_sel(sensor_sel) );
  reconfigurable_signal_fixed_actuators u_actuators ( .clk(clk), .rst(
        rst_clk_sync2), .mode(n2), .data_valid(data_valid), .digital_data(
        digital_data), .freeze(freeze), .pwm_out(pwm_out) );
  dfprb4 rst_clk_sync2_reg ( .D(rst_clk_sync1), .CP(clk), .SDN(n4), .Q(
        rst_clk_sync2) );
  inv0d1 U4 ( .I(n3), .ZN(n2) );
  inv0d0 U5 ( .I(mode_out_w), .ZN(n3) );
  inv0d1 U6 ( .I(rst), .ZN(n4) );
endmodule

