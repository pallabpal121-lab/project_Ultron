/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : W-2024.09-SP1
// Date      : Mon Dec  7 14:36:13 2026
/////////////////////////////////////////////////////////////


module actuator_pwm_gen_1_DW01_inc_0_DW01_inc_8 ( A, SUM );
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


module actuator_pwm_gen_test_0 ( clk, rst, duty_cycle_in, freeze, active, 
        pwm_out, test_si, test_so, test_se );
  input [7:0] duty_cycle_in;
  input clk, rst, freeze, active, test_si, test_se;
  output pwm_out, test_so;
  wire   N5, N6, N7, N8, N9, N10, N11, N12, N13, N15, n4, n6, n21, n23, n25,
         n27, n29, n31, n33, n36, n37, n38, n39, n40, n41, n42, n43, n44, n1,
         n2, n3, n5, n7, n8, n9, n10, n34, n45, n46, n47, n48, n49, n50, n51,
         n52, n53, n54, n55, n56, n57, n58, n59, n60, n61;
  wire   [7:0] pwm_counter;
  wire   [7:0] pwm_duty;

  aor22d1 U4 ( .A1(n3), .A2(pwm_counter[7]), .B1(N13), .B2(n60), .Z(n21) );
  aor22d1 U6 ( .A1(n3), .A2(pwm_counter[6]), .B1(N12), .B2(n60), .Z(n23) );
  aor22d1 U7 ( .A1(n3), .A2(pwm_counter[5]), .B1(N11), .B2(n60), .Z(n25) );
  aor22d1 U8 ( .A1(n3), .A2(pwm_counter[4]), .B1(N10), .B2(n60), .Z(n27) );
  aor22d1 U9 ( .A1(n3), .A2(pwm_counter[3]), .B1(N9), .B2(n60), .Z(n29) );
  aor22d1 U10 ( .A1(n3), .A2(pwm_counter[2]), .B1(N8), .B2(n60), .Z(n31) );
  aor22d1 U11 ( .A1(n3), .A2(pwm_counter[1]), .B1(N7), .B2(n60), .Z(n33) );
  aor22d1 U13 ( .A1(n3), .A2(pwm_counter[0]), .B1(N6), .B2(n60), .Z(n36) );
  aor22d1 U14 ( .A1(pwm_duty[1]), .A2(n59), .B1(duty_cycle_in[1]), .B2(n6), 
        .Z(n37) );
  aor22d1 U15 ( .A1(pwm_duty[2]), .A2(n59), .B1(duty_cycle_in[2]), .B2(n6), 
        .Z(n38) );
  aor22d1 U16 ( .A1(pwm_duty[3]), .A2(n59), .B1(duty_cycle_in[3]), .B2(n6), 
        .Z(n39) );
  aor22d1 U17 ( .A1(pwm_duty[4]), .A2(n59), .B1(duty_cycle_in[4]), .B2(n6), 
        .Z(n40) );
  aor22d1 U18 ( .A1(pwm_duty[5]), .A2(n59), .B1(duty_cycle_in[5]), .B2(n6), 
        .Z(n41) );
  aor22d1 U19 ( .A1(pwm_duty[6]), .A2(n59), .B1(duty_cycle_in[6]), .B2(n6), 
        .Z(n42) );
  aor22d1 U20 ( .A1(pwm_duty[7]), .A2(n59), .B1(duty_cycle_in[7]), .B2(n6), 
        .Z(n43) );
  aor22d1 U21 ( .A1(pwm_duty[0]), .A2(n59), .B1(duty_cycle_in[0]), .B2(n6), 
        .Z(n44) );
  an02d1 U3 ( .A1(test_so), .A2(n60), .Z(pwm_out) );
  an02d1 U28 ( .A1(N5), .A2(n60), .Z(N15) );
  actuator_pwm_gen_1_DW01_inc_0_DW01_inc_8 add_367 ( .A(pwm_counter), .SUM({
        N13, N12, N11, N10, N9, N8, N7, N6}) );
  sdcrq1 pwm_duty_reg_7_ ( .D(n43), .SD(pwm_duty[6]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[7]) );
  sdcrq1 pwm_duty_reg_6_ ( .D(n42), .SD(pwm_duty[5]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[6]) );
  sdcrq1 pwm_duty_reg_5_ ( .D(n41), .SD(pwm_duty[4]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[5]) );
  sdcrq1 pwm_duty_reg_4_ ( .D(n40), .SD(pwm_duty[3]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[4]) );
  sdcrq1 pwm_duty_reg_3_ ( .D(n39), .SD(pwm_duty[2]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[3]) );
  sdcrq1 pwm_duty_reg_1_ ( .D(n37), .SD(pwm_duty[0]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[1]) );
  sdcrq1 pwm_duty_reg_2_ ( .D(n38), .SD(pwm_duty[1]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[2]) );
  sdcrq1 pwm_counter_reg_5_ ( .D(n25), .SD(pwm_counter[4]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[5]) );
  sdcrq1 pwm_counter_reg_7_ ( .D(n21), .SD(pwm_counter[6]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[7]) );
  sdcrq1 pwm_counter_reg_6_ ( .D(n23), .SD(pwm_counter[5]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[6]) );
  sdcrq1 pwm_counter_reg_4_ ( .D(n27), .SD(pwm_counter[3]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[4]) );
  sdcrq1 pwm_duty_reg_0_ ( .D(n44), .SD(pwm_counter[7]), .SC(test_se), .CP(clk), .CDN(n61), .Q(pwm_duty[0]) );
  sdcrq1 pwm_out_reg_reg ( .D(N15), .SD(pwm_duty[7]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(test_so) );
  sdcrq1 pwm_counter_reg_3_ ( .D(n29), .SD(pwm_counter[2]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[3]) );
  sdcrq1 pwm_counter_reg_2_ ( .D(n31), .SD(pwm_counter[1]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[2]) );
  sdcrq1 pwm_counter_reg_1_ ( .D(n33), .SD(pwm_counter[0]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[1]) );
  sdcrq1 pwm_counter_reg_0_ ( .D(n36), .SD(test_si), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_counter[0]) );
  or04d1 U5 ( .A1(pwm_counter[2]), .A2(pwm_counter[1]), .A3(pwm_counter[0]), 
        .A4(n3), .Z(n1) );
  or03d0 U12 ( .A1(pwm_counter[5]), .A2(pwm_counter[7]), .A3(pwm_counter[6]), 
        .Z(n2) );
  inv0d2 U22 ( .I(n3), .ZN(n60) );
  inv0d2 U23 ( .I(n6), .ZN(n59) );
  buffd3 U24 ( .I(n4), .Z(n3) );
  nd12d1 U25 ( .A1(freeze), .A2(active), .ZN(n4) );
  nr04d2 U26 ( .A1(pwm_counter[3]), .A2(pwm_counter[4]), .A3(n2), .A4(n1), 
        .ZN(n6) );
  inv0d0 U27 ( .I(pwm_counter[6]), .ZN(n54) );
  inv0d0 U29 ( .I(pwm_duty[2]), .ZN(n48) );
  inv0d0 U30 ( .I(pwm_duty[4]), .ZN(n50) );
  inv0d0 U48 ( .I(pwm_duty[3]), .ZN(n49) );
  inv0d0 U49 ( .I(pwm_duty[6]), .ZN(n52) );
  inv0d0 U50 ( .I(pwm_duty[5]), .ZN(n51) );
  inv0d0 U51 ( .I(pwm_counter[2]), .ZN(n58) );
  inv0d0 U52 ( .I(pwm_counter[3]), .ZN(n57) );
  inv0d0 U53 ( .I(pwm_counter[4]), .ZN(n56) );
  inv0d0 U54 ( .I(pwm_counter[5]), .ZN(n55) );
  inv0d0 U55 ( .I(pwm_duty[7]), .ZN(n53) );
  nd12d0 U56 ( .A1(pwm_counter[0]), .A2(pwm_duty[0]), .ZN(n7) );
  aoim21d1 U57 ( .B1(n7), .B2(pwm_counter[1]), .A(pwm_duty[1]), .ZN(n5) );
  aoi221d1 U58 ( .B1(pwm_counter[2]), .B2(n48), .C1(pwm_counter[1]), .C2(n7), 
        .A(n5), .ZN(n8) );
  aoi221d1 U59 ( .B1(pwm_duty[3]), .B2(n57), .C1(pwm_duty[2]), .C2(n58), .A(n8), .ZN(n9) );
  aoi221d1 U60 ( .B1(pwm_counter[4]), .B2(n50), .C1(pwm_counter[3]), .C2(n49), 
        .A(n9), .ZN(n10) );
  aoi221d1 U61 ( .B1(pwm_duty[5]), .B2(n55), .C1(pwm_duty[4]), .C2(n56), .A(
        n10), .ZN(n34) );
  aoi221d1 U62 ( .B1(pwm_counter[6]), .B2(n52), .C1(pwm_counter[5]), .C2(n51), 
        .A(n34), .ZN(n46) );
  nd02d0 U63 ( .A1(pwm_counter[7]), .A2(n53), .ZN(n45) );
  aon211d1 U64 ( .C1(pwm_duty[6]), .C2(n54), .B(n46), .A(n45), .ZN(n47) );
  oai21d1 U65 ( .B1(pwm_counter[7]), .B2(n53), .A(n47), .ZN(N5) );
  invbd2 U66 ( .I(rst), .ZN(n61) );
endmodule


module actuator_pwm_gen_3_DW01_inc_0_DW01_inc_7 ( A, SUM );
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


module actuator_pwm_gen_test_1 ( clk, rst, duty_cycle_in, freeze, active, 
        pwm_out, test_si, test_so, test_se );
  input [7:0] duty_cycle_in;
  input clk, rst, freeze, active, test_si, test_se;
  output pwm_out, test_so;
  wire   N5, N6, N7, N8, N9, N10, N11, N12, N13, N15, n1, n2, n3, n5, n7, n8,
         n9, n10, n34, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55,
         n56, n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n69,
         n70, n72, n74, n76, n78, n80, n82, n84, n95, n96;
  wire   [7:0] pwm_counter;
  wire   [7:0] pwm_duty;

  aor22d1 U4 ( .A1(n3), .A2(pwm_counter[7]), .B1(N13), .B2(n60), .Z(n84) );
  aor22d1 U6 ( .A1(n3), .A2(pwm_counter[6]), .B1(N12), .B2(n60), .Z(n82) );
  aor22d1 U7 ( .A1(n3), .A2(pwm_counter[5]), .B1(N11), .B2(n60), .Z(n80) );
  aor22d1 U8 ( .A1(n3), .A2(pwm_counter[4]), .B1(N10), .B2(n60), .Z(n78) );
  aor22d1 U9 ( .A1(n3), .A2(pwm_counter[3]), .B1(N9), .B2(n60), .Z(n76) );
  aor22d1 U10 ( .A1(n3), .A2(pwm_counter[2]), .B1(N8), .B2(n60), .Z(n74) );
  aor22d1 U11 ( .A1(n3), .A2(pwm_counter[1]), .B1(N7), .B2(n60), .Z(n72) );
  aor22d1 U13 ( .A1(n3), .A2(pwm_counter[0]), .B1(N6), .B2(n60), .Z(n70) );
  aor22d1 U14 ( .A1(pwm_duty[1]), .A2(n59), .B1(duty_cycle_in[1]), .B2(n95), 
        .Z(n69) );
  aor22d1 U15 ( .A1(pwm_duty[2]), .A2(n59), .B1(duty_cycle_in[2]), .B2(n95), 
        .Z(n68) );
  aor22d1 U16 ( .A1(pwm_duty[3]), .A2(n59), .B1(duty_cycle_in[3]), .B2(n95), 
        .Z(n67) );
  aor22d1 U17 ( .A1(pwm_duty[4]), .A2(n59), .B1(duty_cycle_in[4]), .B2(n95), 
        .Z(n66) );
  aor22d1 U18 ( .A1(pwm_duty[5]), .A2(n59), .B1(duty_cycle_in[5]), .B2(n95), 
        .Z(n65) );
  aor22d1 U19 ( .A1(pwm_duty[6]), .A2(n59), .B1(duty_cycle_in[6]), .B2(n95), 
        .Z(n64) );
  aor22d1 U20 ( .A1(pwm_duty[7]), .A2(n59), .B1(duty_cycle_in[7]), .B2(n95), 
        .Z(n63) );
  aor22d1 U21 ( .A1(pwm_duty[0]), .A2(n59), .B1(duty_cycle_in[0]), .B2(n95), 
        .Z(n62) );
  an02d1 U3 ( .A1(test_so), .A2(n60), .Z(pwm_out) );
  an02d1 U28 ( .A1(N5), .A2(n60), .Z(N15) );
  actuator_pwm_gen_3_DW01_inc_0_DW01_inc_7 add_367 ( .A(pwm_counter), .SUM({
        N13, N12, N11, N10, N9, N8, N7, N6}) );
  sdcrq1 pwm_duty_reg_7_ ( .D(n63), .SD(pwm_duty[6]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[7]) );
  sdcrq1 pwm_duty_reg_6_ ( .D(n64), .SD(pwm_duty[5]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[6]) );
  sdcrq1 pwm_duty_reg_5_ ( .D(n65), .SD(pwm_duty[4]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[5]) );
  sdcrq1 pwm_duty_reg_4_ ( .D(n66), .SD(pwm_duty[3]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[4]) );
  sdcrq1 pwm_duty_reg_3_ ( .D(n67), .SD(pwm_duty[2]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[3]) );
  sdcrq1 pwm_duty_reg_1_ ( .D(n69), .SD(pwm_duty[0]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[1]) );
  sdcrq1 pwm_duty_reg_2_ ( .D(n68), .SD(pwm_duty[1]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[2]) );
  sdcrq1 pwm_counter_reg_5_ ( .D(n80), .SD(pwm_counter[4]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[5]) );
  sdcrq1 pwm_counter_reg_7_ ( .D(n84), .SD(pwm_counter[6]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[7]) );
  sdcrq1 pwm_counter_reg_6_ ( .D(n82), .SD(pwm_counter[5]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[6]) );
  sdcrq1 pwm_counter_reg_4_ ( .D(n78), .SD(pwm_counter[3]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[4]) );
  sdcrq1 pwm_duty_reg_0_ ( .D(n62), .SD(pwm_counter[7]), .SC(test_se), .CP(clk), .CDN(n61), .Q(pwm_duty[0]) );
  sdcrq1 pwm_out_reg_reg ( .D(N15), .SD(pwm_duty[7]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(test_so) );
  sdcrq1 pwm_counter_reg_3_ ( .D(n76), .SD(pwm_counter[2]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[3]) );
  sdcrq1 pwm_counter_reg_2_ ( .D(n74), .SD(pwm_counter[1]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[2]) );
  sdcrq1 pwm_counter_reg_1_ ( .D(n72), .SD(pwm_counter[0]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[1]) );
  sdcrq1 pwm_counter_reg_0_ ( .D(n70), .SD(test_si), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_counter[0]) );
  or04d1 U5 ( .A1(pwm_counter[2]), .A2(pwm_counter[1]), .A3(pwm_counter[0]), 
        .A4(n3), .Z(n1) );
  or03d0 U12 ( .A1(pwm_counter[5]), .A2(pwm_counter[7]), .A3(pwm_counter[6]), 
        .Z(n2) );
  inv0d2 U22 ( .I(n3), .ZN(n60) );
  inv0d2 U23 ( .I(n95), .ZN(n59) );
  buffd3 U24 ( .I(n96), .Z(n3) );
  nd12d1 U25 ( .A1(freeze), .A2(active), .ZN(n96) );
  nr04d2 U26 ( .A1(pwm_counter[3]), .A2(pwm_counter[4]), .A3(n2), .A4(n1), 
        .ZN(n95) );
  inv0d0 U27 ( .I(pwm_counter[6]), .ZN(n54) );
  inv0d0 U29 ( .I(pwm_duty[2]), .ZN(n48) );
  inv0d0 U30 ( .I(pwm_duty[4]), .ZN(n50) );
  inv0d0 U48 ( .I(pwm_duty[3]), .ZN(n49) );
  inv0d0 U49 ( .I(pwm_duty[6]), .ZN(n52) );
  inv0d0 U50 ( .I(pwm_duty[5]), .ZN(n51) );
  inv0d0 U51 ( .I(pwm_counter[2]), .ZN(n58) );
  inv0d0 U52 ( .I(pwm_counter[3]), .ZN(n57) );
  inv0d0 U53 ( .I(pwm_counter[4]), .ZN(n56) );
  inv0d0 U54 ( .I(pwm_counter[5]), .ZN(n55) );
  inv0d0 U55 ( .I(pwm_duty[7]), .ZN(n53) );
  nd12d0 U56 ( .A1(pwm_counter[0]), .A2(pwm_duty[0]), .ZN(n7) );
  aoim21d1 U57 ( .B1(n7), .B2(pwm_counter[1]), .A(pwm_duty[1]), .ZN(n5) );
  aoi221d1 U58 ( .B1(pwm_counter[2]), .B2(n48), .C1(pwm_counter[1]), .C2(n7), 
        .A(n5), .ZN(n8) );
  aoi221d1 U59 ( .B1(pwm_duty[3]), .B2(n57), .C1(pwm_duty[2]), .C2(n58), .A(n8), .ZN(n9) );
  aoi221d1 U60 ( .B1(pwm_counter[4]), .B2(n50), .C1(pwm_counter[3]), .C2(n49), 
        .A(n9), .ZN(n10) );
  aoi221d1 U61 ( .B1(pwm_duty[5]), .B2(n55), .C1(pwm_duty[4]), .C2(n56), .A(
        n10), .ZN(n34) );
  aoi221d1 U62 ( .B1(pwm_counter[6]), .B2(n52), .C1(pwm_counter[5]), .C2(n51), 
        .A(n34), .ZN(n46) );
  nd02d0 U63 ( .A1(pwm_counter[7]), .A2(n53), .ZN(n45) );
  aon211d1 U64 ( .C1(pwm_duty[6]), .C2(n54), .B(n46), .A(n45), .ZN(n47) );
  oai21d1 U65 ( .B1(pwm_counter[7]), .B2(n53), .A(n47), .ZN(N5) );
  invbd2 U66 ( .I(rst), .ZN(n61) );
endmodule


module actuator_pwm_gen_2_DW01_inc_0_DW01_inc_6 ( A, SUM );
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


module actuator_pwm_gen_test_2 ( clk, rst, duty_cycle_in, freeze, active, 
        pwm_out, test_si, test_so, test_se );
  input [7:0] duty_cycle_in;
  input clk, rst, freeze, active, test_si, test_se;
  output pwm_out, test_so;
  wire   N5, N6, N7, N8, N9, N10, N11, N12, N13, N15, n1, n2, n3, n5, n7, n8,
         n9, n10, n34, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55,
         n56, n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n69,
         n70, n72, n74, n76, n78, n80, n82, n84, n95, n96;
  wire   [7:0] pwm_counter;
  wire   [7:0] pwm_duty;

  aor22d1 U4 ( .A1(n3), .A2(pwm_counter[7]), .B1(N13), .B2(n60), .Z(n84) );
  aor22d1 U6 ( .A1(n3), .A2(pwm_counter[6]), .B1(N12), .B2(n60), .Z(n82) );
  aor22d1 U7 ( .A1(n3), .A2(pwm_counter[5]), .B1(N11), .B2(n60), .Z(n80) );
  aor22d1 U8 ( .A1(n3), .A2(pwm_counter[4]), .B1(N10), .B2(n60), .Z(n78) );
  aor22d1 U9 ( .A1(n3), .A2(pwm_counter[3]), .B1(N9), .B2(n60), .Z(n76) );
  aor22d1 U10 ( .A1(n3), .A2(pwm_counter[2]), .B1(N8), .B2(n60), .Z(n74) );
  aor22d1 U11 ( .A1(n3), .A2(pwm_counter[1]), .B1(N7), .B2(n60), .Z(n72) );
  aor22d1 U13 ( .A1(n3), .A2(pwm_counter[0]), .B1(N6), .B2(n60), .Z(n70) );
  aor22d1 U14 ( .A1(pwm_duty[1]), .A2(n59), .B1(duty_cycle_in[1]), .B2(n95), 
        .Z(n69) );
  aor22d1 U15 ( .A1(pwm_duty[2]), .A2(n59), .B1(duty_cycle_in[2]), .B2(n95), 
        .Z(n68) );
  aor22d1 U16 ( .A1(pwm_duty[3]), .A2(n59), .B1(duty_cycle_in[3]), .B2(n95), 
        .Z(n67) );
  aor22d1 U17 ( .A1(pwm_duty[4]), .A2(n59), .B1(duty_cycle_in[4]), .B2(n95), 
        .Z(n66) );
  aor22d1 U18 ( .A1(pwm_duty[5]), .A2(n59), .B1(duty_cycle_in[5]), .B2(n95), 
        .Z(n65) );
  aor22d1 U19 ( .A1(pwm_duty[6]), .A2(n59), .B1(duty_cycle_in[6]), .B2(n95), 
        .Z(n64) );
  aor22d1 U20 ( .A1(pwm_duty[7]), .A2(n59), .B1(duty_cycle_in[7]), .B2(n95), 
        .Z(n63) );
  aor22d1 U21 ( .A1(pwm_duty[0]), .A2(n59), .B1(duty_cycle_in[0]), .B2(n95), 
        .Z(n62) );
  an02d1 U3 ( .A1(test_so), .A2(n60), .Z(pwm_out) );
  an02d1 U28 ( .A1(N5), .A2(n60), .Z(N15) );
  actuator_pwm_gen_2_DW01_inc_0_DW01_inc_6 add_367 ( .A(pwm_counter), .SUM({
        N13, N12, N11, N10, N9, N8, N7, N6}) );
  sdcrq1 pwm_duty_reg_7_ ( .D(n63), .SD(pwm_duty[6]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[7]) );
  sdcrq1 pwm_duty_reg_6_ ( .D(n64), .SD(pwm_duty[5]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[6]) );
  sdcrq1 pwm_duty_reg_5_ ( .D(n65), .SD(pwm_duty[4]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[5]) );
  sdcrq1 pwm_duty_reg_4_ ( .D(n66), .SD(pwm_duty[3]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[4]) );
  sdcrq1 pwm_duty_reg_3_ ( .D(n67), .SD(pwm_duty[2]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[3]) );
  sdcrq1 pwm_duty_reg_1_ ( .D(n69), .SD(pwm_duty[0]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[1]) );
  sdcrq1 pwm_duty_reg_2_ ( .D(n68), .SD(pwm_duty[1]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[2]) );
  sdcrq1 pwm_counter_reg_5_ ( .D(n80), .SD(pwm_counter[4]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[5]) );
  sdcrq1 pwm_counter_reg_7_ ( .D(n84), .SD(pwm_counter[6]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[7]) );
  sdcrq1 pwm_counter_reg_6_ ( .D(n82), .SD(pwm_counter[5]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[6]) );
  sdcrq1 pwm_counter_reg_4_ ( .D(n78), .SD(pwm_counter[3]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[4]) );
  sdcrq1 pwm_duty_reg_0_ ( .D(n62), .SD(pwm_counter[7]), .SC(test_se), .CP(clk), .CDN(n61), .Q(pwm_duty[0]) );
  sdcrq1 pwm_out_reg_reg ( .D(N15), .SD(pwm_duty[7]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(test_so) );
  sdcrq1 pwm_counter_reg_3_ ( .D(n76), .SD(pwm_counter[2]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[3]) );
  sdcrq1 pwm_counter_reg_2_ ( .D(n74), .SD(pwm_counter[1]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[2]) );
  sdcrq1 pwm_counter_reg_1_ ( .D(n72), .SD(pwm_counter[0]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[1]) );
  sdcrq1 pwm_counter_reg_0_ ( .D(n70), .SD(test_si), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_counter[0]) );
  or04d1 U5 ( .A1(pwm_counter[2]), .A2(pwm_counter[1]), .A3(pwm_counter[0]), 
        .A4(n3), .Z(n1) );
  or03d0 U12 ( .A1(pwm_counter[5]), .A2(pwm_counter[7]), .A3(pwm_counter[6]), 
        .Z(n2) );
  inv0d2 U22 ( .I(n3), .ZN(n60) );
  inv0d2 U23 ( .I(n95), .ZN(n59) );
  buffd3 U24 ( .I(n96), .Z(n3) );
  nd12d1 U25 ( .A1(freeze), .A2(active), .ZN(n96) );
  nr04d2 U26 ( .A1(pwm_counter[3]), .A2(pwm_counter[4]), .A3(n2), .A4(n1), 
        .ZN(n95) );
  inv0d0 U27 ( .I(pwm_counter[6]), .ZN(n54) );
  inv0d0 U29 ( .I(pwm_duty[2]), .ZN(n48) );
  inv0d0 U30 ( .I(pwm_duty[4]), .ZN(n50) );
  inv0d0 U48 ( .I(pwm_duty[3]), .ZN(n49) );
  inv0d0 U49 ( .I(pwm_duty[6]), .ZN(n52) );
  inv0d0 U50 ( .I(pwm_duty[5]), .ZN(n51) );
  inv0d0 U51 ( .I(pwm_counter[2]), .ZN(n58) );
  inv0d0 U52 ( .I(pwm_counter[3]), .ZN(n57) );
  inv0d0 U53 ( .I(pwm_counter[4]), .ZN(n56) );
  inv0d0 U54 ( .I(pwm_counter[5]), .ZN(n55) );
  inv0d0 U55 ( .I(pwm_duty[7]), .ZN(n53) );
  nd12d0 U56 ( .A1(pwm_counter[0]), .A2(pwm_duty[0]), .ZN(n7) );
  aoim21d1 U57 ( .B1(n7), .B2(pwm_counter[1]), .A(pwm_duty[1]), .ZN(n5) );
  aoi221d1 U58 ( .B1(pwm_counter[2]), .B2(n48), .C1(pwm_counter[1]), .C2(n7), 
        .A(n5), .ZN(n8) );
  aoi221d1 U59 ( .B1(pwm_duty[3]), .B2(n57), .C1(pwm_duty[2]), .C2(n58), .A(n8), .ZN(n9) );
  aoi221d1 U60 ( .B1(pwm_counter[4]), .B2(n50), .C1(pwm_counter[3]), .C2(n49), 
        .A(n9), .ZN(n10) );
  aoi221d1 U61 ( .B1(pwm_duty[5]), .B2(n55), .C1(pwm_duty[4]), .C2(n56), .A(
        n10), .ZN(n34) );
  aoi221d1 U62 ( .B1(pwm_counter[6]), .B2(n52), .C1(pwm_counter[5]), .C2(n51), 
        .A(n34), .ZN(n46) );
  nd02d0 U63 ( .A1(pwm_counter[7]), .A2(n53), .ZN(n45) );
  aon211d1 U64 ( .C1(pwm_duty[6]), .C2(n54), .B(n46), .A(n45), .ZN(n47) );
  oai21d1 U65 ( .B1(pwm_counter[7]), .B2(n53), .A(n47), .ZN(N5) );
  invbd2 U66 ( .I(rst), .ZN(n61) );
endmodule


module actuator_pwm_gen_0_DW01_inc_0_DW01_inc_5 ( A, SUM );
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


module actuator_pwm_gen_test_3 ( clk, rst, duty_cycle_in, freeze, active, 
        pwm_out, test_si, test_so, test_se );
  input [7:0] duty_cycle_in;
  input clk, rst, freeze, active, test_si, test_se;
  output pwm_out, test_so;
  wire   N5, N6, N7, N8, N9, N10, N11, N12, N13, N15, n4, n6, n21, n23, n25,
         n27, n29, n31, n33, n36, n37, n38, n39, n40, n41, n42, n43, n44, n1,
         n2, n3, n5, n7, n8, n9, n10, n34, n45, n46, n47, n48, n49, n50, n51,
         n52, n53, n54, n55, n56, n57, n58, n59, n60, n61;
  wire   [7:0] pwm_counter;
  wire   [7:0] pwm_duty;

  aor22d1 U4 ( .A1(n3), .A2(pwm_counter[7]), .B1(N13), .B2(n60), .Z(n21) );
  aor22d1 U8 ( .A1(n3), .A2(pwm_counter[6]), .B1(N12), .B2(n60), .Z(n23) );
  aor22d1 U9 ( .A1(n3), .A2(pwm_counter[5]), .B1(N11), .B2(n60), .Z(n25) );
  aor22d1 U10 ( .A1(n3), .A2(pwm_counter[4]), .B1(N10), .B2(n60), .Z(n27) );
  aor22d1 U11 ( .A1(n3), .A2(pwm_counter[3]), .B1(N9), .B2(n60), .Z(n29) );
  aor22d1 U12 ( .A1(n3), .A2(pwm_counter[2]), .B1(N8), .B2(n60), .Z(n31) );
  aor22d1 U13 ( .A1(n3), .A2(pwm_counter[1]), .B1(N7), .B2(n60), .Z(n33) );
  aor22d1 U15 ( .A1(n3), .A2(pwm_counter[0]), .B1(N6), .B2(n60), .Z(n36) );
  aor22d1 U16 ( .A1(pwm_duty[1]), .A2(n59), .B1(duty_cycle_in[1]), .B2(n6), 
        .Z(n37) );
  aor22d1 U17 ( .A1(pwm_duty[2]), .A2(n59), .B1(duty_cycle_in[2]), .B2(n6), 
        .Z(n38) );
  aor22d1 U18 ( .A1(pwm_duty[3]), .A2(n59), .B1(duty_cycle_in[3]), .B2(n6), 
        .Z(n39) );
  aor22d1 U19 ( .A1(pwm_duty[4]), .A2(n59), .B1(duty_cycle_in[4]), .B2(n6), 
        .Z(n40) );
  aor22d1 U20 ( .A1(pwm_duty[5]), .A2(n59), .B1(duty_cycle_in[5]), .B2(n6), 
        .Z(n41) );
  aor22d1 U21 ( .A1(pwm_duty[6]), .A2(n59), .B1(duty_cycle_in[6]), .B2(n6), 
        .Z(n42) );
  aor22d1 U22 ( .A1(pwm_duty[7]), .A2(n59), .B1(duty_cycle_in[7]), .B2(n6), 
        .Z(n43) );
  aor22d1 U23 ( .A1(pwm_duty[0]), .A2(n59), .B1(duty_cycle_in[0]), .B2(n6), 
        .Z(n44) );
  an02d1 U3 ( .A1(test_so), .A2(n60), .Z(pwm_out) );
  an02d1 U30 ( .A1(N5), .A2(n60), .Z(N15) );
  actuator_pwm_gen_0_DW01_inc_0_DW01_inc_5 U5 ( .A(pwm_counter), .SUM({N13, 
        N12, N11, N10, N9, N8, N7, N6}) );
  sdcrq1 pwm_duty_reg_7_ ( .D(n43), .SD(pwm_duty[6]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[7]) );
  sdcrq1 pwm_duty_reg_6_ ( .D(n42), .SD(pwm_duty[5]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[6]) );
  sdcrq1 pwm_duty_reg_5_ ( .D(n41), .SD(pwm_duty[4]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[5]) );
  sdcrq1 pwm_duty_reg_4_ ( .D(n40), .SD(pwm_duty[3]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[4]) );
  sdcrq1 pwm_duty_reg_3_ ( .D(n39), .SD(pwm_duty[2]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[3]) );
  sdcrq1 pwm_duty_reg_1_ ( .D(n37), .SD(pwm_duty[0]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[1]) );
  sdcrq1 pwm_duty_reg_2_ ( .D(n38), .SD(pwm_duty[1]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_duty[2]) );
  sdcrq1 pwm_counter_reg_5_ ( .D(n25), .SD(pwm_counter[4]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[5]) );
  sdcrq1 pwm_counter_reg_7_ ( .D(n21), .SD(pwm_counter[6]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[7]) );
  sdcrq1 pwm_counter_reg_6_ ( .D(n23), .SD(pwm_counter[5]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[6]) );
  sdcrq1 pwm_counter_reg_4_ ( .D(n27), .SD(pwm_counter[3]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[4]) );
  sdcrq1 pwm_duty_reg_0_ ( .D(n44), .SD(pwm_counter[7]), .SC(test_se), .CP(clk), .CDN(n61), .Q(pwm_duty[0]) );
  sdcrq1 pwm_out_reg_reg ( .D(N15), .SD(pwm_duty[7]), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(test_so) );
  sdcrq1 pwm_counter_reg_3_ ( .D(n29), .SD(pwm_counter[2]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[3]) );
  sdcrq1 pwm_counter_reg_2_ ( .D(n31), .SD(pwm_counter[1]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[2]) );
  sdcrq1 pwm_counter_reg_1_ ( .D(n33), .SD(pwm_counter[0]), .SC(test_se), .CP(
        clk), .CDN(n61), .Q(pwm_counter[1]) );
  sdcrq1 pwm_counter_reg_0_ ( .D(n36), .SD(test_si), .SC(test_se), .CP(clk), 
        .CDN(n61), .Q(pwm_counter[0]) );
  or04d1 U6 ( .A1(pwm_counter[2]), .A2(pwm_counter[1]), .A3(pwm_counter[0]), 
        .A4(n3), .Z(n1) );
  or03d0 U7 ( .A1(pwm_counter[5]), .A2(pwm_counter[7]), .A3(pwm_counter[6]), 
        .Z(n2) );
  inv0d2 U14 ( .I(n3), .ZN(n60) );
  inv0d2 U24 ( .I(n6), .ZN(n59) );
  buffd3 U25 ( .I(n4), .Z(n3) );
  nd12d1 U26 ( .A1(freeze), .A2(active), .ZN(n4) );
  nr04d2 U27 ( .A1(pwm_counter[3]), .A2(pwm_counter[4]), .A3(n2), .A4(n1), 
        .ZN(n6) );
  inv0d0 U28 ( .I(pwm_counter[6]), .ZN(n54) );
  inv0d0 U29 ( .I(pwm_duty[2]), .ZN(n48) );
  inv0d0 U31 ( .I(pwm_duty[4]), .ZN(n50) );
  inv0d0 U32 ( .I(pwm_duty[3]), .ZN(n49) );
  inv0d0 U50 ( .I(pwm_duty[6]), .ZN(n52) );
  inv0d0 U51 ( .I(pwm_duty[5]), .ZN(n51) );
  inv0d0 U52 ( .I(pwm_counter[2]), .ZN(n58) );
  inv0d0 U53 ( .I(pwm_counter[3]), .ZN(n57) );
  inv0d0 U54 ( .I(pwm_counter[4]), .ZN(n56) );
  inv0d0 U55 ( .I(pwm_counter[5]), .ZN(n55) );
  inv0d0 U56 ( .I(pwm_duty[7]), .ZN(n53) );
  nd12d0 U57 ( .A1(pwm_counter[0]), .A2(pwm_duty[0]), .ZN(n7) );
  aoim21d1 U58 ( .B1(n7), .B2(pwm_counter[1]), .A(pwm_duty[1]), .ZN(n5) );
  aoi221d1 U59 ( .B1(pwm_counter[2]), .B2(n48), .C1(pwm_counter[1]), .C2(n7), 
        .A(n5), .ZN(n8) );
  aoi221d1 U60 ( .B1(pwm_duty[3]), .B2(n57), .C1(pwm_duty[2]), .C2(n58), .A(n8), .ZN(n9) );
  aoi221d1 U61 ( .B1(pwm_counter[4]), .B2(n50), .C1(pwm_counter[3]), .C2(n49), 
        .A(n9), .ZN(n10) );
  aoi221d1 U62 ( .B1(pwm_duty[5]), .B2(n55), .C1(pwm_duty[4]), .C2(n56), .A(
        n10), .ZN(n34) );
  aoi221d1 U63 ( .B1(pwm_counter[6]), .B2(n52), .C1(pwm_counter[5]), .C2(n51), 
        .A(n34), .ZN(n46) );
  nd02d0 U64 ( .A1(pwm_counter[7]), .A2(n53), .ZN(n45) );
  aon211d1 U65 ( .C1(pwm_duty[6]), .C2(n54), .B(n46), .A(n45), .ZN(n47) );
  oai21d1 U66 ( .B1(pwm_counter[7]), .B2(n53), .A(n47), .ZN(N5) );
  invbd2 U67 ( .I(rst), .ZN(n61) );
endmodule


module reconfigurable_signal_fixed_actuators_test_1 ( clk, rst, mode, 
        data_valid, digital_data, freeze, pwm_out, test_si, test_so, test_se
 );
  input [31:0] digital_data;
  output [3:0] pwm_out;
  input clk, rst, mode, data_valid, freeze, test_si, test_se;
  output test_so;
  wire   actuator_active_mask_1_, n1, n3, n5, n6, n8, n33, n34, n44, n79, n81,
         n82, n83, n84, n85, n86, n87, n88, n89, n90, n91, n92, n93, n94, n95,
         n96, n97, n98, n99, n100, n101, n102, n103, n104, n105, n106, n107,
         n108, n109, n110, n111, n112, n2, n4, n7, n9, n10, n11, n12, n13, n14,
         n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28,
         n29, n30, n31, n32, n35, n36, n37, n38, n39, n40, n41, n42, n43, n77,
         n80, n113, n114, n115, n116, n117, n118, n119, n120, n122, n123, n124,
         n125;
  wire   [31:0] actuator_duty_cycles;

  aor22d1 U4 ( .A1(n1), .A2(n36), .B1(n3), .B2(test_so), .Z(n79) );
  aor22d1 U6 ( .A1(actuator_duty_cycles[0]), .A2(n16), .B1(digital_data[24]), 
        .B2(n4), .Z(n81) );
  aor22d1 U7 ( .A1(actuator_duty_cycles[1]), .A2(n16), .B1(digital_data[25]), 
        .B2(n4), .Z(n82) );
  aor22d1 U8 ( .A1(actuator_duty_cycles[2]), .A2(n16), .B1(digital_data[26]), 
        .B2(n4), .Z(n83) );
  aor22d1 U9 ( .A1(actuator_duty_cycles[3]), .A2(n16), .B1(digital_data[27]), 
        .B2(n4), .Z(n84) );
  aor22d1 U10 ( .A1(actuator_duty_cycles[4]), .A2(n16), .B1(digital_data[28]), 
        .B2(n4), .Z(n85) );
  aor22d1 U11 ( .A1(actuator_duty_cycles[5]), .A2(n16), .B1(digital_data[29]), 
        .B2(n4), .Z(n86) );
  aor22d1 U12 ( .A1(actuator_duty_cycles[6]), .A2(n16), .B1(digital_data[30]), 
        .B2(n4), .Z(n87) );
  aor22d1 U13 ( .A1(actuator_duty_cycles[7]), .A2(n16), .B1(digital_data[31]), 
        .B2(n4), .Z(n88) );
  oai222d1 U15 ( .A1(n6), .A2(n77), .B1(n8), .B2(n119), .C1(n4), .C2(n35), 
        .ZN(n89) );
  oai222d1 U17 ( .A1(n6), .A2(n43), .B1(n8), .B2(n118), .C1(n4), .C2(n32), 
        .ZN(n90) );
  oai222d1 U19 ( .A1(n6), .A2(n42), .B1(n8), .B2(n117), .C1(n4), .C2(n31), 
        .ZN(n91) );
  oai222d1 U21 ( .A1(n6), .A2(n41), .B1(n8), .B2(n116), .C1(n4), .C2(n30), 
        .ZN(n92) );
  oai222d1 U23 ( .A1(n6), .A2(n40), .B1(n8), .B2(n115), .C1(n4), .C2(n29), 
        .ZN(n93) );
  oai222d1 U25 ( .A1(n6), .A2(n39), .B1(n8), .B2(n114), .C1(n4), .C2(n28), 
        .ZN(n94) );
  oai222d1 U27 ( .A1(n6), .A2(n38), .B1(n8), .B2(n113), .C1(n4), .C2(n27), 
        .ZN(n95) );
  oai222d1 U29 ( .A1(n6), .A2(n37), .B1(n8), .B2(n80), .C1(n4), .C2(n26), .ZN(
        n96) );
  oai222d1 U34 ( .A1(n119), .A2(n33), .B1(n77), .B2(n34), .C1(n17), .C2(n25), 
        .ZN(n97) );
  oai222d1 U38 ( .A1(n118), .A2(n33), .B1(n43), .B2(n34), .C1(n17), .C2(n24), 
        .ZN(n98) );
  oai222d1 U42 ( .A1(n117), .A2(n33), .B1(n42), .B2(n34), .C1(n17), .C2(n23), 
        .ZN(n99) );
  oai222d1 U46 ( .A1(n116), .A2(n33), .B1(n41), .B2(n34), .C1(n17), .C2(n22), 
        .ZN(n100) );
  oai222d1 U50 ( .A1(n115), .A2(n33), .B1(n40), .B2(n34), .C1(n17), .C2(n21), 
        .ZN(n101) );
  oai222d1 U54 ( .A1(n114), .A2(n33), .B1(n39), .B2(n34), .C1(n17), .C2(n20), 
        .ZN(n102) );
  oai222d1 U58 ( .A1(n113), .A2(n33), .B1(n38), .B2(n34), .C1(n17), .C2(n19), 
        .ZN(n103) );
  oai222d1 U62 ( .A1(n80), .A2(n33), .B1(n37), .B2(n34), .C1(n17), .C2(n18), 
        .ZN(n104) );
  aor22d1 U70 ( .A1(actuator_duty_cycles[24]), .A2(n2), .B1(digital_data[0]), 
        .B2(n17), .Z(n105) );
  aor22d1 U71 ( .A1(actuator_duty_cycles[25]), .A2(n2), .B1(digital_data[1]), 
        .B2(n17), .Z(n106) );
  aor22d1 U72 ( .A1(actuator_duty_cycles[26]), .A2(n2), .B1(digital_data[2]), 
        .B2(n17), .Z(n107) );
  aor22d1 U73 ( .A1(actuator_duty_cycles[27]), .A2(n2), .B1(digital_data[3]), 
        .B2(n17), .Z(n108) );
  aor22d1 U74 ( .A1(actuator_duty_cycles[28]), .A2(n2), .B1(digital_data[4]), 
        .B2(n17), .Z(n109) );
  aor22d1 U75 ( .A1(actuator_duty_cycles[29]), .A2(n2), .B1(digital_data[5]), 
        .B2(n17), .Z(n110) );
  aor22d1 U76 ( .A1(actuator_duty_cycles[30]), .A2(n2), .B1(digital_data[6]), 
        .B2(n17), .Z(n111) );
  aor22d1 U77 ( .A1(actuator_duty_cycles[31]), .A2(n2), .B1(digital_data[7]), 
        .B2(n17), .Z(n112) );
  nd12d2 U31 ( .A1(actuator_active_mask_1_), .A2(n4), .ZN(n8) );
  nd02d2 U32 ( .A1(n4), .A2(n12), .ZN(n6) );
  nd02d2 U64 ( .A1(n17), .A2(n1), .ZN(n34) );
  nd02d2 U67 ( .A1(n17), .A2(n12), .ZN(n33) );
  actuator_pwm_gen_test_0 PWM_GEN_0__pwm_inst ( .clk(clk), .rst(rst), 
        .duty_cycle_in(actuator_duty_cycles[31:24]), .freeze(freeze), .active(
        actuator_active_mask_1_), .pwm_out(pwm_out[0]), .test_si(test_si), 
        .test_so(n125), .test_se(test_se) );
  actuator_pwm_gen_test_1 PWM_GEN_1__pwm_inst ( .clk(clk), .rst(rst), 
        .duty_cycle_in(actuator_duty_cycles[23:16]), .freeze(freeze), .active(
        actuator_active_mask_1_), .pwm_out(pwm_out[1]), .test_si(n125), 
        .test_so(n124), .test_se(test_se) );
  actuator_pwm_gen_test_2 PWM_GEN_2__pwm_inst ( .clk(clk), .rst(rst), 
        .duty_cycle_in(actuator_duty_cycles[15:8]), .freeze(freeze), .active(
        n15), .pwm_out(pwm_out[2]), .test_si(n124), .test_so(n123), .test_se(
        test_se) );
  actuator_pwm_gen_test_3 PWM_GEN_3__pwm_inst ( .clk(clk), .rst(rst), 
        .duty_cycle_in(actuator_duty_cycles[7:0]), .freeze(freeze), .active(
        n15), .pwm_out(pwm_out[3]), .test_si(n123), .test_so(n122), .test_se(
        test_se) );
  sdcrq1 actuator_duty_cycles_reg_0__7_ ( .D(n112), .SD(
        actuator_duty_cycles[30]), .SC(test_se), .CP(clk), .CDN(n11), .Q(
        actuator_duty_cycles[31]) );
  sdcrq1 actuator_duty_cycles_reg_0__6_ ( .D(n111), .SD(
        actuator_duty_cycles[29]), .SC(test_se), .CP(clk), .CDN(n11), .Q(
        actuator_duty_cycles[30]) );
  sdcrq1 actuator_duty_cycles_reg_0__5_ ( .D(n110), .SD(
        actuator_duty_cycles[28]), .SC(test_se), .CP(clk), .CDN(n10), .Q(
        actuator_duty_cycles[29]) );
  sdcrq1 actuator_duty_cycles_reg_0__4_ ( .D(n109), .SD(
        actuator_duty_cycles[27]), .SC(test_se), .CP(clk), .CDN(n10), .Q(
        actuator_duty_cycles[28]) );
  sdcrq1 actuator_duty_cycles_reg_0__3_ ( .D(n108), .SD(
        actuator_duty_cycles[26]), .SC(test_se), .CP(clk), .CDN(n10), .Q(
        actuator_duty_cycles[27]) );
  sdcrq1 actuator_duty_cycles_reg_0__2_ ( .D(n107), .SD(
        actuator_duty_cycles[25]), .SC(test_se), .CP(clk), .CDN(n10), .Q(
        actuator_duty_cycles[26]) );
  sdcrq1 actuator_duty_cycles_reg_0__1_ ( .D(n106), .SD(
        actuator_duty_cycles[24]), .SC(test_se), .CP(clk), .CDN(n10), .Q(
        actuator_duty_cycles[25]) );
  sdcrq1 actuator_duty_cycles_reg_0__0_ ( .D(n105), .SD(n122), .SC(test_se), 
        .CP(clk), .CDN(n10), .Q(actuator_duty_cycles[24]) );
  sdcrq1 actuator_duty_cycles_reg_3__7_ ( .D(n88), .SD(actuator_duty_cycles[6]), .SC(test_se), .CP(clk), .CDN(n7), .Q(actuator_duty_cycles[7]) );
  sdcrq1 actuator_duty_cycles_reg_3__6_ ( .D(n87), .SD(actuator_duty_cycles[5]), .SC(test_se), .CP(clk), .CDN(n7), .Q(actuator_duty_cycles[6]) );
  sdcrq1 actuator_duty_cycles_reg_3__5_ ( .D(n86), .SD(actuator_duty_cycles[4]), .SC(test_se), .CP(clk), .CDN(n7), .Q(actuator_duty_cycles[5]) );
  sdcrq1 actuator_duty_cycles_reg_3__4_ ( .D(n85), .SD(actuator_duty_cycles[3]), .SC(test_se), .CP(clk), .CDN(n7), .Q(actuator_duty_cycles[4]) );
  sdcrq1 actuator_duty_cycles_reg_3__3_ ( .D(n84), .SD(actuator_duty_cycles[2]), .SC(test_se), .CP(clk), .CDN(n7), .Q(actuator_duty_cycles[3]) );
  sdcrq1 actuator_duty_cycles_reg_3__2_ ( .D(n83), .SD(actuator_duty_cycles[1]), .SC(test_se), .CP(clk), .CDN(n7), .Q(actuator_duty_cycles[2]) );
  sdcrq1 actuator_duty_cycles_reg_3__1_ ( .D(n82), .SD(actuator_duty_cycles[0]), .SC(test_se), .CP(clk), .CDN(n7), .Q(actuator_duty_cycles[1]) );
  sdcrq1 actuator_duty_cycles_reg_3__0_ ( .D(n81), .SD(
        actuator_duty_cycles[15]), .SC(test_se), .CP(clk), .CDN(n7), .Q(
        actuator_duty_cycles[0]) );
  sdcrq1 actuator_duty_cycles_reg_1__7_ ( .D(n104), .SD(
        actuator_duty_cycles[22]), .SC(test_se), .CP(clk), .CDN(n10), .Q(
        actuator_duty_cycles[23]) );
  sdcrq1 actuator_duty_cycles_reg_1__6_ ( .D(n103), .SD(
        actuator_duty_cycles[21]), .SC(test_se), .CP(clk), .CDN(n10), .Q(
        actuator_duty_cycles[22]) );
  sdcrq1 actuator_duty_cycles_reg_1__5_ ( .D(n102), .SD(
        actuator_duty_cycles[20]), .SC(test_se), .CP(clk), .CDN(n10), .Q(
        actuator_duty_cycles[21]) );
  sdcrq1 actuator_duty_cycles_reg_1__4_ ( .D(n101), .SD(
        actuator_duty_cycles[19]), .SC(test_se), .CP(clk), .CDN(n10), .Q(
        actuator_duty_cycles[20]) );
  sdcrq1 actuator_duty_cycles_reg_1__3_ ( .D(n100), .SD(
        actuator_duty_cycles[18]), .SC(test_se), .CP(clk), .CDN(n9), .Q(
        actuator_duty_cycles[19]) );
  sdcrq1 actuator_duty_cycles_reg_1__2_ ( .D(n99), .SD(
        actuator_duty_cycles[17]), .SC(test_se), .CP(clk), .CDN(n9), .Q(
        actuator_duty_cycles[18]) );
  sdcrq1 actuator_duty_cycles_reg_1__1_ ( .D(n98), .SD(
        actuator_duty_cycles[16]), .SC(test_se), .CP(clk), .CDN(n9), .Q(
        actuator_duty_cycles[17]) );
  sdcrq1 actuator_duty_cycles_reg_1__0_ ( .D(n97), .SD(
        actuator_duty_cycles[31]), .SC(test_se), .CP(clk), .CDN(n9), .Q(
        actuator_duty_cycles[16]) );
  sdcrq1 actuator_duty_cycles_reg_2__7_ ( .D(n96), .SD(
        actuator_duty_cycles[14]), .SC(test_se), .CP(clk), .CDN(n9), .Q(
        actuator_duty_cycles[15]) );
  sdcrq1 actuator_duty_cycles_reg_2__6_ ( .D(n95), .SD(
        actuator_duty_cycles[13]), .SC(test_se), .CP(clk), .CDN(n9), .Q(
        actuator_duty_cycles[14]) );
  sdcrq1 actuator_duty_cycles_reg_2__5_ ( .D(n94), .SD(
        actuator_duty_cycles[12]), .SC(test_se), .CP(clk), .CDN(n9), .Q(
        actuator_duty_cycles[13]) );
  sdcrq1 actuator_duty_cycles_reg_2__4_ ( .D(n93), .SD(
        actuator_duty_cycles[11]), .SC(test_se), .CP(clk), .CDN(n9), .Q(
        actuator_duty_cycles[12]) );
  sdcrq1 actuator_duty_cycles_reg_2__3_ ( .D(n92), .SD(
        actuator_duty_cycles[10]), .SC(test_se), .CP(clk), .CDN(n9), .Q(
        actuator_duty_cycles[11]) );
  sdcrq1 actuator_duty_cycles_reg_2__2_ ( .D(n91), .SD(actuator_duty_cycles[9]), .SC(test_se), .CP(clk), .CDN(n9), .Q(actuator_duty_cycles[10]) );
  sdcrq1 actuator_duty_cycles_reg_2__1_ ( .D(n90), .SD(actuator_duty_cycles[8]), .SC(test_se), .CP(clk), .CDN(n7), .Q(actuator_duty_cycles[9]) );
  sdcrq1 actuator_duty_cycles_reg_2__0_ ( .D(n89), .SD(
        actuator_duty_cycles[23]), .SC(test_se), .CP(clk), .CDN(n7), .Q(
        actuator_duty_cycles[8]) );
  sdcrq1 bank_reg ( .D(n79), .SD(actuator_duty_cycles[7]), .SC(test_se), .CP(
        clk), .CDN(n11), .Q(test_so) );
  nr02d1 U3 ( .A1(n12), .A2(test_so), .ZN(n1) );
  inv0d0 U5 ( .I(n14), .ZN(n13) );
  inv0d1 U14 ( .I(n13), .ZN(n12) );
  invbd2 U16 ( .I(n2), .ZN(n17) );
  inv0d2 U18 ( .I(n4), .ZN(n16) );
  inv0d0 U20 ( .I(n1), .ZN(n15) );
  inv0d0 U22 ( .I(mode), .ZN(n14) );
  buffd3 U24 ( .I(n44), .Z(n2) );
  nd02d1 U26 ( .A1(n36), .A2(actuator_active_mask_1_), .ZN(n44) );
  inv0d0 U28 ( .I(n3), .ZN(n36) );
  buffd3 U30 ( .I(n5), .Z(n4) );
  nr02d1 U33 ( .A1(n3), .A2(n1), .ZN(n5) );
  buffd3 U35 ( .I(n120), .Z(n7) );
  buffd3 U36 ( .I(n120), .Z(n9) );
  buffd3 U37 ( .I(n120), .Z(n10) );
  buffd1 U39 ( .I(n120), .Z(n11) );
  inv0d0 U40 ( .I(actuator_duty_cycles[16]), .ZN(n25) );
  inv0d0 U41 ( .I(actuator_duty_cycles[17]), .ZN(n24) );
  inv0d0 U43 ( .I(actuator_duty_cycles[18]), .ZN(n23) );
  inv0d0 U44 ( .I(actuator_duty_cycles[19]), .ZN(n22) );
  inv0d0 U45 ( .I(actuator_duty_cycles[20]), .ZN(n21) );
  inv0d0 U47 ( .I(actuator_duty_cycles[21]), .ZN(n20) );
  inv0d0 U48 ( .I(actuator_duty_cycles[22]), .ZN(n19) );
  inv0d0 U49 ( .I(actuator_duty_cycles[23]), .ZN(n18) );
  nd12d1 U51 ( .A1(freeze), .A2(data_valid), .ZN(n3) );
  nd02d1 U52 ( .A1(test_so), .A2(n13), .ZN(actuator_active_mask_1_) );
  inv0d0 U53 ( .I(actuator_duty_cycles[8]), .ZN(n35) );
  inv0d0 U55 ( .I(actuator_duty_cycles[9]), .ZN(n32) );
  inv0d0 U56 ( .I(actuator_duty_cycles[10]), .ZN(n31) );
  inv0d0 U57 ( .I(actuator_duty_cycles[11]), .ZN(n30) );
  inv0d0 U59 ( .I(actuator_duty_cycles[12]), .ZN(n29) );
  inv0d0 U60 ( .I(actuator_duty_cycles[13]), .ZN(n28) );
  inv0d0 U61 ( .I(actuator_duty_cycles[14]), .ZN(n27) );
  inv0d0 U63 ( .I(actuator_duty_cycles[15]), .ZN(n26) );
  inv0d0 U65 ( .I(digital_data[8]), .ZN(n119) );
  inv0d0 U66 ( .I(digital_data[9]), .ZN(n118) );
  inv0d0 U68 ( .I(digital_data[10]), .ZN(n117) );
  inv0d0 U69 ( .I(digital_data[11]), .ZN(n116) );
  inv0d0 U78 ( .I(digital_data[12]), .ZN(n115) );
  inv0d0 U79 ( .I(digital_data[13]), .ZN(n114) );
  inv0d0 U80 ( .I(digital_data[14]), .ZN(n113) );
  inv0d0 U81 ( .I(digital_data[15]), .ZN(n80) );
  inv0d0 U82 ( .I(digital_data[16]), .ZN(n77) );
  inv0d0 U116 ( .I(digital_data[17]), .ZN(n43) );
  inv0d0 U117 ( .I(digital_data[18]), .ZN(n42) );
  inv0d0 U118 ( .I(digital_data[19]), .ZN(n41) );
  inv0d0 U119 ( .I(digital_data[20]), .ZN(n40) );
  inv0d0 U120 ( .I(digital_data[21]), .ZN(n39) );
  inv0d0 U121 ( .I(digital_data[22]), .ZN(n38) );
  inv0d0 U122 ( .I(digital_data[23]), .ZN(n37) );
  inv0d1 U123 ( .I(rst), .ZN(n120) );
endmodule


module controller_PRESCALE_DIV1000_DW01_inc_0_DW01_inc_9 ( A, SUM );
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


module controller_PRESCALE_DIV1000_test_1 ( clk, rst, cfg_wr, lane_sel, f_sel, 
        mode_wr, mode_in, mode_out, freeze, lane_tick_en, test_si, test_so, 
        test_se );
  input [1:0] lane_sel;
  input [1:0] f_sel;
  output [3:0] lane_tick_en;
  input clk, rst, cfg_wr, mode_wr, mode_in, freeze, test_si, test_se;
  output mode_out, test_so;
  wire   N24, N25, N26, N27, N28, N29, N30, N31, N32, N33, N34, N35, N36, N37,
         N38, N39, N40, N41, N42, N43, sel_reg_3_0_, n2, n3, n5, n7, n11, n19,
         n23, n27, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40,
         n41, n42, n43, n53, n55, n57, n59, n61, n73, n74, n75, n76, n77, n78,
         n79, n80, n1, n4, n6, n8, n9, n10, n12, n13, n14, n15, n16, n17, n18,
         n20, n21, n22, n24, n25, n26, n28, n71;
  wire   [9:0] prescale_cnt;
  wire   [3:0] clk_div_cnt;
  wire   [1:0] sel_reg_0;
  wire   [1:0] sel_reg_1;
  wire   [1:0] sel_reg_2;

  aor22d1 U3 ( .A1(n28), .A2(mode_out), .B1(mode_wr), .B2(mode_in), .Z(n53) );
  xr02d1 U5 ( .A1(clk_div_cnt[3]), .A2(n2), .Z(n55) );
  xr02d1 U8 ( .A1(n6), .A2(n3), .Z(n57) );
  xr02d1 U10 ( .A1(clk_div_cnt[1]), .A2(n5), .Z(n59) );
  oaim21d1 U13 ( .B1(n7), .B2(clk_div_cnt[0]), .A(n1), .ZN(n61) );
  oai22d1 U15 ( .A1(n17), .A2(n16), .B1(n11), .B2(n26), .ZN(n73) );
  oai22d1 U16 ( .A1(n17), .A2(n15), .B1(n11), .B2(n25), .ZN(n74) );
  oai22d1 U19 ( .A1(n18), .A2(n14), .B1(n26), .B2(n19), .ZN(n75) );
  oai22d1 U20 ( .A1(n18), .A2(n13), .B1(n25), .B2(n19), .ZN(n76) );
  oai22d1 U24 ( .A1(n20), .A2(n12), .B1(n26), .B2(n23), .ZN(n77) );
  oai22d1 U25 ( .A1(n20), .A2(n10), .B1(n25), .B2(n23), .ZN(n78) );
  oai22d1 U29 ( .A1(n21), .A2(n9), .B1(n26), .B2(n27), .ZN(n79) );
  oai22d1 U31 ( .A1(n21), .A2(n8), .B1(n25), .B2(n27), .ZN(n80) );
  aon211d1 U37 ( .C1(n33), .C2(n9), .B(n34), .A(n8), .ZN(n29) );
  aon211d1 U42 ( .C1(n33), .C2(n12), .B(n34), .A(n10), .ZN(n35) );
  aon211d1 U47 ( .C1(n33), .C2(n14), .B(n34), .A(n13), .ZN(n37) );
  aon211d1 U55 ( .C1(n33), .C2(n16), .B(n34), .A(n15), .ZN(n39) );
  an02d1 U53 ( .A1(n34), .A2(n6), .Z(n32) );
  an02d1 U61 ( .A1(N33), .A2(n7), .Z(N43) );
  an02d1 U62 ( .A1(N32), .A2(n7), .Z(N42) );
  an02d1 U63 ( .A1(N31), .A2(n7), .Z(N41) );
  an02d1 U64 ( .A1(N30), .A2(n7), .Z(N40) );
  an02d1 U65 ( .A1(N29), .A2(n7), .Z(N39) );
  an02d1 U66 ( .A1(N28), .A2(n7), .Z(N38) );
  an02d1 U67 ( .A1(N27), .A2(n7), .Z(N37) );
  an02d1 U68 ( .A1(N26), .A2(n7), .Z(N36) );
  an02d1 U69 ( .A1(N25), .A2(n7), .Z(N35) );
  an02d1 U70 ( .A1(N24), .A2(n7), .Z(N34) );
  an04d1 U72 ( .A1(prescale_cnt[2]), .A2(prescale_cnt[1]), .A3(n43), .A4(
        prescale_cnt[0]), .Z(n42) );
  an03d1 U74 ( .A1(prescale_cnt[6]), .A2(prescale_cnt[5]), .A3(prescale_cnt[7]), .Z(n41) );
  controller_PRESCALE_DIV1000_DW01_inc_0_DW01_inc_9 U6 ( .A(prescale_cnt), 
        .SUM({N33, N32, N31, N30, N29, N28, N27, N26, N25, N24}) );
  sdcrq1 sel_reg_1_reg_1_ ( .D(n76), .SD(sel_reg_1[0]), .SC(test_se), .CP(clk), 
        .CDN(n71), .Q(sel_reg_1[1]) );
  sdcrq1 sel_reg_0_reg_1_ ( .D(n74), .SD(sel_reg_0[0]), .SC(test_se), .CP(clk), 
        .CDN(n71), .Q(sel_reg_0[1]) );
  sdcrq1 sel_reg_3_reg_1_ ( .D(n80), .SD(sel_reg_3_0_), .SC(test_se), .CP(clk), 
        .CDN(n71), .Q(test_so) );
  sdcrq1 sel_reg_2_reg_1_ ( .D(n78), .SD(sel_reg_2[0]), .SC(test_se), .CP(clk), 
        .CDN(n71), .Q(sel_reg_2[1]) );
  sdcrq1 sel_reg_1_reg_0_ ( .D(n75), .SD(sel_reg_0[1]), .SC(test_se), .CP(clk), 
        .CDN(n71), .Q(sel_reg_1[0]) );
  sdcrq1 sel_reg_0_reg_0_ ( .D(n73), .SD(prescale_cnt[9]), .SC(test_se), .CP(
        clk), .CDN(n71), .Q(sel_reg_0[0]) );
  sdcrq1 sel_reg_3_reg_0_ ( .D(n79), .SD(sel_reg_2[1]), .SC(test_se), .CP(clk), 
        .CDN(n71), .Q(sel_reg_3_0_) );
  sdcrq1 sel_reg_2_reg_0_ ( .D(n77), .SD(sel_reg_1[1]), .SC(test_se), .CP(clk), 
        .CDN(n71), .Q(sel_reg_2[0]) );
  sdcrq1 clk_div_cnt_reg_3_ ( .D(n55), .SD(clk_div_cnt[2]), .SC(test_se), .CP(
        clk), .CDN(n71), .Q(clk_div_cnt[3]) );
  sdcrq1 clk_div_cnt_reg_2_ ( .D(n57), .SD(clk_div_cnt[1]), .SC(test_se), .CP(
        clk), .CDN(n71), .Q(clk_div_cnt[2]) );
  sdcrq1 clk_div_cnt_reg_1_ ( .D(n59), .SD(clk_div_cnt[0]), .SC(test_se), .CP(
        clk), .CDN(n71), .Q(clk_div_cnt[1]) );
  sdcrq1 clk_div_cnt_reg_0_ ( .D(n61), .SD(test_si), .SC(test_se), .CP(clk), 
        .CDN(n71), .Q(clk_div_cnt[0]) );
  sdcrq1 prescale_cnt_reg_8_ ( .D(N42), .SD(prescale_cnt[7]), .SC(test_se), 
        .CP(clk), .CDN(n71), .Q(prescale_cnt[8]) );
  sdcrq1 prescale_cnt_reg_9_ ( .D(N43), .SD(prescale_cnt[8]), .SC(test_se), 
        .CP(clk), .CDN(n71), .Q(prescale_cnt[9]) );
  sdcrq1 prescale_cnt_reg_6_ ( .D(N40), .SD(prescale_cnt[5]), .SC(test_se), 
        .CP(clk), .CDN(n71), .Q(prescale_cnt[6]) );
  sdcrq1 prescale_cnt_reg_5_ ( .D(N39), .SD(prescale_cnt[4]), .SC(test_se), 
        .CP(clk), .CDN(n71), .Q(prescale_cnt[5]) );
  sdcrq1 prescale_cnt_reg_7_ ( .D(N41), .SD(prescale_cnt[6]), .SC(test_se), 
        .CP(clk), .CDN(n71), .Q(prescale_cnt[7]) );
  sdcrq1 prescale_cnt_reg_2_ ( .D(N36), .SD(prescale_cnt[1]), .SC(test_se), 
        .CP(clk), .CDN(n71), .Q(prescale_cnt[2]) );
  sdcrq1 prescale_cnt_reg_1_ ( .D(N35), .SD(prescale_cnt[0]), .SC(test_se), 
        .CP(clk), .CDN(n71), .Q(prescale_cnt[1]) );
  sdcrq1 prescale_cnt_reg_0_ ( .D(N34), .SD(mode_out), .SC(test_se), .CP(clk), 
        .CDN(n71), .Q(prescale_cnt[0]) );
  sdcrq1 prescale_cnt_reg_4_ ( .D(N38), .SD(prescale_cnt[3]), .SC(test_se), 
        .CP(clk), .CDN(n71), .Q(prescale_cnt[4]) );
  sdcrq1 prescale_cnt_reg_3_ ( .D(N37), .SD(prescale_cnt[2]), .SC(test_se), 
        .CP(clk), .CDN(n71), .Q(prescale_cnt[3]) );
  sdcrq1 mode_out_reg ( .D(n53), .SD(clk_div_cnt[3]), .SC(test_se), .CP(clk), 
        .CDN(n71), .Q(mode_out) );
  nr02d1 U4 ( .A1(n7), .A2(clk_div_cnt[0]), .ZN(n33) );
  aoi311d2 U7 ( .C1(n29), .C2(n30), .C3(n31), .A(mode_out), .B(freeze), .ZN(
        lane_tick_en[3]) );
  aoi311d2 U9 ( .C1(n35), .C2(n30), .C3(n36), .A(mode_out), .B(freeze), .ZN(
        lane_tick_en[2]) );
  invbd4 U11 ( .I(rst), .ZN(n71) );
  inv0d0 U12 ( .I(lane_sel[1]), .ZN(n22) );
  inv0d0 U14 ( .I(lane_sel[0]), .ZN(n24) );
  inv0d0 U17 ( .I(n33), .ZN(n1) );
  inv0d0 U18 ( .I(n11), .ZN(n17) );
  inv0d0 U21 ( .I(n23), .ZN(n20) );
  inv0d0 U22 ( .I(n19), .ZN(n18) );
  inv0d0 U23 ( .I(n27), .ZN(n21) );
  nd02d1 U26 ( .A1(n32), .A2(n12), .ZN(n36) );
  nd02d1 U27 ( .A1(n32), .A2(n9), .ZN(n31) );
  nr02d1 U28 ( .A1(n1), .A2(clk_div_cnt[1]), .ZN(n34) );
  nd04d2 U30 ( .A1(prescale_cnt[9]), .A2(prescale_cnt[8]), .A3(n41), .A4(n42), 
        .ZN(n7) );
  nr02d1 U32 ( .A1(prescale_cnt[4]), .A2(prescale_cnt[3]), .ZN(n43) );
  nd12d1 U33 ( .A1(clk_div_cnt[3]), .A2(n32), .ZN(n30) );
  aoi31d2 U34 ( .B1(n37), .B2(n30), .B3(n38), .A(freeze), .ZN(lane_tick_en[1])
         );
  nd02d1 U35 ( .A1(n32), .A2(n14), .ZN(n38) );
  aoi31d2 U36 ( .B1(n39), .B2(n30), .B3(n40), .A(freeze), .ZN(lane_tick_en[0])
         );
  nd02d1 U38 ( .A1(n32), .A2(n16), .ZN(n40) );
  inv0d1 U39 ( .I(clk_div_cnt[2]), .ZN(n6) );
  nd03d1 U40 ( .A1(cfg_wr), .A2(n24), .A3(lane_sel[1]), .ZN(n23) );
  nd03d1 U41 ( .A1(cfg_wr), .A2(n22), .A3(lane_sel[0]), .ZN(n19) );
  nd03d1 U43 ( .A1(n24), .A2(n22), .A3(cfg_wr), .ZN(n11) );
  nd03d1 U44 ( .A1(lane_sel[0]), .A2(cfg_wr), .A3(lane_sel[1]), .ZN(n27) );
  inv0d1 U45 ( .I(sel_reg_2[0]), .ZN(n12) );
  inv0d1 U46 ( .I(sel_reg_3_0_), .ZN(n9) );
  inv0d1 U48 ( .I(sel_reg_1[0]), .ZN(n14) );
  inv0d1 U49 ( .I(sel_reg_0[0]), .ZN(n16) );
  inv0d0 U50 ( .I(sel_reg_2[1]), .ZN(n10) );
  inv0d0 U51 ( .I(test_so), .ZN(n8) );
  inv0d1 U52 ( .I(f_sel[0]), .ZN(n26) );
  inv0d1 U54 ( .I(f_sel[1]), .ZN(n25) );
  nr02d1 U56 ( .A1(n4), .A2(n7), .ZN(n5) );
  inv0d0 U57 ( .I(clk_div_cnt[0]), .ZN(n4) );
  nd02d1 U58 ( .A1(clk_div_cnt[1]), .A2(n5), .ZN(n3) );
  nr02d1 U59 ( .A1(n3), .A2(n6), .ZN(n2) );
  inv0d0 U60 ( .I(sel_reg_1[1]), .ZN(n13) );
  inv0d0 U71 ( .I(sel_reg_0[1]), .ZN(n15) );
  inv0d0 U73 ( .I(mode_wr), .ZN(n28) );
endmodule


module addr_counter_WIDTH2_MAX_COUNT3_test_0 ( clk, rst, mode_en, tick_en, 
        sensor_sel, test_si, test_se );
  output [3:0] sensor_sel;
  input clk, rst, mode_en, tick_en, test_si, test_se;
  wire   n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26,
         n1, n2, n8, n10, n11;
  wire   [1:0] cnt;

  oai31d1 U21 ( .B1(n13), .B2(cnt[1]), .B3(cnt[0]), .A(n14), .ZN(n21) );
  aor21d1 U22 ( .B1(sensor_sel[1]), .B2(n15), .A(n16), .Z(n22) );
  oai31d1 U23 ( .B1(n10), .B2(cnt[0]), .B3(n13), .A(n17), .ZN(n23) );
  oai31d1 U24 ( .B1(n10), .B2(n13), .B3(n8), .A(n18), .ZN(n24) );
  aor31d1 U25 ( .B1(n1), .B2(n19), .B3(cnt[1]), .A(n16), .Z(n25) );
  xr02d1 U26 ( .A1(n8), .A2(tick_en), .Z(n20) );
  sdcrq1 cnt_reg_1_ ( .D(n25), .SD(cnt[0]), .SC(test_se), .CP(clk), .CDN(n11), 
        .Q(cnt[1]) );
  sdcrq1 cnt_reg_0_ ( .D(n26), .SD(test_si), .SC(test_se), .CP(clk), .CDN(n11), 
        .Q(cnt[0]) );
  sdcrq1 sensor_sel_reg_1_ ( .D(n22), .SD(sensor_sel[0]), .SC(test_se), .CP(
        clk), .CDN(n11), .Q(sensor_sel[1]) );
  sdcrq1 sensor_sel_reg_3_ ( .D(n24), .SD(sensor_sel[2]), .SC(test_se), .CP(
        clk), .CDN(n11), .Q(sensor_sel[3]) );
  sdcrq1 sensor_sel_reg_2_ ( .D(n23), .SD(sensor_sel[1]), .SC(test_se), .CP(
        clk), .CDN(n11), .Q(sensor_sel[2]) );
  sdcrq1 sensor_sel_reg_0_ ( .D(n21), .SD(cnt[1]), .SC(test_se), .CP(clk), 
        .CDN(n11), .Q(sensor_sel[0]) );
  buffd1 U8 ( .I(mode_en), .Z(n1) );
  inv0d1 U10 ( .I(n1), .ZN(n2) );
  nr02d1 U11 ( .A1(n20), .A2(n2), .ZN(n26) );
  nd02d1 U12 ( .A1(tick_en), .A2(n1), .ZN(n13) );
  nr02d1 U13 ( .A1(n2), .A2(tick_en), .ZN(n15) );
  nd02d1 U14 ( .A1(cnt[0]), .A2(tick_en), .ZN(n19) );
  nr03d1 U15 ( .A1(n2), .A2(cnt[1]), .A3(n19), .ZN(n16) );
  nd02d1 U16 ( .A1(sensor_sel[2]), .A2(n15), .ZN(n17) );
  nd02d1 U17 ( .A1(sensor_sel[3]), .A2(n15), .ZN(n18) );
  nd02d1 U18 ( .A1(sensor_sel[0]), .A2(n15), .ZN(n14) );
  inv0d0 U19 ( .I(cnt[0]), .ZN(n8) );
  inv0d0 U20 ( .I(cnt[1]), .ZN(n10) );
  inv0d1 U27 ( .I(rst), .ZN(n11) );
endmodule


module addr_counter_WIDTH2_MAX_COUNT3_test_1 ( clk, rst, mode_en, tick_en, 
        sensor_sel, test_si, test_se );
  output [3:0] sensor_sel;
  input clk, rst, mode_en, tick_en, test_si, test_se;
  wire   n1, n2, n8, n10, n11, n12, n26, n27, n28, n29, n30, n31, n32, n33,
         n34, n35, n36, n37, n38;
  wire   [1:0] cnt;

  oai31d1 U21 ( .B1(n38), .B2(cnt[1]), .B3(cnt[0]), .A(n37), .ZN(n30) );
  aor21d1 U22 ( .B1(sensor_sel[1]), .B2(n36), .A(n35), .Z(n29) );
  oai31d1 U23 ( .B1(n10), .B2(cnt[0]), .B3(n38), .A(n34), .ZN(n28) );
  oai31d1 U24 ( .B1(n10), .B2(n38), .B3(n8), .A(n33), .ZN(n27) );
  aor31d1 U25 ( .B1(n1), .B2(n32), .B3(cnt[1]), .A(n35), .Z(n26) );
  xr02d1 U26 ( .A1(n8), .A2(tick_en), .Z(n31) );
  sdcrq1 cnt_reg_1_ ( .D(n26), .SD(cnt[0]), .SC(test_se), .CP(clk), .CDN(n11), 
        .Q(cnt[1]) );
  sdcrq1 cnt_reg_0_ ( .D(n12), .SD(test_si), .SC(test_se), .CP(clk), .CDN(n11), 
        .Q(cnt[0]) );
  sdcrq1 sensor_sel_reg_1_ ( .D(n29), .SD(sensor_sel[0]), .SC(test_se), .CP(
        clk), .CDN(n11), .Q(sensor_sel[1]) );
  sdcrq1 sensor_sel_reg_3_ ( .D(n27), .SD(sensor_sel[2]), .SC(test_se), .CP(
        clk), .CDN(n11), .Q(sensor_sel[3]) );
  sdcrq1 sensor_sel_reg_2_ ( .D(n28), .SD(sensor_sel[1]), .SC(test_se), .CP(
        clk), .CDN(n11), .Q(sensor_sel[2]) );
  sdcrq1 sensor_sel_reg_0_ ( .D(n30), .SD(cnt[1]), .SC(test_se), .CP(clk), 
        .CDN(n11), .Q(sensor_sel[0]) );
  buffd1 U8 ( .I(mode_en), .Z(n1) );
  inv0d1 U10 ( .I(n1), .ZN(n2) );
  nr02d1 U11 ( .A1(n31), .A2(n2), .ZN(n12) );
  nd02d1 U12 ( .A1(tick_en), .A2(n1), .ZN(n38) );
  nr02d1 U13 ( .A1(n2), .A2(tick_en), .ZN(n36) );
  nd02d1 U14 ( .A1(cnt[0]), .A2(tick_en), .ZN(n32) );
  nr03d1 U15 ( .A1(n2), .A2(cnt[1]), .A3(n32), .ZN(n35) );
  nd02d1 U16 ( .A1(sensor_sel[2]), .A2(n36), .ZN(n34) );
  nd02d1 U17 ( .A1(sensor_sel[3]), .A2(n36), .ZN(n33) );
  nd02d1 U18 ( .A1(sensor_sel[0]), .A2(n36), .ZN(n37) );
  inv0d0 U19 ( .I(cnt[0]), .ZN(n8) );
  inv0d0 U20 ( .I(cnt[1]), .ZN(n10) );
  inv0d1 U27 ( .I(rst), .ZN(n11) );
endmodule


module addr_counter_WIDTH2_MAX_COUNT3_test_2 ( clk, rst, mode_en, tick_en, 
        sensor_sel, test_si, test_se );
  output [3:0] sensor_sel;
  input clk, rst, mode_en, tick_en, test_si, test_se;
  wire   n1, n2, n8, n10, n11, n12, n26, n27, n28, n29, n30, n31, n32, n33,
         n34, n35, n36, n37, n38;
  wire   [1:0] cnt;

  oai31d1 U21 ( .B1(n38), .B2(cnt[1]), .B3(cnt[0]), .A(n37), .ZN(n30) );
  aor21d1 U22 ( .B1(sensor_sel[1]), .B2(n36), .A(n35), .Z(n29) );
  oai31d1 U23 ( .B1(n10), .B2(cnt[0]), .B3(n38), .A(n34), .ZN(n28) );
  oai31d1 U24 ( .B1(n10), .B2(n38), .B3(n8), .A(n33), .ZN(n27) );
  aor31d1 U25 ( .B1(n1), .B2(n32), .B3(cnt[1]), .A(n35), .Z(n26) );
  xr02d1 U26 ( .A1(n8), .A2(tick_en), .Z(n31) );
  sdcrq1 cnt_reg_1_ ( .D(n26), .SD(cnt[0]), .SC(test_se), .CP(clk), .CDN(n11), 
        .Q(cnt[1]) );
  sdcrq1 cnt_reg_0_ ( .D(n12), .SD(test_si), .SC(test_se), .CP(clk), .CDN(n11), 
        .Q(cnt[0]) );
  sdcrq1 sensor_sel_reg_1_ ( .D(n29), .SD(sensor_sel[0]), .SC(test_se), .CP(
        clk), .CDN(n11), .Q(sensor_sel[1]) );
  sdcrq1 sensor_sel_reg_3_ ( .D(n27), .SD(sensor_sel[2]), .SC(test_se), .CP(
        clk), .CDN(n11), .Q(sensor_sel[3]) );
  sdcrq1 sensor_sel_reg_2_ ( .D(n28), .SD(sensor_sel[1]), .SC(test_se), .CP(
        clk), .CDN(n11), .Q(sensor_sel[2]) );
  sdcrq1 sensor_sel_reg_0_ ( .D(n30), .SD(cnt[1]), .SC(test_se), .CP(clk), 
        .CDN(n11), .Q(sensor_sel[0]) );
  buffd1 U8 ( .I(mode_en), .Z(n1) );
  inv0d1 U10 ( .I(n1), .ZN(n2) );
  nd02d0 U11 ( .A1(tick_en), .A2(n1), .ZN(n38) );
  nr02d1 U12 ( .A1(n31), .A2(n2), .ZN(n12) );
  nr02d1 U13 ( .A1(n2), .A2(tick_en), .ZN(n36) );
  nd02d0 U14 ( .A1(cnt[0]), .A2(tick_en), .ZN(n32) );
  nr03d1 U15 ( .A1(n2), .A2(cnt[1]), .A3(n32), .ZN(n35) );
  nd02d1 U16 ( .A1(sensor_sel[2]), .A2(n36), .ZN(n34) );
  nd02d1 U17 ( .A1(sensor_sel[3]), .A2(n36), .ZN(n33) );
  nd02d1 U18 ( .A1(sensor_sel[0]), .A2(n36), .ZN(n37) );
  inv0d0 U19 ( .I(cnt[0]), .ZN(n8) );
  inv0d0 U20 ( .I(cnt[1]), .ZN(n10) );
  inv0d1 U27 ( .I(rst), .ZN(n11) );
endmodule


module addr_counter_WIDTH2_MAX_COUNT3_test_3 ( clk, rst, mode_en, tick_en, 
        sensor_sel, test_si, test_se );
  output [3:0] sensor_sel;
  input clk, rst, mode_en, tick_en, test_si, test_se;
  wire   n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26,
         n1, n2, n8, n10, n11;
  wire   [1:0] cnt;

  oai31d1 U21 ( .B1(n13), .B2(cnt[1]), .B3(cnt[0]), .A(n14), .ZN(n21) );
  aor21d1 U22 ( .B1(sensor_sel[1]), .B2(n15), .A(n16), .Z(n22) );
  oai31d1 U23 ( .B1(n10), .B2(cnt[0]), .B3(n13), .A(n17), .ZN(n23) );
  oai31d1 U24 ( .B1(n10), .B2(n13), .B3(n8), .A(n18), .ZN(n24) );
  aor31d1 U25 ( .B1(n1), .B2(n19), .B3(cnt[1]), .A(n16), .Z(n25) );
  xr02d1 U26 ( .A1(n8), .A2(tick_en), .Z(n20) );
  sdcrq1 cnt_reg_1_ ( .D(n25), .SD(cnt[0]), .SC(test_se), .CP(clk), .CDN(n11), 
        .Q(cnt[1]) );
  sdcrq1 cnt_reg_0_ ( .D(n26), .SD(test_si), .SC(test_se), .CP(clk), .CDN(n11), 
        .Q(cnt[0]) );
  sdcrq1 sensor_sel_reg_1_ ( .D(n22), .SD(sensor_sel[0]), .SC(test_se), .CP(
        clk), .CDN(n11), .Q(sensor_sel[1]) );
  sdcrq1 sensor_sel_reg_3_ ( .D(n24), .SD(sensor_sel[2]), .SC(test_se), .CP(
        clk), .CDN(n11), .Q(sensor_sel[3]) );
  sdcrq1 sensor_sel_reg_2_ ( .D(n23), .SD(sensor_sel[1]), .SC(test_se), .CP(
        clk), .CDN(n11), .Q(sensor_sel[2]) );
  sdcrq1 sensor_sel_reg_0_ ( .D(n21), .SD(cnt[1]), .SC(test_se), .CP(clk), 
        .CDN(n11), .Q(sensor_sel[0]) );
  buffd1 U8 ( .I(mode_en), .Z(n1) );
  inv0d1 U10 ( .I(n1), .ZN(n2) );
  nd02d0 U11 ( .A1(tick_en), .A2(n1), .ZN(n13) );
  nr02d1 U12 ( .A1(n20), .A2(n2), .ZN(n26) );
  nr02d1 U13 ( .A1(n2), .A2(tick_en), .ZN(n15) );
  nd02d0 U14 ( .A1(cnt[0]), .A2(tick_en), .ZN(n19) );
  nr03d1 U15 ( .A1(n2), .A2(cnt[1]), .A3(n19), .ZN(n16) );
  nd02d1 U16 ( .A1(sensor_sel[2]), .A2(n15), .ZN(n17) );
  nd02d1 U17 ( .A1(sensor_sel[3]), .A2(n15), .ZN(n18) );
  nd02d1 U18 ( .A1(sensor_sel[0]), .A2(n15), .ZN(n14) );
  inv0d0 U19 ( .I(cnt[0]), .ZN(n8) );
  inv0d0 U20 ( .I(cnt[1]), .ZN(n10) );
  inv0d1 U27 ( .I(rst), .ZN(n11) );
endmodule


module addr_counter_WIDTH3_MAX_COUNT7_test_0 ( clk, rst, mode_en, tick_en, 
        sensor_sel, test_si, test_se );
  output [7:0] sensor_sel;
  input clk, rst, mode_en, tick_en, test_si, test_se;
  wire   n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29,
         n30, n31, n32, n33, sll_264_ML_int_3__0_, sll_264_ML_int_3__1_,
         sll_264_ML_int_3__2_, sll_264_ML_int_3__3_, sll_264_ML_int_2__0_,
         sll_264_ML_int_2__1_, n1, n2, n13, n15, n34, n35, n36, n37, n38, n39,
         n40, n41;
  wire   [2:0] cnt;

  nr02d2 U16 ( .A1(n36), .A2(n17), .ZN(n16) );
  aor22d1 U24 ( .A1(sensor_sel[0]), .A2(n16), .B1(sll_264_ML_int_3__0_), .B2(
        n17), .Z(n23) );
  aor22d1 U25 ( .A1(sensor_sel[1]), .A2(n16), .B1(sll_264_ML_int_3__1_), .B2(
        n17), .Z(n24) );
  aor22d1 U26 ( .A1(sensor_sel[2]), .A2(n16), .B1(sll_264_ML_int_3__2_), .B2(
        n17), .Z(n25) );
  aor22d1 U27 ( .A1(sensor_sel[3]), .A2(n16), .B1(sll_264_ML_int_3__3_), .B2(
        n17), .Z(n26) );
  aor22d1 U28 ( .A1(sensor_sel[4]), .A2(n16), .B1(n1), .B2(n17), .Z(n27) );
  aor22d1 U29 ( .A1(sensor_sel[5]), .A2(n16), .B1(n2), .B2(n17), .Z(n28) );
  aor22d1 U30 ( .A1(sensor_sel[6]), .A2(n16), .B1(n13), .B2(n17), .Z(n29) );
  aor22d1 U31 ( .A1(sensor_sel[7]), .A2(n16), .B1(n15), .B2(n17), .Z(n30) );
  xr02d1 U32 ( .A1(n19), .A2(cnt[2]), .Z(n18) );
  xr02d1 U33 ( .A1(n21), .A2(cnt[1]), .Z(n20) );
  xn02d1 U34 ( .A1(cnt[0]), .A2(tick_en), .ZN(n22) );
  sdcrq1 cnt_reg_2_ ( .D(n31), .SD(cnt[1]), .SC(test_se), .CP(clk), .CDN(n41), 
        .Q(cnt[2]) );
  sdcrq1 cnt_reg_1_ ( .D(n32), .SD(cnt[0]), .SC(test_se), .CP(clk), .CDN(n41), 
        .Q(cnt[1]) );
  sdcrq1 cnt_reg_0_ ( .D(n33), .SD(test_si), .SC(test_se), .CP(clk), .CDN(n41), 
        .Q(cnt[0]) );
  sdcrq1 sensor_sel_reg_7_ ( .D(n30), .SD(sensor_sel[6]), .SC(test_se), .CP(
        clk), .CDN(n41), .Q(sensor_sel[7]) );
  sdcrq1 sensor_sel_reg_6_ ( .D(n29), .SD(sensor_sel[5]), .SC(test_se), .CP(
        clk), .CDN(n41), .Q(sensor_sel[6]) );
  sdcrq1 sensor_sel_reg_5_ ( .D(n28), .SD(sensor_sel[4]), .SC(test_se), .CP(
        clk), .CDN(n41), .Q(sensor_sel[5]) );
  sdcrq1 sensor_sel_reg_4_ ( .D(n27), .SD(sensor_sel[3]), .SC(test_se), .CP(
        clk), .CDN(n41), .Q(sensor_sel[4]) );
  sdcrq1 sensor_sel_reg_3_ ( .D(n26), .SD(sensor_sel[2]), .SC(test_se), .CP(
        clk), .CDN(n41), .Q(sensor_sel[3]) );
  sdcrq1 sensor_sel_reg_2_ ( .D(n25), .SD(sensor_sel[1]), .SC(test_se), .CP(
        clk), .CDN(n41), .Q(sensor_sel[2]) );
  sdcrq1 sensor_sel_reg_1_ ( .D(n24), .SD(sensor_sel[0]), .SC(test_se), .CP(
        clk), .CDN(n41), .Q(sensor_sel[1]) );
  sdcrq1 sensor_sel_reg_0_ ( .D(n23), .SD(cnt[2]), .SC(test_se), .CP(clk), 
        .CDN(n41), .Q(sensor_sel[0]) );
  inv0d0 U6 ( .I(n38), .ZN(n37) );
  inv0d1 U14 ( .I(n37), .ZN(n36) );
  inv0d0 U17 ( .I(mode_en), .ZN(n38) );
  an02d2 U18 ( .A1(tick_en), .A2(n37), .Z(n17) );
  an02d1 U19 ( .A1(cnt[2]), .A2(sll_264_ML_int_2__0_), .Z(n1) );
  an02d1 U20 ( .A1(cnt[2]), .A2(sll_264_ML_int_2__1_), .Z(n2) );
  an02d1 U21 ( .A1(cnt[2]), .A2(n34), .Z(n13) );
  an02d1 U22 ( .A1(cnt[2]), .A2(n35), .Z(n15) );
  nr02d1 U23 ( .A1(n18), .A2(n36), .ZN(n31) );
  nd03d1 U35 ( .A1(cnt[0]), .A2(tick_en), .A3(cnt[1]), .ZN(n19) );
  nr02d1 U36 ( .A1(n22), .A2(n36), .ZN(n33) );
  nr02d1 U37 ( .A1(n20), .A2(n36), .ZN(n32) );
  nd02d1 U38 ( .A1(cnt[0]), .A2(tick_en), .ZN(n21) );
  inv0d0 U39 ( .I(cnt[0]), .ZN(n39) );
  an02d1 U40 ( .A1(cnt[1]), .A2(n39), .Z(n34) );
  nr02d1 U41 ( .A1(n39), .A2(cnt[1]), .ZN(sll_264_ML_int_2__1_) );
  an02d1 U42 ( .A1(cnt[1]), .A2(cnt[0]), .Z(n35) );
  nr02d1 U43 ( .A1(cnt[0]), .A2(cnt[1]), .ZN(sll_264_ML_int_2__0_) );
  inv0d1 U44 ( .I(cnt[2]), .ZN(n40) );
  inv0d2 U45 ( .I(rst), .ZN(n41) );
  an02d1 U46 ( .A1(n40), .A2(sll_264_ML_int_2__0_), .Z(sll_264_ML_int_3__0_)
         );
  an02d1 U47 ( .A1(n40), .A2(sll_264_ML_int_2__1_), .Z(sll_264_ML_int_3__1_)
         );
  an02d1 U48 ( .A1(n34), .A2(n40), .Z(sll_264_ML_int_3__2_) );
  an02d1 U49 ( .A1(n35), .A2(n40), .Z(sll_264_ML_int_3__3_) );
endmodule


module addr_counter_WIDTH3_MAX_COUNT7_test_1 ( clk, rst, mode_en, tick_en, 
        sensor_sel, test_si, test_se );
  output [7:0] sensor_sel;
  input clk, rst, mode_en, tick_en, test_si, test_se;
  wire   n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29,
         n30, n31, n32, n33, U6_ML_int_3__0_, U6_ML_int_3__1_, U6_ML_int_3__2_,
         U6_ML_int_3__3_, U6_ML_int_2__0_, U6_ML_int_2__1_, n1, n2, n13, n15,
         n34, n35, n36, n37, n38, n39, n40, n41;
  wire   [2:0] cnt;

  nr02d2 U17 ( .A1(n36), .A2(n17), .ZN(n16) );
  aor22d1 U25 ( .A1(sensor_sel[0]), .A2(n16), .B1(U6_ML_int_3__0_), .B2(n17), 
        .Z(n23) );
  aor22d1 U26 ( .A1(sensor_sel[1]), .A2(n16), .B1(U6_ML_int_3__1_), .B2(n17), 
        .Z(n24) );
  aor22d1 U27 ( .A1(sensor_sel[2]), .A2(n16), .B1(U6_ML_int_3__2_), .B2(n17), 
        .Z(n25) );
  aor22d1 U28 ( .A1(sensor_sel[3]), .A2(n16), .B1(U6_ML_int_3__3_), .B2(n17), 
        .Z(n26) );
  aor22d1 U29 ( .A1(sensor_sel[4]), .A2(n16), .B1(n1), .B2(n17), .Z(n27) );
  aor22d1 U30 ( .A1(sensor_sel[5]), .A2(n16), .B1(n2), .B2(n17), .Z(n28) );
  aor22d1 U31 ( .A1(sensor_sel[6]), .A2(n16), .B1(n13), .B2(n17), .Z(n29) );
  aor22d1 U32 ( .A1(sensor_sel[7]), .A2(n16), .B1(n15), .B2(n17), .Z(n30) );
  xr02d1 U33 ( .A1(n19), .A2(cnt[2]), .Z(n18) );
  xr02d1 U34 ( .A1(n21), .A2(cnt[1]), .Z(n20) );
  xn02d1 U35 ( .A1(cnt[0]), .A2(tick_en), .ZN(n22) );
  sdcrq1 cnt_reg_2_ ( .D(n31), .SD(cnt[1]), .SC(test_se), .CP(clk), .CDN(n41), 
        .Q(cnt[2]) );
  sdcrq1 cnt_reg_1_ ( .D(n32), .SD(cnt[0]), .SC(test_se), .CP(clk), .CDN(n41), 
        .Q(cnt[1]) );
  sdcrq1 cnt_reg_0_ ( .D(n33), .SD(test_si), .SC(test_se), .CP(clk), .CDN(n41), 
        .Q(cnt[0]) );
  sdcrq1 sensor_sel_reg_7_ ( .D(n30), .SD(sensor_sel[6]), .SC(test_se), .CP(
        clk), .CDN(n41), .Q(sensor_sel[7]) );
  sdcrq1 sensor_sel_reg_6_ ( .D(n29), .SD(sensor_sel[5]), .SC(test_se), .CP(
        clk), .CDN(n41), .Q(sensor_sel[6]) );
  sdcrq1 sensor_sel_reg_5_ ( .D(n28), .SD(sensor_sel[4]), .SC(test_se), .CP(
        clk), .CDN(n41), .Q(sensor_sel[5]) );
  sdcrq1 sensor_sel_reg_4_ ( .D(n27), .SD(sensor_sel[3]), .SC(test_se), .CP(
        clk), .CDN(n41), .Q(sensor_sel[4]) );
  sdcrq1 sensor_sel_reg_3_ ( .D(n26), .SD(sensor_sel[2]), .SC(test_se), .CP(
        clk), .CDN(n41), .Q(sensor_sel[3]) );
  sdcrq1 sensor_sel_reg_2_ ( .D(n25), .SD(sensor_sel[1]), .SC(test_se), .CP(
        clk), .CDN(n41), .Q(sensor_sel[2]) );
  sdcrq1 sensor_sel_reg_1_ ( .D(n24), .SD(sensor_sel[0]), .SC(test_se), .CP(
        clk), .CDN(n41), .Q(sensor_sel[1]) );
  sdcrq1 sensor_sel_reg_0_ ( .D(n23), .SD(cnt[2]), .SC(test_se), .CP(clk), 
        .CDN(n41), .Q(sensor_sel[0]) );
  inv0d0 U6 ( .I(n38), .ZN(n37) );
  inv0d1 U7 ( .I(n37), .ZN(n36) );
  inv0d0 U15 ( .I(mode_en), .ZN(n38) );
  an02d2 U18 ( .A1(tick_en), .A2(n37), .Z(n17) );
  an02d1 U19 ( .A1(cnt[2]), .A2(U6_ML_int_2__0_), .Z(n1) );
  an02d1 U20 ( .A1(cnt[2]), .A2(U6_ML_int_2__1_), .Z(n2) );
  an02d1 U21 ( .A1(cnt[2]), .A2(n34), .Z(n13) );
  an02d1 U22 ( .A1(cnt[2]), .A2(n35), .Z(n15) );
  nr02d1 U23 ( .A1(n18), .A2(n36), .ZN(n31) );
  nd03d1 U24 ( .A1(cnt[0]), .A2(tick_en), .A3(cnt[1]), .ZN(n19) );
  nr02d1 U36 ( .A1(n22), .A2(n36), .ZN(n33) );
  nr02d1 U37 ( .A1(n20), .A2(n36), .ZN(n32) );
  nd02d1 U38 ( .A1(cnt[0]), .A2(tick_en), .ZN(n21) );
  inv0d0 U39 ( .I(cnt[0]), .ZN(n39) );
  an02d1 U40 ( .A1(cnt[1]), .A2(n39), .Z(n34) );
  nr02d1 U41 ( .A1(n39), .A2(cnt[1]), .ZN(U6_ML_int_2__1_) );
  an02d1 U42 ( .A1(cnt[1]), .A2(cnt[0]), .Z(n35) );
  nr02d1 U43 ( .A1(cnt[0]), .A2(cnt[1]), .ZN(U6_ML_int_2__0_) );
  inv0d1 U44 ( .I(cnt[2]), .ZN(n40) );
  inv0d2 U45 ( .I(rst), .ZN(n41) );
  an02d1 U46 ( .A1(n40), .A2(U6_ML_int_2__0_), .Z(U6_ML_int_3__0_) );
  an02d1 U47 ( .A1(n40), .A2(U6_ML_int_2__1_), .Z(U6_ML_int_3__1_) );
  an02d1 U48 ( .A1(n34), .A2(n40), .Z(U6_ML_int_3__2_) );
  an02d1 U49 ( .A1(n35), .A2(n40), .Z(U6_ML_int_3__3_) );
endmodule


module reconfigurable_sensor_system_16_test_1 ( clk, rst, mode, lane_tick_en, 
        sensor_sel, test_si, test_so, test_se );
  input [3:0] lane_tick_en;
  output [15:0] sensor_sel;
  input clk, rst, mode, test_si, test_se;
  output test_so;
  wire   G1_1__sel_local_6_, G1_1__sel_local_5_, G1_1__sel_local_4_,
         G1_1__sel_local_3_, G1_1__sel_local_2_, G1_1__sel_local_1_,
         G1_1__sel_local_0_, n1, n2, n3, n4;
  wire   [3:0] G0_0__sel_local;
  wire   [3:0] G0_1__sel_local;
  wire   [3:0] G0_2__sel_local;
  wire   [3:0] G0_3__sel_local;
  wire   [7:0] G1_0__sel_local;

  aor22d1 U2 ( .A1(G1_0__sel_local[3]), .A2(n3), .B1(G0_2__sel_local[1]), .B2(
        n1), .Z(sensor_sel[9]) );
  aor22d1 U3 ( .A1(G1_0__sel_local[1]), .A2(n3), .B1(G0_2__sel_local[0]), .B2(
        n1), .Z(sensor_sel[8]) );
  aor22d1 U4 ( .A1(G1_1__sel_local_6_), .A2(n3), .B1(G0_1__sel_local[3]), .B2(
        n1), .Z(sensor_sel[7]) );
  aor22d1 U5 ( .A1(G1_1__sel_local_4_), .A2(n3), .B1(G0_1__sel_local[2]), .B2(
        n1), .Z(sensor_sel[6]) );
  aor22d1 U6 ( .A1(G1_1__sel_local_2_), .A2(n3), .B1(G0_1__sel_local[1]), .B2(
        n1), .Z(sensor_sel[5]) );
  aor22d1 U7 ( .A1(G1_1__sel_local_0_), .A2(n3), .B1(G0_1__sel_local[0]), .B2(
        n1), .Z(sensor_sel[4]) );
  aor22d1 U8 ( .A1(G1_0__sel_local[6]), .A2(n3), .B1(G0_0__sel_local[3]), .B2(
        n1), .Z(sensor_sel[3]) );
  aor22d1 U9 ( .A1(G1_0__sel_local[4]), .A2(n3), .B1(G0_0__sel_local[2]), .B2(
        n1), .Z(sensor_sel[2]) );
  aor22d1 U10 ( .A1(G1_0__sel_local[2]), .A2(n4), .B1(G0_0__sel_local[1]), 
        .B2(n1), .Z(sensor_sel[1]) );
  aor22d1 U11 ( .A1(test_so), .A2(n4), .B1(G0_3__sel_local[3]), .B2(n1), .Z(
        sensor_sel[15]) );
  aor22d1 U12 ( .A1(G1_1__sel_local_5_), .A2(n4), .B1(G0_3__sel_local[2]), 
        .B2(n1), .Z(sensor_sel[14]) );
  aor22d1 U13 ( .A1(G1_1__sel_local_3_), .A2(n4), .B1(G0_3__sel_local[1]), 
        .B2(n1), .Z(sensor_sel[13]) );
  aor22d1 U14 ( .A1(G1_1__sel_local_1_), .A2(n4), .B1(G0_3__sel_local[0]), 
        .B2(n1), .Z(sensor_sel[12]) );
  aor22d1 U15 ( .A1(G1_0__sel_local[7]), .A2(n4), .B1(G0_2__sel_local[3]), 
        .B2(n1), .Z(sensor_sel[11]) );
  aor22d1 U16 ( .A1(G1_0__sel_local[5]), .A2(n4), .B1(G0_2__sel_local[2]), 
        .B2(n1), .Z(sensor_sel[10]) );
  aor22d1 U17 ( .A1(G1_0__sel_local[0]), .A2(n4), .B1(G0_0__sel_local[0]), 
        .B2(n1), .Z(sensor_sel[0]) );
  addr_counter_WIDTH2_MAX_COUNT3_test_0 G0_0__U0 ( .clk(clk), .rst(rst), 
        .mode_en(n1), .tick_en(lane_tick_en[0]), .sensor_sel(G0_0__sel_local), 
        .test_si(test_si), .test_se(test_se) );
  addr_counter_WIDTH2_MAX_COUNT3_test_1 G0_1__U0 ( .clk(clk), .rst(rst), 
        .mode_en(n1), .tick_en(lane_tick_en[1]), .sensor_sel(G0_1__sel_local), 
        .test_si(G0_0__sel_local[3]), .test_se(test_se) );
  addr_counter_WIDTH2_MAX_COUNT3_test_2 G0_2__U0 ( .clk(clk), .rst(rst), 
        .mode_en(n1), .tick_en(lane_tick_en[2]), .sensor_sel(G0_2__sel_local), 
        .test_si(G0_1__sel_local[3]), .test_se(test_se) );
  addr_counter_WIDTH2_MAX_COUNT3_test_3 G0_3__U0 ( .clk(clk), .rst(rst), 
        .mode_en(n1), .tick_en(lane_tick_en[3]), .sensor_sel(G0_3__sel_local), 
        .test_si(G0_2__sel_local[3]), .test_se(test_se) );
  addr_counter_WIDTH3_MAX_COUNT7_test_0 G1_0__U1 ( .clk(clk), .rst(rst), 
        .mode_en(n3), .tick_en(lane_tick_en[0]), .sensor_sel(G1_0__sel_local), 
        .test_si(G0_3__sel_local[3]), .test_se(test_se) );
  addr_counter_WIDTH3_MAX_COUNT7_test_1 G1_1__U1 ( .clk(clk), .rst(rst), 
        .mode_en(n2), .tick_en(lane_tick_en[1]), .sensor_sel({test_so, 
        G1_1__sel_local_6_, G1_1__sel_local_5_, G1_1__sel_local_4_, 
        G1_1__sel_local_3_, G1_1__sel_local_2_, G1_1__sel_local_1_, 
        G1_1__sel_local_0_}), .test_si(G1_0__sel_local[7]), .test_se(test_se)
         );
  invbd2 U1 ( .I(n2), .ZN(n1) );
  buffd1 U18 ( .I(mode), .Z(n2) );
  buffd3 U19 ( .I(mode), .Z(n3) );
  buffd1 U20 ( .I(mode), .Z(n4) );
endmodule


module asic ( clk, rst, cfg_wr, lane_sel, f_sel, mode_wr, mode_in, data_valid, 
        digital_data, freeze, sensor_sel, pwm_out, test_se, test_si, test_so, 
        test_mode );
  input [1:0] lane_sel;
  input [1:0] f_sel;
  input [31:0] digital_data;
  output [15:0] sensor_sel;
  output [3:0] pwm_out;
  input clk, rst, cfg_wr, mode_wr, mode_in, data_valid, freeze, test_se,
         test_si, test_mode;
  output test_so;
  wire   rst_clk_sync1, mode_out_w, n4, n5, n6, n9, n10, n11, n14, n15, n16;
  wire   [3:0] lane_tick_en_w;

  sdprb1 rst_clk_sync1_reg ( .D(1'b0), .SD(test_si), .SC(test_se), .CP(clk), 
        .SDN(n6), .Q(rst_clk_sync1), .QN(n11) );
  controller_PRESCALE_DIV1000_test_1 u_ctrl ( .clk(clk), .rst(n14), .cfg_wr(
        cfg_wr), .lane_sel(lane_sel), .f_sel(f_sel), .mode_wr(mode_wr), 
        .mode_in(mode_in), .mode_out(mode_out_w), .freeze(freeze), 
        .lane_tick_en(lane_tick_en_w), .test_si(n10), .test_so(n9), .test_se(
        test_se) );
  reconfigurable_sensor_system_16_test_1 u_sensor ( .clk(clk), .rst(n14), 
        .mode(n4), .lane_tick_en(lane_tick_en_w), .sensor_sel(sensor_sel), 
        .test_si(n9), .test_so(test_so), .test_se(test_se) );
  reconfigurable_signal_fixed_actuators_test_1 u_actuators ( .clk(clk), .rst(
        n16), .mode(n4), .data_valid(data_valid), .digital_data(digital_data), 
        .freeze(freeze), .pwm_out(pwm_out), .test_si(n15), .test_so(n10), 
        .test_se(test_se) );
  sdprb4 rst_clk_sync2_reg ( .D(rst_clk_sync1), .SD(n11), .SC(test_se), .CP(
        clk), .SDN(n6), .Q(n15) );
  inv0d1 U6 ( .I(n5), .ZN(n4) );
  inv0d0 U7 ( .I(mode_out_w), .ZN(n5) );
  inv0d1 U8 ( .I(rst), .ZN(n6) );
  mx02d2 U9 ( .I0(n15), .I1(rst), .S(test_mode), .Z(n14) );
  buffd1 U10 ( .I(n14), .Z(n16) );
endmodule

