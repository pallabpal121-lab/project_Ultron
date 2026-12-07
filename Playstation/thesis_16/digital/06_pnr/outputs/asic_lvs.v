// IC Compiler II Version W-2024.09-SP1 Verilog Writer
// Generated on 12/7/2026 at 14:37:28
// Library Name: asic.nlib
// Block Name: asic
// User Label: 
// Write Command: write_verilog (filler cells excluded)
module actuator_pwm_gen_0_DW01_inc_0_DW01_inc_5 ( A , SUM , VDD , VSS ) ;
input  [7:0] A ;
output [7:0] SUM ;
input  VDD ;
input  VSS ;

wire [6:2] carry ;
supply1 VDD ;
supply0 VSS ;
wire tmp_net3 ;

ah01d0 U1_1_5 ( .A ( A[5] ) , .B ( carry[5] ) , .CO ( carry[6] ) , 
    .S ( SUM[5] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
ah01d0 U1_1_4 ( .A ( A[4] ) , .B ( carry[4] ) , .CO ( carry[5] ) , 
    .S ( SUM[4] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
ah01d0 U1_1_3 ( .A ( A[3] ) , .B ( carry[3] ) , .CO ( carry[4] ) , 
    .S ( SUM[3] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
ah01d0 U1_1_2 ( .A ( A[2] ) , .B ( carry[2] ) , .CO ( carry[3] ) , 
    .S ( SUM[2] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
ah01d0 U1_1_1 ( .A ( A[1] ) , .B ( A[0] ) , .CO ( carry[2] ) , .S ( SUM[1] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U1 ( .I ( A[0] ) , .ZN ( SUM[0] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoim22d1 ctmTdsLR_1_27 ( .A1 ( A[6] ) , .A2 ( carry[6] ) , .B1 ( A[6] ) , 
    .B2 ( carry[6] ) , .Z ( SUM[6] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d1 ctmTdsLR_2_28 ( .A1 ( carry[6] ) , .A2 ( A[6] ) , .ZN ( tmp_net3 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
oaim22d1 ctmTdsLR_3_29 ( .A1 ( A[7] ) , .A2 ( tmp_net3 ) , .B1 ( A[7] ) , 
    .B2 ( tmp_net3 ) , .ZN ( SUM[7] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


module actuator_pwm_gen_test_3 ( clk , rst , duty_cycle_in , freeze , active , 
    pwm_out , test_si , test_so , test_se , VDD , VSS , dftopt19 , 
    \pwm_counter[1] , dftopt21 , \pwm_counter[0] , \pwm_counter[2] , 
    dftopt27 , \pwm_duty[4] , HFSNET_0 , HFSNET_1 , HFSNET_2 , HFSNET_3 , 
    \pwm_duty[2] , dftopt1 , dftopt42 , \pwm_counter[6] , dftopt46 , 
    \pwm_duty[7] , dftopt49 , \pwm_duty[6] , dftopt6 , dftopt7 ) ;
input  clk ;
input  rst ;
input  [7:0] duty_cycle_in ;
input  freeze ;
input  active ;
output pwm_out ;
input  test_si ;
output test_so ;
input  test_se ;
input  VDD ;
input  VSS ;
input  dftopt19 ;
output \pwm_counter[1] ;
input  dftopt21 ;
output \pwm_counter[0] ;
output \pwm_counter[2] ;
input  dftopt27 ;
output \pwm_duty[4] ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;
input  HFSNET_3 ;
output \pwm_duty[2] ;
input  dftopt1 ;
input  dftopt42 ;
output \pwm_counter[6] ;
input  dftopt46 ;
output \pwm_duty[7] ;
input  dftopt49 ;
output \pwm_duty[6] ;
input  dftopt6 ;
output dftopt7 ;

wire test_so_gOb4 ;
wire N6 ;
wire N7 ;
wire N8 ;
wire N9 ;
wire N10 ;
wire N11 ;
wire N12 ;
wire N13 ;
wire N15 ;
wire n4 ;
wire n6 ;
wire n21 ;
wire n23 ;
wire n25 ;
wire n27 ;
wire n29 ;
wire n31 ;
wire n33 ;
wire n36 ;
wire n37 ;
wire n38 ;
wire n39 ;
wire n40 ;
wire n41 ;
wire n42 ;
wire n43 ;
wire n44 ;
wire tmp_net10 ;
wire n5 ;
wire n7 ;
wire n8 ;
wire n9 ;
wire n10 ;
wire n34 ;
wire n45 ;
wire n46 ;
wire n47 ;
wire n48 ;
wire n49 ;
wire n50 ;
wire n51 ;
wire n52 ;
wire n53 ;
wire n54 ;
wire n55 ;
wire n56 ;
wire n57 ;
wire n58 ;
wire n59 ;
wire n60 ;
wire [7:3] pwm_counter ;
wire \_gOb39_pwm_counter[6] ;
wire \_gOb23_pwm_counter[1] ;
wire \_gOb59_pwm_duty[6] ;
wire [5:0] pwm_duty ;
wire \_gOb30_pwm_duty[4] ;
supply1 VDD ;
supply0 VSS ;
wire tmp_net31 ;
wire tmp_net32 ;
wire tmp_net33 ;

assign pwm_counter[6] = \pwm_counter[6] ;
assign pwm_duty[4] = \pwm_duty[4] ;
assign pwm_duty[2] = \pwm_duty[2] ;

aor22d1 U4 ( .A1 ( n4 ) , .A2 ( pwm_counter[7] ) , .B1 ( N13 ) , .B2 ( n60 ) , 
    .Z ( n21 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U8 ( .A1 ( n4 ) , .A2 ( \_gOb39_pwm_counter[6] ) , .B1 ( N12 ) , 
    .B2 ( n60 ) , .Z ( n23 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U9 ( .A1 ( n4 ) , .A2 ( pwm_counter[5] ) , .B1 ( N11 ) , .B2 ( n60 ) , 
    .Z ( n25 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U10 ( .A1 ( n4 ) , .A2 ( pwm_counter[4] ) , .B1 ( N10 ) , 
    .B2 ( n60 ) , .Z ( n27 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U11 ( .A1 ( n4 ) , .A2 ( pwm_counter[3] ) , .B1 ( N9 ) , .B2 ( n60 ) , 
    .Z ( n29 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U12 ( .A1 ( n4 ) , .A2 ( \pwm_counter[2] ) , .B1 ( N8 ) , 
    .B2 ( n60 ) , .Z ( n31 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U13 ( .A1 ( n4 ) , .A2 ( \_gOb23_pwm_counter[1] ) , .B1 ( N7 ) , 
    .B2 ( n60 ) , .Z ( n33 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U15 ( .A1 ( n4 ) , .A2 ( dftopt7 ) , .B1 ( N6 ) , .B2 ( n60 ) , 
    .Z ( n36 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U16 ( .A1 ( pwm_duty[1] ) , .A2 ( n59 ) , .B1 ( duty_cycle_in[1] ) , 
    .B2 ( n6 ) , .Z ( n37 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U17 ( .A1 ( \pwm_duty[2] ) , .A2 ( n59 ) , .B1 ( duty_cycle_in[2] ) , 
    .B2 ( n6 ) , .Z ( n38 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U18 ( .A1 ( pwm_duty[3] ) , .A2 ( n59 ) , .B1 ( duty_cycle_in[3] ) , 
    .B2 ( n6 ) , .Z ( n39 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U19 ( .A1 ( \_gOb30_pwm_duty[4] ) , .A2 ( n59 ) , 
    .B1 ( duty_cycle_in[4] ) , .B2 ( n6 ) , .Z ( n40 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
aor22d1 U20 ( .A1 ( pwm_duty[5] ) , .A2 ( n59 ) , .B1 ( duty_cycle_in[5] ) , 
    .B2 ( n6 ) , .Z ( n41 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U21 ( .A1 ( \_gOb59_pwm_duty[6] ) , .A2 ( n59 ) , 
    .B1 ( duty_cycle_in[6] ) , .B2 ( n6 ) , .Z ( n42 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
aor22d1 U22 ( .A1 ( \pwm_duty[7] ) , .A2 ( n59 ) , .B1 ( duty_cycle_in[7] ) , 
    .B2 ( n6 ) , .Z ( n43 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U23 ( .A1 ( pwm_duty[0] ) , .A2 ( n59 ) , .B1 ( duty_cycle_in[0] ) , 
    .B2 ( n6 ) , .Z ( n44 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
an02d1 U3 ( .A1 ( test_so_gOb4 ) , .A2 ( n60 ) , .Z ( pwm_out ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
nr04d0 ctmTdsLR_1_89 ( .A1 ( pwm_counter[5] ) , 
    .A2 ( \_gOb23_pwm_counter[1] ) , .A3 ( pwm_counter[7] ) , 
    .A4 ( \_gOb39_pwm_counter[6] ) , .ZN ( tmp_net31 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
actuator_pwm_gen_0_DW01_inc_0_DW01_inc_5 U5 (
    .A ( { pwm_counter[7] , \_gOb39_pwm_counter[6] , pwm_counter[5] , 
        pwm_counter[4] , pwm_counter[3] , \pwm_counter[2] , 
        \_gOb23_pwm_counter[1] , dftopt7 } ) ,
    .SUM ( { N13 , N12 , N11 , N10 , N9 , N8 , N7 , N6 } ) ,
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_7_ ( .D ( n43 ) , .SD ( pwm_duty[1] ) , .SC ( HFSNET_3 ) , 
    .CP ( clk ) , .CDN ( HFSNET_1 ) , .Q ( \pwm_duty[7] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_6_ ( .D ( n42 ) , .SD ( pwm_duty[3] ) , .SC ( HFSNET_3 ) , 
    .CP ( clk ) , .CDN ( HFSNET_1 ) , .Q ( \_gOb59_pwm_duty[6] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_5_ ( .D ( n41 ) , .SD ( duty_cycle_in[3] ) , 
    .SC ( HFSNET_3 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , .Q ( pwm_duty[5] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_4_ ( .D ( n40 ) , .SD ( pwm_duty[5] ) , .SC ( HFSNET_3 ) , 
    .CP ( clk ) , .CDN ( HFSNET_1 ) , .Q ( \_gOb30_pwm_duty[4] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_3_ ( .D ( n39 ) , .SD ( \_gOb30_pwm_duty[4] ) , 
    .SC ( HFSNET_3 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , .Q ( pwm_duty[3] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_1_ ( .D ( n37 ) , .SD ( pwm_duty[0] ) , .SC ( HFSNET_3 ) , 
    .CP ( clk ) , .CDN ( HFSNET_1 ) , .Q ( pwm_duty[1] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_2_ ( .D ( n38 ) , .SD ( duty_cycle_in[7] ) , 
    .SC ( HFSNET_3 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , .Q ( \pwm_duty[2] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_5_ ( .D ( n25 ) , .SD ( \_gOb59_pwm_duty[6] ) , 
    .SC ( HFSNET_3 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( pwm_counter[5] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_7_ ( .D ( n21 ) , .SD ( test_so_gOb4 ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_counter[7] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_6_ ( .D ( n23 ) , .SD ( pwm_counter[7] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( \_gOb39_pwm_counter[6] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_4_ ( .D ( n27 ) , .SD ( pwm_counter[5] ) , 
    .SC ( HFSNET_3 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( pwm_counter[4] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_0_ ( .D ( n44 ) , .SD ( duty_cycle_in[1] ) , 
    .SC ( HFSNET_3 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , .Q ( pwm_duty[0] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_out_reg_reg ( .D ( N15 ) , .SD ( pwm_counter[4] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , .Q ( test_so_gOb4 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_3_ ( .D ( n29 ) , .SD ( \_gOb39_pwm_counter[6] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_counter[3] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_2_ ( .D ( n31 ) , .SD ( pwm_counter[3] ) , 
    .SC ( HFSNET_2 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( \pwm_counter[2] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_1_ ( .D ( n33 ) , .SD ( dftopt6 ) , .SC ( HFSNET_2 ) , 
    .CP ( clk ) , .CDN ( rst ) , .Q ( \_gOb23_pwm_counter[1] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_0_ ( .D ( n36 ) , .SD ( \_gOb23_pwm_counter[1] ) , 
    .SC ( HFSNET_2 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( dftopt7 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d1 U14 ( .I ( n4 ) , .ZN ( n60 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d1 U24 ( .I ( n6 ) , .ZN ( n59 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 ctmTdsLR_1_42 ( .I ( n60 ) , .ZN ( tmp_net10 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nd12d1 U26 ( .A1 ( freeze ) , .A2 ( active ) , .ZN ( n4 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U28 ( .I ( \_gOb39_pwm_counter[6] ) , .ZN ( n54 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U29 ( .I ( \pwm_duty[2] ) , .ZN ( n48 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U31 ( .I ( \_gOb30_pwm_duty[4] ) , .ZN ( n50 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U32 ( .I ( pwm_duty[3] ) , .ZN ( n49 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U50 ( .I ( \_gOb59_pwm_duty[6] ) , .ZN ( n52 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U51 ( .I ( pwm_duty[5] ) , .ZN ( n51 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U52 ( .I ( \pwm_counter[2] ) , .ZN ( n58 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U53 ( .I ( pwm_counter[3] ) , .ZN ( n57 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U54 ( .I ( pwm_counter[4] ) , .ZN ( n56 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U55 ( .I ( pwm_counter[5] ) , .ZN ( n55 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U56 ( .I ( \pwm_duty[7] ) , .ZN ( n53 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd12d0 U57 ( .A1 ( dftopt7 ) , .A2 ( pwm_duty[0] ) , .ZN ( n7 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoim21d1 U58 ( .B1 ( n7 ) , .B2 ( \_gOb23_pwm_counter[1] ) , 
    .A ( pwm_duty[1] ) , .ZN ( n5 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoi221d1 U59 ( .B1 ( n48 ) , .B2 ( \pwm_counter[2] ) , 
    .C1 ( \_gOb23_pwm_counter[1] ) , .C2 ( n7 ) , .A ( n5 ) , .ZN ( n8 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoi221d1 U60 ( .B1 ( pwm_duty[3] ) , .B2 ( n57 ) , .C1 ( \pwm_duty[2] ) , 
    .C2 ( n58 ) , .A ( n8 ) , .ZN ( n9 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoi221d1 U61 ( .B1 ( n49 ) , .B2 ( pwm_counter[3] ) , .C1 ( pwm_counter[4] ) , 
    .C2 ( n50 ) , .A ( n9 ) , .ZN ( n10 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoi221d1 U62 ( .B1 ( pwm_duty[5] ) , .B2 ( n55 ) , 
    .C1 ( \_gOb30_pwm_duty[4] ) , .C2 ( n56 ) , .A ( n10 ) , .ZN ( n34 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoi221d1 U63 ( .B1 ( n51 ) , .B2 ( pwm_counter[5] ) , 
    .C1 ( \_gOb39_pwm_counter[6] ) , .C2 ( n52 ) , .A ( n34 ) , .ZN ( n46 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d0 U64 ( .A1 ( pwm_counter[7] ) , .A2 ( n53 ) , .ZN ( n45 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aon211d1 U65 ( .C1 ( \_gOb59_pwm_duty[6] ) , .C2 ( n54 ) , .B ( n46 ) , 
    .A ( n45 ) , .ZN ( n47 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nr04d0 ctmTdsLR_2_90 ( .A1 ( dftopt7 ) , .A2 ( \pwm_counter[2] ) , 
    .A3 ( pwm_counter[4] ) , .A4 ( pwm_counter[3] ) , .ZN ( tmp_net32 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
oan211d1 ctmTdsLR_2_43 ( .C1 ( n53 ) , .C2 ( pwm_counter[7] ) , .B ( n47 ) , 
    .A ( tmp_net10 ) , .ZN ( N15 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d0 ctmTdsLR_3_91 ( .A1 ( tmp_net31 ) , .A2 ( tmp_net32 ) , 
    .ZN ( tmp_net33 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nr02d2 ctmTdsLR_4_92 ( .A1 ( tmp_net33 ) , .A2 ( n4 ) , .ZN ( n6 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


module actuator_pwm_gen_2_DW01_inc_0_DW01_inc_6 ( A , SUM , VDD , VSS ) ;
input  [7:0] A ;
output [7:0] SUM ;
input  VDD ;
input  VSS ;

wire [6:2] carry ;
supply1 VDD ;
supply0 VSS ;
wire tmp_net2 ;

ah01d0 U1_1_5 ( .A ( A[5] ) , .B ( carry[5] ) , .CO ( carry[6] ) , 
    .S ( SUM[5] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
ah01d0 U1_1_4 ( .A ( A[4] ) , .B ( carry[4] ) , .CO ( carry[5] ) , 
    .S ( SUM[4] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
ah01d0 U1_1_3 ( .A ( A[3] ) , .B ( carry[3] ) , .CO ( carry[4] ) , 
    .S ( SUM[3] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
ah01d0 U1_1_2 ( .A ( A[2] ) , .B ( carry[2] ) , .CO ( carry[3] ) , 
    .S ( SUM[2] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
ah01d0 U1_1_1 ( .A ( A[1] ) , .B ( A[0] ) , .CO ( carry[2] ) , .S ( SUM[1] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U1 ( .I ( A[0] ) , .ZN ( SUM[0] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoim22d1 ctmTdsLR_1_24 ( .A1 ( A[6] ) , .A2 ( carry[6] ) , .B1 ( A[6] ) , 
    .B2 ( carry[6] ) , .Z ( SUM[6] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d1 ctmTdsLR_2_25 ( .A1 ( carry[6] ) , .A2 ( A[6] ) , .ZN ( tmp_net2 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
oaim22d1 ctmTdsLR_3_26 ( .A1 ( A[7] ) , .A2 ( tmp_net2 ) , .B1 ( A[7] ) , 
    .B2 ( tmp_net2 ) , .ZN ( SUM[7] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


module actuator_pwm_gen_test_2 ( clk , rst , duty_cycle_in , freeze , active , 
    pwm_out , test_si , test_so , test_se , VDD , VSS , dftopt1 , 
    \pwm_duty[7] , \pwm_duty[6] , dftopt11 , \pwm_counter[0] , dftopt37 , 
    \pwm_counter[7] , dftopt38 , dftopt40 , \pwm_duty[1] , \pwm_duty[3] , 
    \pwm_duty[0] ) ;
input  clk ;
input  rst ;
input  [7:0] duty_cycle_in ;
input  freeze ;
input  active ;
output pwm_out ;
input  test_si ;
output test_so ;
input  test_se ;
input  VDD ;
input  VSS ;
input  dftopt1 ;
output \pwm_duty[7] ;
output \pwm_duty[6] ;
input  dftopt11 ;
output \pwm_counter[0] ;
input  dftopt37 ;
output \pwm_counter[7] ;
output dftopt38 ;
input  dftopt40 ;
output \pwm_duty[1] ;
output \pwm_duty[3] ;
output \pwm_duty[0] ;

wire tmp_net9 ;
wire test_so_gOb3 ;
wire N6 ;
wire N7 ;
wire N8 ;
wire N9 ;
wire N10 ;
wire N11 ;
wire N12 ;
wire N13 ;
wire N15 ;
wire tmp_net28 ;
wire n5 ;
wire n7 ;
wire n8 ;
wire n9 ;
wire n10 ;
wire n34 ;
wire n45 ;
wire n46 ;
wire n47 ;
wire n48 ;
wire n49 ;
wire n50 ;
wire n51 ;
wire n52 ;
wire n53 ;
wire n54 ;
wire n55 ;
wire n56 ;
wire n57 ;
wire n58 ;
wire n59 ;
wire n60 ;
wire tmp_net29 ;
wire n62 ;
wire n63 ;
wire n64 ;
wire n65 ;
wire n66 ;
wire n67 ;
wire n68 ;
wire n69 ;
wire n70 ;
wire n72 ;
wire n74 ;
wire n76 ;
wire n78 ;
wire n80 ;
wire n82 ;
wire n84 ;
wire n95 ;
wire n96 ;
wire [6:1] pwm_counter ;
wire \_gOb17_pwm_counter[0] ;
wire \_gOb45_pwm_duty[7] ;
wire \_gOb15_pwm_duty[6] ;
wire [5:2] pwm_duty ;
wire \_gOb35_pwm_duty[1] ;
supply1 VDD ;
supply0 VSS ;
wire tmp_net30 ;

assign pwm_duty[3] = \pwm_duty[3] ;

aor22d1 U4 ( .A1 ( n96 ) , .A2 ( \pwm_counter[7] ) , .B1 ( N13 ) , 
    .B2 ( n60 ) , .Z ( n84 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U6 ( .A1 ( n96 ) , .A2 ( pwm_counter[6] ) , .B1 ( N12 ) , 
    .B2 ( n60 ) , .Z ( n82 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U7 ( .A1 ( n96 ) , .A2 ( pwm_counter[5] ) , .B1 ( N11 ) , 
    .B2 ( n60 ) , .Z ( n80 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U8 ( .A1 ( n96 ) , .A2 ( pwm_counter[4] ) , .B1 ( N10 ) , 
    .B2 ( n60 ) , .Z ( n78 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U9 ( .A1 ( n96 ) , .A2 ( pwm_counter[3] ) , .B1 ( N9 ) , .B2 ( n60 ) , 
    .Z ( n76 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U10 ( .A1 ( n96 ) , .A2 ( pwm_counter[2] ) , .B1 ( N8 ) , 
    .B2 ( n60 ) , .Z ( n74 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U11 ( .A1 ( n96 ) , .A2 ( pwm_counter[1] ) , .B1 ( N7 ) , 
    .B2 ( n60 ) , .Z ( n72 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U13 ( .A1 ( n96 ) , .A2 ( \_gOb17_pwm_counter[0] ) , .B1 ( N6 ) , 
    .B2 ( n60 ) , .Z ( n70 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U14 ( .A1 ( \_gOb35_pwm_duty[1] ) , .A2 ( n59 ) , 
    .B1 ( duty_cycle_in[1] ) , .B2 ( n95 ) , .Z ( n69 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
aor22d1 U15 ( .A1 ( pwm_duty[2] ) , .A2 ( n59 ) , .B1 ( duty_cycle_in[2] ) , 
    .B2 ( n95 ) , .Z ( n68 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U16 ( .A1 ( \pwm_duty[3] ) , .A2 ( n59 ) , .B1 ( duty_cycle_in[3] ) , 
    .B2 ( n95 ) , .Z ( n67 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U17 ( .A1 ( pwm_duty[4] ) , .A2 ( n59 ) , .B1 ( duty_cycle_in[4] ) , 
    .B2 ( n95 ) , .Z ( n66 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U18 ( .A1 ( pwm_duty[5] ) , .A2 ( n59 ) , .B1 ( duty_cycle_in[5] ) , 
    .B2 ( n95 ) , .Z ( n65 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U19 ( .A1 ( \_gOb15_pwm_duty[6] ) , .A2 ( n59 ) , 
    .B1 ( duty_cycle_in[6] ) , .B2 ( n95 ) , .Z ( n64 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
aor22d1 U20 ( .A1 ( \_gOb45_pwm_duty[7] ) , .A2 ( n59 ) , 
    .B1 ( duty_cycle_in[7] ) , .B2 ( n95 ) , .Z ( n63 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
aor22d1 U21 ( .A1 ( \pwm_duty[0] ) , .A2 ( n59 ) , .B1 ( duty_cycle_in[0] ) , 
    .B2 ( n95 ) , .Z ( n62 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
an02d2 U3 ( .A1 ( test_so_gOb3 ) , .A2 ( n60 ) , .Z ( pwm_out ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
nr04d0 ctmTdsLR_1_85 ( .A1 ( pwm_counter[1] ) , 
    .A2 ( \_gOb17_pwm_counter[0] ) , .A3 ( \pwm_counter[7] ) , 
    .A4 ( pwm_counter[6] ) , .ZN ( tmp_net28 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
actuator_pwm_gen_2_DW01_inc_0_DW01_inc_6 add_367 (
    .A ( { \pwm_counter[7] , pwm_counter[6] , pwm_counter[5] , 
        pwm_counter[4] , pwm_counter[3] , pwm_counter[2] , pwm_counter[1] , 
        \_gOb17_pwm_counter[0] } ) ,
    .SUM ( { N13 , N12 , N11 , N10 , N9 , N8 , N7 , N6 } ) ,
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_7_ ( .D ( n63 ) , .SD ( duty_cycle_in[2] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( \_gOb45_pwm_duty[7] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_6_ ( .D ( n64 ) , .SD ( pwm_duty[4] ) , .SC ( test_se ) , 
    .CP ( clk ) , .CDN ( rst ) , .Q ( \_gOb15_pwm_duty[6] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_5_ ( .D ( n65 ) , .SD ( \_gOb45_pwm_duty[7] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( rst ) , .Q ( pwm_duty[5] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_4_ ( .D ( n66 ) , .SD ( pwm_duty[5] ) , .SC ( test_se ) , 
    .CP ( clk ) , .CDN ( rst ) , .Q ( pwm_duty[4] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_3_ ( .D ( n67 ) , .SD ( pwm_duty[2] ) , .SC ( test_se ) , 
    .CP ( clk ) , .CDN ( rst ) , .Q ( \pwm_duty[3] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_1_ ( .D ( n69 ) , .SD ( dftopt40 ) , .SC ( test_se ) , 
    .CP ( clk ) , .CDN ( rst ) , .Q ( \_gOb35_pwm_duty[1] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_2_ ( .D ( n68 ) , .SD ( \_gOb15_pwm_duty[6] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( rst ) , .Q ( pwm_duty[2] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_5_ ( .D ( n80 ) , .SD ( pwm_counter[4] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( rst ) , .Q ( pwm_counter[5] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_7_ ( .D ( n84 ) , .SD ( pwm_counter[6] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( rst ) , .Q ( \pwm_counter[7] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_6_ ( .D ( n82 ) , .SD ( pwm_counter[5] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( rst ) , .Q ( pwm_counter[6] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_4_ ( .D ( n78 ) , .SD ( pwm_counter[2] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( rst ) , .Q ( pwm_counter[4] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_0_ ( .D ( n62 ) , .SD ( dftopt11 ) , .SC ( test_se ) , 
    .CP ( clk ) , .CDN ( rst ) , .Q ( \pwm_duty[0] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 pwm_out_reg_reg ( .D ( N15 ) , .SD ( \_gOb35_pwm_duty[1] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( rst ) , .Q ( test_so_gOb3 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_3_ ( .D ( n76 ) , .SD ( \_gOb17_pwm_counter[0] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( rst ) , .Q ( pwm_counter[3] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_2_ ( .D ( n74 ) , .SD ( pwm_counter[3] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( rst ) , .Q ( pwm_counter[2] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_1_ ( .D ( n72 ) , .SD ( test_so_gOb3 ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( rst ) , .Q ( pwm_counter[1] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_0_ ( .D ( n70 ) , .SD ( pwm_counter[1] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( \_gOb17_pwm_counter[0] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d1 U22 ( .I ( n96 ) , .ZN ( n60 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d1 U23 ( .I ( n95 ) , .ZN ( n59 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 ctmTdsLR_1_40 ( .I ( n60 ) , .ZN ( tmp_net9 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nd12d1 U25 ( .A1 ( freeze ) , .A2 ( active ) , .ZN ( n96 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U27 ( .I ( pwm_counter[6] ) , .ZN ( n54 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U29 ( .I ( pwm_duty[2] ) , .ZN ( n48 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U30 ( .I ( pwm_duty[4] ) , .ZN ( n50 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U48 ( .I ( \pwm_duty[3] ) , .ZN ( n49 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U49 ( .I ( \_gOb15_pwm_duty[6] ) , .ZN ( n52 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U50 ( .I ( pwm_duty[5] ) , .ZN ( n51 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U51 ( .I ( pwm_counter[2] ) , .ZN ( n58 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U52 ( .I ( pwm_counter[3] ) , .ZN ( n57 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U53 ( .I ( pwm_counter[4] ) , .ZN ( n56 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U54 ( .I ( pwm_counter[5] ) , .ZN ( n55 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U55 ( .I ( \_gOb45_pwm_duty[7] ) , .ZN ( n53 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nd12d0 U56 ( .A1 ( \_gOb17_pwm_counter[0] ) , .A2 ( \pwm_duty[0] ) , 
    .ZN ( n7 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoim21d1 U57 ( .B1 ( n7 ) , .B2 ( pwm_counter[1] ) , 
    .A ( \_gOb35_pwm_duty[1] ) , .ZN ( n5 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoi221d1 U58 ( .B1 ( n48 ) , .B2 ( pwm_counter[2] ) , .C1 ( pwm_counter[1] ) , 
    .C2 ( n7 ) , .A ( n5 ) , .ZN ( n8 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoi221d1 U59 ( .B1 ( \pwm_duty[3] ) , .B2 ( n57 ) , .C1 ( pwm_duty[2] ) , 
    .C2 ( n58 ) , .A ( n8 ) , .ZN ( n9 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoi221d1 U60 ( .B1 ( n50 ) , .B2 ( pwm_counter[4] ) , .C1 ( pwm_counter[3] ) , 
    .C2 ( n49 ) , .A ( n9 ) , .ZN ( n10 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoi221d1 U61 ( .B1 ( n56 ) , .B2 ( pwm_duty[4] ) , .C1 ( pwm_duty[5] ) , 
    .C2 ( n55 ) , .A ( n10 ) , .ZN ( n34 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoi221d1 U62 ( .B1 ( n51 ) , .B2 ( pwm_counter[5] ) , .C1 ( pwm_counter[6] ) , 
    .C2 ( n52 ) , .A ( n34 ) , .ZN ( n46 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d0 U63 ( .A1 ( \pwm_counter[7] ) , .A2 ( n53 ) , .ZN ( n45 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aon211d1 U64 ( .C1 ( \_gOb15_pwm_duty[6] ) , .C2 ( n54 ) , .B ( n46 ) , 
    .A ( n45 ) , .ZN ( n47 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nr04d0 ctmTdsLR_2_86 ( .A1 ( pwm_counter[4] ) , .A2 ( pwm_counter[2] ) , 
    .A3 ( pwm_counter[3] ) , .A4 ( pwm_counter[5] ) , .ZN ( tmp_net29 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
oan211d1 ctmTdsLR_2_41 ( .C1 ( n53 ) , .C2 ( \pwm_counter[7] ) , .B ( n47 ) , 
    .A ( tmp_net9 ) , .ZN ( N15 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d0 ctmTdsLR_3_87 ( .A1 ( tmp_net28 ) , .A2 ( tmp_net29 ) , 
    .ZN ( tmp_net30 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nr02d2 ctmTdsLR_4_88 ( .A1 ( tmp_net30 ) , .A2 ( n96 ) , .ZN ( n95 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


module actuator_pwm_gen_3_DW01_inc_0_DW01_inc_7 ( A , SUM , VDD , VSS ) ;
input  [7:0] A ;
output [7:0] SUM ;
input  VDD ;
input  VSS ;

wire [6:2] carry ;
supply1 VDD ;
supply0 VSS ;
wire tmp_net1 ;

ah01d0 U1_1_5 ( .A ( A[5] ) , .B ( carry[5] ) , .CO ( carry[6] ) , 
    .S ( SUM[5] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
ah01d0 U1_1_4 ( .A ( A[4] ) , .B ( carry[4] ) , .CO ( carry[5] ) , 
    .S ( SUM[4] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
ah01d0 U1_1_3 ( .A ( A[3] ) , .B ( carry[3] ) , .CO ( carry[4] ) , 
    .S ( SUM[3] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
ah01d0 U1_1_2 ( .A ( A[2] ) , .B ( carry[2] ) , .CO ( carry[3] ) , 
    .S ( SUM[2] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
ah01d0 U1_1_1 ( .A ( A[1] ) , .B ( A[0] ) , .CO ( carry[2] ) , .S ( SUM[1] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U1 ( .I ( A[0] ) , .ZN ( SUM[0] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoim22d1 ctmTdsLR_1_21 ( .A1 ( A[6] ) , .A2 ( carry[6] ) , .B1 ( A[6] ) , 
    .B2 ( carry[6] ) , .Z ( SUM[6] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d1 ctmTdsLR_2_22 ( .A1 ( carry[6] ) , .A2 ( A[6] ) , .ZN ( tmp_net1 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
oaim22d1 ctmTdsLR_3_23 ( .A1 ( A[7] ) , .A2 ( tmp_net1 ) , .B1 ( A[7] ) , 
    .B2 ( tmp_net1 ) , .ZN ( SUM[7] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


module actuator_pwm_gen_test_1 ( clk , rst , duty_cycle_in , freeze , active , 
    pwm_out , test_si , test_so , test_se , VDD , VSS , dftopt1 , 
    \pwm_counter[1] , dftopt2 , \pwm_duty[3] , \pwm_duty[5] , 
    \pwm_counter[7] , dftopt15 , \pwm_counter[2] , dftopt17 , \pwm_duty[0] , 
    HFSNET_0 , HFSNET_1 , HFSNET_2 , HFSNET_3 , dftopt28 , \pwm_duty[6] , 
    \pwm_duty[2] , dftopt29 , dftopt30 , dftopt44 , \pwm_counter[4] , 
    \pwm_duty[4] , dftopt3 , ZCTSNET_4 , ZCTSNET_5 , ZCTSNET_6 , dftopt0 , 
    dftopt32 , dftopt35 , dftopt36 , dftopt37 , dftopt38 , \pwm_duty[7] ) ;
input  clk ;
input  rst ;
input  [7:0] duty_cycle_in ;
input  freeze ;
input  active ;
output pwm_out ;
input  test_si ;
output test_so ;
input  test_se ;
input  VDD ;
input  VSS ;
input  dftopt1 ;
output \pwm_counter[1] ;
input  dftopt2 ;
output \pwm_duty[3] ;
output \pwm_duty[5] ;
output \pwm_counter[7] ;
input  dftopt15 ;
output \pwm_counter[2] ;
input  dftopt17 ;
output \pwm_duty[0] ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;
input  HFSNET_3 ;
input  dftopt28 ;
output \pwm_duty[6] ;
output \pwm_duty[2] ;
input  dftopt29 ;
output dftopt30 ;
input  dftopt44 ;
output \pwm_counter[4] ;
output \pwm_duty[4] ;
input  dftopt3 ;
input  ZCTSNET_4 ;
input  ZCTSNET_5 ;
input  ZCTSNET_6 ;
output dftopt0 ;
input  dftopt32 ;
input  dftopt35 ;
output dftopt36 ;
output dftopt37 ;
input  dftopt38 ;
output \pwm_duty[7] ;

wire N6 ;
wire N7 ;
wire N8 ;
wire N9 ;
wire N10 ;
wire N11 ;
wire N12 ;
wire N13 ;
wire N15 ;
wire tmp_net25 ;
wire n5 ;
wire n7 ;
wire n8 ;
wire n9 ;
wire n10 ;
wire n34 ;
wire n45 ;
wire n46 ;
wire n47 ;
wire n48 ;
wire n49 ;
wire n50 ;
wire n51 ;
wire n52 ;
wire n53 ;
wire n54 ;
wire n55 ;
wire n56 ;
wire n57 ;
wire n58 ;
wire n59 ;
wire n60 ;
wire n62 ;
wire n63 ;
wire n64 ;
wire n65 ;
wire n66 ;
wire n67 ;
wire n68 ;
wire n69 ;
wire n70 ;
wire n72 ;
wire n74 ;
wire n76 ;
wire n78 ;
wire n80 ;
wire n82 ;
wire n84 ;
wire n95 ;
wire n96 ;
wire \_gOb19_pwm_counter[7] ;
wire [6:0] pwm_counter ;
wire \_gOb42_pwm_counter[4] ;
wire \_gOb11_pwm_counter[1] ;
wire \_gOb54_pwm_duty[4] ;
wire \_gOb46_pwm_duty[3] ;
wire [1:1] pwm_duty ;
wire \_gOb21_pwm_duty[0] ;
supply1 VDD ;
supply0 VSS ;
wire tmp_net26 ;
wire tmp_net27 ;
wire tmp_net38 ;

assign pwm_counter[4] = \pwm_counter[4] ;
assign pwm_counter[2] = \pwm_counter[2] ;
assign pwm_counter[1] = \pwm_counter[1] ;

aor22d1 U4 ( .A1 ( n96 ) , .A2 ( \_gOb19_pwm_counter[7] ) , .B1 ( N13 ) , 
    .B2 ( n60 ) , .Z ( n84 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U6 ( .A1 ( n96 ) , .A2 ( pwm_counter[6] ) , .B1 ( N12 ) , 
    .B2 ( n60 ) , .Z ( n82 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U7 ( .A1 ( n96 ) , .A2 ( pwm_counter[5] ) , .B1 ( N11 ) , 
    .B2 ( n60 ) , .Z ( n80 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U8 ( .A1 ( n96 ) , .A2 ( \_gOb42_pwm_counter[4] ) , .B1 ( N10 ) , 
    .B2 ( n60 ) , .Z ( n78 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U9 ( .A1 ( n96 ) , .A2 ( pwm_counter[3] ) , .B1 ( N9 ) , .B2 ( n60 ) , 
    .Z ( n76 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U10 ( .A1 ( n96 ) , .A2 ( \pwm_counter[2] ) , .B1 ( N8 ) , 
    .B2 ( n60 ) , .Z ( n74 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U11 ( .A1 ( n96 ) , .A2 ( \_gOb11_pwm_counter[1] ) , .B1 ( N7 ) , 
    .B2 ( n60 ) , .Z ( n72 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U13 ( .A1 ( n96 ) , .A2 ( pwm_counter[0] ) , .B1 ( N6 ) , 
    .B2 ( n60 ) , .Z ( n70 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U14 ( .A1 ( pwm_duty[1] ) , .A2 ( n59 ) , .B1 ( duty_cycle_in[1] ) , 
    .B2 ( n95 ) , .Z ( n69 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U15 ( .A1 ( dftopt37 ) , .A2 ( n59 ) , .B1 ( duty_cycle_in[2] ) , 
    .B2 ( n95 ) , .Z ( n68 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U16 ( .A1 ( \_gOb46_pwm_duty[3] ) , .A2 ( n59 ) , 
    .B1 ( duty_cycle_in[3] ) , .B2 ( n95 ) , .Z ( n67 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
aor22d1 U17 ( .A1 ( \_gOb54_pwm_duty[4] ) , .A2 ( n59 ) , 
    .B1 ( duty_cycle_in[4] ) , .B2 ( n95 ) , .Z ( n66 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
aor22d1 U18 ( .A1 ( dftopt36 ) , .A2 ( n59 ) , .B1 ( duty_cycle_in[5] ) , 
    .B2 ( n95 ) , .Z ( n65 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U19 ( .A1 ( \pwm_duty[6] ) , .A2 ( n59 ) , .B1 ( duty_cycle_in[6] ) , 
    .B2 ( n95 ) , .Z ( n64 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U20 ( .A1 ( \pwm_duty[7] ) , .A2 ( n59 ) , .B1 ( duty_cycle_in[7] ) , 
    .B2 ( n95 ) , .Z ( n63 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U21 ( .A1 ( \_gOb21_pwm_duty[0] ) , .A2 ( n59 ) , 
    .B1 ( duty_cycle_in[0] ) , .B2 ( n95 ) , .Z ( n62 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
an02d2 U3 ( .A1 ( dftopt0 ) , .A2 ( n60 ) , .Z ( pwm_out ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
actuator_pwm_gen_3_DW01_inc_0_DW01_inc_7 add_367 (
    .A ( { \_gOb19_pwm_counter[7] , pwm_counter[6] , pwm_counter[5] , 
        \_gOb42_pwm_counter[4] , pwm_counter[3] , \pwm_counter[2] , 
        \_gOb11_pwm_counter[1] , pwm_counter[0] } ) ,
    .SUM ( { N13 , N12 , N11 , N10 , N9 , N8 , N7 , N6 } ) ,
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_7_ ( .D ( n63 ) , .SD ( duty_cycle_in[6] ) , 
    .SC ( HFSNET_2 ) , .CP ( ZCTSNET_5 ) , .CDN ( HFSNET_1 ) , 
    .Q ( \pwm_duty[7] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_6_ ( .D ( n64 ) , .SD ( pwm_counter[5] ) , 
    .SC ( HFSNET_3 ) , .CP ( ZCTSNET_5 ) , .CDN ( HFSNET_0 ) , 
    .Q ( \pwm_duty[6] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_5_ ( .D ( n65 ) , .SD ( pwm_duty[1] ) , .SC ( HFSNET_3 ) , 
    .CP ( ZCTSNET_4 ) , .CDN ( HFSNET_0 ) , .Q ( dftopt36 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_4_ ( .D ( n66 ) , .SD ( duty_cycle_in[7] ) , 
    .SC ( HFSNET_3 ) , .CP ( ZCTSNET_4 ) , .CDN ( HFSNET_0 ) , 
    .Q ( \_gOb54_pwm_duty[4] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_3_ ( .D ( n67 ) , .SD ( \_gOb54_pwm_duty[4] ) , 
    .SC ( HFSNET_3 ) , .CP ( ZCTSNET_4 ) , .CDN ( HFSNET_0 ) , 
    .Q ( \_gOb46_pwm_duty[3] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_1_ ( .D ( n69 ) , .SD ( \_gOb19_pwm_counter[7] ) , 
    .SC ( HFSNET_3 ) , .CP ( ZCTSNET_4 ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_duty[1] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_2_ ( .D ( n68 ) , .SD ( \_gOb46_pwm_duty[3] ) , 
    .SC ( HFSNET_3 ) , .CP ( ZCTSNET_4 ) , .CDN ( HFSNET_0 ) , 
    .Q ( dftopt37 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_5_ ( .D ( n80 ) , .SD ( \_gOb21_pwm_duty[0] ) , 
    .SC ( HFSNET_3 ) , .CP ( ZCTSNET_4 ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_counter[5] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_7_ ( .D ( n84 ) , .SD ( pwm_counter[6] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( \_gOb19_pwm_counter[7] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_6_ ( .D ( n82 ) , .SD ( dftopt35 ) , .SC ( test_se ) , 
    .CP ( clk ) , .CDN ( rst ) , .Q ( pwm_counter[6] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_4_ ( .D ( n78 ) , .SD ( dftopt32 ) , .SC ( test_se ) , 
    .CP ( clk ) , .CDN ( rst ) , .Q ( \_gOb42_pwm_counter[4] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_0_ ( .D ( n62 ) , .SD ( pwm_counter[0] ) , 
    .SC ( HFSNET_3 ) , .CP ( ZCTSNET_4 ) , .CDN ( HFSNET_0 ) , 
    .Q ( \_gOb21_pwm_duty[0] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_out_reg_reg ( .D ( N15 ) , .SD ( dftopt15 ) , .SC ( test_se ) , 
    .CP ( ZCTSNET_6 ) , .CDN ( rst ) , .Q ( dftopt0 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_3_ ( .D ( n76 ) , .SD ( \_gOb42_pwm_counter[4] ) , 
    .SC ( HFSNET_3 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_counter[3] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_2_ ( .D ( n74 ) , .SD ( pwm_counter[3] ) , 
    .SC ( HFSNET_3 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( \pwm_counter[2] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_1_ ( .D ( n72 ) , .SD ( dftopt38 ) , .SC ( HFSNET_3 ) , 
    .CP ( ZCTSNET_4 ) , .CDN ( HFSNET_0 ) , .Q ( \_gOb11_pwm_counter[1] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_0_ ( .D ( n70 ) , .SD ( \_gOb11_pwm_counter[1] ) , 
    .SC ( HFSNET_3 ) , .CP ( ZCTSNET_4 ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_counter[0] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oan211d1 ctmTdsLR_1_397 ( .C1 ( n53 ) , .C2 ( \_gOb19_pwm_counter[7] ) , 
    .B ( n47 ) , .A ( tmp_net38 ) , .ZN ( N15 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 ctmTdsLR_2_398 ( .I ( n60 ) , .ZN ( tmp_net38 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d1 U22 ( .I ( n96 ) , .ZN ( n60 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d1 U23 ( .I ( n95 ) , .ZN ( n59 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nr04d0 ctmTdsLR_1_81 ( .A1 ( pwm_counter[3] ) , 
    .A2 ( \_gOb11_pwm_counter[1] ) , .A3 ( pwm_counter[6] ) , 
    .A4 ( \_gOb19_pwm_counter[7] ) , .ZN ( tmp_net25 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nd12d1 U25 ( .A1 ( freeze ) , .A2 ( active ) , .ZN ( n96 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U27 ( .I ( pwm_counter[6] ) , .ZN ( n54 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U29 ( .I ( dftopt37 ) , .ZN ( n48 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U30 ( .I ( \_gOb54_pwm_duty[4] ) , .ZN ( n50 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U48 ( .I ( \_gOb46_pwm_duty[3] ) , .ZN ( n49 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U49 ( .I ( \pwm_duty[6] ) , .ZN ( n52 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U50 ( .I ( dftopt36 ) , .ZN ( n51 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U51 ( .I ( \pwm_counter[2] ) , .ZN ( n58 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U52 ( .I ( pwm_counter[3] ) , .ZN ( n57 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U53 ( .I ( \_gOb42_pwm_counter[4] ) , .ZN ( n56 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U54 ( .I ( pwm_counter[5] ) , .ZN ( n55 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U55 ( .I ( \pwm_duty[7] ) , .ZN ( n53 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd12d0 U56 ( .A1 ( pwm_counter[0] ) , .A2 ( \_gOb21_pwm_duty[0] ) , 
    .ZN ( n7 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoim21d1 U57 ( .B1 ( n7 ) , .B2 ( \_gOb11_pwm_counter[1] ) , 
    .A ( pwm_duty[1] ) , .ZN ( n5 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoi221d1 U58 ( .B1 ( n48 ) , .B2 ( \pwm_counter[2] ) , 
    .C1 ( \_gOb11_pwm_counter[1] ) , .C2 ( n7 ) , .A ( n5 ) , .ZN ( n8 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoi221d1 U59 ( .B1 ( n58 ) , .B2 ( dftopt37 ) , .C1 ( \_gOb46_pwm_duty[3] ) , 
    .C2 ( n57 ) , .A ( n8 ) , .ZN ( n9 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoi221d1 U60 ( .B1 ( n49 ) , .B2 ( pwm_counter[3] ) , 
    .C1 ( \_gOb42_pwm_counter[4] ) , .C2 ( n50 ) , .A ( n9 ) , .ZN ( n10 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoi221d1 U61 ( .B1 ( dftopt36 ) , .B2 ( n55 ) , .C1 ( \_gOb54_pwm_duty[4] ) , 
    .C2 ( n56 ) , .A ( n10 ) , .ZN ( n34 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoi221d1 U62 ( .B1 ( n51 ) , .B2 ( pwm_counter[5] ) , .C1 ( pwm_counter[6] ) , 
    .C2 ( n52 ) , .A ( n34 ) , .ZN ( n46 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d0 U63 ( .A1 ( \_gOb19_pwm_counter[7] ) , .A2 ( n53 ) , .ZN ( n45 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aon211d1 U64 ( .C1 ( \pwm_duty[6] ) , .C2 ( n54 ) , .B ( n46 ) , .A ( n45 ) , 
    .ZN ( n47 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nr04d0 ctmTdsLR_2_82 ( .A1 ( pwm_counter[0] ) , .A2 ( \pwm_counter[2] ) , 
    .A3 ( pwm_counter[5] ) , .A4 ( \_gOb42_pwm_counter[4] ) , 
    .ZN ( tmp_net26 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d0 ctmTdsLR_3_83 ( .A1 ( tmp_net25 ) , .A2 ( tmp_net26 ) , 
    .ZN ( tmp_net27 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nr02d2 ctmTdsLR_4_84 ( .A1 ( tmp_net27 ) , .A2 ( n96 ) , .ZN ( n95 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


module actuator_pwm_gen_1_DW01_inc_0_DW01_inc_8 ( A , SUM , VDD , VSS ) ;
input  [7:0] A ;
output [7:0] SUM ;
input  VDD ;
input  VSS ;

wire [6:2] carry ;
supply1 VDD ;
supply0 VSS ;
wire tmp_net0 ;

ah01d0 U1_1_5 ( .A ( A[5] ) , .B ( carry[5] ) , .CO ( carry[6] ) , 
    .S ( SUM[5] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
ah01d0 U1_1_4 ( .A ( A[4] ) , .B ( carry[4] ) , .CO ( carry[5] ) , 
    .S ( SUM[4] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
ah01d0 U1_1_3 ( .A ( A[3] ) , .B ( carry[3] ) , .CO ( carry[4] ) , 
    .S ( SUM[3] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
ah01d0 U1_1_2 ( .A ( A[2] ) , .B ( carry[2] ) , .CO ( carry[3] ) , 
    .S ( SUM[2] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
ah01d0 U1_1_1 ( .A ( A[1] ) , .B ( A[0] ) , .CO ( carry[2] ) , .S ( SUM[1] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U1 ( .I ( A[0] ) , .ZN ( SUM[0] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoim22d1 ctmTdsLR_1_18 ( .A1 ( A[6] ) , .A2 ( carry[6] ) , .B1 ( A[6] ) , 
    .B2 ( carry[6] ) , .Z ( SUM[6] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d1 ctmTdsLR_2_19 ( .A1 ( carry[6] ) , .A2 ( A[6] ) , .ZN ( tmp_net0 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
oaim22d1 ctmTdsLR_3_20 ( .A1 ( A[7] ) , .A2 ( tmp_net0 ) , .B1 ( A[7] ) , 
    .B2 ( tmp_net0 ) , .ZN ( SUM[7] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


module actuator_pwm_gen_test_0 ( clk , rst , duty_cycle_in , freeze , active , 
    pwm_out , test_si , test_so , test_se , VDD , VSS , dftopt1 , 
    \pwm_duty[7] , \pwm_duty[3] , \pwm_counter[1] , dftopt2 , 
    \pwm_counter[2] , dftopt3 , HFSNET_0 , HFSNET_1 , dftopt28 , 
    \pwm_counter[7] , dftopt29 , \pwm_duty[2] , \pwm_counter[0] , dftopt36 , 
    dftopt37 , dftopt38 , \pwm_duty[1] ) ;
input  clk ;
input  rst ;
input  [7:0] duty_cycle_in ;
input  freeze ;
input  active ;
output pwm_out ;
input  test_si ;
output test_so ;
input  test_se ;
input  VDD ;
input  VSS ;
input  dftopt1 ;
output \pwm_duty[7] ;
output \pwm_duty[3] ;
output \pwm_counter[1] ;
input  dftopt2 ;
output \pwm_counter[2] ;
input  dftopt3 ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  dftopt28 ;
output \pwm_counter[7] ;
input  dftopt29 ;
output \pwm_duty[2] ;
output \pwm_counter[0] ;
input  dftopt36 ;
output dftopt37 ;
input  dftopt38 ;
output \pwm_duty[1] ;

wire N6 ;
wire N7 ;
wire N8 ;
wire N9 ;
wire N10 ;
wire N11 ;
wire N12 ;
wire N13 ;
wire N15 ;
wire n4 ;
wire n6 ;
wire n21 ;
wire n23 ;
wire n25 ;
wire n27 ;
wire n29 ;
wire n31 ;
wire n33 ;
wire n36 ;
wire n37 ;
wire n38 ;
wire n39 ;
wire n40 ;
wire n41 ;
wire n42 ;
wire n43 ;
wire n44 ;
wire tmp_net8 ;
wire n5 ;
wire n7 ;
wire n8 ;
wire n9 ;
wire n10 ;
wire n34 ;
wire n45 ;
wire n46 ;
wire n47 ;
wire n48 ;
wire n49 ;
wire n50 ;
wire n51 ;
wire n52 ;
wire n53 ;
wire n54 ;
wire n55 ;
wire n56 ;
wire n57 ;
wire n58 ;
wire n59 ;
wire n60 ;
wire \_gOb52_pwm_counter[7] ;
wire [6:3] pwm_counter ;
wire \_gOb12_pwm_counter[2] ;
wire \_gOb10_pwm_counter[1] ;
wire [6:0] pwm_duty ;
wire \_gOb9_pwm_duty[3] ;
wire \_gOb53_pwm_duty[2] ;
supply1 VDD ;
supply0 VSS ;
wire tmp_net22 ;
wire tmp_net23 ;
wire tmp_net24 ;

assign pwm_duty[3] = \pwm_duty[3] ;
assign pwm_duty[2] = \pwm_duty[2] ;
assign pwm_duty[1] = \pwm_duty[1] ;

aor22d1 U4 ( .A1 ( n4 ) , .A2 ( \_gOb52_pwm_counter[7] ) , .B1 ( N13 ) , 
    .B2 ( n60 ) , .Z ( n21 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U6 ( .A1 ( n4 ) , .A2 ( pwm_counter[6] ) , .B1 ( N12 ) , .B2 ( n60 ) , 
    .Z ( n23 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U7 ( .A1 ( n4 ) , .A2 ( pwm_counter[5] ) , .B1 ( N11 ) , .B2 ( n60 ) , 
    .Z ( n25 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U8 ( .A1 ( n4 ) , .A2 ( pwm_counter[4] ) , .B1 ( N10 ) , .B2 ( n60 ) , 
    .Z ( n27 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U9 ( .A1 ( n4 ) , .A2 ( pwm_counter[3] ) , .B1 ( N9 ) , .B2 ( n60 ) , 
    .Z ( n29 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U10 ( .A1 ( n4 ) , .A2 ( \_gOb12_pwm_counter[2] ) , .B1 ( N8 ) , 
    .B2 ( n60 ) , .Z ( n31 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U11 ( .A1 ( n4 ) , .A2 ( \_gOb10_pwm_counter[1] ) , .B1 ( N7 ) , 
    .B2 ( n60 ) , .Z ( n33 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U13 ( .A1 ( n4 ) , .A2 ( \pwm_counter[0] ) , .B1 ( N6 ) , 
    .B2 ( n60 ) , .Z ( n36 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U14 ( .A1 ( \pwm_duty[1] ) , .A2 ( n59 ) , .B1 ( duty_cycle_in[1] ) , 
    .B2 ( n6 ) , .Z ( n37 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U15 ( .A1 ( \_gOb53_pwm_duty[2] ) , .A2 ( n59 ) , 
    .B1 ( duty_cycle_in[2] ) , .B2 ( n6 ) , .Z ( n38 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
aor22d1 U16 ( .A1 ( \_gOb9_pwm_duty[3] ) , .A2 ( n59 ) , 
    .B1 ( duty_cycle_in[3] ) , .B2 ( n6 ) , .Z ( n39 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
aor22d1 U17 ( .A1 ( pwm_duty[4] ) , .A2 ( n59 ) , .B1 ( duty_cycle_in[4] ) , 
    .B2 ( n6 ) , .Z ( n40 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U18 ( .A1 ( pwm_duty[5] ) , .A2 ( n59 ) , .B1 ( duty_cycle_in[5] ) , 
    .B2 ( n6 ) , .Z ( n41 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U19 ( .A1 ( pwm_duty[6] ) , .A2 ( n59 ) , .B1 ( duty_cycle_in[6] ) , 
    .B2 ( n6 ) , .Z ( n42 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U20 ( .A1 ( \pwm_duty[7] ) , .A2 ( n59 ) , .B1 ( duty_cycle_in[7] ) , 
    .B2 ( n6 ) , .Z ( n43 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U21 ( .A1 ( pwm_duty[0] ) , .A2 ( n59 ) , .B1 ( duty_cycle_in[0] ) , 
    .B2 ( n6 ) , .Z ( n44 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 ctmTdsLR_1_38 ( .I ( n60 ) , .ZN ( tmp_net8 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nr04d0 ctmTdsLR_1_77 ( .A1 ( pwm_counter[3] ) , 
    .A2 ( \_gOb10_pwm_counter[1] ) , .A3 ( \_gOb52_pwm_counter[7] ) , 
    .A4 ( pwm_counter[6] ) , .ZN ( tmp_net22 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
actuator_pwm_gen_1_DW01_inc_0_DW01_inc_8 add_367 (
    .A ( { \_gOb52_pwm_counter[7] , pwm_counter[6] , pwm_counter[5] , 
        pwm_counter[4] , pwm_counter[3] , \_gOb12_pwm_counter[2] , 
        \_gOb10_pwm_counter[1] , \pwm_counter[0] } ) ,
    .SUM ( { N13 , N12 , N11 , N10 , N9 , N8 , N7 , N6 } ) ,
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_7_ ( .D ( n43 ) , .SD ( pwm_duty[6] ) , .SC ( HFSNET_1 ) , 
    .CP ( clk ) , .CDN ( HFSNET_0 ) , .Q ( \pwm_duty[7] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_6_ ( .D ( n42 ) , .SD ( pwm_duty[4] ) , .SC ( HFSNET_1 ) , 
    .CP ( clk ) , .CDN ( HFSNET_0 ) , .Q ( pwm_duty[6] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_5_ ( .D ( n41 ) , .SD ( pwm_counter[5] ) , 
    .SC ( HFSNET_1 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , .Q ( pwm_duty[5] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_4_ ( .D ( n40 ) , .SD ( pwm_duty[5] ) , .SC ( HFSNET_1 ) , 
    .CP ( clk ) , .CDN ( HFSNET_0 ) , .Q ( pwm_duty[4] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_3_ ( .D ( n39 ) , .SD ( duty_cycle_in[3] ) , 
    .SC ( HFSNET_1 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( \_gOb9_pwm_duty[3] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_1_ ( .D ( n37 ) , .SD ( \_gOb53_pwm_duty[2] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( rst ) , .Q ( \pwm_duty[1] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_2_ ( .D ( n38 ) , .SD ( \_gOb9_pwm_duty[3] ) , 
    .SC ( HFSNET_1 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( \_gOb53_pwm_duty[2] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_5_ ( .D ( n25 ) , .SD ( pwm_counter[4] ) , 
    .SC ( HFSNET_1 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_counter[5] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_7_ ( .D ( n21 ) , .SD ( dftopt36 ) , .SC ( HFSNET_1 ) , 
    .CP ( clk ) , .CDN ( HFSNET_0 ) , .Q ( \_gOb52_pwm_counter[7] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_6_ ( .D ( n23 ) , .SD ( \_gOb52_pwm_counter[7] ) , 
    .SC ( HFSNET_1 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_counter[6] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_4_ ( .D ( n27 ) , .SD ( \_gOb12_pwm_counter[2] ) , 
    .SC ( HFSNET_1 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_counter[4] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_duty_reg_0_ ( .D ( n44 ) , .SD ( duty_cycle_in[0] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( rst ) , .Q ( pwm_duty[0] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_out_reg_reg ( .D ( N15 ) , .SD ( pwm_counter[3] ) , 
    .SC ( HFSNET_1 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , .Q ( dftopt37 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_3_ ( .D ( n29 ) , .SD ( pwm_counter[6] ) , 
    .SC ( HFSNET_1 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_counter[3] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_2_ ( .D ( n31 ) , .SD ( dftopt38 ) , .SC ( test_se ) , 
    .CP ( clk ) , .CDN ( rst ) , .Q ( \_gOb12_pwm_counter[2] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_1_ ( .D ( n33 ) , .SD ( pwm_duty[0] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( \_gOb10_pwm_counter[1] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 pwm_counter_reg_0_ ( .D ( n36 ) , .SD ( \_gOb10_pwm_counter[1] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( rst ) , .Q ( \pwm_counter[0] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d1 U22 ( .I ( n4 ) , .ZN ( n60 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d1 U23 ( .I ( n6 ) , .ZN ( n59 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oan211d1 ctmTdsLR_2_39 ( .C1 ( n53 ) , .C2 ( \_gOb52_pwm_counter[7] ) , 
    .B ( n47 ) , .A ( tmp_net8 ) , .ZN ( N15 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd12d1 U25 ( .A1 ( freeze ) , .A2 ( active ) , .ZN ( n4 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U27 ( .I ( pwm_counter[6] ) , .ZN ( n54 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U29 ( .I ( \_gOb53_pwm_duty[2] ) , .ZN ( n48 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U30 ( .I ( pwm_duty[4] ) , .ZN ( n50 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U48 ( .I ( \_gOb9_pwm_duty[3] ) , .ZN ( n49 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U49 ( .I ( pwm_duty[6] ) , .ZN ( n52 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U50 ( .I ( pwm_duty[5] ) , .ZN ( n51 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U51 ( .I ( \_gOb12_pwm_counter[2] ) , .ZN ( n58 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U52 ( .I ( pwm_counter[3] ) , .ZN ( n57 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U53 ( .I ( pwm_counter[4] ) , .ZN ( n56 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U54 ( .I ( pwm_counter[5] ) , .ZN ( n55 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U55 ( .I ( \pwm_duty[7] ) , .ZN ( n53 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd12d0 U56 ( .A1 ( \pwm_counter[0] ) , .A2 ( pwm_duty[0] ) , .ZN ( n7 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoim21d1 U57 ( .B1 ( n7 ) , .B2 ( \_gOb10_pwm_counter[1] ) , 
    .A ( \pwm_duty[1] ) , .ZN ( n5 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoi221d1 U58 ( .B1 ( n48 ) , .B2 ( \_gOb12_pwm_counter[2] ) , 
    .C1 ( \_gOb10_pwm_counter[1] ) , .C2 ( n7 ) , .A ( n5 ) , .ZN ( n8 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoi221d1 U59 ( .B1 ( \_gOb9_pwm_duty[3] ) , .B2 ( n57 ) , 
    .C1 ( \_gOb53_pwm_duty[2] ) , .C2 ( n58 ) , .A ( n8 ) , .ZN ( n9 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoi221d1 U60 ( .B1 ( n50 ) , .B2 ( pwm_counter[4] ) , .C1 ( pwm_counter[3] ) , 
    .C2 ( n49 ) , .A ( n9 ) , .ZN ( n10 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoi221d1 U61 ( .B1 ( n56 ) , .B2 ( pwm_duty[4] ) , .C1 ( pwm_duty[5] ) , 
    .C2 ( n55 ) , .A ( n10 ) , .ZN ( n34 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoi221d1 U62 ( .B1 ( n52 ) , .B2 ( pwm_counter[6] ) , .C1 ( pwm_counter[5] ) , 
    .C2 ( n51 ) , .A ( n34 ) , .ZN ( n46 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d0 U63 ( .A1 ( \_gOb52_pwm_counter[7] ) , .A2 ( n53 ) , .ZN ( n45 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aon211d1 U64 ( .C1 ( pwm_duty[6] ) , .C2 ( n54 ) , .B ( n46 ) , .A ( n45 ) , 
    .ZN ( n47 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nr04d0 ctmTdsLR_2_78 ( .A1 ( \pwm_counter[0] ) , .A2 ( pwm_counter[4] ) , 
    .A3 ( \_gOb12_pwm_counter[2] ) , .A4 ( pwm_counter[5] ) , 
    .ZN ( tmp_net23 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d1 ctmTdsLR_3_79 ( .A1 ( tmp_net22 ) , .A2 ( tmp_net23 ) , 
    .ZN ( tmp_net24 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d0 U3 ( .A1 ( dftopt37 ) , .A2 ( n60 ) , .ZN ( pwm_out ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nr02d1 ctmTdsLR_4_80 ( .A1 ( tmp_net24 ) , .A2 ( n4 ) , .ZN ( n6 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


module reconfigurable_signal_fixed_actuators_test_1 ( clk , rst , mode , 
    data_valid , digital_data , freeze , pwm_out , test_si , test_so , 
    test_se , VDD , VSS , dftopt0 , \actuator_duty_cycles[6] , 
    \actuator_duty_cycles[7] , dftopt1 , dftopt10 , dftopt11 , dftopt12 , 
    dftopt13 , dftopt14 , dftopt15 , dftopt16 , dftopt17 , dftopt18 , 
    dftopt19 , dftopt20 , dftopt21 , dftopt22 , dftopt23 , 
    \actuator_duty_cycles[0] , dftopt24 , dftopt25 , dftopt27 , 
    \actuator_duty_cycles[4] , HFSNET_0 , HFSNET_1 , HFSNET_2 , HFSNET_3 , 
    HFSNET_5 , HFSNET_6 , HFSNET_7 , HFSNET_8 , HFSNET_9 , 
    \actuator_duty_cycles[5] , dftopt28 , \actuator_duty_cycles[8] , 
    dftopt36 , dftopt37 , dftopt38 , dftopt40 , \actuator_duty_cycles[9] , 
    dftopt42 , dftopt43 , dftopt44 , dftopt45 , dftopt46 , dftopt34 , 
    dftopt49 , dftopt50 , ZCTSNET_11 , ZCTSNET_13 , ctosc_gls_0 , dftopt5 , 
    dftopt6 , dftopt9 , dftopt29 , dftopt32 , dftopt35 , dftopt55 ) ;
input  clk ;
input  rst ;
input  mode ;
input  data_valid ;
input  [31:0] digital_data ;
input  freeze ;
output [3:0] pwm_out ;
input  test_si ;
output test_so ;
input  test_se ;
input  VDD ;
input  VSS ;
input  dftopt0 ;
output \actuator_duty_cycles[6] ;
output \actuator_duty_cycles[7] ;
input  dftopt1 ;
output dftopt10 ;
input  dftopt11 ;
output dftopt12 ;
input  dftopt13 ;
output dftopt14 ;
input  dftopt15 ;
output dftopt16 ;
input  dftopt17 ;
output dftopt18 ;
input  dftopt19 ;
output dftopt20 ;
input  dftopt21 ;
output dftopt22 ;
input  dftopt23 ;
output \actuator_duty_cycles[0] ;
input  dftopt24 ;
output dftopt25 ;
input  dftopt27 ;
output \actuator_duty_cycles[4] ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;
input  HFSNET_3 ;
input  HFSNET_5 ;
input  HFSNET_6 ;
input  HFSNET_7 ;
input  HFSNET_8 ;
input  HFSNET_9 ;
output \actuator_duty_cycles[5] ;
input  dftopt28 ;
output \actuator_duty_cycles[8] ;
output dftopt36 ;
input  dftopt37 ;
output dftopt38 ;
output dftopt40 ;
output \actuator_duty_cycles[9] ;
input  dftopt42 ;
output dftopt43 ;
input  dftopt44 ;
output dftopt45 ;
input  dftopt46 ;
output dftopt34 ;
input  dftopt49 ;
output dftopt50 ;
input  ZCTSNET_11 ;
input  ZCTSNET_13 ;
input  ctosc_gls_0 ;
output dftopt5 ;
input  dftopt6 ;
output dftopt9 ;
input  dftopt29 ;
input  dftopt32 ;
input  dftopt35 ;
output dftopt55 ;

wire test_so_gOb0 ;
wire actuator_active_mask_1_ ;
wire n1 ;
wire n3 ;
wire dftopt26 ;
wire n6 ;
wire n8 ;
wire n33 ;
wire n34 ;
wire n44 ;
wire n79 ;
wire n81 ;
wire n82 ;
wire n83 ;
wire n84 ;
wire n85 ;
wire n86 ;
wire n87 ;
wire n88 ;
wire n89 ;
wire n90 ;
wire n91 ;
wire n92 ;
wire n93 ;
wire n94 ;
wire n95 ;
wire n96 ;
wire n97 ;
wire n98 ;
wire n99 ;
wire n100 ;
wire n101 ;
wire n102 ;
wire n103 ;
wire n104 ;
wire n105 ;
wire n106 ;
wire n107 ;
wire n108 ;
wire n109 ;
wire n110 ;
wire n111 ;
wire n112 ;
wire n4 ;
wire HFSNET_4 ;
wire n15 ;
wire n16 ;
wire n17 ;
wire n18 ;
wire n19 ;
wire n20 ;
wire n21 ;
wire n22 ;
wire n23 ;
wire n24 ;
wire n25 ;
wire n26 ;
wire n27 ;
wire n28 ;
wire n29 ;
wire n30 ;
wire n31 ;
wire n32 ;
wire n35 ;
wire n36 ;
wire n37 ;
wire n38 ;
wire n39 ;
wire n40 ;
wire n41 ;
wire n42 ;
wire n43 ;
wire n77 ;
wire n80 ;
wire n113 ;
wire n114 ;
wire n115 ;
wire n116 ;
wire n117 ;
wire n118 ;
wire n119 ;
wire HFSNET_10 ;
wire ZCTSNET_12 ;
wire [31:1] actuator_duty_cycles ;
wire \_gOb51_actuator_duty_cycles[8] ;
wire \_gOb7_actuator_duty_cycles[7] ;
wire \_gOb31_actuator_duty_cycles[4] ;
wire \_gOb27_actuator_duty_cycles[0] ;
supply1 VDD ;
supply0 VSS ;
wire dftopt3 ;
wire dftopt7 ;
wire dftopt39 ;
wire dftopt41 ;
wire dftopt51 ;
wire dftopt52 ;
wire dftopt53 ;
wire dftopt54 ;
wire ZBUF_224_0 ;
wire dftopt30 ;
wire ZBUF_516_0 ;
wire dftopt34_gOb56 ;
wire dftopt47 ;
wire SYNOPSYS_UNCONNECTED_1 ;
wire SYNOPSYS_UNCONNECTED_2 ;
wire SYNOPSYS_UNCONNECTED_3 ;
wire SYNOPSYS_UNCONNECTED_4 ;
wire SYNOPSYS_UNCONNECTED_5 ;
wire SYNOPSYS_UNCONNECTED_6 ;
wire SYNOPSYS_UNCONNECTED_7 ;
wire SYNOPSYS_UNCONNECTED_8 ;
wire SYNOPSYS_UNCONNECTED_9 ;
wire SYNOPSYS_UNCONNECTED_10 ;
wire SYNOPSYS_UNCONNECTED_11 ;
wire SYNOPSYS_UNCONNECTED_12 ;
wire SYNOPSYS_UNCONNECTED_13 ;
wire SYNOPSYS_UNCONNECTED_14 ;
wire SYNOPSYS_UNCONNECTED_15 ;
wire SYNOPSYS_UNCONNECTED_16 ;
wire SYNOPSYS_UNCONNECTED_17 ;
wire SYNOPSYS_UNCONNECTED_18 ;
wire SYNOPSYS_UNCONNECTED_19 ;
wire SYNOPSYS_UNCONNECTED_20 ;
wire SYNOPSYS_UNCONNECTED_21 ;
wire SYNOPSYS_UNCONNECTED_22 ;
wire SYNOPSYS_UNCONNECTED_23 ;
wire SYNOPSYS_UNCONNECTED_24 ;
wire SYNOPSYS_UNCONNECTED_25 ;
wire SYNOPSYS_UNCONNECTED_26 ;
wire SYNOPSYS_UNCONNECTED_27 ;
wire SYNOPSYS_UNCONNECTED_28 ;
wire SYNOPSYS_UNCONNECTED_29 ;
wire SYNOPSYS_UNCONNECTED_30 ;
wire SYNOPSYS_UNCONNECTED_31 ;
wire SYNOPSYS_UNCONNECTED_32 ;
wire SYNOPSYS_UNCONNECTED_33 ;
wire SYNOPSYS_UNCONNECTED_34 ;
wire SYNOPSYS_UNCONNECTED_35 ;
wire SYNOPSYS_UNCONNECTED_36 ;
wire SYNOPSYS_UNCONNECTED_37 ;
wire SYNOPSYS_UNCONNECTED_38 ;
wire SYNOPSYS_UNCONNECTED_39 ;
wire SYNOPSYS_UNCONNECTED_40 ;
wire SYNOPSYS_UNCONNECTED_41 ;
wire SYNOPSYS_UNCONNECTED_42 ;
wire SYNOPSYS_UNCONNECTED_43 ;
wire SYNOPSYS_UNCONNECTED_44 ;
wire SYNOPSYS_UNCONNECTED_45 ;
wire SYNOPSYS_UNCONNECTED_46 ;
wire SYNOPSYS_UNCONNECTED_47 ;
wire SYNOPSYS_UNCONNECTED_48 ;
wire SYNOPSYS_UNCONNECTED_49 ;
wire SYNOPSYS_UNCONNECTED_50 ;
wire SYNOPSYS_UNCONNECTED_51 ;
wire SYNOPSYS_UNCONNECTED_52 ;
wire SYNOPSYS_UNCONNECTED_53 ;

assign actuator_duty_cycles[9] = \actuator_duty_cycles[9] ;
assign actuator_duty_cycles[8] = \actuator_duty_cycles[8] ;
assign actuator_duty_cycles[7] = \actuator_duty_cycles[7] ;
assign actuator_duty_cycles[6] = \actuator_duty_cycles[6] ;
assign actuator_duty_cycles[5] = \actuator_duty_cycles[5] ;
assign actuator_duty_cycles[4] = \actuator_duty_cycles[4] ;

aor22d1 U4 ( .A1 ( n1 ) , .A2 ( n36 ) , .B1 ( n3 ) , .B2 ( test_so_gOb0 ) , 
    .Z ( n79 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U6 ( .A1 ( \_gOb27_actuator_duty_cycles[0] ) , .A2 ( n16 ) , 
    .B1 ( digital_data[24] ) , .B2 ( ZBUF_516_0 ) , .Z ( n81 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U7 ( .A1 ( actuator_duty_cycles[1] ) , .A2 ( n16 ) , 
    .B1 ( digital_data[25] ) , .B2 ( ZBUF_516_0 ) , .Z ( n82 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U8 ( .A1 ( actuator_duty_cycles[2] ) , .A2 ( n16 ) , 
    .B1 ( digital_data[26] ) , .B2 ( ZBUF_516_0 ) , .Z ( n83 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U9 ( .A1 ( actuator_duty_cycles[3] ) , .A2 ( n16 ) , 
    .B1 ( digital_data[27] ) , .B2 ( ZBUF_516_0 ) , .Z ( n84 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U10 ( .A1 ( \_gOb31_actuator_duty_cycles[4] ) , .A2 ( n16 ) , 
    .B1 ( digital_data[28] ) , .B2 ( ZBUF_516_0 ) , .Z ( n85 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U11 ( .A1 ( \actuator_duty_cycles[5] ) , .A2 ( n16 ) , 
    .B1 ( digital_data[29] ) , .B2 ( ZBUF_516_0 ) , .Z ( n86 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U12 ( .A1 ( dftopt9 ) , .A2 ( n16 ) , .B1 ( digital_data[30] ) , 
    .B2 ( ZBUF_516_0 ) , .Z ( n87 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U13 ( .A1 ( \_gOb7_actuator_duty_cycles[7] ) , .A2 ( n16 ) , 
    .B1 ( digital_data[31] ) , .B2 ( ZBUF_516_0 ) , .Z ( n88 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
oai222d1 U15 ( .A1 ( n6 ) , .A2 ( n77 ) , .B1 ( n8 ) , .B2 ( n119 ) , 
    .C1 ( ZBUF_224_0 ) , .C2 ( n35 ) , .ZN ( n89 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
oai222d1 U17 ( .A1 ( n6 ) , .A2 ( n43 ) , .B1 ( n8 ) , .B2 ( n118 ) , 
    .C1 ( ZBUF_224_0 ) , .C2 ( n32 ) , .ZN ( n90 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
oai222d1 U19 ( .A1 ( n6 ) , .A2 ( n42 ) , .B1 ( n8 ) , .B2 ( n117 ) , 
    .C1 ( ZBUF_224_0 ) , .C2 ( n31 ) , .ZN ( n91 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
oai222d1 U21 ( .A1 ( n6 ) , .A2 ( n41 ) , .B1 ( n8 ) , .B2 ( n116 ) , 
    .C1 ( ZBUF_224_0 ) , .C2 ( n30 ) , .ZN ( n92 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
oai222d1 U23 ( .A1 ( n6 ) , .A2 ( n40 ) , .B1 ( n8 ) , .B2 ( n115 ) , 
    .C1 ( ZBUF_224_0 ) , .C2 ( n29 ) , .ZN ( n93 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
oai222d1 U25 ( .A1 ( n6 ) , .A2 ( n39 ) , .B1 ( n8 ) , .B2 ( n114 ) , 
    .C1 ( ZBUF_224_0 ) , .C2 ( n28 ) , .ZN ( n94 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
oai222d1 U27 ( .A1 ( n6 ) , .A2 ( n38 ) , .B1 ( n8 ) , .B2 ( n113 ) , 
    .C1 ( ZBUF_224_0 ) , .C2 ( n27 ) , .ZN ( n95 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
oai222d1 U29 ( .A1 ( n6 ) , .A2 ( n37 ) , .B1 ( n8 ) , .B2 ( n80 ) , 
    .C1 ( ZBUF_224_0 ) , .C2 ( n26 ) , .ZN ( n96 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
oai222d1 U34 ( .A1 ( n119 ) , .A2 ( n33 ) , .B1 ( n77 ) , .B2 ( n34 ) , 
    .C1 ( n17 ) , .C2 ( n25 ) , .ZN ( n97 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oai222d1 U38 ( .A1 ( n118 ) , .A2 ( n33 ) , .B1 ( n43 ) , .B2 ( n34 ) , 
    .C1 ( n17 ) , .C2 ( n24 ) , .ZN ( n98 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oai222d1 U42 ( .A1 ( n117 ) , .A2 ( n33 ) , .B1 ( n42 ) , .B2 ( n34 ) , 
    .C1 ( n17 ) , .C2 ( n23 ) , .ZN ( n99 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oai222d1 U46 ( .A1 ( n116 ) , .A2 ( n33 ) , .B1 ( n41 ) , .B2 ( n34 ) , 
    .C1 ( n17 ) , .C2 ( n22 ) , .ZN ( n100 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oai222d1 U50 ( .A1 ( n115 ) , .A2 ( n33 ) , .B1 ( n40 ) , .B2 ( n34 ) , 
    .C1 ( n17 ) , .C2 ( n21 ) , .ZN ( n101 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oai222d1 U54 ( .A1 ( n114 ) , .A2 ( n33 ) , .B1 ( n39 ) , .B2 ( n34 ) , 
    .C1 ( n17 ) , .C2 ( n20 ) , .ZN ( n102 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oai222d1 U58 ( .A1 ( n113 ) , .A2 ( n33 ) , .B1 ( n38 ) , .B2 ( n34 ) , 
    .C1 ( n17 ) , .C2 ( n19 ) , .ZN ( n103 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oai222d1 U62 ( .A1 ( n80 ) , .A2 ( n33 ) , .B1 ( n37 ) , .B2 ( n34 ) , 
    .C1 ( n17 ) , .C2 ( n18 ) , .ZN ( n104 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U70 ( .A1 ( actuator_duty_cycles[24] ) , .A2 ( n44 ) , 
    .B1 ( digital_data[0] ) , .B2 ( n17 ) , .Z ( n105 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
aor22d1 U71 ( .A1 ( actuator_duty_cycles[25] ) , .A2 ( n44 ) , 
    .B1 ( digital_data[1] ) , .B2 ( n17 ) , .Z ( n106 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
aor22d1 U72 ( .A1 ( actuator_duty_cycles[26] ) , .A2 ( n44 ) , 
    .B1 ( digital_data[2] ) , .B2 ( n17 ) , .Z ( n107 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
aor22d1 U73 ( .A1 ( actuator_duty_cycles[27] ) , .A2 ( n44 ) , 
    .B1 ( digital_data[3] ) , .B2 ( n17 ) , .Z ( n108 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
aor22d1 U74 ( .A1 ( actuator_duty_cycles[28] ) , .A2 ( n44 ) , 
    .B1 ( digital_data[4] ) , .B2 ( n17 ) , .Z ( n109 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
aor22d1 U75 ( .A1 ( actuator_duty_cycles[29] ) , .A2 ( n44 ) , 
    .B1 ( digital_data[5] ) , .B2 ( n17 ) , .Z ( n110 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
aor22d1 U76 ( .A1 ( actuator_duty_cycles[30] ) , .A2 ( n44 ) , 
    .B1 ( digital_data[6] ) , .B2 ( n17 ) , .Z ( n111 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
aor22d1 U77 ( .A1 ( actuator_duty_cycles[31] ) , .A2 ( n44 ) , 
    .B1 ( digital_data[7] ) , .B2 ( n17 ) , .Z ( n112 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nd12d1 U31 ( .A1 ( actuator_active_mask_1_ ) , .A2 ( n4 ) , .ZN ( n8 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d0 U32 ( .A1 ( n4 ) , .A2 ( mode ) , .ZN ( n6 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nd02d1 U64 ( .A1 ( n17 ) , .A2 ( n1 ) , .ZN ( n34 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nd02d1 U67 ( .A1 ( n17 ) , .A2 ( mode ) , .ZN ( n33 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
actuator_pwm_gen_test_0 PWM_GEN_0__pwm_inst ( .clk ( ZCTSNET_12 ) , 
    .rst ( HFSNET_2 ) , .duty_cycle_in ( actuator_duty_cycles[31:24] ) , 
    .freeze ( freeze ) , .active ( actuator_active_mask_1_ ) , 
    .pwm_out ( pwm_out[0] ) , .test_si ( SYNOPSYS_UNCONNECTED_1 ) , 
    .test_so ( SYNOPSYS_UNCONNECTED_2 ) , .test_se ( HFSNET_8 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) , .dftopt1 ( SYNOPSYS_UNCONNECTED_3 ) , 
    .\pwm_duty[7] ( dftopt3 ) , .\pwm_duty[3] ( SYNOPSYS_UNCONNECTED_4 ) , 
    .\pwm_counter[1] ( SYNOPSYS_UNCONNECTED_5 ) , 
    .dftopt2 ( SYNOPSYS_UNCONNECTED_6 ) , 
    .\pwm_counter[2] ( SYNOPSYS_UNCONNECTED_7 ) , 
    .dftopt3 ( SYNOPSYS_UNCONNECTED_8 ) , .HFSNET_0 ( HFSNET_4 ) , 
    .HFSNET_1 ( HFSNET_10 ) , .dftopt28 ( SYNOPSYS_UNCONNECTED_9 ) , 
    .\pwm_counter[7] ( SYNOPSYS_UNCONNECTED_10 ) , 
    .dftopt29 ( SYNOPSYS_UNCONNECTED_11 ) , 
    .\pwm_duty[2] ( SYNOPSYS_UNCONNECTED_12 ) , 
    .\pwm_counter[0] ( dftopt34_gOb56 ) , 
    .dftopt36 ( actuator_duty_cycles[18] ) , .dftopt37 ( dftopt41 ) , 
    .dftopt38 ( dftopt51 ) , .\pwm_duty[1] ( dftopt52 ) ) ;
actuator_pwm_gen_test_1 PWM_GEN_1__pwm_inst ( .clk ( clk ) , .rst ( rst ) , 
    .duty_cycle_in ( actuator_duty_cycles[23:16] ) , .freeze ( freeze ) , 
    .active ( actuator_active_mask_1_ ) , .pwm_out ( pwm_out[1] ) , 
    .test_si ( SYNOPSYS_UNCONNECTED_13 ) , 
    .test_so ( SYNOPSYS_UNCONNECTED_14 ) , .test_se ( HFSNET_6 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) , .dftopt1 ( SYNOPSYS_UNCONNECTED_15 ) , 
    .\pwm_counter[1] ( SYNOPSYS_UNCONNECTED_16 ) , 
    .dftopt2 ( SYNOPSYS_UNCONNECTED_17 ) , 
    .\pwm_duty[3] ( SYNOPSYS_UNCONNECTED_18 ) , 
    .\pwm_duty[5] ( SYNOPSYS_UNCONNECTED_19 ) , 
    .\pwm_counter[7] ( SYNOPSYS_UNCONNECTED_20 ) , .dftopt15 ( dftopt15 ) , 
    .\pwm_counter[2] ( dftopt16 ) , .dftopt17 ( SYNOPSYS_UNCONNECTED_21 ) , 
    .\pwm_duty[0] ( SYNOPSYS_UNCONNECTED_22 ) , .HFSNET_0 ( HFSNET_2 ) , 
    .HFSNET_1 ( HFSNET_3 ) , .HFSNET_2 ( HFSNET_7 ) , .HFSNET_3 ( HFSNET_8 ) , 
    .dftopt28 ( SYNOPSYS_UNCONNECTED_23 ) , .\pwm_duty[6] ( dftopt30 ) , 
    .\pwm_duty[2] ( SYNOPSYS_UNCONNECTED_24 ) , 
    .dftopt29 ( SYNOPSYS_UNCONNECTED_25 ) , 
    .dftopt30 ( SYNOPSYS_UNCONNECTED_26 ) , 
    .dftopt44 ( SYNOPSYS_UNCONNECTED_27 ) , 
    .\pwm_counter[4] ( SYNOPSYS_UNCONNECTED_28 ) , 
    .\pwm_duty[4] ( SYNOPSYS_UNCONNECTED_29 ) , 
    .dftopt3 ( SYNOPSYS_UNCONNECTED_30 ) , .ZCTSNET_4 ( ZCTSNET_12 ) , 
    .ZCTSNET_5 ( ZCTSNET_11 ) , .ZCTSNET_6 ( ctosc_gls_0 ) , 
    .dftopt0 ( dftopt5 ) , .dftopt32 ( dftopt32 ) , .dftopt35 ( dftopt35 ) , 
    .dftopt36 ( dftopt39 ) , .dftopt37 ( dftopt51 ) , 
    .dftopt38 ( dftopt34_gOb56 ) , .\pwm_duty[7] ( dftopt53 ) ) ;
actuator_pwm_gen_test_2 PWM_GEN_2__pwm_inst ( .clk ( ZCTSNET_11 ) , 
    .rst ( HFSNET_3 ) ,
    .duty_cycle_in ( { actuator_duty_cycles[15] , actuator_duty_cycles[14] , 
        actuator_duty_cycles[13] , actuator_duty_cycles[12] , 
        actuator_duty_cycles[11] , actuator_duty_cycles[10] , 
        \actuator_duty_cycles[9] , \_gOb51_actuator_duty_cycles[8] } ) ,
    .freeze ( freeze ) , .active ( n15 ) , .pwm_out ( pwm_out[2] ) , 
    .test_si ( SYNOPSYS_UNCONNECTED_31 ) , 
    .test_so ( SYNOPSYS_UNCONNECTED_32 ) , .test_se ( HFSNET_7 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) , .dftopt1 ( SYNOPSYS_UNCONNECTED_33 ) , 
    .\pwm_duty[7] ( SYNOPSYS_UNCONNECTED_34 ) , 
    .\pwm_duty[6] ( SYNOPSYS_UNCONNECTED_35 ) , .dftopt11 ( dftopt11 ) , 
    .\pwm_counter[0] ( SYNOPSYS_UNCONNECTED_36 ) , 
    .dftopt37 ( SYNOPSYS_UNCONNECTED_37 ) , .\pwm_counter[7] ( dftopt38 ) , 
    .dftopt38 ( SYNOPSYS_UNCONNECTED_38 ) , .dftopt40 ( dftopt13 ) , 
    .\pwm_duty[1] ( SYNOPSYS_UNCONNECTED_39 ) , .\pwm_duty[3] ( dftopt54 ) , 
    .\pwm_duty[0] ( dftopt55 ) ) ;
actuator_pwm_gen_test_3 PWM_GEN_3__pwm_inst ( .clk ( ctosc_gls_0 ) , 
    .rst ( rst ) ,
    .duty_cycle_in ( { \_gOb7_actuator_duty_cycles[7] , dftopt9 , 
        \actuator_duty_cycles[5] , \_gOb31_actuator_duty_cycles[4] , 
        actuator_duty_cycles[3] , actuator_duty_cycles[2] , 
        actuator_duty_cycles[1] , \_gOb27_actuator_duty_cycles[0] } ) ,
    .freeze ( freeze ) , .active ( n15 ) , .pwm_out ( pwm_out[3] ) , 
    .test_si ( SYNOPSYS_UNCONNECTED_40 ) , 
    .test_so ( SYNOPSYS_UNCONNECTED_41 ) , .test_se ( test_se ) , 
    .VDD ( VDD ) , .VSS ( VSS ) , .dftopt19 ( SYNOPSYS_UNCONNECTED_42 ) , 
    .\pwm_counter[1] ( SYNOPSYS_UNCONNECTED_43 ) , 
    .dftopt21 ( SYNOPSYS_UNCONNECTED_44 ) , 
    .\pwm_counter[0] ( SYNOPSYS_UNCONNECTED_45 ) , 
    .\pwm_counter[2] ( dftopt25 ) , .dftopt27 ( SYNOPSYS_UNCONNECTED_46 ) , 
    .\pwm_duty[4] ( SYNOPSYS_UNCONNECTED_47 ) , .HFSNET_0 ( HFSNET_1 ) , 
    .HFSNET_1 ( HFSNET_5 ) , .HFSNET_2 ( HFSNET_6 ) , .HFSNET_3 ( HFSNET_9 ) , 
    .\pwm_duty[2] ( dftopt26 ) , .dftopt1 ( SYNOPSYS_UNCONNECTED_48 ) , 
    .dftopt42 ( SYNOPSYS_UNCONNECTED_49 ) , 
    .\pwm_counter[6] ( SYNOPSYS_UNCONNECTED_50 ) , 
    .dftopt46 ( SYNOPSYS_UNCONNECTED_51 ) , .\pwm_duty[7] ( dftopt47 ) , 
    .dftopt49 ( SYNOPSYS_UNCONNECTED_52 ) , 
    .\pwm_duty[6] ( SYNOPSYS_UNCONNECTED_53 ) , .dftopt6 ( dftopt6 ) , 
    .dftopt7 ( dftopt7 ) ) ;
sdcrq1 actuator_duty_cycles_reg_0__7_ ( .D ( n112 ) , .SD ( dftopt3 ) , 
    .SC ( HFSNET_10 ) , .CP ( ZCTSNET_12 ) , .CDN ( HFSNET_4 ) , 
    .Q ( actuator_duty_cycles[31] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_0__6_ ( .D ( n111 ) , 
    .SD ( actuator_duty_cycles[29] ) , .SC ( HFSNET_10 ) , 
    .CP ( ZCTSNET_12 ) , .CDN ( HFSNET_4 ) , .Q ( actuator_duty_cycles[30] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_0__5_ ( .D ( n110 ) , 
    .SD ( actuator_duty_cycles[31] ) , .SC ( HFSNET_10 ) , 
    .CP ( ZCTSNET_12 ) , .CDN ( HFSNET_4 ) , .Q ( actuator_duty_cycles[29] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_0__4_ ( .D ( n109 ) , 
    .SD ( actuator_duty_cycles[30] ) , .SC ( HFSNET_10 ) , 
    .CP ( ZCTSNET_12 ) , .CDN ( HFSNET_4 ) , .Q ( actuator_duty_cycles[28] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_0__3_ ( .D ( n108 ) , 
    .SD ( actuator_duty_cycles[28] ) , .SC ( HFSNET_10 ) , 
    .CP ( ZCTSNET_12 ) , .CDN ( HFSNET_4 ) , .Q ( actuator_duty_cycles[27] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_0__2_ ( .D ( n107 ) , 
    .SD ( actuator_duty_cycles[25] ) , .SC ( HFSNET_10 ) , 
    .CP ( ZCTSNET_12 ) , .CDN ( HFSNET_4 ) , .Q ( actuator_duty_cycles[26] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_0__1_ ( .D ( n106 ) , .SD ( dftopt52 ) , 
    .SC ( HFSNET_8 ) , .CP ( ZCTSNET_12 ) , .CDN ( HFSNET_2 ) , 
    .Q ( actuator_duty_cycles[25] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_0__0_ ( .D ( n105 ) , 
    .SD ( actuator_duty_cycles[26] ) , .SC ( HFSNET_8 ) , .CP ( ZCTSNET_12 ) , 
    .CDN ( HFSNET_2 ) , .Q ( actuator_duty_cycles[24] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_3__7_ ( .D ( n88 ) , .SD ( dftopt47 ) , 
    .SC ( HFSNET_9 ) , .CP ( ctosc_gls_0 ) , .CDN ( HFSNET_5 ) , 
    .Q ( \_gOb7_actuator_duty_cycles[7] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_3__6_ ( .D ( n87 ) , .SD ( dftopt26 ) , 
    .SC ( HFSNET_9 ) , .CP ( ctosc_gls_0 ) , .CDN ( HFSNET_5 ) , 
    .Q ( dftopt9 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_3__5_ ( .D ( n86 ) , 
    .SD ( \_gOb31_actuator_duty_cycles[4] ) , .SC ( HFSNET_9 ) , 
    .CP ( ctosc_gls_0 ) , .CDN ( HFSNET_5 ) , 
    .Q ( \actuator_duty_cycles[5] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_3__4_ ( .D ( n85 ) , 
    .SD ( actuator_duty_cycles[2] ) , .SC ( HFSNET_9 ) , .CP ( ctosc_gls_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( \_gOb31_actuator_duty_cycles[4] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_3__3_ ( .D ( n84 ) , .SD ( dftopt29 ) , 
    .SC ( HFSNET_9 ) , .CP ( ctosc_gls_0 ) , .CDN ( HFSNET_5 ) , 
    .Q ( actuator_duty_cycles[3] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_3__2_ ( .D ( n83 ) , .SD ( dftopt0 ) , 
    .SC ( HFSNET_9 ) , .CP ( ctosc_gls_0 ) , .CDN ( HFSNET_5 ) , 
    .Q ( actuator_duty_cycles[2] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_3__1_ ( .D ( n82 ) , 
    .SD ( \_gOb27_actuator_duty_cycles[0] ) , .SC ( HFSNET_9 ) , 
    .CP ( ctosc_gls_0 ) , .CDN ( rst ) , .Q ( actuator_duty_cycles[1] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_3__0_ ( .D ( n81 ) , .SD ( dftopt7 ) , 
    .SC ( HFSNET_6 ) , .CP ( ctosc_gls_0 ) , .CDN ( rst ) , 
    .Q ( \_gOb27_actuator_duty_cycles[0] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_1__7_ ( .D ( n104 ) , 
    .SD ( actuator_duty_cycles[16] ) , .SC ( HFSNET_10 ) , 
    .CP ( ZCTSNET_12 ) , .CDN ( HFSNET_4 ) , .Q ( actuator_duty_cycles[23] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_1__6_ ( .D ( n103 ) , 
    .SD ( \_gOb51_actuator_duty_cycles[8] ) , .SC ( HFSNET_7 ) , 
    .CP ( ZCTSNET_11 ) , .CDN ( HFSNET_3 ) , .Q ( actuator_duty_cycles[22] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_1__5_ ( .D ( n102 ) , .SD ( dftopt39 ) , 
    .SC ( HFSNET_10 ) , .CP ( ZCTSNET_12 ) , .CDN ( HFSNET_4 ) , 
    .Q ( actuator_duty_cycles[21] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_1__4_ ( .D ( n101 ) , .SD ( dftopt41 ) , 
    .SC ( HFSNET_10 ) , .CP ( ZCTSNET_12 ) , .CDN ( HFSNET_4 ) , 
    .Q ( actuator_duty_cycles[20] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_1__3_ ( .D ( n100 ) , 
    .SD ( actuator_duty_cycles[20] ) , .SC ( HFSNET_10 ) , 
    .CP ( ZCTSNET_12 ) , .CDN ( HFSNET_4 ) , .Q ( actuator_duty_cycles[19] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_1__2_ ( .D ( n99 ) , 
    .SD ( actuator_duty_cycles[15] ) , .SC ( HFSNET_10 ) , 
    .CP ( ZCTSNET_12 ) , .CDN ( HFSNET_4 ) , .Q ( actuator_duty_cycles[18] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_1__1_ ( .D ( n98 ) , .SD ( dftopt53 ) , 
    .SC ( HFSNET_7 ) , .CP ( ZCTSNET_11 ) , .CDN ( HFSNET_3 ) , 
    .Q ( actuator_duty_cycles[17] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_1__0_ ( .D ( n97 ) , 
    .SD ( actuator_duty_cycles[19] ) , .SC ( HFSNET_10 ) , 
    .CP ( ZCTSNET_12 ) , .CDN ( HFSNET_4 ) , .Q ( actuator_duty_cycles[16] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_2__7_ ( .D ( n96 ) , 
    .SD ( actuator_duty_cycles[12] ) , .SC ( HFSNET_10 ) , 
    .CP ( ZCTSNET_12 ) , .CDN ( HFSNET_4 ) , .Q ( actuator_duty_cycles[15] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_2__6_ ( .D ( n95 ) , 
    .SD ( actuator_duty_cycles[11] ) , .SC ( HFSNET_7 ) , .CP ( ZCTSNET_11 ) , 
    .CDN ( HFSNET_3 ) , .Q ( actuator_duty_cycles[14] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_2__5_ ( .D ( n94 ) , 
    .SD ( actuator_duty_cycles[17] ) , .SC ( HFSNET_7 ) , .CP ( ZCTSNET_11 ) , 
    .CDN ( HFSNET_3 ) , .Q ( actuator_duty_cycles[13] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_2__4_ ( .D ( n93 ) , 
    .SD ( actuator_duty_cycles[21] ) , .SC ( HFSNET_10 ) , 
    .CP ( ZCTSNET_12 ) , .CDN ( HFSNET_4 ) , .Q ( actuator_duty_cycles[12] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_2__3_ ( .D ( n92 ) , .SD ( dftopt54 ) , 
    .SC ( HFSNET_7 ) , .CP ( ZCTSNET_11 ) , .CDN ( HFSNET_3 ) , 
    .Q ( actuator_duty_cycles[11] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_2__2_ ( .D ( n91 ) , 
    .SD ( actuator_duty_cycles[13] ) , .SC ( HFSNET_7 ) , .CP ( ZCTSNET_11 ) , 
    .CDN ( HFSNET_3 ) , .Q ( actuator_duty_cycles[10] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_2__1_ ( .D ( n90 ) , 
    .SD ( actuator_duty_cycles[14] ) , .SC ( HFSNET_7 ) , .CP ( ZCTSNET_11 ) , 
    .CDN ( HFSNET_3 ) , .Q ( \actuator_duty_cycles[9] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 actuator_duty_cycles_reg_2__0_ ( .D ( n89 ) , .SD ( test_so_gOb0 ) , 
    .SC ( HFSNET_7 ) , .CP ( ZCTSNET_11 ) , .CDN ( HFSNET_3 ) , 
    .Q ( \_gOb51_actuator_duty_cycles[8] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 bank_reg ( .D ( n79 ) , .SD ( dftopt30 ) , .SC ( HFSNET_7 ) , 
    .CP ( ZCTSNET_11 ) , .CDN ( HFSNET_3 ) , .Q ( test_so_gOb0 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
nr02d1 U3 ( .A1 ( test_so_gOb0 ) , .A2 ( mode ) , .ZN ( n1 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
buffd2 HFSBUF_5222_7 ( .I ( HFSNET_5 ) , .Z ( HFSNET_4 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
buffd3 HFSBUF_386_16 ( .I ( HFSNET_9 ) , .Z ( HFSNET_10 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d2 U16 ( .I ( n44 ) , .ZN ( n17 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d1 U18 ( .I ( ZBUF_516_0 ) , .ZN ( n16 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U20 ( .I ( n1 ) , .ZN ( n15 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nr02d0 ctmTdsLR_1_400 ( .A1 ( n1 ) , .A2 ( n3 ) , .ZN ( n4 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
buffd1 ZBUF_224_inst_402 ( .I ( n4 ) , .Z ( ZBUF_224_0 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nd02d1 U26 ( .A1 ( n36 ) , .A2 ( actuator_active_mask_1_ ) , .ZN ( n44 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U28 ( .I ( n3 ) , .ZN ( n36 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
buffd7 ZCTSBUF_3493_102 ( .I ( ZCTSNET_13 ) , .Z ( ZCTSNET_12 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
buffd1 ZBUF_516_inst_404 ( .I ( n4 ) , .Z ( ZBUF_516_0 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U40 ( .I ( actuator_duty_cycles[16] ) , .ZN ( n25 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U41 ( .I ( actuator_duty_cycles[17] ) , .ZN ( n24 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U43 ( .I ( actuator_duty_cycles[18] ) , .ZN ( n23 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U44 ( .I ( actuator_duty_cycles[19] ) , .ZN ( n22 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U45 ( .I ( actuator_duty_cycles[20] ) , .ZN ( n21 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U47 ( .I ( actuator_duty_cycles[21] ) , .ZN ( n20 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U48 ( .I ( actuator_duty_cycles[22] ) , .ZN ( n19 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U49 ( .I ( actuator_duty_cycles[23] ) , .ZN ( n18 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nd12d0 U51 ( .A1 ( freeze ) , .A2 ( data_valid ) , .ZN ( n3 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nd02d1 U52 ( .A1 ( test_so_gOb0 ) , .A2 ( HFSNET_0 ) , 
    .ZN ( actuator_active_mask_1_ ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U53 ( .I ( \_gOb51_actuator_duty_cycles[8] ) , .ZN ( n35 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U55 ( .I ( \actuator_duty_cycles[9] ) , .ZN ( n32 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U56 ( .I ( actuator_duty_cycles[10] ) , .ZN ( n31 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U57 ( .I ( actuator_duty_cycles[11] ) , .ZN ( n30 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U59 ( .I ( actuator_duty_cycles[12] ) , .ZN ( n29 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U60 ( .I ( actuator_duty_cycles[13] ) , .ZN ( n28 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U61 ( .I ( actuator_duty_cycles[14] ) , .ZN ( n27 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U63 ( .I ( actuator_duty_cycles[15] ) , .ZN ( n26 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d1 U65 ( .I ( digital_data[8] ) , .ZN ( n119 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U66 ( .I ( digital_data[9] ) , .ZN ( n118 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U68 ( .I ( digital_data[10] ) , .ZN ( n117 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U69 ( .I ( digital_data[11] ) , .ZN ( n116 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U78 ( .I ( digital_data[12] ) , .ZN ( n115 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U79 ( .I ( digital_data[13] ) , .ZN ( n114 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U80 ( .I ( digital_data[14] ) , .ZN ( n113 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U81 ( .I ( digital_data[15] ) , .ZN ( n80 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U82 ( .I ( digital_data[16] ) , .ZN ( n77 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U116 ( .I ( digital_data[17] ) , .ZN ( n43 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U117 ( .I ( digital_data[18] ) , .ZN ( n42 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U118 ( .I ( digital_data[19] ) , .ZN ( n41 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U119 ( .I ( digital_data[20] ) , .ZN ( n40 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U120 ( .I ( digital_data[21] ) , .ZN ( n39 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U121 ( .I ( digital_data[22] ) , .ZN ( n38 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U122 ( .I ( digital_data[23] ) , .ZN ( n37 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
endmodule


module addr_counter_WIDTH3_MAX_COUNT7_test_1 ( clk , rst , mode_en , tick_en , 
    sensor_sel , test_si , test_se , VDD , VSS , dftopt24 , HFSNET_0 , 
    HFSNET_1 , HFSNET_2 , dftopt1 , dftopt42 , dftopt3 , dftopt32 ) ;
input  clk ;
input  rst ;
input  mode_en ;
input  tick_en ;
output [7:0] sensor_sel ;
input  test_si ;
input  test_se ;
input  VDD ;
input  VSS ;
input  dftopt24 ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;
input  dftopt1 ;
input  dftopt42 ;
input  dftopt3 ;
input  dftopt32 ;

wire n16 ;
wire n17 ;
wire n18 ;
wire n19 ;
wire n20 ;
wire n21 ;
wire n22 ;
wire n23 ;
wire n24 ;
wire n25 ;
wire n26 ;
wire n27 ;
wire n28 ;
wire n29 ;
wire n30 ;
wire n31 ;
wire n32 ;
wire n33 ;
wire U6_ML_int_2__0_ ;
wire U6_ML_int_2__1_ ;
wire n34 ;
wire n35 ;
wire tmp_net4 ;
wire n39 ;
wire n40 ;
wire tmp_net5 ;
wire [2:0] cnt ;
supply1 VDD ;
supply0 VSS ;
wire tmp_net6 ;
wire tmp_net7 ;
wire tmp_net34 ;
wire tmp_net35 ;
wire tmp_net36 ;
wire tmp_net37 ;

nr02d1 U17 ( .A1 ( mode_en ) , .A2 ( n17 ) , .ZN ( n16 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
aoim22d1 ctmTdsLR_1_70 ( .A1 ( n19 ) , .A2 ( cnt[2] ) , .B1 ( n19 ) , 
    .B2 ( cnt[2] ) , .Z ( n18 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoim22d1 ctmTdsLR_1_71 ( .A1 ( n21 ) , .A2 ( cnt[1] ) , .B1 ( n21 ) , 
    .B2 ( cnt[1] ) , .Z ( n20 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oaim22d1 ctmTdsLR_1_72 ( .A1 ( cnt[0] ) , .A2 ( tick_en ) , .B1 ( cnt[0] ) , 
    .B2 ( tick_en ) , .ZN ( n22 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd03d0 ctmTdsLR_1_93 ( .A1 ( n17 ) , .A2 ( n40 ) , .A3 ( U6_ML_int_2__0_ ) , 
    .ZN ( tmp_net34 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oaim21d1 ctmTdsLR_2_94 ( .B1 ( n16 ) , .B2 ( sensor_sel[0] ) , 
    .A ( tmp_net34 ) , .ZN ( n23 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd03d1 ctmTdsLR_1_95 ( .A1 ( n17 ) , .A2 ( n35 ) , .A3 ( n40 ) , 
    .ZN ( tmp_net35 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oaim21d1 ctmTdsLR_2_96 ( .B1 ( n16 ) , .B2 ( sensor_sel[3] ) , 
    .A ( tmp_net35 ) , .ZN ( n26 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 cnt_reg_2_ ( .D ( n31 ) , .SD ( cnt[0] ) , .SC ( test_se ) , 
    .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[2] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 cnt_reg_1_ ( .D ( n32 ) , .SD ( sensor_sel[3] ) , .SC ( test_se ) , 
    .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[1] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 cnt_reg_0_ ( .D ( n33 ) , .SD ( cnt[1] ) , .SC ( test_se ) , 
    .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[0] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_7_ ( .D ( n30 ) , .SD ( sensor_sel[6] ) , 
    .SC ( HFSNET_2 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[7] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_6_ ( .D ( n29 ) , .SD ( dftopt32 ) , .SC ( HFSNET_2 ) , 
    .CP ( clk ) , .CDN ( HFSNET_1 ) , .Q ( sensor_sel[6] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_5_ ( .D ( n28 ) , .SD ( sensor_sel[7] ) , 
    .SC ( HFSNET_2 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[5] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_4_ ( .D ( n27 ) , .SD ( cnt[2] ) , .SC ( test_se ) , 
    .CP ( clk ) , .CDN ( rst ) , .Q ( sensor_sel[4] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_3_ ( .D ( n26 ) , .SD ( sensor_sel[1] ) , 
    .SC ( HFSNET_2 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[3] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_2_ ( .D ( n25 ) , .SD ( sensor_sel[4] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( rst ) , .Q ( sensor_sel[2] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_1_ ( .D ( n24 ) , .SD ( sensor_sel[5] ) , 
    .SC ( HFSNET_2 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[1] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_0_ ( .D ( n23 ) , .SD ( sensor_sel[2] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( rst ) , .Q ( sensor_sel[0] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd03d0 ctmTdsLR_1_30 ( .A1 ( n17 ) , .A2 ( U6_ML_int_2__1_ ) , .A3 ( n40 ) , 
    .ZN ( tmp_net4 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oaim21d1 ctmTdsLR_2_31 ( .B1 ( n16 ) , .B2 ( sensor_sel[1] ) , 
    .A ( tmp_net4 ) , .ZN ( n24 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd03d1 ctmTdsLR_1_32 ( .A1 ( n17 ) , .A2 ( n34 ) , .A3 ( n40 ) , 
    .ZN ( tmp_net5 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
an02d2 U18 ( .A1 ( tick_en ) , .A2 ( HFSNET_0 ) , .Z ( n17 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nd03d0 ctmTdsLR_1_97 ( .A1 ( n17 ) , .A2 ( U6_ML_int_2__0_ ) , 
    .A3 ( cnt[2] ) , .ZN ( tmp_net36 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oaim21d1 ctmTdsLR_2_98 ( .B1 ( n16 ) , .B2 ( sensor_sel[4] ) , 
    .A ( tmp_net36 ) , .ZN ( n27 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nr02d0 U23 ( .A1 ( n18 ) , .A2 ( mode_en ) , .ZN ( n31 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nd03d1 U24 ( .A1 ( tick_en ) , .A2 ( cnt[0] ) , .A3 ( cnt[1] ) , .ZN ( n19 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
nr02d0 U36 ( .A1 ( mode_en ) , .A2 ( n22 ) , .ZN ( n33 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nr02d0 U37 ( .A1 ( n20 ) , .A2 ( mode_en ) , .ZN ( n32 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nd02d1 U38 ( .A1 ( tick_en ) , .A2 ( cnt[0] ) , .ZN ( n21 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U39 ( .I ( cnt[0] ) , .ZN ( n39 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
an02d0 U40 ( .A1 ( cnt[1] ) , .A2 ( n39 ) , .Z ( n34 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nr02d0 U41 ( .A1 ( cnt[1] ) , .A2 ( n39 ) , .ZN ( U6_ML_int_2__1_ ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
an02d0 U42 ( .A1 ( cnt[1] ) , .A2 ( cnt[0] ) , .Z ( n35 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nr02d0 U43 ( .A1 ( cnt[1] ) , .A2 ( cnt[0] ) , .ZN ( U6_ML_int_2__0_ ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d1 U44 ( .I ( cnt[2] ) , .ZN ( n40 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oaim21d1 ctmTdsLR_2_33 ( .B1 ( n16 ) , .B2 ( sensor_sel[2] ) , 
    .A ( tmp_net5 ) , .ZN ( n25 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd03d1 ctmTdsLR_1_99 ( .A1 ( n17 ) , .A2 ( n35 ) , .A3 ( cnt[2] ) , 
    .ZN ( tmp_net37 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oaim21d1 ctmTdsLR_2_100 ( .B1 ( n16 ) , .B2 ( sensor_sel[7] ) , 
    .A ( tmp_net37 ) , .ZN ( n30 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd03d1 ctmTdsLR_1_34 ( .A1 ( n17 ) , .A2 ( U6_ML_int_2__1_ ) , 
    .A3 ( cnt[2] ) , .ZN ( tmp_net6 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oaim21d1 ctmTdsLR_2_35 ( .B1 ( n16 ) , .B2 ( sensor_sel[5] ) , 
    .A ( tmp_net6 ) , .ZN ( n28 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd03d1 ctmTdsLR_1_36 ( .A1 ( n17 ) , .A2 ( n34 ) , .A3 ( cnt[2] ) , 
    .ZN ( tmp_net7 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oaim21d1 ctmTdsLR_2_37 ( .B1 ( n16 ) , .B2 ( sensor_sel[6] ) , 
    .A ( tmp_net7 ) , .ZN ( n29 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


module addr_counter_WIDTH3_MAX_COUNT7_test_0 ( clk , rst , mode_en , tick_en , 
    sensor_sel , test_si , test_se , VDD , VSS , dftopt18 , dftopt19 , 
    dftopt24 , dftopt25 , dftopt26 , \cnt[0] , dftopt27 , \cnt[1] , HFSNET_0 , 
    HFSNET_1 , HFSNET_2 , dftopt1 , dftopt3 , \cnt[2] , ZCTSNET_3 , dftopt29 , 
    dftopt30 ) ;
input  clk ;
input  rst ;
input  mode_en ;
input  tick_en ;
output [7:0] sensor_sel ;
input  test_si ;
input  test_se ;
input  VDD ;
input  VSS ;
input  dftopt18 ;
input  dftopt19 ;
input  dftopt24 ;
input  dftopt25 ;
input  dftopt26 ;
output \cnt[0] ;
input  dftopt27 ;
output \cnt[1] ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;
input  dftopt1 ;
input  dftopt3 ;
output \cnt[2] ;
input  ZCTSNET_3 ;
input  dftopt29 ;
input  dftopt30 ;

wire n16 ;
wire n17 ;
wire n18 ;
wire n19 ;
wire n20 ;
wire n21 ;
wire n22 ;
wire n23 ;
wire n24 ;
wire n25 ;
wire n26 ;
wire n27 ;
wire n28 ;
wire n29 ;
wire n30 ;
wire n31 ;
wire n32 ;
wire n33 ;
wire sll_264_ML_int_2__0_ ;
wire sll_264_ML_int_2__1_ ;
wire n34 ;
wire n35 ;
wire tmp_net12 ;
wire n39 ;
wire n40 ;
wire tmp_net13 ;
wire \_gOb50_cnt[1] ;
wire \_gOb28_cnt[0] ;
supply1 VDD ;
supply0 VSS ;
wire tmp_net14 ;
wire tmp_net15 ;
wire tmp_net16 ;
wire tmp_net17 ;
wire tmp_net18 ;
wire tmp_net19 ;

nr02d1 U16 ( .A1 ( mode_en ) , .A2 ( n17 ) , .ZN ( n16 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nd03d0 ctmTdsLR_1_55 ( .A1 ( n17 ) , .A2 ( sll_264_ML_int_2__1_ ) , 
    .A3 ( n40 ) , .ZN ( tmp_net16 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoim22d1 ctmTdsLR_1_67 ( .A1 ( n19 ) , .A2 ( \cnt[2] ) , .B1 ( n19 ) , 
    .B2 ( \cnt[2] ) , .Z ( n18 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoim22d1 ctmTdsLR_1_68 ( .A1 ( n21 ) , .A2 ( \_gOb50_cnt[1] ) , .B1 ( n21 ) , 
    .B2 ( \_gOb50_cnt[1] ) , .Z ( n20 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oaim21d1 ctmTdsLR_2_56 ( .B1 ( n16 ) , .B2 ( sensor_sel[1] ) , 
    .A ( tmp_net16 ) , .ZN ( n24 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd03d1 ctmTdsLR_1_57 ( .A1 ( n17 ) , .A2 ( n34 ) , .A3 ( n40 ) , 
    .ZN ( tmp_net17 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oaim22d1 ctmTdsLR_1_69 ( .A1 ( \_gOb28_cnt[0] ) , .A2 ( tick_en ) , 
    .B1 ( \_gOb28_cnt[0] ) , .B2 ( tick_en ) , .ZN ( n22 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
oaim21d1 ctmTdsLR_2_58 ( .B1 ( n16 ) , .B2 ( sensor_sel[2] ) , 
    .A ( tmp_net17 ) , .ZN ( n25 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 cnt_reg_2_ ( .D ( n31 ) , .SD ( dftopt29 ) , .SC ( test_se ) , 
    .CP ( ZCTSNET_3 ) , .CDN ( rst ) , .Q ( \cnt[2] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 cnt_reg_1_ ( .D ( n32 ) , .SD ( dftopt30 ) , .SC ( test_se ) , 
    .CP ( clk ) , .CDN ( rst ) , .Q ( \_gOb50_cnt[1] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 cnt_reg_0_ ( .D ( n33 ) , .SD ( \_gOb50_cnt[1] ) , .SC ( test_se ) , 
    .CP ( clk ) , .CDN ( rst ) , .Q ( \_gOb28_cnt[0] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_7_ ( .D ( n30 ) , .SD ( dftopt19 ) , .SC ( HFSNET_2 ) , 
    .CP ( clk ) , .CDN ( HFSNET_1 ) , .Q ( sensor_sel[7] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_6_ ( .D ( n29 ) , .SD ( sensor_sel[7] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( rst ) , .Q ( sensor_sel[6] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_5_ ( .D ( n28 ) , .SD ( sensor_sel[1] ) , 
    .SC ( HFSNET_2 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[5] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_4_ ( .D ( n27 ) , .SD ( \_gOb28_cnt[0] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( rst ) , .Q ( sensor_sel[4] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_3_ ( .D ( n26 ) , .SD ( sensor_sel[5] ) , 
    .SC ( HFSNET_2 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[3] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_2_ ( .D ( n25 ) , .SD ( sensor_sel[0] ) , 
    .SC ( HFSNET_2 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[2] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_1_ ( .D ( n24 ) , .SD ( sensor_sel[6] ) , 
    .SC ( HFSNET_2 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[1] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_0_ ( .D ( n23 ) , .SD ( dftopt26 ) , .SC ( HFSNET_2 ) , 
    .CP ( clk ) , .CDN ( HFSNET_1 ) , .Q ( sensor_sel[0] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nd03d1 ctmTdsLR_1_47 ( .A1 ( n17 ) , .A2 ( sll_264_ML_int_2__0_ ) , 
    .A3 ( n40 ) , .ZN ( tmp_net12 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oaim21d1 ctmTdsLR_2_48 ( .B1 ( n16 ) , .B2 ( sensor_sel[0] ) , 
    .A ( tmp_net12 ) , .ZN ( n23 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd03d0 ctmTdsLR_1_49 ( .A1 ( n17 ) , .A2 ( n35 ) , .A3 ( n40 ) , 
    .ZN ( tmp_net13 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
an02d2 U18 ( .A1 ( tick_en ) , .A2 ( HFSNET_0 ) , .Z ( n17 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nd03d0 ctmTdsLR_1_59 ( .A1 ( n17 ) , .A2 ( sll_264_ML_int_2__1_ ) , 
    .A3 ( \cnt[2] ) , .ZN ( tmp_net18 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oaim21d1 ctmTdsLR_2_60 ( .B1 ( n16 ) , .B2 ( sensor_sel[5] ) , 
    .A ( tmp_net18 ) , .ZN ( n28 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nr02d0 U23 ( .A1 ( n18 ) , .A2 ( mode_en ) , .ZN ( n31 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nd03d1 U35 ( .A1 ( tick_en ) , .A2 ( \_gOb28_cnt[0] ) , 
    .A3 ( \_gOb50_cnt[1] ) , .ZN ( n19 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nr02d0 U36 ( .A1 ( mode_en ) , .A2 ( n22 ) , .ZN ( n33 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nr02d0 U37 ( .A1 ( n20 ) , .A2 ( mode_en ) , .ZN ( n32 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nd02d1 U38 ( .A1 ( tick_en ) , .A2 ( \_gOb28_cnt[0] ) , .ZN ( n21 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U39 ( .I ( \_gOb28_cnt[0] ) , .ZN ( n39 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
an02d0 U40 ( .A1 ( \_gOb50_cnt[1] ) , .A2 ( n39 ) , .Z ( n34 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
nr02d0 U41 ( .A1 ( \_gOb50_cnt[1] ) , .A2 ( n39 ) , 
    .ZN ( sll_264_ML_int_2__1_ ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
an02d0 U42 ( .A1 ( \_gOb50_cnt[1] ) , .A2 ( \_gOb28_cnt[0] ) , .Z ( n35 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
nr02d0 U43 ( .A1 ( \_gOb28_cnt[0] ) , .A2 ( \_gOb50_cnt[1] ) , 
    .ZN ( sll_264_ML_int_2__0_ ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d1 U44 ( .I ( \cnt[2] ) , .ZN ( n40 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oaim21d1 ctmTdsLR_2_50 ( .B1 ( n16 ) , .B2 ( sensor_sel[3] ) , 
    .A ( tmp_net13 ) , .ZN ( n26 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd03d0 ctmTdsLR_1_61 ( .A1 ( n17 ) , .A2 ( n34 ) , .A3 ( \cnt[2] ) , 
    .ZN ( tmp_net19 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oaim21d1 ctmTdsLR_2_62 ( .B1 ( n16 ) , .B2 ( sensor_sel[6] ) , 
    .A ( tmp_net19 ) , .ZN ( n29 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd03d1 ctmTdsLR_1_51 ( .A1 ( n17 ) , .A2 ( sll_264_ML_int_2__0_ ) , 
    .A3 ( \cnt[2] ) , .ZN ( tmp_net14 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oaim21d1 ctmTdsLR_2_52 ( .B1 ( n16 ) , .B2 ( sensor_sel[4] ) , 
    .A ( tmp_net14 ) , .ZN ( n27 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd03d0 ctmTdsLR_1_53 ( .A1 ( n17 ) , .A2 ( n35 ) , .A3 ( \cnt[2] ) , 
    .ZN ( tmp_net15 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oaim21d1 ctmTdsLR_2_54 ( .B1 ( n16 ) , .B2 ( sensor_sel[7] ) , 
    .A ( tmp_net15 ) , .ZN ( n30 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


module addr_counter_WIDTH2_MAX_COUNT3_test_3 ( clk , rst , mode_en , tick_en , 
    sensor_sel , test_si , test_se , VDD , VSS , dftopt17 , HFSNET_0 , 
    dftopt1 , dftopt42 , dftopt0 ) ;
input  clk ;
input  rst ;
input  mode_en ;
input  tick_en ;
output [3:0] sensor_sel ;
input  test_si ;
input  test_se ;
input  VDD ;
input  VSS ;
input  dftopt17 ;
input  HFSNET_0 ;
input  dftopt1 ;
input  dftopt42 ;
input  dftopt0 ;

wire n13 ;
wire n14 ;
wire n15 ;
wire n16 ;
wire n17 ;
wire n18 ;
wire n19 ;
wire n20 ;
wire n21 ;
wire n22 ;
wire n23 ;
wire n24 ;
wire n25 ;
wire n26 ;
wire n8 ;
wire n10 ;
wire [1:0] cnt ;
supply1 VDD ;
supply0 VSS ;

oai31d1 U21 ( .B1 ( n13 ) , .B2 ( cnt[1] ) , .B3 ( cnt[0] ) , .A ( n14 ) , 
    .ZN ( n21 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor21d1 U22 ( .B1 ( sensor_sel[1] ) , .B2 ( n15 ) , .A ( n16 ) , .Z ( n22 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
oai31d1 U23 ( .B1 ( n10 ) , .B2 ( cnt[0] ) , .B3 ( n13 ) , .A ( n17 ) , 
    .ZN ( n23 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oai31d1 U24 ( .B1 ( n10 ) , .B2 ( n13 ) , .B3 ( n8 ) , .A ( n18 ) , 
    .ZN ( n24 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor31d1 U25 ( .B1 ( n19 ) , .B2 ( mode_en ) , .B3 ( cnt[1] ) , .A ( n16 ) , 
    .Z ( n25 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 cnt_reg_1_ ( .D ( n25 ) , .SD ( sensor_sel[0] ) , .SC ( test_se ) , 
    .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[1] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 cnt_reg_0_ ( .D ( n26 ) , .SD ( cnt[1] ) , .SC ( test_se ) , 
    .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[0] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_1_ ( .D ( n22 ) , .SD ( sensor_sel[2] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( rst ) , .Q ( sensor_sel[1] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_3_ ( .D ( n24 ) , .SD ( dftopt17 ) , .SC ( test_se ) , 
    .CP ( clk ) , .CDN ( rst ) , .Q ( sensor_sel[3] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_2_ ( .D ( n23 ) , .SD ( cnt[0] ) , .SC ( test_se ) , 
    .CP ( clk ) , .CDN ( rst ) , .Q ( sensor_sel[2] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_0_ ( .D ( n21 ) , .SD ( sensor_sel[3] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( rst ) , .Q ( sensor_sel[0] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoim22d1 ctmTdsLR_1_66 ( .A1 ( n8 ) , .A2 ( tick_en ) , .B1 ( n8 ) , 
    .B2 ( tick_en ) , .Z ( n20 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d0 U11 ( .A1 ( tick_en ) , .A2 ( mode_en ) , .ZN ( n13 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nr02d0 U12 ( .A1 ( HFSNET_0 ) , .A2 ( n20 ) , .ZN ( n26 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nr02d0 U13 ( .A1 ( HFSNET_0 ) , .A2 ( tick_en ) , .ZN ( n15 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nd02d0 U14 ( .A1 ( tick_en ) , .A2 ( cnt[0] ) , .ZN ( n19 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nr03d1 U15 ( .A1 ( HFSNET_0 ) , .A2 ( cnt[1] ) , .A3 ( n19 ) , .ZN ( n16 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d1 U16 ( .A1 ( sensor_sel[2] ) , .A2 ( n15 ) , .ZN ( n17 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d1 U17 ( .A1 ( sensor_sel[3] ) , .A2 ( n15 ) , .ZN ( n18 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d1 U18 ( .A1 ( sensor_sel[0] ) , .A2 ( n15 ) , .ZN ( n14 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U19 ( .I ( cnt[0] ) , .ZN ( n8 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U20 ( .I ( cnt[1] ) , .ZN ( n10 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


module addr_counter_WIDTH2_MAX_COUNT3_test_2 ( clk , rst , mode_en , tick_en , 
    sensor_sel , test_si , test_se , VDD , VSS , dftopt15 , dftopt17 , 
    \cnt[1] , dftopt18 , dftopt19 , HFSNET_0 , HFSNET_1 , HFSNET_2 , 
    dftopt42 , dftopt0 , dftopt3 , dftopt32 ) ;
input  clk ;
input  rst ;
input  mode_en ;
input  tick_en ;
output [3:0] sensor_sel ;
input  test_si ;
input  test_se ;
input  VDD ;
input  VSS ;
input  dftopt15 ;
input  dftopt17 ;
output \cnt[1] ;
input  dftopt18 ;
input  dftopt19 ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;
input  dftopt42 ;
input  dftopt0 ;
input  dftopt3 ;
input  dftopt32 ;

wire n8 ;
wire n10 ;
wire n12 ;
wire n26 ;
wire n27 ;
wire n28 ;
wire n29 ;
wire n30 ;
wire n31 ;
wire n32 ;
wire n33 ;
wire n34 ;
wire n35 ;
wire n36 ;
wire n37 ;
wire n38 ;
wire [0:0] cnt ;
supply1 VDD ;
supply0 VSS ;

oai31d1 U21 ( .B1 ( n38 ) , .B2 ( cnt[0] ) , .B3 ( \cnt[1] ) , .A ( n37 ) , 
    .ZN ( n30 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor21d1 U22 ( .B1 ( sensor_sel[1] ) , .B2 ( n36 ) , .A ( n35 ) , .Z ( n29 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
oai31d1 U23 ( .B1 ( n10 ) , .B2 ( cnt[0] ) , .B3 ( n38 ) , .A ( n34 ) , 
    .ZN ( n28 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oai31d1 U24 ( .B1 ( n10 ) , .B2 ( n38 ) , .B3 ( n8 ) , .A ( n33 ) , 
    .ZN ( n27 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor31d1 U25 ( .B1 ( n32 ) , .B2 ( mode_en ) , .B3 ( \cnt[1] ) , .A ( n35 ) , 
    .Z ( n26 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 cnt_reg_1_ ( .D ( n26 ) , .SD ( cnt[0] ) , .SC ( test_se ) , 
    .CP ( clk ) , .CDN ( HFSNET_1 ) , .Q ( \cnt[1] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 cnt_reg_0_ ( .D ( n12 ) , .SD ( sensor_sel[0] ) , .SC ( test_se ) , 
    .CP ( clk ) , .CDN ( HFSNET_1 ) , .Q ( cnt[0] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_1_ ( .D ( n29 ) , .SD ( dftopt32 ) , .SC ( test_se ) , 
    .CP ( clk ) , .CDN ( HFSNET_1 ) , .Q ( sensor_sel[1] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_3_ ( .D ( n27 ) , .SD ( sensor_sel[2] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , .Q ( sensor_sel[3] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_2_ ( .D ( n28 ) , .SD ( sensor_sel[1] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , .Q ( sensor_sel[2] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_0_ ( .D ( n30 ) , .SD ( dftopt15 ) , .SC ( HFSNET_2 ) , 
    .CP ( clk ) , .CDN ( rst ) , .Q ( sensor_sel[0] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
aoim22d1 ctmTdsLR_1_65 ( .A1 ( n8 ) , .A2 ( tick_en ) , .B1 ( n8 ) , 
    .B2 ( tick_en ) , .Z ( n31 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d0 U11 ( .A1 ( tick_en ) , .A2 ( mode_en ) , .ZN ( n38 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nr02d0 U12 ( .A1 ( HFSNET_0 ) , .A2 ( n31 ) , .ZN ( n12 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nr02d1 U13 ( .A1 ( HFSNET_0 ) , .A2 ( tick_en ) , .ZN ( n36 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nd02d0 U14 ( .A1 ( tick_en ) , .A2 ( cnt[0] ) , .ZN ( n32 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nr03d1 U15 ( .A1 ( HFSNET_0 ) , .A2 ( \cnt[1] ) , .A3 ( n32 ) , .ZN ( n35 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d1 U16 ( .A1 ( sensor_sel[2] ) , .A2 ( n36 ) , .ZN ( n34 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d1 U17 ( .A1 ( sensor_sel[3] ) , .A2 ( n36 ) , .ZN ( n33 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d0 U18 ( .A1 ( sensor_sel[0] ) , .A2 ( n36 ) , .ZN ( n37 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U19 ( .I ( cnt[0] ) , .ZN ( n8 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U20 ( .I ( \cnt[1] ) , .ZN ( n10 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


module addr_counter_WIDTH2_MAX_COUNT3_test_1 ( clk , rst , mode_en , tick_en , 
    sensor_sel , test_si , test_se , VDD , VSS , dftopt24 , dftopt25 , 
    dftopt26 , \cnt[1] , dftopt27 , \cnt[0] , HFSNET_0 , dftopt42 , dftopt0 , 
    dftopt3 , ZCTSNET_1 , dftopt29 , dftopt32 ) ;
input  clk ;
input  rst ;
input  mode_en ;
input  tick_en ;
output [3:0] sensor_sel ;
input  test_si ;
input  test_se ;
input  VDD ;
input  VSS ;
input  dftopt24 ;
input  dftopt25 ;
input  dftopt26 ;
output \cnt[1] ;
input  dftopt27 ;
output \cnt[0] ;
input  HFSNET_0 ;
input  dftopt42 ;
input  dftopt0 ;
input  dftopt3 ;
input  ZCTSNET_1 ;
input  dftopt29 ;
input  dftopt32 ;

wire n8 ;
wire n10 ;
wire n12 ;
wire n26 ;
wire n27 ;
wire n28 ;
wire n29 ;
wire n30 ;
wire n31 ;
wire n32 ;
wire n33 ;
wire n34 ;
wire n35 ;
wire n36 ;
wire n37 ;
wire n38 ;
wire \_gOb49_cnt[1] ;
supply1 VDD ;
supply0 VSS ;

oai31d1 U21 ( .B1 ( n38 ) , .B2 ( \_gOb49_cnt[1] ) , .B3 ( \cnt[0] ) , 
    .A ( n37 ) , .ZN ( n30 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor21d1 U22 ( .B1 ( sensor_sel[1] ) , .B2 ( n36 ) , .A ( n35 ) , .Z ( n29 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
oai31d1 U23 ( .B1 ( n10 ) , .B2 ( \cnt[0] ) , .B3 ( n38 ) , .A ( n34 ) , 
    .ZN ( n28 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oai31d1 U24 ( .B1 ( n10 ) , .B2 ( n38 ) , .B3 ( n8 ) , .A ( n33 ) , 
    .ZN ( n27 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor31d1 U25 ( .B1 ( n32 ) , .B2 ( mode_en ) , .B3 ( \_gOb49_cnt[1] ) , 
    .A ( n35 ) , .Z ( n26 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 cnt_reg_1_ ( .D ( n26 ) , .SD ( dftopt29 ) , .SC ( test_se ) , 
    .CP ( ZCTSNET_1 ) , .CDN ( rst ) , .Q ( \_gOb49_cnt[1] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 cnt_reg_0_ ( .D ( n12 ) , .SD ( \_gOb49_cnt[1] ) , .SC ( test_se ) , 
    .CP ( ZCTSNET_1 ) , .CDN ( rst ) , .Q ( \cnt[0] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_1_ ( .D ( n29 ) , .SD ( dftopt32 ) , .SC ( test_se ) , 
    .CP ( clk ) , .CDN ( rst ) , .Q ( sensor_sel[1] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_3_ ( .D ( n27 ) , .SD ( sensor_sel[2] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( rst ) , .Q ( sensor_sel[3] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_2_ ( .D ( n28 ) , .SD ( sensor_sel[1] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( rst ) , .Q ( sensor_sel[2] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_0_ ( .D ( n30 ) , .SD ( sensor_sel[3] ) , 
    .SC ( test_se ) , .CP ( clk ) , .CDN ( rst ) , .Q ( sensor_sel[0] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoim22d1 ctmTdsLR_1_64 ( .A1 ( n8 ) , .A2 ( tick_en ) , .B1 ( n8 ) , 
    .B2 ( tick_en ) , .Z ( n31 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nr02d0 U11 ( .A1 ( HFSNET_0 ) , .A2 ( n31 ) , .ZN ( n12 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nd02d0 U12 ( .A1 ( tick_en ) , .A2 ( mode_en ) , .ZN ( n38 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nr02d0 U13 ( .A1 ( HFSNET_0 ) , .A2 ( tick_en ) , .ZN ( n36 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nd02d1 U14 ( .A1 ( \cnt[0] ) , .A2 ( tick_en ) , .ZN ( n32 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nr03d1 U15 ( .A1 ( HFSNET_0 ) , .A2 ( \_gOb49_cnt[1] ) , .A3 ( n32 ) , 
    .ZN ( n35 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d0 U16 ( .A1 ( sensor_sel[2] ) , .A2 ( n36 ) , .ZN ( n34 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d0 U17 ( .A1 ( sensor_sel[3] ) , .A2 ( n36 ) , .ZN ( n33 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d0 U18 ( .A1 ( sensor_sel[0] ) , .A2 ( n36 ) , .ZN ( n37 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U19 ( .I ( \cnt[0] ) , .ZN ( n8 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U20 ( .I ( \_gOb49_cnt[1] ) , .ZN ( n10 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
endmodule


module addr_counter_WIDTH2_MAX_COUNT3_test_0 ( clk , rst , mode_en , tick_en , 
    sensor_sel , test_si , test_se , VDD , VSS , dftopt19 , \cnt[0] , 
    dftopt24 , dftopt27 , HFSNET_0 , HFSNET_1 , HFSNET_2 , HFSNET_3 , 
    dftopt41 , dftopt44 , \cnt[1] , dftopt3 , ZCTSNET_4 , dftopt5 , dftopt30 , 
    dftopt32 ) ;
input  clk ;
input  rst ;
input  mode_en ;
input  tick_en ;
output [3:0] sensor_sel ;
input  test_si ;
input  test_se ;
input  VDD ;
input  VSS ;
input  dftopt19 ;
output \cnt[0] ;
input  dftopt24 ;
input  dftopt27 ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;
input  HFSNET_3 ;
input  dftopt41 ;
input  dftopt44 ;
output \cnt[1] ;
input  dftopt3 ;
input  ZCTSNET_4 ;
input  dftopt5 ;
input  dftopt30 ;
input  dftopt32 ;

wire n13 ;
wire n14 ;
wire n15 ;
wire n16 ;
wire n17 ;
wire n18 ;
wire n19 ;
wire n20 ;
wire n21 ;
wire n22 ;
wire n23 ;
wire n24 ;
wire n25 ;
wire n26 ;
wire n8 ;
wire n10 ;
wire \_gOb44_cnt[1] ;
supply1 VDD ;
supply0 VSS ;

oai31d1 U21 ( .B1 ( n13 ) , .B2 ( \_gOb44_cnt[1] ) , .B3 ( \cnt[0] ) , 
    .A ( n14 ) , .ZN ( n21 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor21d1 U22 ( .B1 ( sensor_sel[1] ) , .B2 ( n15 ) , .A ( n16 ) , .Z ( n22 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
oai31d1 U23 ( .B1 ( n10 ) , .B2 ( \cnt[0] ) , .B3 ( n13 ) , .A ( n17 ) , 
    .ZN ( n23 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oai31d1 U24 ( .B1 ( n10 ) , .B2 ( n13 ) , .B3 ( n8 ) , .A ( n18 ) , 
    .ZN ( n24 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor31d1 U25 ( .B1 ( n19 ) , .B2 ( mode_en ) , .B3 ( \_gOb44_cnt[1] ) , 
    .A ( n16 ) , .Z ( n25 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 cnt_reg_1_ ( .D ( n25 ) , .SD ( dftopt5 ) , .SC ( HFSNET_3 ) , 
    .CP ( ZCTSNET_4 ) , .CDN ( rst ) , .Q ( \_gOb44_cnt[1] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 cnt_reg_0_ ( .D ( n26 ) , .SD ( \_gOb44_cnt[1] ) , .SC ( HFSNET_3 ) , 
    .CP ( ZCTSNET_4 ) , .CDN ( rst ) , .Q ( \cnt[0] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_1_ ( .D ( n22 ) , .SD ( dftopt30 ) , .SC ( HFSNET_3 ) , 
    .CP ( clk ) , .CDN ( HFSNET_2 ) , .Q ( sensor_sel[1] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_3_ ( .D ( n24 ) , .SD ( sensor_sel[2] ) , 
    .SC ( test_se ) , .CP ( ZCTSNET_4 ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[3] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_2_ ( .D ( n23 ) , .SD ( dftopt24 ) , .SC ( HFSNET_3 ) , 
    .CP ( ZCTSNET_4 ) , .CDN ( HFSNET_1 ) , .Q ( sensor_sel[2] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 sensor_sel_reg_0_ ( .D ( n21 ) , .SD ( dftopt32 ) , .SC ( HFSNET_3 ) , 
    .CP ( clk ) , .CDN ( rst ) , .Q ( sensor_sel[0] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
aoim22d1 ctmTdsLR_1_63 ( .A1 ( n8 ) , .A2 ( tick_en ) , .B1 ( n8 ) , 
    .B2 ( tick_en ) , .Z ( n20 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nr02d0 U11 ( .A1 ( HFSNET_0 ) , .A2 ( n20 ) , .ZN ( n26 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nd02d0 U12 ( .A1 ( tick_en ) , .A2 ( mode_en ) , .ZN ( n13 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nr02d0 U13 ( .A1 ( HFSNET_0 ) , .A2 ( tick_en ) , .ZN ( n15 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nd02d1 U14 ( .A1 ( \cnt[0] ) , .A2 ( tick_en ) , .ZN ( n19 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nr03d1 U15 ( .A1 ( HFSNET_0 ) , .A2 ( \_gOb44_cnt[1] ) , .A3 ( n19 ) , 
    .ZN ( n16 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d0 U16 ( .A1 ( sensor_sel[2] ) , .A2 ( n15 ) , .ZN ( n17 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d0 U17 ( .A1 ( sensor_sel[3] ) , .A2 ( n15 ) , .ZN ( n18 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d1 U18 ( .A1 ( sensor_sel[0] ) , .A2 ( n15 ) , .ZN ( n14 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U19 ( .I ( \cnt[0] ) , .ZN ( n8 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U20 ( .I ( \_gOb44_cnt[1] ) , .ZN ( n10 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
endmodule


module reconfigurable_sensor_system_16_test_1 ( clk , rst , mode , 
    lane_tick_en , sensor_sel , test_si , test_so , test_se , VDD , VSS , 
    dftopt15 , \G0_2__sel_local[0] , dftopt17 , dftopt19 , dftopt24 , 
    \G0_0__sel_local[3] , HFSNET_0 , HFSNET_1 , HFSNET_2 , HFSNET_3 , 
    HFSNET_5 , HFSNET_6 , HFSNET_8 , \G0_0__sel_local[0] , dftopt41 , 
    \G0_0__sel_local[2] , dftopt42 , \G0_3__sel_local[3] , dftopt44 , 
    dftopt46 , dftopt3 , dftopt29 , ZCTSNET_9 , dftopt5 , 
    \G0_0__sel_local[1] , \_gOb32_G0_0__sel_local[0] ) ;
input  clk ;
input  rst ;
input  mode ;
input  [3:0] lane_tick_en ;
output [15:0] sensor_sel ;
input  test_si ;
output test_so ;
input  test_se ;
input  VDD ;
input  VSS ;
input  dftopt15 ;
output \G0_2__sel_local[0] ;
input  dftopt17 ;
output dftopt19 ;
input  dftopt24 ;
output \G0_0__sel_local[3] ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;
input  HFSNET_3 ;
input  HFSNET_5 ;
input  HFSNET_6 ;
input  HFSNET_8 ;
output \G0_0__sel_local[0] ;
input  dftopt41 ;
output \G0_0__sel_local[2] ;
input  dftopt42 ;
output \G0_3__sel_local[3] ;
input  dftopt44 ;
output dftopt46 ;
input  dftopt3 ;
output dftopt29 ;
input  ZCTSNET_9 ;
input  dftopt5 ;
output \G0_0__sel_local[1] ;
output \_gOb32_G0_0__sel_local[0] ;

wire test_so_gOb1 ;
wire G1_1__sel_local_6_ ;
wire G1_1__sel_local_5_ ;
wire G1_1__sel_local_4_ ;
wire G1_1__sel_local_3_ ;
wire G1_1__sel_local_2_ ;
wire G1_1__sel_local_1_ ;
wire G1_1__sel_local_0_ ;
wire HFSNET_4 ;
wire \_gOb29_G0_0__sel_local[3] ;
wire \_gOb37_G0_0__sel_local[2] ;
wire [3:0] G0_1__sel_local ;
wire [3:1] G0_2__sel_local ;
wire \_gOb47_G0_2__sel_local[0] ;
wire \_gOb40_G0_3__sel_local[3] ;
wire [2:0] G0_3__sel_local ;
wire [7:0] G1_0__sel_local ;
supply1 VDD ;
supply0 VSS ;
wire dftopt18 ;
wire dftopt29_gOb57 ;
wire HFSNET_7 ;
wire dftopt48 ;
wire SYNOPSYS_UNCONNECTED_1 ;
wire SYNOPSYS_UNCONNECTED_2 ;
wire SYNOPSYS_UNCONNECTED_3 ;
wire SYNOPSYS_UNCONNECTED_4 ;
wire SYNOPSYS_UNCONNECTED_5 ;
wire SYNOPSYS_UNCONNECTED_6 ;
wire SYNOPSYS_UNCONNECTED_7 ;
wire SYNOPSYS_UNCONNECTED_8 ;
wire SYNOPSYS_UNCONNECTED_9 ;
wire SYNOPSYS_UNCONNECTED_10 ;
wire SYNOPSYS_UNCONNECTED_11 ;
wire SYNOPSYS_UNCONNECTED_12 ;
wire SYNOPSYS_UNCONNECTED_13 ;
wire SYNOPSYS_UNCONNECTED_14 ;
wire SYNOPSYS_UNCONNECTED_15 ;
wire SYNOPSYS_UNCONNECTED_16 ;
wire SYNOPSYS_UNCONNECTED_17 ;
wire SYNOPSYS_UNCONNECTED_18 ;
wire SYNOPSYS_UNCONNECTED_19 ;
wire SYNOPSYS_UNCONNECTED_20 ;
wire SYNOPSYS_UNCONNECTED_21 ;
wire SYNOPSYS_UNCONNECTED_22 ;
wire SYNOPSYS_UNCONNECTED_23 ;
wire SYNOPSYS_UNCONNECTED_24 ;
wire SYNOPSYS_UNCONNECTED_25 ;
wire SYNOPSYS_UNCONNECTED_26 ;
wire SYNOPSYS_UNCONNECTED_27 ;
wire SYNOPSYS_UNCONNECTED_28 ;
wire SYNOPSYS_UNCONNECTED_29 ;
wire SYNOPSYS_UNCONNECTED_30 ;
wire SYNOPSYS_UNCONNECTED_31 ;
wire SYNOPSYS_UNCONNECTED_32 ;
wire SYNOPSYS_UNCONNECTED_33 ;
wire SYNOPSYS_UNCONNECTED_34 ;
wire SYNOPSYS_UNCONNECTED_35 ;
wire SYNOPSYS_UNCONNECTED_36 ;
wire SYNOPSYS_UNCONNECTED_37 ;
wire SYNOPSYS_UNCONNECTED_38 ;
wire SYNOPSYS_UNCONNECTED_39 ;
wire SYNOPSYS_UNCONNECTED_40 ;
wire SYNOPSYS_UNCONNECTED_41 ;

aor22d1 U2 ( .A1 ( G1_0__sel_local[3] ) , .A2 ( HFSNET_0 ) , 
    .B1 ( G0_2__sel_local[1] ) , .B2 ( mode ) , .Z ( sensor_sel[9] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U3 ( .A1 ( G1_0__sel_local[1] ) , .A2 ( HFSNET_0 ) , 
    .B1 ( \_gOb47_G0_2__sel_local[0] ) , .B2 ( mode ) , .Z ( sensor_sel[8] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U4 ( .A1 ( G1_1__sel_local_6_ ) , .A2 ( HFSNET_0 ) , 
    .B1 ( G0_1__sel_local[3] ) , .B2 ( mode ) , .Z ( sensor_sel[7] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U5 ( .A1 ( G1_1__sel_local_4_ ) , .A2 ( HFSNET_0 ) , 
    .B1 ( G0_1__sel_local[2] ) , .B2 ( mode ) , .Z ( sensor_sel[6] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U6 ( .A1 ( G1_1__sel_local_2_ ) , .A2 ( HFSNET_0 ) , 
    .B1 ( G0_1__sel_local[1] ) , .B2 ( mode ) , .Z ( sensor_sel[5] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U7 ( .A1 ( G1_1__sel_local_0_ ) , .A2 ( HFSNET_0 ) , 
    .B1 ( G0_1__sel_local[0] ) , .B2 ( mode ) , .Z ( sensor_sel[4] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U8 ( .A1 ( G1_0__sel_local[6] ) , .A2 ( HFSNET_0 ) , 
    .B1 ( \_gOb29_G0_0__sel_local[3] ) , .B2 ( mode ) , .Z ( sensor_sel[3] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U9 ( .A1 ( G1_0__sel_local[4] ) , .A2 ( HFSNET_0 ) , 
    .B1 ( \_gOb37_G0_0__sel_local[2] ) , .B2 ( mode ) , .Z ( sensor_sel[2] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U10 ( .A1 ( G1_0__sel_local[2] ) , .A2 ( HFSNET_0 ) , 
    .B1 ( \G0_0__sel_local[1] ) , .B2 ( mode ) , .Z ( sensor_sel[1] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U11 ( .A1 ( test_so_gOb1 ) , .A2 ( HFSNET_0 ) , 
    .B1 ( \_gOb40_G0_3__sel_local[3] ) , .B2 ( mode ) , 
    .Z ( sensor_sel[15] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U12 ( .A1 ( G1_1__sel_local_5_ ) , .A2 ( HFSNET_0 ) , 
    .B1 ( G0_3__sel_local[2] ) , .B2 ( mode ) , .Z ( sensor_sel[14] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U13 ( .A1 ( G1_1__sel_local_3_ ) , .A2 ( HFSNET_0 ) , 
    .B1 ( G0_3__sel_local[1] ) , .B2 ( mode ) , .Z ( sensor_sel[13] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U14 ( .A1 ( G1_1__sel_local_1_ ) , .A2 ( HFSNET_0 ) , 
    .B1 ( G0_3__sel_local[0] ) , .B2 ( mode ) , .Z ( sensor_sel[12] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U15 ( .A1 ( G1_0__sel_local[7] ) , .A2 ( HFSNET_0 ) , 
    .B1 ( G0_2__sel_local[3] ) , .B2 ( mode ) , .Z ( sensor_sel[11] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U16 ( .A1 ( G1_0__sel_local[5] ) , .A2 ( HFSNET_0 ) , 
    .B1 ( G0_2__sel_local[2] ) , .B2 ( mode ) , .Z ( sensor_sel[10] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aor22d1 U17 ( .A1 ( G1_0__sel_local[0] ) , .A2 ( HFSNET_0 ) , 
    .B1 ( \_gOb32_G0_0__sel_local[0] ) , .B2 ( mode ) , .Z ( sensor_sel[0] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
addr_counter_WIDTH2_MAX_COUNT3_test_0 G0_0__U0 ( .clk ( clk ) , .rst ( rst ) , 
    .mode_en ( mode ) , .tick_en ( lane_tick_en[0] ) ,
    .sensor_sel ( { \_gOb29_G0_0__sel_local[3] , \_gOb37_G0_0__sel_local[2] , 
        \G0_0__sel_local[1] , \_gOb32_G0_0__sel_local[0] } ) ,
    .test_si ( SYNOPSYS_UNCONNECTED_1 ) , .test_se ( test_se ) , 
    .VDD ( VDD ) , .VSS ( VSS ) , .dftopt19 ( SYNOPSYS_UNCONNECTED_2 ) , 
    .\cnt[0] ( dftopt19 ) , .dftopt24 ( dftopt24 ) , 
    .dftopt27 ( SYNOPSYS_UNCONNECTED_3 ) , .HFSNET_0 ( HFSNET_0 ) , 
    .HFSNET_1 ( HFSNET_1 ) , .HFSNET_2 ( HFSNET_4 ) , .HFSNET_3 ( HFSNET_5 ) , 
    .dftopt41 ( SYNOPSYS_UNCONNECTED_4 ) , 
    .dftopt44 ( SYNOPSYS_UNCONNECTED_5 ) , 
    .\cnt[1] ( SYNOPSYS_UNCONNECTED_6 ) , 
    .dftopt3 ( SYNOPSYS_UNCONNECTED_7 ) , .ZCTSNET_4 ( ZCTSNET_9 ) , 
    .dftopt5 ( dftopt5 ) , .dftopt30 ( G1_0__sel_local[4] ) , 
    .dftopt32 ( G1_0__sel_local[2] ) ) ;
addr_counter_WIDTH2_MAX_COUNT3_test_1 G0_1__U0 ( .clk ( clk ) , 
    .rst ( HFSNET_1 ) , .mode_en ( mode ) , .tick_en ( lane_tick_en[1] ) , 
    .sensor_sel ( G0_1__sel_local ) , .test_si ( SYNOPSYS_UNCONNECTED_8 ) , 
    .test_se ( test_se ) , .VDD ( VDD ) , .VSS ( VSS ) , 
    .dftopt24 ( SYNOPSYS_UNCONNECTED_9 ) , 
    .dftopt25 ( SYNOPSYS_UNCONNECTED_10 ) , 
    .dftopt26 ( SYNOPSYS_UNCONNECTED_11 ) , 
    .\cnt[1] ( SYNOPSYS_UNCONNECTED_12 ) , 
    .dftopt27 ( SYNOPSYS_UNCONNECTED_13 ) , .\cnt[0] ( dftopt29_gOb57 ) , 
    .HFSNET_0 ( HFSNET_0 ) , .dftopt42 ( SYNOPSYS_UNCONNECTED_14 ) , 
    .dftopt0 ( SYNOPSYS_UNCONNECTED_15 ) , 
    .dftopt3 ( SYNOPSYS_UNCONNECTED_16 ) , .ZCTSNET_1 ( ZCTSNET_9 ) , 
    .dftopt29 ( dftopt48 ) , .dftopt32 ( G1_1__sel_local_0_ ) ) ;
addr_counter_WIDTH2_MAX_COUNT3_test_2 G0_2__U0 ( .clk ( clk ) , 
    .rst ( HFSNET_2 ) , .mode_en ( mode ) , .tick_en ( lane_tick_en[2] ) ,
    .sensor_sel ( { G0_2__sel_local[3] , G0_2__sel_local[2] , 
        G0_2__sel_local[1] , \_gOb47_G0_2__sel_local[0] } ) ,
    .test_si ( SYNOPSYS_UNCONNECTED_17 ) , .test_se ( HFSNET_7 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) , .dftopt15 ( dftopt15 ) , 
    .dftopt17 ( SYNOPSYS_UNCONNECTED_18 ) , .\cnt[1] ( dftopt18 ) , 
    .dftopt18 ( SYNOPSYS_UNCONNECTED_19 ) , 
    .dftopt19 ( SYNOPSYS_UNCONNECTED_20 ) , .HFSNET_0 ( HFSNET_0 ) , 
    .HFSNET_1 ( HFSNET_4 ) , .HFSNET_2 ( HFSNET_6 ) , 
    .dftopt42 ( SYNOPSYS_UNCONNECTED_21 ) , 
    .dftopt0 ( SYNOPSYS_UNCONNECTED_22 ) , 
    .dftopt3 ( SYNOPSYS_UNCONNECTED_23 ) , .dftopt32 ( G0_3__sel_local[1] ) ) ;
addr_counter_WIDTH2_MAX_COUNT3_test_3 G0_3__U0 ( .clk ( clk ) , 
    .rst ( HFSNET_4 ) , .mode_en ( mode ) , .tick_en ( lane_tick_en[3] ) ,
    .sensor_sel ( { \_gOb40_G0_3__sel_local[3] , G0_3__sel_local[2] , 
        G0_3__sel_local[1] , G0_3__sel_local[0] } ) ,
    .test_si ( SYNOPSYS_UNCONNECTED_24 ) , .test_se ( HFSNET_7 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) , .dftopt17 ( dftopt18 ) , 
    .HFSNET_0 ( HFSNET_0 ) , .dftopt1 ( SYNOPSYS_UNCONNECTED_25 ) , 
    .dftopt42 ( SYNOPSYS_UNCONNECTED_26 ) , 
    .dftopt0 ( SYNOPSYS_UNCONNECTED_27 ) ) ;
addr_counter_WIDTH3_MAX_COUNT7_test_0 G1_0__U1 ( .clk ( clk ) , 
    .rst ( HFSNET_1 ) , .mode_en ( mode ) , .tick_en ( lane_tick_en[0] ) , 
    .sensor_sel ( G1_0__sel_local ) , .test_si ( SYNOPSYS_UNCONNECTED_28 ) , 
    .test_se ( test_se ) , .VDD ( VDD ) , .VSS ( VSS ) , 
    .dftopt18 ( SYNOPSYS_UNCONNECTED_29 ) , .dftopt19 ( G0_2__sel_local[3] ) , 
    .dftopt24 ( SYNOPSYS_UNCONNECTED_30 ) , 
    .dftopt25 ( SYNOPSYS_UNCONNECTED_31 ) , .dftopt26 ( G0_1__sel_local[0] ) , 
    .\cnt[0] ( SYNOPSYS_UNCONNECTED_32 ) , 
    .dftopt27 ( SYNOPSYS_UNCONNECTED_33 ) , 
    .\cnt[1] ( SYNOPSYS_UNCONNECTED_34 ) , .HFSNET_0 ( HFSNET_0 ) , 
    .HFSNET_1 ( HFSNET_4 ) , .HFSNET_2 ( HFSNET_7 ) , 
    .dftopt1 ( SYNOPSYS_UNCONNECTED_35 ) , 
    .dftopt3 ( SYNOPSYS_UNCONNECTED_36 ) , .\cnt[2] ( dftopt48 ) , 
    .ZCTSNET_3 ( ZCTSNET_9 ) , .dftopt29 ( \_gOb29_G0_0__sel_local[3] ) , 
    .dftopt30 ( dftopt29_gOb57 ) ) ;
addr_counter_WIDTH3_MAX_COUNT7_test_1 G1_1__U1 ( .clk ( clk ) , 
    .rst ( HFSNET_1 ) , .mode_en ( mode ) , .tick_en ( lane_tick_en[1] ) ,
    .sensor_sel ( { test_so_gOb1 , G1_1__sel_local_6_ , G1_1__sel_local_5_ , 
        G1_1__sel_local_4_ , G1_1__sel_local_3_ , G1_1__sel_local_2_ , 
        G1_1__sel_local_1_ , G1_1__sel_local_0_ } ) ,
    .test_si ( SYNOPSYS_UNCONNECTED_37 ) , .test_se ( test_se ) , 
    .VDD ( VDD ) , .VSS ( VSS ) , .dftopt24 ( SYNOPSYS_UNCONNECTED_38 ) , 
    .HFSNET_0 ( HFSNET_0 ) , .HFSNET_1 ( HFSNET_4 ) , .HFSNET_2 ( HFSNET_7 ) , 
    .dftopt1 ( SYNOPSYS_UNCONNECTED_39 ) , 
    .dftopt42 ( SYNOPSYS_UNCONNECTED_40 ) , 
    .dftopt3 ( SYNOPSYS_UNCONNECTED_41 ) , .dftopt32 ( G1_0__sel_local[3] ) ) ;
buffd2 HFSBUF_6862_9 ( .I ( HFSNET_3 ) , .Z ( HFSNET_4 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
buffd1 HFSBUF_222_14 ( .I ( HFSNET_8 ) , .Z ( HFSNET_7 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
endmodule


module controller_PRESCALE_DIV1000_DW01_inc_0_DW01_inc_9 ( A , SUM , VDD , 
    VSS ) ;
input  [9:0] A ;
output [9:0] SUM ;
input  VDD ;
input  VSS ;

wire [8:2] carry ;
supply1 VDD ;
supply0 VSS ;
wire tmp_net11 ;

ah01d0 U1_1_7 ( .A ( A[7] ) , .B ( carry[7] ) , .CO ( carry[8] ) , 
    .S ( SUM[7] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
ah01d0 U1_1_6 ( .A ( A[6] ) , .B ( carry[6] ) , .CO ( carry[7] ) , 
    .S ( SUM[6] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
ah01d0 U1_1_5 ( .A ( A[5] ) , .B ( carry[5] ) , .CO ( carry[6] ) , 
    .S ( SUM[5] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
ah01d0 U1_1_4 ( .A ( A[4] ) , .B ( carry[4] ) , .CO ( carry[5] ) , 
    .S ( SUM[4] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
ah01d0 U1_1_3 ( .A ( A[3] ) , .B ( carry[3] ) , .CO ( carry[4] ) , 
    .S ( SUM[3] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
ah01d0 U1_1_2 ( .A ( A[2] ) , .B ( carry[2] ) , .CO ( carry[3] ) , 
    .S ( SUM[2] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
ah01d0 U1_1_1 ( .A ( A[1] ) , .B ( A[0] ) , .CO ( carry[2] ) , .S ( SUM[1] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U1 ( .I ( A[0] ) , .ZN ( SUM[0] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoim22d1 ctmTdsLR_1_44 ( .A1 ( A[8] ) , .A2 ( carry[8] ) , .B1 ( A[8] ) , 
    .B2 ( carry[8] ) , .Z ( SUM[8] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d1 ctmTdsLR_2_45 ( .A1 ( carry[8] ) , .A2 ( A[8] ) , .ZN ( tmp_net11 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
oaim22d1 ctmTdsLR_3_46 ( .A1 ( A[9] ) , .A2 ( tmp_net11 ) , .B1 ( A[9] ) , 
    .B2 ( tmp_net11 ) , .ZN ( SUM[9] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


module controller_PRESCALE_DIV1000_test_1 ( clk , rst , cfg_wr , lane_sel , 
    f_sel , mode_wr , mode_in , mode_out , freeze , lane_tick_en , test_si , 
    test_so , test_se , VDD , VSS , dftopt0 , \prescale_cnt[9] , dftopt3 , 
    dftopt11 , \sel_reg_2[1] , dftopt13 , \clk_div_cnt[3] , dftopt19 , 
    \clk_div_cnt[2] , dftopt21 , \clk_div_cnt[1] , dftopt23 , 
    \prescale_cnt[0] , HFSNET_1 , HFSNET_2 , HFSNET_3 , HFSNET_4 , HFSNET_5 , 
    dftopt1 , dftopt28 , dftopt36 , \prescale_cnt[8] , dftopt37 , dftopt40 , 
    dftopt41 , \prescale_cnt[3] , dftopt2 , ZCTSNET_6 , dftopt38 , dftopt39 ) ;
input  clk ;
input  rst ;
input  cfg_wr ;
input  [1:0] lane_sel ;
input  [1:0] f_sel ;
input  mode_wr ;
input  mode_in ;
output mode_out ;
input  freeze ;
output [3:0] lane_tick_en ;
input  test_si ;
output test_so ;
input  test_se ;
input  VDD ;
input  VSS ;
input  dftopt0 ;
output \prescale_cnt[9] ;
input  dftopt3 ;
input  dftopt11 ;
output \sel_reg_2[1] ;
input  dftopt13 ;
output \clk_div_cnt[3] ;
input  dftopt19 ;
output \clk_div_cnt[2] ;
input  dftopt21 ;
output \clk_div_cnt[1] ;
input  dftopt23 ;
output \prescale_cnt[0] ;
output HFSNET_1 ;
input  HFSNET_2 ;
input  HFSNET_3 ;
input  HFSNET_4 ;
input  HFSNET_5 ;
input  dftopt1 ;
input  dftopt28 ;
input  dftopt36 ;
output \prescale_cnt[8] ;
input  dftopt37 ;
input  dftopt40 ;
input  dftopt41 ;
output \prescale_cnt[3] ;
input  dftopt2 ;
input  ZCTSNET_6 ;
input  dftopt38 ;
output dftopt39 ;

wire N24 ;
wire N25 ;
wire N26 ;
wire N27 ;
wire N28 ;
wire N29 ;
wire N30 ;
wire N31 ;
wire N32 ;
wire N33 ;
wire N34 ;
wire N35 ;
wire N36 ;
wire N37 ;
wire N38 ;
wire N39 ;
wire N40 ;
wire N41 ;
wire N42 ;
wire N43 ;
wire sel_reg_3_0_ ;
wire n2 ;
wire n3 ;
wire n5 ;
wire n7 ;
wire n11 ;
wire n19 ;
wire n23 ;
wire n27 ;
wire n29 ;
wire n30 ;
wire n31 ;
wire n32 ;
wire n33 ;
wire n34 ;
wire n35 ;
wire n36 ;
wire n37 ;
wire n38 ;
wire n39 ;
wire n40 ;
wire n41_CDR1 ;
wire n43 ;
wire n53 ;
wire n55 ;
wire n57 ;
wire n59 ;
wire n61 ;
wire n73 ;
wire n74 ;
wire n75 ;
wire n76 ;
wire n77 ;
wire n78 ;
wire n79 ;
wire n80 ;
wire n1 ;
wire n4 ;
wire n6 ;
wire n8 ;
wire n9 ;
wire n10 ;
wire n12 ;
wire n13 ;
wire n14 ;
wire n15 ;
wire n16 ;
wire n17 ;
wire n18 ;
wire n20 ;
wire n21 ;
wire n22 ;
wire n24 ;
wire n25 ;
wire n26 ;
wire \_gOb8_prescale_cnt[9] ;
wire [7:1] prescale_cnt ;
wire \_gOb36_prescale_cnt[3] ;
wire \_gOb48_prescale_cnt[0] ;
wire \_gOb55_clk_div_cnt[2] ;
wire \_gOb26_clk_div_cnt[1] ;
wire [0:0] clk_div_cnt ;
wire [1:0] sel_reg_0 ;
wire [1:0] sel_reg_1 ;
wire [0:0] sel_reg_2 ;
supply1 VDD ;
supply0 VSS ;
wire tmp_net39 ;

assign prescale_cnt[3] = \prescale_cnt[3] ;

an04d0 ctmTdsLR_1_401 ( .A1 ( \_gOb48_prescale_cnt[0] ) , 
    .A2 ( prescale_cnt[2] ) , .A3 ( prescale_cnt[1] ) , 
    .A4 ( \_gOb8_prescale_cnt[9] ) , .Z ( tmp_net39 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
mx02d0 ctmTdsLR_1_73 ( .I0 ( HFSNET_1 ) , .I1 ( mode_in ) , .S ( mode_wr ) , 
    .Z ( n53 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
xr02d1 U8 ( .A1 ( n6 ) , .A2 ( n3 ) , .Z ( n57 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
xr02d1 U10 ( .A1 ( \_gOb26_clk_div_cnt[1] ) , .A2 ( n5 ) , .Z ( n59 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
oaim21d1 U13 ( .B1 ( n7 ) , .B2 ( clk_div_cnt[0] ) , .A ( n1 ) , .ZN ( n61 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
oai22d1 U15 ( .A1 ( n17 ) , .A2 ( n16 ) , .B1 ( n11 ) , .B2 ( n26 ) , 
    .ZN ( n73 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oai22d1 U16 ( .A1 ( n17 ) , .A2 ( n15 ) , .B1 ( n11 ) , .B2 ( n25 ) , 
    .ZN ( n74 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oai22d1 U19 ( .A1 ( n18 ) , .A2 ( n14 ) , .B1 ( n19 ) , .B2 ( n26 ) , 
    .ZN ( n75 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oai22d1 U20 ( .A1 ( n18 ) , .A2 ( n13 ) , .B1 ( n19 ) , .B2 ( n25 ) , 
    .ZN ( n76 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oai22d1 U24 ( .A1 ( n20 ) , .A2 ( n12 ) , .B1 ( n23 ) , .B2 ( n26 ) , 
    .ZN ( n77 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oai22d1 U25 ( .A1 ( n20 ) , .A2 ( n10 ) , .B1 ( n23 ) , .B2 ( n25 ) , 
    .ZN ( n78 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oai22d1 U29 ( .A1 ( n21 ) , .A2 ( n9 ) , .B1 ( n27 ) , .B2 ( n26 ) , 
    .ZN ( n79 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
oai22d1 U31 ( .A1 ( n21 ) , .A2 ( n8 ) , .B1 ( n27 ) , .B2 ( n25 ) , 
    .ZN ( n80 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aon211d1 U37 ( .C1 ( n33 ) , .C2 ( n9 ) , .B ( n34 ) , .A ( n8 ) , 
    .ZN ( n29 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aon211d1 U42 ( .C1 ( n33 ) , .C2 ( n12 ) , .B ( n34 ) , .A ( n10 ) , 
    .ZN ( n35 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aon211d1 U47 ( .C1 ( n33 ) , .C2 ( n14 ) , .B ( n34 ) , .A ( n13 ) , 
    .ZN ( n37 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aon211d1 U55 ( .C1 ( n33 ) , .C2 ( n16 ) , .B ( n34 ) , .A ( n15 ) , 
    .ZN ( n39 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
an02d0 U53 ( .A1 ( n34 ) , .A2 ( n6 ) , .Z ( n32 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
an02d0 U61 ( .A1 ( N33 ) , .A2 ( n7 ) , .Z ( N43 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
an02d0 U62 ( .A1 ( N32 ) , .A2 ( n7 ) , .Z ( N42 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
an02d0 U63 ( .A1 ( N31 ) , .A2 ( n7 ) , .Z ( N41 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
an02d0 U64 ( .A1 ( N30 ) , .A2 ( n7 ) , .Z ( N40 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
an02d0 U65 ( .A1 ( N29 ) , .A2 ( n7 ) , .Z ( N39 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
an02d0 U66 ( .A1 ( N28 ) , .A2 ( n7 ) , .Z ( N38 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
an02d0 U67 ( .A1 ( N27 ) , .A2 ( n7 ) , .Z ( N37 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
an02d0 U68 ( .A1 ( N26 ) , .A2 ( n7 ) , .Z ( N36 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
an02d0 U69 ( .A1 ( N25 ) , .A2 ( n7 ) , .Z ( N35 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
an02d0 U70 ( .A1 ( N24 ) , .A2 ( n7 ) , .Z ( N34 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
an03d0 U74 ( .A1 ( prescale_cnt[5] ) , .A2 ( prescale_cnt[6] ) , 
    .A3 ( prescale_cnt[7] ) , .Z ( n41_CDR1 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
controller_PRESCALE_DIV1000_DW01_inc_0_DW01_inc_9 U6 (
    .A ( { \_gOb8_prescale_cnt[9] , dftopt39 , prescale_cnt[7] , 
        prescale_cnt[6] , prescale_cnt[5] , prescale_cnt[4] , 
        \_gOb36_prescale_cnt[3] , prescale_cnt[2] , prescale_cnt[1] , 
        \_gOb48_prescale_cnt[0] } ) ,
    .SUM ( { N33 , N32 , N31 , N30 , N29 , N28 , N27 , N26 , N25 , N24 } ) ,
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 sel_reg_1_reg_1_ ( .D ( n76 ) , .SD ( \_gOb8_prescale_cnt[9] ) , 
    .SC ( HFSNET_4 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , .Q ( sel_reg_1[1] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 sel_reg_0_reg_1_ ( .D ( n74 ) , .SD ( sel_reg_1[1] ) , 
    .SC ( HFSNET_4 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , .Q ( sel_reg_0[1] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 sel_reg_3_reg_1_ ( .D ( n80 ) , .SD ( dftopt41 ) , .SC ( HFSNET_4 ) , 
    .CP ( clk ) , .CDN ( HFSNET_2 ) , .Q ( test_so ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 sel_reg_2_reg_1_ ( .D ( n78 ) , .SD ( sel_reg_2[0] ) , 
    .SC ( HFSNET_4 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( \sel_reg_2[1] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 sel_reg_1_reg_0_ ( .D ( n75 ) , .SD ( HFSNET_1 ) , .SC ( test_se ) , 
    .CP ( ZCTSNET_6 ) , .CDN ( rst ) , .Q ( sel_reg_1[0] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 sel_reg_0_reg_0_ ( .D ( n73 ) , .SD ( sel_reg_1[0] ) , 
    .SC ( test_se ) , .CP ( ZCTSNET_6 ) , .CDN ( rst ) , .Q ( sel_reg_0[0] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 sel_reg_3_reg_0_ ( .D ( n79 ) , .SD ( dftopt38 ) , .SC ( HFSNET_4 ) , 
    .CP ( clk ) , .CDN ( rst ) , .Q ( sel_reg_3_0_ ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
sdcrq1 sel_reg_2_reg_0_ ( .D ( n77 ) , .SD ( sel_reg_3_0_ ) , 
    .SC ( HFSNET_4 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , .Q ( sel_reg_2[0] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 clk_div_cnt_reg_3_ ( .D ( n55 ) , .SD ( \_gOb55_clk_div_cnt[2] ) , 
    .SC ( test_se ) , .CP ( ZCTSNET_6 ) , .CDN ( rst ) , 
    .Q ( \clk_div_cnt[3] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 clk_div_cnt_reg_2_ ( .D ( n57 ) , .SD ( \_gOb26_clk_div_cnt[1] ) , 
    .SC ( test_se ) , .CP ( ZCTSNET_6 ) , .CDN ( rst ) , 
    .Q ( \_gOb55_clk_div_cnt[2] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 clk_div_cnt_reg_1_ ( .D ( n59 ) , .SD ( clk_div_cnt[0] ) , 
    .SC ( test_se ) , .CP ( ZCTSNET_6 ) , .CDN ( rst ) , 
    .Q ( \_gOb26_clk_div_cnt[1] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 clk_div_cnt_reg_0_ ( .D ( n61 ) , .SD ( sel_reg_0[0] ) , 
    .SC ( test_se ) , .CP ( ZCTSNET_6 ) , .CDN ( rst ) , 
    .Q ( clk_div_cnt[0] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 prescale_cnt_reg_8_ ( .D ( N42 ) , .SD ( prescale_cnt[7] ) , 
    .SC ( HFSNET_4 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , .Q ( dftopt39 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 prescale_cnt_reg_9_ ( .D ( N43 ) , .SD ( dftopt37 ) , 
    .SC ( HFSNET_4 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( \_gOb8_prescale_cnt[9] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 prescale_cnt_reg_6_ ( .D ( N40 ) , .SD ( prescale_cnt[4] ) , 
    .SC ( HFSNET_5 ) , .CP ( ZCTSNET_6 ) , .CDN ( rst ) , 
    .Q ( prescale_cnt[6] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 prescale_cnt_reg_5_ ( .D ( N39 ) , .SD ( prescale_cnt[6] ) , 
    .SC ( HFSNET_5 ) , .CP ( ZCTSNET_6 ) , .CDN ( rst ) , 
    .Q ( prescale_cnt[5] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 prescale_cnt_reg_7_ ( .D ( N41 ) , .SD ( sel_reg_0[1] ) , 
    .SC ( HFSNET_4 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( prescale_cnt[7] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 prescale_cnt_reg_2_ ( .D ( N36 ) , .SD ( dftopt1 ) , .SC ( HFSNET_5 ) , 
    .CP ( ZCTSNET_6 ) , .CDN ( HFSNET_3 ) , .Q ( prescale_cnt[2] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 prescale_cnt_reg_1_ ( .D ( N35 ) , .SD ( prescale_cnt[2] ) , 
    .SC ( HFSNET_5 ) , .CP ( ZCTSNET_6 ) , .CDN ( HFSNET_3 ) , 
    .Q ( prescale_cnt[1] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 prescale_cnt_reg_0_ ( .D ( N34 ) , .SD ( prescale_cnt[1] ) , 
    .SC ( HFSNET_5 ) , .CP ( ZCTSNET_6 ) , .CDN ( HFSNET_3 ) , 
    .Q ( \_gOb48_prescale_cnt[0] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 prescale_cnt_reg_4_ ( .D ( N38 ) , .SD ( \_gOb36_prescale_cnt[3] ) , 
    .SC ( HFSNET_5 ) , .CP ( ZCTSNET_6 ) , .CDN ( rst ) , 
    .Q ( prescale_cnt[4] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 prescale_cnt_reg_3_ ( .D ( N37 ) , .SD ( \_gOb48_prescale_cnt[0] ) , 
    .SC ( HFSNET_5 ) , .CP ( ZCTSNET_6 ) , .CDN ( HFSNET_3 ) , 
    .Q ( \_gOb36_prescale_cnt[3] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
sdcrq1 mode_out_reg ( .D ( n53 ) , .SD ( prescale_cnt[5] ) , 
    .SC ( HFSNET_5 ) , .CP ( ZCTSNET_6 ) , .CDN ( rst ) , .Q ( HFSNET_1 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
nr02d4 U4 ( .A1 ( clk_div_cnt[0] ) , .A2 ( n7 ) , .ZN ( n33 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
aoi311d2 U7 ( .C1 ( n29 ) , .C2 ( n30 ) , .C3 ( n31 ) , .A ( mode_out ) , 
    .B ( freeze ) , .ZN ( lane_tick_en[3] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoi311d2 U9 ( .C1 ( n35 ) , .C2 ( n30 ) , .C3 ( n36 ) , .A ( mode_out ) , 
    .B ( freeze ) , .ZN ( lane_tick_en[2] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoim22d1 ctmTdsLR_1_17 ( .A1 ( \clk_div_cnt[3] ) , .A2 ( n2 ) , 
    .B1 ( \clk_div_cnt[3] ) , .B2 ( n2 ) , .Z ( n55 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U12 ( .I ( lane_sel[1] ) , .ZN ( n22 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U14 ( .I ( lane_sel[0] ) , .ZN ( n24 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U17 ( .I ( n33 ) , .ZN ( n1 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U18 ( .I ( n11 ) , .ZN ( n17 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U21 ( .I ( n23 ) , .ZN ( n20 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U22 ( .I ( n19 ) , .ZN ( n18 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U23 ( .I ( n27 ) , .ZN ( n21 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d1 U26 ( .A1 ( n32 ) , .A2 ( n12 ) , .ZN ( n36 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nd02d1 U27 ( .A1 ( n32 ) , .A2 ( n9 ) , .ZN ( n31 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nr02d4 U28 ( .A1 ( \_gOb26_clk_div_cnt[1] ) , .A2 ( n1 ) , .ZN ( n34 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd04d7 U30 ( .A1 ( dftopt39 ) , .A2 ( n43 ) , .A3 ( tmp_net39 ) , 
    .A4 ( n41_CDR1 ) , .ZN ( n7 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nr02d0 U32 ( .A1 ( prescale_cnt[4] ) , .A2 ( \_gOb36_prescale_cnt[3] ) , 
    .ZN ( n43 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd12d0 U33 ( .A1 ( \clk_div_cnt[3] ) , .A2 ( n32 ) , .ZN ( n30 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
aoi31d2 U34 ( .B1 ( n37 ) , .B2 ( n30 ) , .B3 ( n38 ) , .A ( freeze ) , 
    .ZN ( lane_tick_en[1] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d1 U35 ( .A1 ( n32 ) , .A2 ( n14 ) , .ZN ( n38 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
aoi31d2 U36 ( .B1 ( n39 ) , .B2 ( n30 ) , .B3 ( n40 ) , .A ( freeze ) , 
    .ZN ( lane_tick_en[0] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd02d1 U38 ( .A1 ( n32 ) , .A2 ( n16 ) , .ZN ( n40 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U39 ( .I ( \_gOb55_clk_div_cnt[2] ) , .ZN ( n6 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nd03d0 U40 ( .A1 ( cfg_wr ) , .A2 ( n24 ) , .A3 ( lane_sel[1] ) , 
    .ZN ( n23 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd03d0 U41 ( .A1 ( cfg_wr ) , .A2 ( n22 ) , .A3 ( lane_sel[0] ) , 
    .ZN ( n19 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd03d0 U43 ( .A1 ( n24 ) , .A2 ( n22 ) , .A3 ( cfg_wr ) , .ZN ( n11 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
nd03d0 U44 ( .A1 ( lane_sel[0] ) , .A2 ( cfg_wr ) , .A3 ( lane_sel[1] ) , 
    .ZN ( n27 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U45 ( .I ( sel_reg_2[0] ) , .ZN ( n12 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U46 ( .I ( sel_reg_3_0_ ) , .ZN ( n9 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U48 ( .I ( sel_reg_1[0] ) , .ZN ( n14 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U49 ( .I ( sel_reg_0[0] ) , .ZN ( n16 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U50 ( .I ( \sel_reg_2[1] ) , .ZN ( n10 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U51 ( .I ( test_so ) , .ZN ( n8 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d1 U52 ( .I ( f_sel[0] ) , .ZN ( n26 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d1 U54 ( .I ( f_sel[1] ) , .ZN ( n25 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
nr02d0 U56 ( .A1 ( n4 ) , .A2 ( n7 ) , .ZN ( n5 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U57 ( .I ( clk_div_cnt[0] ) , .ZN ( n4 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
nd02d1 U58 ( .A1 ( n5 ) , .A2 ( \_gOb26_clk_div_cnt[1] ) , .ZN ( n3 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
nr02d0 U59 ( .A1 ( n6 ) , .A2 ( n3 ) , .ZN ( n2 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U60 ( .I ( sel_reg_1[1] ) , .ZN ( n13 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
inv0d0 U71 ( .I ( sel_reg_0[1] ) , .ZN ( n15 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
buffd3 HFSBUF_4130_3 ( .I ( HFSNET_1 ) , .Z ( mode_out ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
endmodule


module asic ( clk , rst , cfg_wr , lane_sel , f_sel , mode_wr , mode_in , 
    data_valid , digital_data , freeze , sensor_sel , pwm_out , test_se , 
    test_si , test_so , test_mode , VDD , VSS ) ;
input  clk ;
input  rst ;
input  cfg_wr ;
input  [1:0] lane_sel ;
input  [1:0] f_sel ;
input  mode_wr ;
input  mode_in ;
input  data_valid ;
input  [31:0] digital_data ;
input  freeze ;
output [15:0] sensor_sel ;
output [3:0] pwm_out ;
input  test_se ;
input  test_si ;
output test_so ;
input  test_mode ;
input  VDD ;
input  VSS ;

wire ZCTSNET_11 ;
wire aps_rename_2_ ;
wire rst_clk_sync1 ;
wire HFSNET_2 ;
wire HFSNET_1 ;
wire mode_out_w ;
wire n6 ;
wire n9 ;
wire HFSNET_3 ;
wire n11 ;
wire n14 ;
wire n15 ;
wire HFSNET_4 ;
wire [3:0] lane_tick_en_w ;
supply1 VDD ;
supply0 VSS ;
wire ZCTSNET_12 ;
wire ctosc_gls_0 ;
wire dftopt4 ;
wire dftopt7 ;
wire dftopt13 ;
wire dftopt8 ;
wire dftopt15 ;
wire dftopt16 ;
wire dftopt9 ;
wire dftopt19 ;
wire dftopt55 ;
wire dftopt26 ;
wire HFSNET_5 ;
wire HFSNET_6 ;
wire HFSNET_7 ;
wire HFSNET_8 ;
wire HFSNET_9 ;
wire HFSNET_10 ;
wire dftopt27 ;
wire dftopt38 ;
wire dftopt41 ;
wire SYNOPSYS_UNCONNECTED_1 ;
wire SYNOPSYS_UNCONNECTED_2 ;
wire SYNOPSYS_UNCONNECTED_3 ;
wire SYNOPSYS_UNCONNECTED_4 ;
wire SYNOPSYS_UNCONNECTED_5 ;
wire SYNOPSYS_UNCONNECTED_6 ;
wire SYNOPSYS_UNCONNECTED_7 ;
wire SYNOPSYS_UNCONNECTED_8 ;
wire SYNOPSYS_UNCONNECTED_9 ;
wire SYNOPSYS_UNCONNECTED_10 ;
wire SYNOPSYS_UNCONNECTED_11 ;
wire SYNOPSYS_UNCONNECTED_12 ;
wire SYNOPSYS_UNCONNECTED_13 ;
wire SYNOPSYS_UNCONNECTED_14 ;
wire SYNOPSYS_UNCONNECTED_15 ;
wire SYNOPSYS_UNCONNECTED_16 ;
wire SYNOPSYS_UNCONNECTED_17 ;
wire SYNOPSYS_UNCONNECTED_18 ;
wire SYNOPSYS_UNCONNECTED_19 ;
wire SYNOPSYS_UNCONNECTED_20 ;
wire SYNOPSYS_UNCONNECTED_21 ;
wire SYNOPSYS_UNCONNECTED_22 ;
wire SYNOPSYS_UNCONNECTED_23 ;
wire SYNOPSYS_UNCONNECTED_24 ;
wire SYNOPSYS_UNCONNECTED_25 ;
wire SYNOPSYS_UNCONNECTED_26 ;
wire SYNOPSYS_UNCONNECTED_27 ;
wire SYNOPSYS_UNCONNECTED_28 ;
wire SYNOPSYS_UNCONNECTED_29 ;
wire SYNOPSYS_UNCONNECTED_30 ;
wire SYNOPSYS_UNCONNECTED_31 ;
wire SYNOPSYS_UNCONNECTED_32 ;
wire SYNOPSYS_UNCONNECTED_33 ;
wire SYNOPSYS_UNCONNECTED_34 ;
wire SYNOPSYS_UNCONNECTED_35 ;
wire SYNOPSYS_UNCONNECTED_36 ;
wire SYNOPSYS_UNCONNECTED_37 ;
wire SYNOPSYS_UNCONNECTED_38 ;
wire SYNOPSYS_UNCONNECTED_39 ;
wire SYNOPSYS_UNCONNECTED_40 ;
wire SYNOPSYS_UNCONNECTED_41 ;
wire SYNOPSYS_UNCONNECTED_42 ;
wire SYNOPSYS_UNCONNECTED_43 ;
wire SYNOPSYS_UNCONNECTED_44 ;
wire SYNOPSYS_UNCONNECTED_45 ;
wire SYNOPSYS_UNCONNECTED_46 ;
wire SYNOPSYS_UNCONNECTED_47 ;
wire SYNOPSYS_UNCONNECTED_48 ;
wire SYNOPSYS_UNCONNECTED_49 ;
wire SYNOPSYS_UNCONNECTED_50 ;
wire SYNOPSYS_UNCONNECTED_51 ;
wire SYNOPSYS_UNCONNECTED_52 ;
wire SYNOPSYS_UNCONNECTED_53 ;
wire SYNOPSYS_UNCONNECTED_54 ;
wire SYNOPSYS_UNCONNECTED_55 ;
wire SYNOPSYS_UNCONNECTED_56 ;
wire SYNOPSYS_UNCONNECTED_57 ;
wire SYNOPSYS_UNCONNECTED_58 ;
wire SYNOPSYS_UNCONNECTED_59 ;
wire SYNOPSYS_UNCONNECTED_60 ;
wire SYNOPSYS_UNCONNECTED_61 ;
wire SYNOPSYS_UNCONNECTED_62 ;
wire SYNOPSYS_UNCONNECTED_63 ;
wire SYNOPSYS_UNCONNECTED_64 ;
wire SYNOPSYS_UNCONNECTED_65 ;

sdprb1 rst_clk_sync1_reg ( .D ( VSS ) , .SD ( dftopt7 ) , .SC ( test_se ) , 
    .CP ( ctosc_gls_0 ) , .SDN ( n6 ) , .Q ( rst_clk_sync1 ) , .QN ( n11 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
controller_PRESCALE_DIV1000_test_1 u_ctrl ( .clk ( ZCTSNET_12 ) , 
    .rst ( HFSNET_3 ) , .cfg_wr ( cfg_wr ) , .lane_sel ( lane_sel ) , 
    .f_sel ( f_sel ) , .mode_wr ( mode_wr ) , .mode_in ( mode_in ) , 
    .mode_out ( mode_out_w ) , .freeze ( freeze ) , 
    .lane_tick_en ( lane_tick_en_w ) , .test_si ( SYNOPSYS_UNCONNECTED_1 ) , 
    .test_so ( n9 ) , .test_se ( HFSNET_8 ) , .VDD ( VDD ) , .VSS ( VSS ) , 
    .dftopt0 ( SYNOPSYS_UNCONNECTED_2 ) , 
    .\prescale_cnt[9] ( SYNOPSYS_UNCONNECTED_3 ) , 
    .dftopt3 ( SYNOPSYS_UNCONNECTED_4 ) , 
    .dftopt11 ( SYNOPSYS_UNCONNECTED_5 ) , .\sel_reg_2[1] ( dftopt13 ) , 
    .dftopt13 ( SYNOPSYS_UNCONNECTED_6 ) , .\clk_div_cnt[3] ( dftopt15 ) , 
    .dftopt19 ( SYNOPSYS_UNCONNECTED_7 ) , 
    .\clk_div_cnt[2] ( SYNOPSYS_UNCONNECTED_8 ) , 
    .dftopt21 ( SYNOPSYS_UNCONNECTED_9 ) , 
    .\clk_div_cnt[1] ( SYNOPSYS_UNCONNECTED_10 ) , 
    .dftopt23 ( SYNOPSYS_UNCONNECTED_11 ) , 
    .\prescale_cnt[0] ( SYNOPSYS_UNCONNECTED_12 ) , .HFSNET_1 ( HFSNET_2 ) , 
    .HFSNET_2 ( HFSNET_6 ) , .HFSNET_3 ( n14 ) , .HFSNET_4 ( HFSNET_9 ) , 
    .HFSNET_5 ( test_se ) , .dftopt1 ( n15 ) , 
    .dftopt28 ( SYNOPSYS_UNCONNECTED_13 ) , 
    .dftopt36 ( SYNOPSYS_UNCONNECTED_14 ) , 
    .\prescale_cnt[8] ( SYNOPSYS_UNCONNECTED_15 ) , .dftopt37 ( dftopt38 ) , 
    .dftopt40 ( SYNOPSYS_UNCONNECTED_16 ) , .dftopt41 ( dftopt41 ) , 
    .\prescale_cnt[3] ( SYNOPSYS_UNCONNECTED_17 ) , 
    .dftopt2 ( SYNOPSYS_UNCONNECTED_18 ) , .ZCTSNET_6 ( ctosc_gls_0 ) , 
    .dftopt38 ( dftopt55 ) , .dftopt39 ( test_so ) ) ;
reconfigurable_sensor_system_16_test_1 u_sensor ( .clk ( ZCTSNET_11 ) , 
    .rst ( HFSNET_3 ) , .mode ( HFSNET_1 ) , 
    .lane_tick_en ( lane_tick_en_w ) , .sensor_sel ( sensor_sel ) , 
    .test_si ( SYNOPSYS_UNCONNECTED_19 ) , 
    .test_so ( SYNOPSYS_UNCONNECTED_20 ) , .test_se ( HFSNET_7 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) , .dftopt15 ( dftopt16 ) , 
    .\G0_2__sel_local[0] ( SYNOPSYS_UNCONNECTED_21 ) , 
    .dftopt17 ( SYNOPSYS_UNCONNECTED_22 ) , .dftopt19 ( dftopt19 ) , 
    .dftopt24 ( dftopt26 ) , 
    .\G0_0__sel_local[3] ( SYNOPSYS_UNCONNECTED_23 ) , 
    .HFSNET_0 ( mode_out_w ) , .HFSNET_1 ( HFSNET_4 ) , 
    .HFSNET_2 ( HFSNET_5 ) , .HFSNET_3 ( n14 ) , .HFSNET_5 ( HFSNET_8 ) , 
    .HFSNET_6 ( HFSNET_10 ) , .HFSNET_8 ( test_se ) , 
    .\G0_0__sel_local[0] ( SYNOPSYS_UNCONNECTED_24 ) , 
    .dftopt41 ( SYNOPSYS_UNCONNECTED_25 ) , 
    .\G0_0__sel_local[2] ( SYNOPSYS_UNCONNECTED_26 ) , 
    .dftopt42 ( SYNOPSYS_UNCONNECTED_27 ) , 
    .\G0_3__sel_local[3] ( SYNOPSYS_UNCONNECTED_28 ) , 
    .dftopt44 ( SYNOPSYS_UNCONNECTED_29 ) , 
    .dftopt46 ( SYNOPSYS_UNCONNECTED_30 ) , 
    .dftopt3 ( SYNOPSYS_UNCONNECTED_31 ) , 
    .dftopt29 ( SYNOPSYS_UNCONNECTED_32 ) , .ZCTSNET_9 ( ctosc_gls_0 ) , 
    .dftopt5 ( dftopt4 ) , .\G0_0__sel_local[1] ( dftopt8 ) , 
    .\_gOb32_G0_0__sel_local[0] ( dftopt9 ) ) ;
reconfigurable_signal_fixed_actuators_test_1 u_actuators ( 
    .clk ( ZCTSNET_11 ) , .rst ( HFSNET_3 ) , .mode ( HFSNET_1 ) , 
    .data_valid ( data_valid ) , .digital_data ( digital_data ) , 
    .freeze ( freeze ) ,
    .pwm_out ( { pwm_out[3] , pwm_out[2] , pwm_out[1] , aps_rename_2_ } ) ,
    .test_si ( SYNOPSYS_UNCONNECTED_33 ) , 
    .test_so ( SYNOPSYS_UNCONNECTED_34 ) , .test_se ( HFSNET_7 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) , .dftopt0 ( test_si ) , 
    .\actuator_duty_cycles[6] ( SYNOPSYS_UNCONNECTED_35 ) , 
    .\actuator_duty_cycles[7] ( SYNOPSYS_UNCONNECTED_36 ) , 
    .dftopt1 ( SYNOPSYS_UNCONNECTED_37 ) , 
    .dftopt10 ( SYNOPSYS_UNCONNECTED_38 ) , .dftopt11 ( n9 ) , 
    .dftopt12 ( SYNOPSYS_UNCONNECTED_39 ) , .dftopt13 ( dftopt13 ) , 
    .dftopt14 ( SYNOPSYS_UNCONNECTED_40 ) , .dftopt15 ( dftopt15 ) , 
    .dftopt16 ( dftopt16 ) , .dftopt17 ( SYNOPSYS_UNCONNECTED_41 ) , 
    .dftopt18 ( SYNOPSYS_UNCONNECTED_42 ) , 
    .dftopt19 ( SYNOPSYS_UNCONNECTED_43 ) , 
    .dftopt20 ( SYNOPSYS_UNCONNECTED_44 ) , 
    .dftopt21 ( SYNOPSYS_UNCONNECTED_45 ) , 
    .dftopt22 ( SYNOPSYS_UNCONNECTED_46 ) , 
    .dftopt23 ( SYNOPSYS_UNCONNECTED_47 ) , 
    .\actuator_duty_cycles[0] ( SYNOPSYS_UNCONNECTED_48 ) , 
    .dftopt24 ( SYNOPSYS_UNCONNECTED_49 ) , .dftopt25 ( dftopt26 ) , 
    .dftopt27 ( SYNOPSYS_UNCONNECTED_50 ) , 
    .\actuator_duty_cycles[4] ( SYNOPSYS_UNCONNECTED_51 ) , 
    .HFSNET_0 ( mode_out_w ) , .HFSNET_1 ( HFSNET_4 ) , 
    .HFSNET_2 ( HFSNET_5 ) , .HFSNET_3 ( HFSNET_6 ) , .HFSNET_5 ( n14 ) , 
    .HFSNET_6 ( HFSNET_8 ) , .HFSNET_7 ( HFSNET_9 ) , 
    .HFSNET_8 ( HFSNET_10 ) , .HFSNET_9 ( test_se ) , 
    .\actuator_duty_cycles[5] ( dftopt27 ) , 
    .dftopt28 ( SYNOPSYS_UNCONNECTED_52 ) , 
    .\actuator_duty_cycles[8] ( SYNOPSYS_UNCONNECTED_53 ) , 
    .dftopt36 ( SYNOPSYS_UNCONNECTED_54 ) , 
    .dftopt37 ( SYNOPSYS_UNCONNECTED_55 ) , .dftopt38 ( dftopt38 ) , 
    .dftopt40 ( SYNOPSYS_UNCONNECTED_56 ) , 
    .\actuator_duty_cycles[9] ( dftopt41 ) , 
    .dftopt42 ( SYNOPSYS_UNCONNECTED_57 ) , 
    .dftopt43 ( SYNOPSYS_UNCONNECTED_58 ) , 
    .dftopt44 ( SYNOPSYS_UNCONNECTED_59 ) , 
    .dftopt45 ( SYNOPSYS_UNCONNECTED_60 ) , 
    .dftopt46 ( SYNOPSYS_UNCONNECTED_61 ) , 
    .dftopt34 ( SYNOPSYS_UNCONNECTED_62 ) , 
    .dftopt49 ( SYNOPSYS_UNCONNECTED_63 ) , 
    .dftopt50 ( SYNOPSYS_UNCONNECTED_64 ) , .ZCTSNET_11 ( ZCTSNET_12 ) , 
    .ZCTSNET_13 ( clk ) , .ctosc_gls_0 ( ctosc_gls_0 ) , 
    .dftopt5 ( dftopt4 ) , .dftopt6 ( dftopt19 ) , .dftopt9 ( dftopt7 ) , 
    .dftopt29 ( n11 ) , .dftopt32 ( dftopt8 ) , .dftopt35 ( dftopt9 ) , 
    .dftopt55 ( dftopt55 ) ) ;
sdprb1 rst_clk_sync2_reg ( .D ( rst_clk_sync1 ) , .SD ( dftopt27 ) , 
    .SC ( test_se ) , .CP ( ctosc_gls_0 ) , .SDN ( n6 ) , .Q ( n15 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_65 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
invbd2 HFSINV_4172_2 ( .I ( HFSNET_2 ) , .ZN ( HFSNET_1 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
buffd2 HFSBUF_844_4 ( .I ( n14 ) , .Z ( HFSNET_3 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d0 U8 ( .I ( rst ) , .ZN ( n6 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
buffd1 HFSBUF_1420_11 ( .I ( test_se ) , .Z ( HFSNET_7 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
buffd2 HFSBUF_8510_5 ( .I ( n14 ) , .Z ( HFSNET_4 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
inv0d2 HFSINV_6_0 ( .I ( aps_rename_2_ ) , .ZN ( pwm_out[0] ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
buffd2 HFSBUF_4082_6 ( .I ( n14 ) , .Z ( HFSNET_5 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
bufbd3 HFSBUF_2952_8 ( .I ( n14 ) , .Z ( HFSNET_6 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
mi02d4 U9 ( .I0 ( n15 ) , .I1 ( rst ) , .S ( test_mode ) , .ZN ( n14 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
buffd1 HFSBUF_81_12 ( .I ( test_se ) , .Z ( HFSNET_8 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
buffd3 HFSBUF_913_13 ( .I ( test_se ) , .Z ( HFSNET_9 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
buffd1 HFSBUF_511_15 ( .I ( test_se ) , .Z ( HFSNET_10 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
buffd4 ZCTSBUF_7039_101 ( .I ( clk ) , .Z ( ZCTSNET_11 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
buffd4 ZCTSBUF_2082_103 ( .I ( clk ) , .Z ( ZCTSNET_12 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
buffd7 ctosc_gls_inst_294 ( .I ( clk ) , .Z ( ctosc_gls_0 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
endmodule


