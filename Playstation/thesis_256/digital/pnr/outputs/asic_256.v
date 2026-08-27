// IC Compiler II Version W-2024.09-SP1 Verilog Writer
// Generated on 8/27/2026 at 16:48:27
// Library Name: asic_256.nlib
// Block Name: asic_256
// User Label: 
// Write Command: write_verilog -hierarchy all /home/user17/AMS_Project/Playstation/thesis_256/digital/pnr/outputs/asic_256.v
module actuator_pwm_gen_DATA_WIDTH8_1_DW01_inc_0_DW01_inc_1 ( A , SUM ) ;
input  [7:0] A ;
output [7:0] SUM ;

wire [6:2] carry ;

ah01d0 U1_1_5 ( .A ( A[5] ) , .B ( carry[5] ) , .CO ( carry[6] ) , 
    .S ( SUM[5] ) ) ;
ah01d0 U1_1_4 ( .A ( A[4] ) , .B ( carry[4] ) , .CO ( carry[5] ) , 
    .S ( SUM[4] ) ) ;
ah01d0 U1_1_3 ( .A ( A[3] ) , .B ( carry[3] ) , .CO ( carry[4] ) , 
    .S ( SUM[3] ) ) ;
ah01d0 U1_1_2 ( .A ( A[2] ) , .B ( carry[2] ) , .CO ( carry[3] ) , 
    .S ( SUM[2] ) ) ;
ah01d0 U1_1_1 ( .A ( A[1] ) , .B ( A[0] ) , .CO ( carry[2] ) , .S ( SUM[1] ) ) ;
inv0d0 U1 ( .I ( A[0] ) , .ZN ( SUM[0] ) ) ;
aoim22d1 ctmTdsLR_1_287 ( .A1 ( A[6] ) , .A2 ( carry[6] ) , .B1 ( A[6] ) , 
    .B2 ( carry[6] ) , .Z ( SUM[6] ) ) ;
nd02d0 ctmTdsLR_2_288 ( .A1 ( carry[6] ) , .A2 ( A[6] ) , .ZN ( tmp_net30 ) ) ;
oaim22d1 ctmTdsLR_3_289 ( .A1 ( A[7] ) , .A2 ( tmp_net30 ) , .B1 ( A[7] ) , 
    .B2 ( tmp_net30 ) , .ZN ( SUM[7] ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_1 ( clk_pwm , rst , duty_cycle_in , 
    duty_update_toggle , freeze , active , pwm_out , HFSNET_0 , HFSNET_1 ) ;
input  clk_pwm ;
input  rst ;
input  [7:0] duty_cycle_in ;
input  duty_update_toggle ;
input  freeze ;
input  active ;
output pwm_out ;
input  HFSNET_0 ;
input  HFSNET_1 ;

wire [2:0] toggle_sync ;
wire [7:0] duty_sync_reg ;
wire [1:0] freeze_sync ;
wire [7:0] pwm_counter ;
wire [7:0] pwm_duty ;

lanlq1 latch_en_reg ( .D ( clk_en ) , .EN ( clk_pwm ) , .Q ( latch_en ) ) ;
aor22d1 U4 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[1] ) , .B2 ( n69 ) , .Z ( n56 ) ) ;
aor22d1 U5 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[2] ) , .B2 ( n69 ) , .Z ( n55 ) ) ;
aor22d1 U6 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[3] ) , .B2 ( n69 ) , .Z ( n54 ) ) ;
aor22d1 U7 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[4] ) , .B2 ( n69 ) , .Z ( n53 ) ) ;
aor22d1 U8 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[5] ) , .B2 ( n69 ) , .Z ( n52 ) ) ;
aor22d1 U9 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[6] ) , .B2 ( n69 ) , .Z ( n51 ) ) ;
aor22d1 U10 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[7] ) , .B2 ( n69 ) , .Z ( n50 ) ) ;
aor22d1 U12 ( .A1 ( n48 ) , .A2 ( duty_sync_reg[0] ) , .B1 ( pwm_duty[0] ) , 
    .B2 ( n68 ) , .Z ( n65 ) ) ;
aor22d1 U13 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n48 ) , .B1 ( pwm_duty[1] ) , 
    .B2 ( n68 ) , .Z ( n64 ) ) ;
aor22d1 U14 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n48 ) , .B1 ( pwm_duty[2] ) , 
    .B2 ( n68 ) , .Z ( n63 ) ) ;
aor22d1 U15 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n48 ) , .B1 ( pwm_duty[3] ) , 
    .B2 ( n68 ) , .Z ( n62 ) ) ;
aor22d1 U16 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n48 ) , .B1 ( pwm_duty[4] ) , 
    .B2 ( n68 ) , .Z ( n61 ) ) ;
aor22d1 U17 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n48 ) , .B1 ( pwm_duty[5] ) , 
    .B2 ( n68 ) , .Z ( n60 ) ) ;
aor22d1 U18 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n48 ) , .B1 ( pwm_duty[6] ) , 
    .B2 ( n68 ) , .Z ( n59 ) ) ;
aor22d1 U19 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n48 ) , .B1 ( pwm_duty[7] ) , 
    .B2 ( n68 ) , .Z ( n58 ) ) ;
aor22d1 U24 ( .A1 ( duty_sync_reg[0] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[0] ) , .B2 ( n69 ) , .Z ( n57 ) ) ;
an02d0 U3 ( .A1 ( pwm_out_reg ) , .A2 ( clk_en ) , .Z ( pwm_out ) ) ;
an02d2 U27 ( .A1 ( latch_en ) , .A2 ( clk_pwm ) , .Z ( gated_clk_pwm ) ) ;
actuator_pwm_gen_DATA_WIDTH8_1_DW01_inc_0_DW01_inc_1 add_676 ( 
    .A ( pwm_counter ) ,
    .SUM ( { N10 , N9 , N8 , N7 , N6 , N5 , N4 , N3 } ) ) ;
dfcrq1 pwm_out_reg_reg ( .D ( N2 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_out_reg ) ) ;
dfcrq1 \duty_sync_reg_reg[7] ( .D ( n50 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[7] ) ) ;
dfcrq1 \duty_sync_reg_reg[6] ( .D ( n51 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[6] ) ) ;
dfcrq1 \duty_sync_reg_reg[5] ( .D ( n52 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[5] ) ) ;
dfcrq1 \duty_sync_reg_reg[4] ( .D ( n53 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[4] ) ) ;
dfcrq1 \duty_sync_reg_reg[3] ( .D ( n54 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[3] ) ) ;
dfcrq1 \duty_sync_reg_reg[2] ( .D ( n55 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[2] ) ) ;
dfcrq1 \duty_sync_reg_reg[1] ( .D ( n56 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( duty_sync_reg[1] ) ) ;
dfcrq1 \duty_sync_reg_reg[0] ( .D ( n57 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[0] ) ) ;
dfcrq1 \pwm_duty_reg[7] ( .D ( n58 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[7] ) ) ;
dfcrq1 \pwm_duty_reg[6] ( .D ( n59 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[6] ) ) ;
dfcrq1 \pwm_duty_reg[5] ( .D ( n60 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[5] ) ) ;
dfcrq1 \toggle_sync_reg[2] ( .D ( toggle_sync[1] ) , .CP ( clk_pwm ) , 
    .CDN ( rst ) , .Q ( toggle_sync[2] ) ) ;
dfcrq1 \pwm_duty_reg[4] ( .D ( n61 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[4] ) ) ;
dfcrq1 \toggle_sync_reg[1] ( .D ( toggle_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( rst ) , .Q ( toggle_sync[1] ) ) ;
dfcrq1 \pwm_duty_reg[3] ( .D ( n62 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[3] ) ) ;
dfcrq1 \pwm_duty_reg[1] ( .D ( n64 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[1] ) ) ;
dfcrq1 \pwm_duty_reg[2] ( .D ( n63 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[2] ) ) ;
dfcrq1 \pwm_counter_reg[7] ( .D ( N10 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[7] ) ) ;
dfcrq1 \pwm_counter_reg[6] ( .D ( N9 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[6] ) ) ;
dfcrq1 \pwm_counter_reg[5] ( .D ( N8 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[5] ) ) ;
dfcrq1 \pwm_counter_reg[4] ( .D ( N7 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[4] ) ) ;
dfcrq1 \pwm_duty_reg[0] ( .D ( n65 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[0] ) ) ;
dfcrq1 \pwm_counter_reg[3] ( .D ( N6 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[3] ) ) ;
dfcrq1 \pwm_counter_reg[2] ( .D ( N5 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[2] ) ) ;
dfcrq1 \pwm_counter_reg[1] ( .D ( N4 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[1] ) ) ;
dfcrq1 \pwm_counter_reg[0] ( .D ( N3 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[0] ) ) ;
dfcrn2 \active_sync_reg[1] ( .D ( \active_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( rst ) , .QN ( n49 ) ) ;
dfcrq1 \freeze_sync_reg[1] ( .D ( freeze_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( rst ) , .Q ( freeze_sync[1] ) ) ;
dfcrq1 \toggle_sync_reg[0] ( .D ( duty_update_toggle ) , .CP ( clk_pwm ) , 
    .CDN ( rst ) , .Q ( toggle_sync[0] ) ) ;
dfcrq1 \active_sync_reg[0] ( .D ( active ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( \active_sync[0] ) ) ;
dfcrq1 \freeze_sync_reg[0] ( .D ( freeze ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( freeze_sync[0] ) ) ;
inv0d0 U25 ( .I ( n68 ) , .ZN ( n48 ) ) ;
inv0d0 U26 ( .I ( n69 ) , .ZN ( n47 ) ) ;
nr02d0 U28 ( .A1 ( n49 ) , .A2 ( freeze_sync[1] ) , .ZN ( clk_en ) ) ;
inv0d0 U29 ( .I ( pwm_duty[6] ) , .ZN ( n40 ) ) ;
inv0d0 U30 ( .I ( pwm_duty[5] ) , .ZN ( n39 ) ) ;
inv0d0 U31 ( .I ( pwm_duty[2] ) , .ZN ( n36 ) ) ;
inv0d0 U32 ( .I ( pwm_duty[4] ) , .ZN ( n38 ) ) ;
inv0d0 U33 ( .I ( pwm_duty[3] ) , .ZN ( n37 ) ) ;
inv0d0 U34 ( .I ( pwm_counter[6] ) , .ZN ( n42 ) ) ;
nd02d0 U35 ( .A1 ( n67_CDR1 ) , .A2 ( n66_CDR1 ) , .ZN ( n68 ) ) ;
nr04d0 U36 ( .A1 ( pwm_counter[3] ) , .A2 ( pwm_counter[2] ) , 
    .A3 ( pwm_counter[1] ) , .A4 ( pwm_counter[0] ) , .ZN ( n67_CDR1 ) ) ;
nr04d0 U37 ( .A1 ( pwm_counter[7] ) , .A2 ( pwm_counter[6] ) , 
    .A3 ( pwm_counter[4] ) , .A4 ( pwm_counter[5] ) , .ZN ( n66_CDR1 ) ) ;
inv0d0 U38 ( .I ( pwm_counter[2] ) , .ZN ( n46 ) ) ;
inv0d0 U39 ( .I ( pwm_counter[3] ) , .ZN ( n45 ) ) ;
xr02d1 U40 ( .A1 ( toggle_sync[2] ) , .A2 ( toggle_sync[1] ) , .Z ( n69 ) ) ;
inv0d0 U41 ( .I ( pwm_counter[4] ) , .ZN ( n44 ) ) ;
inv0d0 U42 ( .I ( pwm_counter[5] ) , .ZN ( n43 ) ) ;
inv0d0 U43 ( .I ( pwm_duty[7] ) , .ZN ( n41 ) ) ;
nd12d0 U44 ( .A1 ( pwm_counter[0] ) , .A2 ( pwm_duty[0] ) , .ZN ( n28 ) ) ;
aoim21d1 U45 ( .B1 ( n28 ) , .B2 ( pwm_counter[1] ) , .A ( pwm_duty[1] ) , 
    .ZN ( n27 ) ) ;
aoi221d1 U46 ( .B1 ( n36 ) , .B2 ( pwm_counter[2] ) , .C1 ( pwm_counter[1] ) , 
    .C2 ( n28 ) , .A ( n27 ) , .ZN ( n29 ) ) ;
aoi221d1 U47 ( .B1 ( n46 ) , .B2 ( pwm_duty[2] ) , .C1 ( pwm_duty[3] ) , 
    .C2 ( n45 ) , .A ( n29 ) , .ZN ( n30 ) ) ;
aoi221d1 U48 ( .B1 ( n38 ) , .B2 ( pwm_counter[4] ) , .C1 ( pwm_counter[3] ) , 
    .C2 ( n37 ) , .A ( n30 ) , .ZN ( n31 ) ) ;
aoi221d1 U49 ( .B1 ( n44 ) , .B2 ( pwm_duty[4] ) , .C1 ( pwm_duty[5] ) , 
    .C2 ( n43 ) , .A ( n31 ) , .ZN ( n32 ) ) ;
aoi221d1 U50 ( .B1 ( n40 ) , .B2 ( pwm_counter[6] ) , .C1 ( pwm_counter[5] ) , 
    .C2 ( n39 ) , .A ( n32 ) , .ZN ( n34 ) ) ;
nd02d0 U51 ( .A1 ( pwm_counter[7] ) , .A2 ( n41 ) , .ZN ( n33 ) ) ;
aon211d1 U52 ( .C1 ( n42 ) , .C2 ( pwm_duty[6] ) , .B ( n34 ) , .A ( n33 ) , 
    .ZN ( n35 ) ) ;
oai21d1 U53 ( .B1 ( n41 ) , .B2 ( pwm_counter[7] ) , .A ( n35 ) , .ZN ( N2 ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_2_DW01_inc_0_DW01_inc_2 ( A , SUM ) ;
input  [7:0] A ;
output [7:0] SUM ;

wire [6:2] carry ;

ah01d0 U1_1_5 ( .A ( A[5] ) , .B ( carry[5] ) , .CO ( carry[6] ) , 
    .S ( SUM[5] ) ) ;
ah01d0 U1_1_4 ( .A ( A[4] ) , .B ( carry[4] ) , .CO ( carry[5] ) , 
    .S ( SUM[4] ) ) ;
ah01d0 U1_1_3 ( .A ( A[3] ) , .B ( carry[3] ) , .CO ( carry[4] ) , 
    .S ( SUM[3] ) ) ;
ah01d0 U1_1_2 ( .A ( A[2] ) , .B ( carry[2] ) , .CO ( carry[3] ) , 
    .S ( SUM[2] ) ) ;
ah01d0 U1_1_1 ( .A ( A[1] ) , .B ( A[0] ) , .CO ( carry[2] ) , .S ( SUM[1] ) ) ;
inv0d0 U1 ( .I ( A[0] ) , .ZN ( SUM[0] ) ) ;
aoim22d1 ctmTdsLR_1_284 ( .A1 ( A[6] ) , .A2 ( carry[6] ) , .B1 ( A[6] ) , 
    .B2 ( carry[6] ) , .Z ( SUM[6] ) ) ;
nd02d0 ctmTdsLR_2_285 ( .A1 ( carry[6] ) , .A2 ( A[6] ) , .ZN ( tmp_net29 ) ) ;
oaim22d1 ctmTdsLR_3_286 ( .A1 ( A[7] ) , .A2 ( tmp_net29 ) , .B1 ( A[7] ) , 
    .B2 ( tmp_net29 ) , .ZN ( SUM[7] ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_2 ( clk_pwm , rst , duty_cycle_in , 
    duty_update_toggle , freeze , active , pwm_out , HFSNET_0 , HFSNET_1 , 
    HFSNET_2 ) ;
input  clk_pwm ;
input  rst ;
input  [7:0] duty_cycle_in ;
input  duty_update_toggle ;
input  freeze ;
input  active ;
output pwm_out ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;

wire [2:0] toggle_sync ;
wire [7:0] duty_sync_reg ;
wire [1:0] freeze_sync ;
wire [7:0] pwm_counter ;
wire [7:0] pwm_duty ;

lanlq1 latch_en_reg ( .D ( clk_en ) , .EN ( clk_pwm ) , .Q ( latch_en ) ) ;
aor22d1 U4 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[1] ) , .B2 ( n69 ) , .Z ( n56 ) ) ;
aor22d1 U5 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[2] ) , .B2 ( n69 ) , .Z ( n55 ) ) ;
aor22d1 U6 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[3] ) , .B2 ( n69 ) , .Z ( n54 ) ) ;
aor22d1 U7 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[4] ) , .B2 ( n69 ) , .Z ( n53 ) ) ;
aor22d1 U8 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[5] ) , .B2 ( n69 ) , .Z ( n52 ) ) ;
aor22d1 U9 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[6] ) , .B2 ( n69 ) , .Z ( n51 ) ) ;
aor22d1 U10 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[7] ) , .B2 ( n69 ) , .Z ( n50 ) ) ;
aor22d1 U12 ( .A1 ( n48 ) , .A2 ( duty_sync_reg[0] ) , .B1 ( pwm_duty[0] ) , 
    .B2 ( n68 ) , .Z ( n65 ) ) ;
aor22d1 U13 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n48 ) , .B1 ( pwm_duty[1] ) , 
    .B2 ( n68 ) , .Z ( n64 ) ) ;
aor22d1 U14 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n48 ) , .B1 ( pwm_duty[2] ) , 
    .B2 ( n68 ) , .Z ( n63 ) ) ;
aor22d1 U15 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n48 ) , .B1 ( pwm_duty[3] ) , 
    .B2 ( n68 ) , .Z ( n62 ) ) ;
aor22d1 U16 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n48 ) , .B1 ( pwm_duty[4] ) , 
    .B2 ( n68 ) , .Z ( n61 ) ) ;
aor22d1 U17 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n48 ) , .B1 ( pwm_duty[5] ) , 
    .B2 ( n68 ) , .Z ( n60 ) ) ;
aor22d1 U18 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n48 ) , .B1 ( pwm_duty[6] ) , 
    .B2 ( n68 ) , .Z ( n59 ) ) ;
aor22d1 U19 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n48 ) , .B1 ( pwm_duty[7] ) , 
    .B2 ( n68 ) , .Z ( n58 ) ) ;
aor22d1 U24 ( .A1 ( duty_sync_reg[0] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[0] ) , .B2 ( n69 ) , .Z ( n57 ) ) ;
an02d0 U3 ( .A1 ( pwm_out_reg ) , .A2 ( clk_en ) , .Z ( pwm_out ) ) ;
an02d2 U27 ( .A1 ( latch_en ) , .A2 ( clk_pwm ) , .Z ( gated_clk_pwm ) ) ;
actuator_pwm_gen_DATA_WIDTH8_2_DW01_inc_0_DW01_inc_2 add_676 ( 
    .A ( pwm_counter ) ,
    .SUM ( { N10 , N9 , N8 , N7 , N6 , N5 , N4 , N3 } ) ) ;
dfcrq1 pwm_out_reg_reg ( .D ( N2 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_out_reg ) ) ;
dfcrq1 \duty_sync_reg_reg[7] ( .D ( n50 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[7] ) ) ;
dfcrq1 \duty_sync_reg_reg[6] ( .D ( n51 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[6] ) ) ;
dfcrq1 \duty_sync_reg_reg[5] ( .D ( n52 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[5] ) ) ;
dfcrq1 \duty_sync_reg_reg[4] ( .D ( n53 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[4] ) ) ;
dfcrq1 \duty_sync_reg_reg[3] ( .D ( n54 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[3] ) ) ;
dfcrq1 \duty_sync_reg_reg[2] ( .D ( n55 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[2] ) ) ;
dfcrq1 \duty_sync_reg_reg[1] ( .D ( n56 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[1] ) ) ;
dfcrq1 \duty_sync_reg_reg[0] ( .D ( n57 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[0] ) ) ;
dfcrq1 \pwm_duty_reg[7] ( .D ( n58 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[7] ) ) ;
dfcrq1 \pwm_duty_reg[6] ( .D ( n59 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[6] ) ) ;
dfcrq1 \pwm_duty_reg[5] ( .D ( n60 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[5] ) ) ;
dfcrq1 \toggle_sync_reg[2] ( .D ( toggle_sync[1] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( toggle_sync[2] ) ) ;
dfcrq1 \pwm_duty_reg[4] ( .D ( n61 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[4] ) ) ;
dfcrq1 \toggle_sync_reg[1] ( .D ( toggle_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( toggle_sync[1] ) ) ;
dfcrq1 \pwm_duty_reg[3] ( .D ( n62 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[3] ) ) ;
dfcrq1 \pwm_duty_reg[1] ( .D ( n64 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[1] ) ) ;
dfcrq1 \pwm_duty_reg[2] ( .D ( n63 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[2] ) ) ;
dfcrq1 \pwm_counter_reg[7] ( .D ( N10 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[7] ) ) ;
dfcrq1 \pwm_counter_reg[6] ( .D ( N9 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_counter[6] ) ) ;
dfcrq1 \pwm_counter_reg[5] ( .D ( N8 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_counter[5] ) ) ;
dfcrq1 \pwm_counter_reg[4] ( .D ( N7 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[4] ) ) ;
dfcrq1 \pwm_duty_reg[0] ( .D ( n65 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[0] ) ) ;
dfcrq1 \pwm_counter_reg[3] ( .D ( N6 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_counter[3] ) ) ;
dfcrq1 \pwm_counter_reg[2] ( .D ( N5 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_counter[2] ) ) ;
dfcrq1 \pwm_counter_reg[1] ( .D ( N4 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[1] ) ) ;
dfcrq1 \pwm_counter_reg[0] ( .D ( N3 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[0] ) ) ;
dfcrn2 \active_sync_reg[1] ( .D ( \active_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .QN ( n49 ) ) ;
dfcrq1 \freeze_sync_reg[1] ( .D ( freeze_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( freeze_sync[1] ) ) ;
dfcrq1 \toggle_sync_reg[0] ( .D ( duty_update_toggle ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( toggle_sync[0] ) ) ;
dfcrq1 \active_sync_reg[0] ( .D ( active ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( \active_sync[0] ) ) ;
dfcrq1 \freeze_sync_reg[0] ( .D ( freeze ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( freeze_sync[0] ) ) ;
inv0d0 U25 ( .I ( n68 ) , .ZN ( n48 ) ) ;
inv0d0 U26 ( .I ( n69 ) , .ZN ( n47 ) ) ;
nr02d0 U28 ( .A1 ( n49 ) , .A2 ( freeze_sync[1] ) , .ZN ( clk_en ) ) ;
inv0d0 U29 ( .I ( pwm_duty[6] ) , .ZN ( n40 ) ) ;
inv0d0 U30 ( .I ( pwm_duty[5] ) , .ZN ( n39 ) ) ;
inv0d0 U31 ( .I ( pwm_duty[2] ) , .ZN ( n36 ) ) ;
inv0d0 U32 ( .I ( pwm_duty[4] ) , .ZN ( n38 ) ) ;
inv0d0 U33 ( .I ( pwm_duty[3] ) , .ZN ( n37 ) ) ;
inv0d0 U34 ( .I ( pwm_counter[6] ) , .ZN ( n42 ) ) ;
nd02d0 U35 ( .A1 ( n67_CDR1 ) , .A2 ( n66_CDR1 ) , .ZN ( n68 ) ) ;
nr04d0 U36 ( .A1 ( pwm_counter[2] ) , .A2 ( pwm_counter[1] ) , 
    .A3 ( pwm_counter[0] ) , .A4 ( pwm_counter[3] ) , .ZN ( n67_CDR1 ) ) ;
nr04d0 U37 ( .A1 ( pwm_counter[6] ) , .A2 ( pwm_counter[7] ) , 
    .A3 ( pwm_counter[5] ) , .A4 ( pwm_counter[4] ) , .ZN ( n66_CDR1 ) ) ;
inv0d0 U38 ( .I ( pwm_counter[2] ) , .ZN ( n46 ) ) ;
inv0d0 U39 ( .I ( pwm_counter[3] ) , .ZN ( n45 ) ) ;
xr02d1 U40 ( .A1 ( toggle_sync[2] ) , .A2 ( toggle_sync[1] ) , .Z ( n69 ) ) ;
inv0d0 U41 ( .I ( pwm_counter[4] ) , .ZN ( n44 ) ) ;
inv0d0 U42 ( .I ( pwm_counter[5] ) , .ZN ( n43 ) ) ;
inv0d0 U43 ( .I ( pwm_duty[7] ) , .ZN ( n41 ) ) ;
nd12d0 U44 ( .A1 ( pwm_counter[0] ) , .A2 ( pwm_duty[0] ) , .ZN ( n28 ) ) ;
aoim21d1 U45 ( .B1 ( n28 ) , .B2 ( pwm_counter[1] ) , .A ( pwm_duty[1] ) , 
    .ZN ( n27 ) ) ;
aoi221d1 U46 ( .B1 ( n36 ) , .B2 ( pwm_counter[2] ) , .C1 ( pwm_counter[1] ) , 
    .C2 ( n28 ) , .A ( n27 ) , .ZN ( n29 ) ) ;
aoi221d1 U47 ( .B1 ( n46 ) , .B2 ( pwm_duty[2] ) , .C1 ( pwm_duty[3] ) , 
    .C2 ( n45 ) , .A ( n29 ) , .ZN ( n30 ) ) ;
aoi221d1 U48 ( .B1 ( n38 ) , .B2 ( pwm_counter[4] ) , .C1 ( pwm_counter[3] ) , 
    .C2 ( n37 ) , .A ( n30 ) , .ZN ( n31 ) ) ;
aoi221d1 U49 ( .B1 ( n44 ) , .B2 ( pwm_duty[4] ) , .C1 ( pwm_duty[5] ) , 
    .C2 ( n43 ) , .A ( n31 ) , .ZN ( n32 ) ) ;
aoi221d1 U50 ( .B1 ( n40 ) , .B2 ( pwm_counter[6] ) , .C1 ( pwm_counter[5] ) , 
    .C2 ( n39 ) , .A ( n32 ) , .ZN ( n34 ) ) ;
nd02d0 U51 ( .A1 ( pwm_counter[7] ) , .A2 ( n41 ) , .ZN ( n33 ) ) ;
aon211d1 U52 ( .C1 ( n42 ) , .C2 ( pwm_duty[6] ) , .B ( n34 ) , .A ( n33 ) , 
    .ZN ( n35 ) ) ;
oai21d1 U53 ( .B1 ( n41 ) , .B2 ( pwm_counter[7] ) , .A ( n35 ) , .ZN ( N2 ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_3_DW01_inc_0_DW01_inc_3 ( A , SUM ) ;
input  [7:0] A ;
output [7:0] SUM ;

wire [6:2] carry ;

ah01d0 U1_1_5 ( .A ( A[5] ) , .B ( carry[5] ) , .CO ( carry[6] ) , 
    .S ( SUM[5] ) ) ;
ah01d0 U1_1_4 ( .A ( A[4] ) , .B ( carry[4] ) , .CO ( carry[5] ) , 
    .S ( SUM[4] ) ) ;
ah01d0 U1_1_3 ( .A ( A[3] ) , .B ( carry[3] ) , .CO ( carry[4] ) , 
    .S ( SUM[3] ) ) ;
ah01d0 U1_1_2 ( .A ( A[2] ) , .B ( carry[2] ) , .CO ( carry[3] ) , 
    .S ( SUM[2] ) ) ;
ah01d0 U1_1_1 ( .A ( A[1] ) , .B ( A[0] ) , .CO ( carry[2] ) , .S ( SUM[1] ) ) ;
inv0d0 U1 ( .I ( A[0] ) , .ZN ( SUM[0] ) ) ;
aoim22d1 ctmTdsLR_1_242 ( .A1 ( A[6] ) , .A2 ( carry[6] ) , .B1 ( A[6] ) , 
    .B2 ( carry[6] ) , .Z ( SUM[6] ) ) ;
nd02d0 ctmTdsLR_2_243 ( .A1 ( carry[6] ) , .A2 ( A[6] ) , .ZN ( tmp_net15 ) ) ;
oaim22d1 ctmTdsLR_3_244 ( .A1 ( A[7] ) , .A2 ( tmp_net15 ) , .B1 ( A[7] ) , 
    .B2 ( tmp_net15 ) , .ZN ( SUM[7] ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_3 ( clk_pwm , rst , duty_cycle_in , 
    duty_update_toggle , freeze , active , pwm_out , HFSNET_0 , HFSNET_1 , 
    HFSNET_2 , ZCTSNET_3 ) ;
input  clk_pwm ;
input  rst ;
input  [7:0] duty_cycle_in ;
input  duty_update_toggle ;
input  freeze ;
input  active ;
output pwm_out ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;
input  ZCTSNET_3 ;

wire [2:0] toggle_sync ;
wire [7:0] duty_sync_reg ;
wire [1:0] freeze_sync ;
wire [7:0] pwm_counter ;
wire [7:0] pwm_duty ;

lanlq1 latch_en_reg ( .D ( clk_en ) , .EN ( ZCTSNET_3 ) , .Q ( latch_en ) ) ;
aor22d1 U4 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[1] ) , .B2 ( n69 ) , .Z ( n56 ) ) ;
aor22d1 U5 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[2] ) , .B2 ( n69 ) , .Z ( n55 ) ) ;
aor22d1 U6 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[3] ) , .B2 ( n69 ) , .Z ( n54 ) ) ;
aor22d1 U7 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[4] ) , .B2 ( n69 ) , .Z ( n53 ) ) ;
aor22d1 U8 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[5] ) , .B2 ( n69 ) , .Z ( n52 ) ) ;
aor22d1 U9 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[6] ) , .B2 ( n69 ) , .Z ( n51 ) ) ;
aor22d1 U10 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[7] ) , .B2 ( n69 ) , .Z ( n50 ) ) ;
aor22d1 U12 ( .A1 ( n48 ) , .A2 ( duty_sync_reg[0] ) , .B1 ( pwm_duty[0] ) , 
    .B2 ( n68 ) , .Z ( n65 ) ) ;
aor22d1 U13 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n48 ) , .B1 ( pwm_duty[1] ) , 
    .B2 ( n68 ) , .Z ( n64 ) ) ;
aor22d1 U14 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n48 ) , .B1 ( pwm_duty[2] ) , 
    .B2 ( n68 ) , .Z ( n63 ) ) ;
aor22d1 U15 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n48 ) , .B1 ( pwm_duty[3] ) , 
    .B2 ( n68 ) , .Z ( n62 ) ) ;
aor22d1 U16 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n48 ) , .B1 ( pwm_duty[4] ) , 
    .B2 ( n68 ) , .Z ( n61 ) ) ;
aor22d1 U17 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n48 ) , .B1 ( pwm_duty[5] ) , 
    .B2 ( n68 ) , .Z ( n60 ) ) ;
aor22d1 U18 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n48 ) , .B1 ( pwm_duty[6] ) , 
    .B2 ( n68 ) , .Z ( n59 ) ) ;
aor22d1 U19 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n48 ) , .B1 ( pwm_duty[7] ) , 
    .B2 ( n68 ) , .Z ( n58 ) ) ;
aor22d1 U24 ( .A1 ( duty_sync_reg[0] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[0] ) , .B2 ( n69 ) , .Z ( n57 ) ) ;
an02d0 U3 ( .A1 ( pwm_out_reg ) , .A2 ( clk_en ) , .Z ( pwm_out ) ) ;
an02d2 U27 ( .A1 ( latch_en ) , .A2 ( clk_pwm ) , .Z ( gated_clk_pwm ) ) ;
actuator_pwm_gen_DATA_WIDTH8_3_DW01_inc_0_DW01_inc_3 add_676 ( 
    .A ( pwm_counter ) ,
    .SUM ( { N10 , N9 , N8 , N7 , N6 , N5 , N4 , N3 } ) ) ;
dfcrq1 pwm_out_reg_reg ( .D ( N2 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_out_reg ) ) ;
dfcrq1 \duty_sync_reg_reg[7] ( .D ( n50 ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( HFSNET_2 ) , .Q ( duty_sync_reg[7] ) ) ;
dfcrq1 \duty_sync_reg_reg[6] ( .D ( n51 ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( HFSNET_2 ) , .Q ( duty_sync_reg[6] ) ) ;
dfcrq1 \duty_sync_reg_reg[5] ( .D ( n52 ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( HFSNET_2 ) , .Q ( duty_sync_reg[5] ) ) ;
dfcrq1 \duty_sync_reg_reg[4] ( .D ( n53 ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( HFSNET_2 ) , .Q ( duty_sync_reg[4] ) ) ;
dfcrq1 \duty_sync_reg_reg[3] ( .D ( n54 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( duty_sync_reg[3] ) ) ;
dfcrq1 \duty_sync_reg_reg[2] ( .D ( n55 ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( HFSNET_2 ) , .Q ( duty_sync_reg[2] ) ) ;
dfcrq1 \duty_sync_reg_reg[1] ( .D ( n56 ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( HFSNET_2 ) , .Q ( duty_sync_reg[1] ) ) ;
dfcrq1 \duty_sync_reg_reg[0] ( .D ( n57 ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( HFSNET_2 ) , .Q ( duty_sync_reg[0] ) ) ;
dfcrq1 \pwm_duty_reg[7] ( .D ( n58 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[7] ) ) ;
dfcrq1 \pwm_duty_reg[6] ( .D ( n59 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[6] ) ) ;
dfcrq1 \pwm_duty_reg[5] ( .D ( n60 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[5] ) ) ;
dfcrq1 \toggle_sync_reg[2] ( .D ( toggle_sync[1] ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( HFSNET_0 ) , .Q ( toggle_sync[2] ) ) ;
dfcrq1 \pwm_duty_reg[4] ( .D ( n61 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[4] ) ) ;
dfcrq1 \toggle_sync_reg[1] ( .D ( toggle_sync[0] ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( rst ) , .Q ( toggle_sync[1] ) ) ;
dfcrq1 \pwm_duty_reg[3] ( .D ( n62 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[3] ) ) ;
dfcrq1 \pwm_duty_reg[1] ( .D ( n64 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[1] ) ) ;
dfcrq1 \pwm_duty_reg[2] ( .D ( n63 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[2] ) ) ;
dfcrq1 \pwm_counter_reg[7] ( .D ( N10 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[7] ) ) ;
dfcrq1 \pwm_counter_reg[6] ( .D ( N9 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[6] ) ) ;
dfcrq1 \pwm_counter_reg[5] ( .D ( N8 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[5] ) ) ;
dfcrq1 \pwm_counter_reg[4] ( .D ( N7 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[4] ) ) ;
dfcrq1 \pwm_duty_reg[0] ( .D ( n65 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[0] ) ) ;
dfcrq1 \pwm_counter_reg[3] ( .D ( N6 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[3] ) ) ;
dfcrq1 \pwm_counter_reg[2] ( .D ( N5 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[2] ) ) ;
dfcrq1 \pwm_counter_reg[1] ( .D ( N4 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[1] ) ) ;
dfcrq1 \pwm_counter_reg[0] ( .D ( N3 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[0] ) ) ;
dfcrn2 \active_sync_reg[1] ( .D ( \active_sync[0] ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( HFSNET_0 ) , .QN ( n49 ) ) ;
dfcrq1 \freeze_sync_reg[1] ( .D ( freeze_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( freeze_sync[1] ) ) ;
dfcrq1 \toggle_sync_reg[0] ( .D ( duty_update_toggle ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( HFSNET_0 ) , .Q ( toggle_sync[0] ) ) ;
dfcrq1 \active_sync_reg[0] ( .D ( active ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( HFSNET_0 ) , .Q ( \active_sync[0] ) ) ;
dfcrq1 \freeze_sync_reg[0] ( .D ( freeze ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( freeze_sync[0] ) ) ;
inv0d0 U25 ( .I ( n68 ) , .ZN ( n48 ) ) ;
inv0d0 U26 ( .I ( n69 ) , .ZN ( n47 ) ) ;
nr02d0 U28 ( .A1 ( n49 ) , .A2 ( freeze_sync[1] ) , .ZN ( clk_en ) ) ;
inv0d0 U29 ( .I ( pwm_duty[6] ) , .ZN ( n40 ) ) ;
inv0d0 U30 ( .I ( pwm_duty[5] ) , .ZN ( n39 ) ) ;
inv0d0 U31 ( .I ( pwm_duty[2] ) , .ZN ( n36 ) ) ;
inv0d0 U32 ( .I ( pwm_duty[4] ) , .ZN ( n38 ) ) ;
inv0d0 U33 ( .I ( pwm_duty[3] ) , .ZN ( n37 ) ) ;
inv0d0 U34 ( .I ( pwm_counter[6] ) , .ZN ( n42 ) ) ;
nd02d0 U35 ( .A1 ( n67_CDR1 ) , .A2 ( n66_CDR1 ) , .ZN ( n68 ) ) ;
nr04d0 U36 ( .A1 ( pwm_counter[6] ) , .A2 ( pwm_counter[7] ) , 
    .A3 ( pwm_counter[1] ) , .A4 ( pwm_counter[0] ) , .ZN ( n67_CDR1 ) ) ;
nr04d0 U37 ( .A1 ( pwm_counter[3] ) , .A2 ( pwm_counter[5] ) , 
    .A3 ( pwm_counter[4] ) , .A4 ( pwm_counter[2] ) , .ZN ( n66_CDR1 ) ) ;
inv0d0 U38 ( .I ( pwm_counter[2] ) , .ZN ( n46 ) ) ;
inv0d0 U39 ( .I ( pwm_counter[3] ) , .ZN ( n45 ) ) ;
xr02d1 U40 ( .A1 ( toggle_sync[2] ) , .A2 ( toggle_sync[1] ) , .Z ( n69 ) ) ;
inv0d0 U41 ( .I ( pwm_counter[4] ) , .ZN ( n44 ) ) ;
inv0d0 U42 ( .I ( pwm_counter[5] ) , .ZN ( n43 ) ) ;
inv0d0 U43 ( .I ( pwm_duty[7] ) , .ZN ( n41 ) ) ;
nd12d0 U44 ( .A1 ( pwm_counter[0] ) , .A2 ( pwm_duty[0] ) , .ZN ( n28 ) ) ;
aoim21d1 U45 ( .B1 ( n28 ) , .B2 ( pwm_counter[1] ) , .A ( pwm_duty[1] ) , 
    .ZN ( n27 ) ) ;
aoi221d1 U46 ( .B1 ( n36 ) , .B2 ( pwm_counter[2] ) , .C1 ( pwm_counter[1] ) , 
    .C2 ( n28 ) , .A ( n27 ) , .ZN ( n29 ) ) ;
aoi221d1 U47 ( .B1 ( n46 ) , .B2 ( pwm_duty[2] ) , .C1 ( pwm_duty[3] ) , 
    .C2 ( n45 ) , .A ( n29 ) , .ZN ( n30 ) ) ;
aoi221d1 U48 ( .B1 ( n38 ) , .B2 ( pwm_counter[4] ) , .C1 ( pwm_counter[3] ) , 
    .C2 ( n37 ) , .A ( n30 ) , .ZN ( n31 ) ) ;
aoi221d1 U49 ( .B1 ( n44 ) , .B2 ( pwm_duty[4] ) , .C1 ( pwm_duty[5] ) , 
    .C2 ( n43 ) , .A ( n31 ) , .ZN ( n32 ) ) ;
aoi221d1 U50 ( .B1 ( n40 ) , .B2 ( pwm_counter[6] ) , .C1 ( pwm_counter[5] ) , 
    .C2 ( n39 ) , .A ( n32 ) , .ZN ( n34 ) ) ;
nd02d0 U51 ( .A1 ( pwm_counter[7] ) , .A2 ( n41 ) , .ZN ( n33 ) ) ;
aon211d1 U52 ( .C1 ( n42 ) , .C2 ( pwm_duty[6] ) , .B ( n34 ) , .A ( n33 ) , 
    .ZN ( n35 ) ) ;
oai21d1 U53 ( .B1 ( n41 ) , .B2 ( pwm_counter[7] ) , .A ( n35 ) , .ZN ( N2 ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_4_DW01_inc_0_DW01_inc_4 ( A , SUM ) ;
input  [7:0] A ;
output [7:0] SUM ;

wire [6:2] carry ;

ah01d0 U1_1_5 ( .A ( A[5] ) , .B ( carry[5] ) , .CO ( carry[6] ) , 
    .S ( SUM[5] ) ) ;
ah01d0 U1_1_4 ( .A ( A[4] ) , .B ( carry[4] ) , .CO ( carry[5] ) , 
    .S ( SUM[4] ) ) ;
ah01d0 U1_1_3 ( .A ( A[3] ) , .B ( carry[3] ) , .CO ( carry[4] ) , 
    .S ( SUM[3] ) ) ;
ah01d0 U1_1_2 ( .A ( A[2] ) , .B ( carry[2] ) , .CO ( carry[3] ) , 
    .S ( SUM[2] ) ) ;
ah01d0 U1_1_1 ( .A ( A[1] ) , .B ( A[0] ) , .CO ( carry[2] ) , .S ( SUM[1] ) ) ;
inv0d0 U1 ( .I ( A[0] ) , .ZN ( SUM[0] ) ) ;
aoim22d1 ctmTdsLR_1_281 ( .A1 ( A[6] ) , .A2 ( carry[6] ) , .B1 ( A[6] ) , 
    .B2 ( carry[6] ) , .Z ( SUM[6] ) ) ;
nd02d0 ctmTdsLR_2_282 ( .A1 ( carry[6] ) , .A2 ( A[6] ) , .ZN ( tmp_net28 ) ) ;
oaim22d1 ctmTdsLR_3_283 ( .A1 ( A[7] ) , .A2 ( tmp_net28 ) , .B1 ( A[7] ) , 
    .B2 ( tmp_net28 ) , .ZN ( SUM[7] ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_4 ( clk_pwm , rst , duty_cycle_in , 
    duty_update_toggle , freeze , active , pwm_out , HFSNET_0 , HFSNET_1 , 
    HFSNET_2 ) ;
input  clk_pwm ;
input  rst ;
input  [7:0] duty_cycle_in ;
input  duty_update_toggle ;
input  freeze ;
input  active ;
output pwm_out ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;

wire [2:0] toggle_sync ;
wire [7:0] duty_sync_reg ;
wire [1:0] freeze_sync ;
wire [7:0] pwm_counter ;
wire [7:0] pwm_duty ;

lanlq1 latch_en_reg ( .D ( clk_en ) , .EN ( clk_pwm ) , .Q ( latch_en ) ) ;
aor22d1 U4 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[1] ) , .B2 ( n69 ) , .Z ( n56 ) ) ;
aor22d1 U5 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[2] ) , .B2 ( n69 ) , .Z ( n55 ) ) ;
aor22d1 U6 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[3] ) , .B2 ( n69 ) , .Z ( n54 ) ) ;
aor22d1 U7 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[4] ) , .B2 ( n69 ) , .Z ( n53 ) ) ;
aor22d1 U8 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[5] ) , .B2 ( n69 ) , .Z ( n52 ) ) ;
aor22d1 U9 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[6] ) , .B2 ( n69 ) , .Z ( n51 ) ) ;
aor22d1 U10 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[7] ) , .B2 ( n69 ) , .Z ( n50 ) ) ;
aor22d1 U12 ( .A1 ( n48 ) , .A2 ( duty_sync_reg[0] ) , .B1 ( pwm_duty[0] ) , 
    .B2 ( n68 ) , .Z ( n65 ) ) ;
aor22d1 U13 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n48 ) , .B1 ( pwm_duty[1] ) , 
    .B2 ( n68 ) , .Z ( n64 ) ) ;
aor22d1 U14 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n48 ) , .B1 ( pwm_duty[2] ) , 
    .B2 ( n68 ) , .Z ( n63 ) ) ;
aor22d1 U15 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n48 ) , .B1 ( pwm_duty[3] ) , 
    .B2 ( n68 ) , .Z ( n62 ) ) ;
aor22d1 U16 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n48 ) , .B1 ( pwm_duty[4] ) , 
    .B2 ( n68 ) , .Z ( n61 ) ) ;
aor22d1 U17 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n48 ) , .B1 ( pwm_duty[5] ) , 
    .B2 ( n68 ) , .Z ( n60 ) ) ;
aor22d1 U18 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n48 ) , .B1 ( pwm_duty[6] ) , 
    .B2 ( n68 ) , .Z ( n59 ) ) ;
aor22d1 U19 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n48 ) , .B1 ( pwm_duty[7] ) , 
    .B2 ( n68 ) , .Z ( n58 ) ) ;
aor22d1 U24 ( .A1 ( duty_sync_reg[0] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[0] ) , .B2 ( n69 ) , .Z ( n57 ) ) ;
an02d0 U3 ( .A1 ( pwm_out_reg ) , .A2 ( clk_en ) , .Z ( pwm_out ) ) ;
an02d2 U27 ( .A1 ( latch_en ) , .A2 ( clk_pwm ) , .Z ( gated_clk_pwm ) ) ;
actuator_pwm_gen_DATA_WIDTH8_4_DW01_inc_0_DW01_inc_4 add_676 ( 
    .A ( pwm_counter ) ,
    .SUM ( { N10 , N9 , N8 , N7 , N6 , N5 , N4 , N3 } ) ) ;
dfcrq1 pwm_out_reg_reg ( .D ( N2 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_out_reg ) ) ;
dfcrq1 \duty_sync_reg_reg[7] ( .D ( n50 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[7] ) ) ;
dfcrq1 \duty_sync_reg_reg[6] ( .D ( n51 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[6] ) ) ;
dfcrq1 \duty_sync_reg_reg[5] ( .D ( n52 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[5] ) ) ;
dfcrq1 \duty_sync_reg_reg[4] ( .D ( n53 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( duty_sync_reg[4] ) ) ;
dfcrq1 \duty_sync_reg_reg[3] ( .D ( n54 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[3] ) ) ;
dfcrq1 \duty_sync_reg_reg[2] ( .D ( n55 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[2] ) ) ;
dfcrq1 \duty_sync_reg_reg[1] ( .D ( n56 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[1] ) ) ;
dfcrq1 \duty_sync_reg_reg[0] ( .D ( n57 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[0] ) ) ;
dfcrq1 \pwm_duty_reg[7] ( .D ( n58 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_duty[7] ) ) ;
dfcrq1 \pwm_duty_reg[6] ( .D ( n59 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_duty[6] ) ) ;
dfcrq1 \pwm_duty_reg[5] ( .D ( n60 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_duty[5] ) ) ;
dfcrq1 \toggle_sync_reg[2] ( .D ( toggle_sync[1] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( toggle_sync[2] ) ) ;
dfcrq1 \pwm_duty_reg[4] ( .D ( n61 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_duty[4] ) ) ;
dfcrq1 \toggle_sync_reg[1] ( .D ( toggle_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( toggle_sync[1] ) ) ;
dfcrq1 \pwm_duty_reg[3] ( .D ( n62 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_duty[3] ) ) ;
dfcrq1 \pwm_duty_reg[1] ( .D ( n64 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_duty[1] ) ) ;
dfcrq1 \pwm_duty_reg[2] ( .D ( n63 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_duty[2] ) ) ;
dfcrq1 \pwm_counter_reg[7] ( .D ( N10 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_counter[7] ) ) ;
dfcrq1 \pwm_counter_reg[6] ( .D ( N9 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_counter[6] ) ) ;
dfcrq1 \pwm_counter_reg[5] ( .D ( N8 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_counter[5] ) ) ;
dfcrq1 \pwm_counter_reg[4] ( .D ( N7 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_counter[4] ) ) ;
dfcrq1 \pwm_duty_reg[0] ( .D ( n65 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_duty[0] ) ) ;
dfcrq1 \pwm_counter_reg[3] ( .D ( N6 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_counter[3] ) ) ;
dfcrq1 \pwm_counter_reg[2] ( .D ( N5 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_counter[2] ) ) ;
dfcrq1 \pwm_counter_reg[1] ( .D ( N4 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[1] ) ) ;
dfcrq1 \pwm_counter_reg[0] ( .D ( N3 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[0] ) ) ;
dfcrn2 \active_sync_reg[1] ( .D ( \active_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .QN ( n49 ) ) ;
dfcrq1 \freeze_sync_reg[1] ( .D ( freeze_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( freeze_sync[1] ) ) ;
dfcrq1 \toggle_sync_reg[0] ( .D ( duty_update_toggle ) , .CP ( clk_pwm ) , 
    .CDN ( rst ) , .Q ( toggle_sync[0] ) ) ;
dfcrq1 \active_sync_reg[0] ( .D ( active ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( \active_sync[0] ) ) ;
dfcrq1 \freeze_sync_reg[0] ( .D ( freeze ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( freeze_sync[0] ) ) ;
inv0d0 U25 ( .I ( n68 ) , .ZN ( n48 ) ) ;
inv0d0 U26 ( .I ( n69 ) , .ZN ( n47 ) ) ;
nr02d0 U28 ( .A1 ( n49 ) , .A2 ( freeze_sync[1] ) , .ZN ( clk_en ) ) ;
inv0d0 U29 ( .I ( pwm_duty[6] ) , .ZN ( n40 ) ) ;
inv0d0 U30 ( .I ( pwm_duty[5] ) , .ZN ( n39 ) ) ;
inv0d0 U31 ( .I ( pwm_duty[2] ) , .ZN ( n36 ) ) ;
inv0d0 U32 ( .I ( pwm_duty[4] ) , .ZN ( n38 ) ) ;
inv0d0 U33 ( .I ( pwm_duty[3] ) , .ZN ( n37 ) ) ;
inv0d0 U34 ( .I ( pwm_counter[6] ) , .ZN ( n42 ) ) ;
nd02d0 U35 ( .A1 ( n66_CDR1 ) , .A2 ( n67_CDR1 ) , .ZN ( n68 ) ) ;
nr04d0 U36 ( .A1 ( pwm_counter[2] ) , .A2 ( pwm_counter[1] ) , 
    .A3 ( pwm_counter[7] ) , .A4 ( pwm_counter[0] ) , .ZN ( n67_CDR1 ) ) ;
nr04d0 U37 ( .A1 ( pwm_counter[4] ) , .A2 ( pwm_counter[3] ) , 
    .A3 ( pwm_counter[5] ) , .A4 ( pwm_counter[6] ) , .ZN ( n66_CDR1 ) ) ;
inv0d0 U38 ( .I ( pwm_counter[2] ) , .ZN ( n46 ) ) ;
inv0d0 U39 ( .I ( pwm_counter[3] ) , .ZN ( n45 ) ) ;
xr02d1 U40 ( .A1 ( toggle_sync[2] ) , .A2 ( toggle_sync[1] ) , .Z ( n69 ) ) ;
inv0d0 U41 ( .I ( pwm_counter[4] ) , .ZN ( n44 ) ) ;
inv0d0 U42 ( .I ( pwm_counter[5] ) , .ZN ( n43 ) ) ;
inv0d0 U43 ( .I ( pwm_duty[7] ) , .ZN ( n41 ) ) ;
nd12d0 U44 ( .A1 ( pwm_counter[0] ) , .A2 ( pwm_duty[0] ) , .ZN ( n28 ) ) ;
aoim21d1 U45 ( .B1 ( n28 ) , .B2 ( pwm_counter[1] ) , .A ( pwm_duty[1] ) , 
    .ZN ( n27 ) ) ;
aoi221d1 U46 ( .B1 ( n36 ) , .B2 ( pwm_counter[2] ) , .C1 ( pwm_counter[1] ) , 
    .C2 ( n28 ) , .A ( n27 ) , .ZN ( n29 ) ) ;
aoi221d1 U47 ( .B1 ( n46 ) , .B2 ( pwm_duty[2] ) , .C1 ( pwm_duty[3] ) , 
    .C2 ( n45 ) , .A ( n29 ) , .ZN ( n30 ) ) ;
aoi221d1 U48 ( .B1 ( n38 ) , .B2 ( pwm_counter[4] ) , .C1 ( pwm_counter[3] ) , 
    .C2 ( n37 ) , .A ( n30 ) , .ZN ( n31 ) ) ;
aoi221d1 U49 ( .B1 ( pwm_duty[5] ) , .B2 ( n43 ) , .C1 ( pwm_duty[4] ) , 
    .C2 ( n44 ) , .A ( n31 ) , .ZN ( n32 ) ) ;
aoi221d1 U50 ( .B1 ( n40 ) , .B2 ( pwm_counter[6] ) , .C1 ( pwm_counter[5] ) , 
    .C2 ( n39 ) , .A ( n32 ) , .ZN ( n34 ) ) ;
nd02d0 U51 ( .A1 ( pwm_counter[7] ) , .A2 ( n41 ) , .ZN ( n33 ) ) ;
aon211d1 U52 ( .C1 ( n42 ) , .C2 ( pwm_duty[6] ) , .B ( n34 ) , .A ( n33 ) , 
    .ZN ( n35 ) ) ;
oai21d1 U53 ( .B1 ( n41 ) , .B2 ( pwm_counter[7] ) , .A ( n35 ) , .ZN ( N2 ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_5_DW01_inc_0_DW01_inc_5 ( A , SUM ) ;
input  [7:0] A ;
output [7:0] SUM ;

wire [6:2] carry ;

ah01d0 U1_1_5 ( .A ( A[5] ) , .B ( carry[5] ) , .CO ( carry[6] ) , 
    .S ( SUM[5] ) ) ;
ah01d0 U1_1_4 ( .A ( A[4] ) , .B ( carry[4] ) , .CO ( carry[5] ) , 
    .S ( SUM[4] ) ) ;
ah01d0 U1_1_3 ( .A ( A[3] ) , .B ( carry[3] ) , .CO ( carry[4] ) , 
    .S ( SUM[3] ) ) ;
ah01d0 U1_1_2 ( .A ( A[2] ) , .B ( carry[2] ) , .CO ( carry[3] ) , 
    .S ( SUM[2] ) ) ;
ah01d0 U1_1_1 ( .A ( A[1] ) , .B ( A[0] ) , .CO ( carry[2] ) , .S ( SUM[1] ) ) ;
inv0d0 U1 ( .I ( A[0] ) , .ZN ( SUM[0] ) ) ;
aoim22d1 ctmTdsLR_1_278 ( .A1 ( A[6] ) , .A2 ( carry[6] ) , .B1 ( A[6] ) , 
    .B2 ( carry[6] ) , .Z ( SUM[6] ) ) ;
nd02d0 ctmTdsLR_2_279 ( .A1 ( carry[6] ) , .A2 ( A[6] ) , .ZN ( tmp_net27 ) ) ;
oaim22d1 ctmTdsLR_3_280 ( .A1 ( A[7] ) , .A2 ( tmp_net27 ) , .B1 ( A[7] ) , 
    .B2 ( tmp_net27 ) , .ZN ( SUM[7] ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_5 ( clk_pwm , rst , duty_cycle_in , 
    duty_update_toggle , freeze , active , pwm_out , HFSNET_0 , HFSNET_1 , 
    HFSNET_2 , ZCTSNET_3 ) ;
input  clk_pwm ;
input  rst ;
input  [7:0] duty_cycle_in ;
input  duty_update_toggle ;
input  freeze ;
input  active ;
output pwm_out ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;
input  ZCTSNET_3 ;

wire [2:0] toggle_sync ;
wire [7:0] duty_sync_reg ;
wire [1:0] freeze_sync ;
wire [7:0] pwm_counter ;
wire [7:0] pwm_duty ;

lanlq1 latch_en_reg ( .D ( clk_en ) , .EN ( ZCTSNET_3 ) , .Q ( latch_en ) ) ;
aor22d1 U4 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[1] ) , .B2 ( n69 ) , .Z ( n56 ) ) ;
aor22d1 U5 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[2] ) , .B2 ( n69 ) , .Z ( n55 ) ) ;
aor22d1 U6 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[3] ) , .B2 ( n69 ) , .Z ( n54 ) ) ;
aor22d1 U7 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[4] ) , .B2 ( n69 ) , .Z ( n53 ) ) ;
aor22d1 U8 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[5] ) , .B2 ( n69 ) , .Z ( n52 ) ) ;
aor22d1 U9 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[6] ) , .B2 ( n69 ) , .Z ( n51 ) ) ;
aor22d1 U10 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[7] ) , .B2 ( n69 ) , .Z ( n50 ) ) ;
aor22d1 U12 ( .A1 ( n48 ) , .A2 ( duty_sync_reg[0] ) , .B1 ( pwm_duty[0] ) , 
    .B2 ( n68 ) , .Z ( n65 ) ) ;
aor22d1 U13 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n48 ) , .B1 ( pwm_duty[1] ) , 
    .B2 ( n68 ) , .Z ( n64 ) ) ;
aor22d1 U14 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n48 ) , .B1 ( pwm_duty[2] ) , 
    .B2 ( n68 ) , .Z ( n63 ) ) ;
aor22d1 U15 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n48 ) , .B1 ( pwm_duty[3] ) , 
    .B2 ( n68 ) , .Z ( n62 ) ) ;
aor22d1 U16 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n48 ) , .B1 ( pwm_duty[4] ) , 
    .B2 ( n68 ) , .Z ( n61 ) ) ;
aor22d1 U17 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n48 ) , .B1 ( pwm_duty[5] ) , 
    .B2 ( n68 ) , .Z ( n60 ) ) ;
aor22d1 U18 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n48 ) , .B1 ( pwm_duty[6] ) , 
    .B2 ( n68 ) , .Z ( n59 ) ) ;
aor22d1 U19 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n48 ) , .B1 ( pwm_duty[7] ) , 
    .B2 ( n68 ) , .Z ( n58 ) ) ;
aor22d1 U24 ( .A1 ( duty_sync_reg[0] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[0] ) , .B2 ( n69 ) , .Z ( n57 ) ) ;
an02d0 U3 ( .A1 ( pwm_out_reg ) , .A2 ( clk_en ) , .Z ( pwm_out ) ) ;
an02d2 U27 ( .A1 ( latch_en ) , .A2 ( ZCTSNET_3 ) , .Z ( gated_clk_pwm ) ) ;
actuator_pwm_gen_DATA_WIDTH8_5_DW01_inc_0_DW01_inc_5 add_676 ( 
    .A ( pwm_counter ) ,
    .SUM ( { N10 , N9 , N8 , N7 , N6 , N5 , N4 , N3 } ) ) ;
dfcrq1 pwm_out_reg_reg ( .D ( N2 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_out_reg ) ) ;
dfcrq1 \duty_sync_reg_reg[7] ( .D ( n50 ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[7] ) ) ;
dfcrq1 \duty_sync_reg_reg[6] ( .D ( n51 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[6] ) ) ;
dfcrq1 \duty_sync_reg_reg[5] ( .D ( n52 ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[5] ) ) ;
dfcrq1 \duty_sync_reg_reg[4] ( .D ( n53 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[4] ) ) ;
dfcrq1 \duty_sync_reg_reg[3] ( .D ( n54 ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[3] ) ) ;
dfcrq1 \duty_sync_reg_reg[2] ( .D ( n55 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[2] ) ) ;
dfcrq1 \duty_sync_reg_reg[1] ( .D ( n56 ) , .CP ( ZCTSNET_3 ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[1] ) ) ;
dfcrq1 \duty_sync_reg_reg[0] ( .D ( n57 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[0] ) ) ;
dfcrq1 \pwm_duty_reg[7] ( .D ( n58 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_duty[7] ) ) ;
dfcrq1 \pwm_duty_reg[6] ( .D ( n59 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[6] ) ) ;
dfcrq1 \pwm_duty_reg[5] ( .D ( n60 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_duty[5] ) ) ;
dfcrq1 \toggle_sync_reg[2] ( .D ( toggle_sync[1] ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( HFSNET_0 ) , .Q ( toggle_sync[2] ) ) ;
dfcrq1 \pwm_duty_reg[4] ( .D ( n61 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_duty[4] ) ) ;
dfcrq1 \toggle_sync_reg[1] ( .D ( toggle_sync[0] ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( HFSNET_0 ) , .Q ( toggle_sync[1] ) ) ;
dfcrq1 \pwm_duty_reg[3] ( .D ( n62 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_duty[3] ) ) ;
dfcrq1 \pwm_duty_reg[1] ( .D ( n64 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_duty[1] ) ) ;
dfcrq1 \pwm_duty_reg[2] ( .D ( n63 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_duty[2] ) ) ;
dfcrq1 \pwm_counter_reg[7] ( .D ( N10 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_counter[7] ) ) ;
dfcrq1 \pwm_counter_reg[6] ( .D ( N9 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[6] ) ) ;
dfcrq1 \pwm_counter_reg[5] ( .D ( N8 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[5] ) ) ;
dfcrq1 \pwm_counter_reg[4] ( .D ( N7 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_counter[4] ) ) ;
dfcrq1 \pwm_duty_reg[0] ( .D ( n65 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_duty[0] ) ) ;
dfcrq1 \pwm_counter_reg[3] ( .D ( N6 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_counter[3] ) ) ;
dfcrq1 \pwm_counter_reg[2] ( .D ( N5 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_counter[2] ) ) ;
dfcrq1 \pwm_counter_reg[1] ( .D ( N4 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_counter[1] ) ) ;
dfcrq1 \pwm_counter_reg[0] ( .D ( N3 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_counter[0] ) ) ;
dfcrn2 \active_sync_reg[1] ( .D ( \active_sync[0] ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( HFSNET_0 ) , .QN ( n49 ) ) ;
dfcrq1 \freeze_sync_reg[1] ( .D ( freeze_sync[0] ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( HFSNET_0 ) , .Q ( freeze_sync[1] ) ) ;
dfcrq1 \toggle_sync_reg[0] ( .D ( duty_update_toggle ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( HFSNET_0 ) , .Q ( toggle_sync[0] ) ) ;
dfcrq1 \active_sync_reg[0] ( .D ( active ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( HFSNET_2 ) , .Q ( \active_sync[0] ) ) ;
dfcrq1 \freeze_sync_reg[0] ( .D ( freeze ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( HFSNET_0 ) , .Q ( freeze_sync[0] ) ) ;
inv0d0 U25 ( .I ( n68 ) , .ZN ( n48 ) ) ;
inv0d0 U26 ( .I ( n69 ) , .ZN ( n47 ) ) ;
nr02d0 U28 ( .A1 ( n49 ) , .A2 ( freeze_sync[1] ) , .ZN ( clk_en ) ) ;
inv0d0 U29 ( .I ( pwm_duty[6] ) , .ZN ( n40 ) ) ;
inv0d0 U30 ( .I ( pwm_duty[5] ) , .ZN ( n39 ) ) ;
inv0d0 U31 ( .I ( pwm_duty[2] ) , .ZN ( n36 ) ) ;
inv0d0 U32 ( .I ( pwm_duty[4] ) , .ZN ( n38 ) ) ;
inv0d0 U33 ( .I ( pwm_duty[3] ) , .ZN ( n37 ) ) ;
inv0d0 U34 ( .I ( pwm_counter[6] ) , .ZN ( n42 ) ) ;
nd02d0 U35 ( .A1 ( n66 ) , .A2 ( n67 ) , .ZN ( n68 ) ) ;
nr04d0 U36 ( .A1 ( pwm_counter[3] ) , .A2 ( pwm_counter[2] ) , 
    .A3 ( pwm_counter[1] ) , .A4 ( pwm_counter[0] ) , .ZN ( n67 ) ) ;
nr04d0 U37 ( .A1 ( pwm_counter[6] ) , .A2 ( pwm_counter[7] ) , 
    .A3 ( pwm_counter[5] ) , .A4 ( pwm_counter[4] ) , .ZN ( n66 ) ) ;
inv0d0 U38 ( .I ( pwm_counter[2] ) , .ZN ( n46 ) ) ;
inv0d0 U39 ( .I ( pwm_counter[3] ) , .ZN ( n45 ) ) ;
xr02d1 U40 ( .A1 ( toggle_sync[2] ) , .A2 ( toggle_sync[1] ) , .Z ( n69 ) ) ;
inv0d0 U41 ( .I ( pwm_counter[4] ) , .ZN ( n44 ) ) ;
inv0d0 U42 ( .I ( pwm_counter[5] ) , .ZN ( n43 ) ) ;
inv0d0 U43 ( .I ( pwm_duty[7] ) , .ZN ( n41 ) ) ;
nd12d0 U44 ( .A1 ( pwm_counter[0] ) , .A2 ( pwm_duty[0] ) , .ZN ( n28 ) ) ;
aoim21d1 U45 ( .B1 ( n28 ) , .B2 ( pwm_counter[1] ) , .A ( pwm_duty[1] ) , 
    .ZN ( n27 ) ) ;
aoi221d1 U46 ( .B1 ( n36 ) , .B2 ( pwm_counter[2] ) , .C1 ( pwm_counter[1] ) , 
    .C2 ( n28 ) , .A ( n27 ) , .ZN ( n29 ) ) ;
aoi221d1 U47 ( .B1 ( n46 ) , .B2 ( pwm_duty[2] ) , .C1 ( pwm_duty[3] ) , 
    .C2 ( n45 ) , .A ( n29 ) , .ZN ( n30 ) ) ;
aoi221d1 U48 ( .B1 ( n38 ) , .B2 ( pwm_counter[4] ) , .C1 ( pwm_counter[3] ) , 
    .C2 ( n37 ) , .A ( n30 ) , .ZN ( n31 ) ) ;
aoi221d1 U49 ( .B1 ( n44 ) , .B2 ( pwm_duty[4] ) , .C1 ( pwm_duty[5] ) , 
    .C2 ( n43 ) , .A ( n31 ) , .ZN ( n32 ) ) ;
aoi221d1 U50 ( .B1 ( n40 ) , .B2 ( pwm_counter[6] ) , .C1 ( pwm_counter[5] ) , 
    .C2 ( n39 ) , .A ( n32 ) , .ZN ( n34 ) ) ;
nd02d0 U51 ( .A1 ( pwm_counter[7] ) , .A2 ( n41 ) , .ZN ( n33 ) ) ;
aon211d1 U52 ( .C1 ( n42 ) , .C2 ( pwm_duty[6] ) , .B ( n34 ) , .A ( n33 ) , 
    .ZN ( n35 ) ) ;
oai21d1 U53 ( .B1 ( n41 ) , .B2 ( pwm_counter[7] ) , .A ( n35 ) , .ZN ( N2 ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_6_DW01_inc_0_DW01_inc_6 ( A , SUM ) ;
input  [7:0] A ;
output [7:0] SUM ;

wire [6:2] carry ;

ah01d0 U1_1_5 ( .A ( A[5] ) , .B ( carry[5] ) , .CO ( carry[6] ) , 
    .S ( SUM[5] ) ) ;
ah01d0 U1_1_4 ( .A ( A[4] ) , .B ( carry[4] ) , .CO ( carry[5] ) , 
    .S ( SUM[4] ) ) ;
ah01d0 U1_1_3 ( .A ( A[3] ) , .B ( carry[3] ) , .CO ( carry[4] ) , 
    .S ( SUM[3] ) ) ;
ah01d0 U1_1_2 ( .A ( A[2] ) , .B ( carry[2] ) , .CO ( carry[3] ) , 
    .S ( SUM[2] ) ) ;
ah01d0 U1_1_1 ( .A ( A[1] ) , .B ( A[0] ) , .CO ( carry[2] ) , .S ( SUM[1] ) ) ;
inv0d0 U1 ( .I ( A[0] ) , .ZN ( SUM[0] ) ) ;
aoim22d1 ctmTdsLR_1_275 ( .A1 ( A[6] ) , .A2 ( carry[6] ) , .B1 ( A[6] ) , 
    .B2 ( carry[6] ) , .Z ( SUM[6] ) ) ;
nd02d0 ctmTdsLR_2_276 ( .A1 ( carry[6] ) , .A2 ( A[6] ) , .ZN ( tmp_net26 ) ) ;
oaim22d1 ctmTdsLR_3_277 ( .A1 ( A[7] ) , .A2 ( tmp_net26 ) , .B1 ( A[7] ) , 
    .B2 ( tmp_net26 ) , .ZN ( SUM[7] ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_6 ( clk_pwm , rst , duty_cycle_in , 
    duty_update_toggle , freeze , active , pwm_out , HFSNET_0 ) ;
input  clk_pwm ;
input  rst ;
input  [7:0] duty_cycle_in ;
input  duty_update_toggle ;
input  freeze ;
input  active ;
output pwm_out ;
input  HFSNET_0 ;

wire [2:0] toggle_sync ;
wire [7:0] duty_sync_reg ;
wire [1:0] freeze_sync ;
wire [7:0] pwm_counter ;
wire [7:0] pwm_duty ;

lanlq1 latch_en_reg ( .D ( clk_en ) , .EN ( clk_pwm ) , .Q ( latch_en ) ) ;
aor22d1 U4 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[1] ) , .B2 ( n69 ) , .Z ( n56 ) ) ;
aor22d1 U5 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[2] ) , .B2 ( n69 ) , .Z ( n55 ) ) ;
aor22d1 U6 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[3] ) , .B2 ( n69 ) , .Z ( n54 ) ) ;
aor22d1 U7 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[4] ) , .B2 ( n69 ) , .Z ( n53 ) ) ;
aor22d1 U8 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[5] ) , .B2 ( n69 ) , .Z ( n52 ) ) ;
aor22d1 U9 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[6] ) , .B2 ( n69 ) , .Z ( n51 ) ) ;
aor22d1 U10 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[7] ) , .B2 ( n69 ) , .Z ( n50 ) ) ;
aor22d1 U12 ( .A1 ( n48 ) , .A2 ( duty_sync_reg[0] ) , .B1 ( pwm_duty[0] ) , 
    .B2 ( n68 ) , .Z ( n65 ) ) ;
aor22d1 U13 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n48 ) , .B1 ( pwm_duty[1] ) , 
    .B2 ( n68 ) , .Z ( n64 ) ) ;
aor22d1 U14 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n48 ) , .B1 ( pwm_duty[2] ) , 
    .B2 ( n68 ) , .Z ( n63 ) ) ;
aor22d1 U15 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n48 ) , .B1 ( pwm_duty[3] ) , 
    .B2 ( n68 ) , .Z ( n62 ) ) ;
aor22d1 U16 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n48 ) , .B1 ( pwm_duty[4] ) , 
    .B2 ( n68 ) , .Z ( n61 ) ) ;
aor22d1 U17 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n48 ) , .B1 ( pwm_duty[5] ) , 
    .B2 ( n68 ) , .Z ( n60 ) ) ;
aor22d1 U18 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n48 ) , .B1 ( pwm_duty[6] ) , 
    .B2 ( n68 ) , .Z ( n59 ) ) ;
aor22d1 U19 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n48 ) , .B1 ( pwm_duty[7] ) , 
    .B2 ( n68 ) , .Z ( n58 ) ) ;
aor22d1 U24 ( .A1 ( duty_sync_reg[0] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[0] ) , .B2 ( n69 ) , .Z ( n57 ) ) ;
an02d0 U3 ( .A1 ( pwm_out_reg ) , .A2 ( clk_en ) , .Z ( pwm_out ) ) ;
an02d2 U27 ( .A1 ( latch_en ) , .A2 ( clk_pwm ) , .Z ( gated_clk_pwm ) ) ;
actuator_pwm_gen_DATA_WIDTH8_6_DW01_inc_0_DW01_inc_6 add_676 ( 
    .A ( pwm_counter ) ,
    .SUM ( { N10 , N9 , N8 , N7 , N6 , N5 , N4 , N3 } ) ) ;
dfcrq1 pwm_out_reg_reg ( .D ( N2 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_out_reg ) ) ;
dfcrq1 \duty_sync_reg_reg[7] ( .D ( n50 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[7] ) ) ;
dfcrq1 \duty_sync_reg_reg[6] ( .D ( n51 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[6] ) ) ;
dfcrq1 \duty_sync_reg_reg[5] ( .D ( n52 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[5] ) ) ;
dfcrq1 \duty_sync_reg_reg[4] ( .D ( n53 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[4] ) ) ;
dfcrq1 \duty_sync_reg_reg[3] ( .D ( n54 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[3] ) ) ;
dfcrq1 \duty_sync_reg_reg[2] ( .D ( n55 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[2] ) ) ;
dfcrq1 \duty_sync_reg_reg[1] ( .D ( n56 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[1] ) ) ;
dfcrq1 \duty_sync_reg_reg[0] ( .D ( n57 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[0] ) ) ;
dfcrq1 \pwm_duty_reg[7] ( .D ( n58 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[7] ) ) ;
dfcrq1 \pwm_duty_reg[6] ( .D ( n59 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[6] ) ) ;
dfcrq1 \pwm_duty_reg[5] ( .D ( n60 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[5] ) ) ;
dfcrq1 \toggle_sync_reg[2] ( .D ( toggle_sync[1] ) , .CP ( clk_pwm ) , 
    .CDN ( rst ) , .Q ( toggle_sync[2] ) ) ;
dfcrq1 \pwm_duty_reg[4] ( .D ( n61 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[4] ) ) ;
dfcrq1 \toggle_sync_reg[1] ( .D ( toggle_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( rst ) , .Q ( toggle_sync[1] ) ) ;
dfcrq1 \pwm_duty_reg[3] ( .D ( n62 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[3] ) ) ;
dfcrq1 \pwm_duty_reg[1] ( .D ( n64 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[1] ) ) ;
dfcrq1 \pwm_duty_reg[2] ( .D ( n63 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[2] ) ) ;
dfcrq1 \pwm_counter_reg[7] ( .D ( N10 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[7] ) ) ;
dfcrq1 \pwm_counter_reg[6] ( .D ( N9 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[6] ) ) ;
dfcrq1 \pwm_counter_reg[5] ( .D ( N8 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[5] ) ) ;
dfcrq1 \pwm_counter_reg[4] ( .D ( N7 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[4] ) ) ;
dfcrq1 \pwm_duty_reg[0] ( .D ( n65 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[0] ) ) ;
dfcrq1 \pwm_counter_reg[3] ( .D ( N6 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[3] ) ) ;
dfcrq1 \pwm_counter_reg[2] ( .D ( N5 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[2] ) ) ;
dfcrq1 \pwm_counter_reg[1] ( .D ( N4 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[1] ) ) ;
dfcrq1 \pwm_counter_reg[0] ( .D ( N3 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[0] ) ) ;
dfcrn2 \active_sync_reg[1] ( .D ( \active_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .QN ( n49 ) ) ;
dfcrq1 \freeze_sync_reg[1] ( .D ( freeze_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( freeze_sync[1] ) ) ;
dfcrq1 \toggle_sync_reg[0] ( .D ( duty_update_toggle ) , .CP ( clk_pwm ) , 
    .CDN ( rst ) , .Q ( toggle_sync[0] ) ) ;
dfcrq1 \active_sync_reg[0] ( .D ( active ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( \active_sync[0] ) ) ;
dfcrq1 \freeze_sync_reg[0] ( .D ( freeze ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( freeze_sync[0] ) ) ;
inv0d0 U25 ( .I ( n68 ) , .ZN ( n48 ) ) ;
inv0d0 U26 ( .I ( n69 ) , .ZN ( n47 ) ) ;
nr02d0 U28 ( .A1 ( n49 ) , .A2 ( freeze_sync[1] ) , .ZN ( clk_en ) ) ;
inv0d0 U29 ( .I ( pwm_duty[6] ) , .ZN ( n40 ) ) ;
inv0d0 U30 ( .I ( pwm_duty[5] ) , .ZN ( n39 ) ) ;
inv0d0 U31 ( .I ( pwm_duty[2] ) , .ZN ( n36 ) ) ;
inv0d0 U32 ( .I ( pwm_duty[4] ) , .ZN ( n38 ) ) ;
inv0d0 U33 ( .I ( pwm_duty[3] ) , .ZN ( n37 ) ) ;
inv0d0 U34 ( .I ( pwm_counter[6] ) , .ZN ( n42 ) ) ;
nd02d0 U35 ( .A1 ( n66_CDR1 ) , .A2 ( n67_CDR1 ) , .ZN ( n68 ) ) ;
nr04d0 U36 ( .A1 ( pwm_counter[3] ) , .A2 ( pwm_counter[1] ) , 
    .A3 ( pwm_counter[2] ) , .A4 ( pwm_counter[0] ) , .ZN ( n67_CDR1 ) ) ;
nr04d0 U37 ( .A1 ( pwm_counter[6] ) , .A2 ( pwm_counter[4] ) , 
    .A3 ( pwm_counter[5] ) , .A4 ( pwm_counter[7] ) , .ZN ( n66_CDR1 ) ) ;
inv0d0 U38 ( .I ( pwm_counter[2] ) , .ZN ( n46 ) ) ;
inv0d0 U39 ( .I ( pwm_counter[3] ) , .ZN ( n45 ) ) ;
xr02d1 U40 ( .A1 ( toggle_sync[2] ) , .A2 ( toggle_sync[1] ) , .Z ( n69 ) ) ;
inv0d0 U41 ( .I ( pwm_counter[4] ) , .ZN ( n44 ) ) ;
inv0d0 U42 ( .I ( pwm_counter[5] ) , .ZN ( n43 ) ) ;
inv0d0 U43 ( .I ( pwm_duty[7] ) , .ZN ( n41 ) ) ;
nd12d0 U44 ( .A1 ( pwm_counter[0] ) , .A2 ( pwm_duty[0] ) , .ZN ( n28 ) ) ;
aoim21d1 U45 ( .B1 ( n28 ) , .B2 ( pwm_counter[1] ) , .A ( pwm_duty[1] ) , 
    .ZN ( n27 ) ) ;
aoi221d1 U46 ( .B1 ( n36 ) , .B2 ( pwm_counter[2] ) , .C1 ( pwm_counter[1] ) , 
    .C2 ( n28 ) , .A ( n27 ) , .ZN ( n29 ) ) ;
aoi221d1 U47 ( .B1 ( n46 ) , .B2 ( pwm_duty[2] ) , .C1 ( pwm_duty[3] ) , 
    .C2 ( n45 ) , .A ( n29 ) , .ZN ( n30 ) ) ;
aoi221d1 U48 ( .B1 ( n38 ) , .B2 ( pwm_counter[4] ) , .C1 ( pwm_counter[3] ) , 
    .C2 ( n37 ) , .A ( n30 ) , .ZN ( n31 ) ) ;
aoi221d1 U49 ( .B1 ( n44 ) , .B2 ( pwm_duty[4] ) , .C1 ( pwm_duty[5] ) , 
    .C2 ( n43 ) , .A ( n31 ) , .ZN ( n32 ) ) ;
aoi221d1 U50 ( .B1 ( n40 ) , .B2 ( pwm_counter[6] ) , .C1 ( pwm_counter[5] ) , 
    .C2 ( n39 ) , .A ( n32 ) , .ZN ( n34 ) ) ;
nd02d0 U51 ( .A1 ( pwm_counter[7] ) , .A2 ( n41 ) , .ZN ( n33 ) ) ;
aon211d1 U52 ( .C1 ( n42 ) , .C2 ( pwm_duty[6] ) , .B ( n34 ) , .A ( n33 ) , 
    .ZN ( n35 ) ) ;
oai21d1 U53 ( .B1 ( n41 ) , .B2 ( pwm_counter[7] ) , .A ( n35 ) , .ZN ( N2 ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_7_DW01_inc_0_DW01_inc_7 ( A , SUM ) ;
input  [7:0] A ;
output [7:0] SUM ;

wire [6:2] carry ;

ah01d0 U1_1_5 ( .A ( A[5] ) , .B ( carry[5] ) , .CO ( carry[6] ) , 
    .S ( SUM[5] ) ) ;
ah01d0 U1_1_4 ( .A ( A[4] ) , .B ( carry[4] ) , .CO ( carry[5] ) , 
    .S ( SUM[4] ) ) ;
ah01d0 U1_1_3 ( .A ( A[3] ) , .B ( carry[3] ) , .CO ( carry[4] ) , 
    .S ( SUM[3] ) ) ;
ah01d0 U1_1_2 ( .A ( A[2] ) , .B ( carry[2] ) , .CO ( carry[3] ) , 
    .S ( SUM[2] ) ) ;
ah01d0 U1_1_1 ( .A ( A[1] ) , .B ( A[0] ) , .CO ( carry[2] ) , .S ( SUM[1] ) ) ;
inv0d0 U1 ( .I ( A[0] ) , .ZN ( SUM[0] ) ) ;
aoim22d1 ctmTdsLR_1_272 ( .A1 ( A[6] ) , .A2 ( carry[6] ) , .B1 ( A[6] ) , 
    .B2 ( carry[6] ) , .Z ( SUM[6] ) ) ;
nd02d0 ctmTdsLR_2_273 ( .A1 ( carry[6] ) , .A2 ( A[6] ) , .ZN ( tmp_net25 ) ) ;
oaim22d1 ctmTdsLR_3_274 ( .A1 ( A[7] ) , .A2 ( tmp_net25 ) , .B1 ( A[7] ) , 
    .B2 ( tmp_net25 ) , .ZN ( SUM[7] ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_7 ( clk_pwm , rst , duty_cycle_in , 
    duty_update_toggle , freeze , active , pwm_out , HFSNET_0 , HFSNET_1 ) ;
input  clk_pwm ;
input  rst ;
input  [7:0] duty_cycle_in ;
input  duty_update_toggle ;
input  freeze ;
input  active ;
output pwm_out ;
input  HFSNET_0 ;
input  HFSNET_1 ;

wire [2:0] toggle_sync ;
wire [7:0] duty_sync_reg ;
wire [1:0] freeze_sync ;
wire [7:0] pwm_counter ;
wire [7:0] pwm_duty ;

lanlq1 latch_en_reg ( .D ( clk_en ) , .EN ( clk_pwm ) , .Q ( latch_en ) ) ;
aor22d1 U4 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[1] ) , .B2 ( n69 ) , .Z ( n56 ) ) ;
aor22d1 U5 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[2] ) , .B2 ( n69 ) , .Z ( n55 ) ) ;
aor22d1 U6 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[3] ) , .B2 ( n69 ) , .Z ( n54 ) ) ;
aor22d1 U7 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[4] ) , .B2 ( n69 ) , .Z ( n53 ) ) ;
aor22d1 U8 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[5] ) , .B2 ( n69 ) , .Z ( n52 ) ) ;
aor22d1 U9 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[6] ) , .B2 ( n69 ) , .Z ( n51 ) ) ;
aor22d1 U10 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[7] ) , .B2 ( n69 ) , .Z ( n50 ) ) ;
aor22d1 U12 ( .A1 ( n48 ) , .A2 ( duty_sync_reg[0] ) , .B1 ( pwm_duty[0] ) , 
    .B2 ( n68 ) , .Z ( n65 ) ) ;
aor22d1 U13 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n48 ) , .B1 ( pwm_duty[1] ) , 
    .B2 ( n68 ) , .Z ( n64 ) ) ;
aor22d1 U14 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n48 ) , .B1 ( pwm_duty[2] ) , 
    .B2 ( n68 ) , .Z ( n63 ) ) ;
aor22d1 U15 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n48 ) , .B1 ( pwm_duty[3] ) , 
    .B2 ( n68 ) , .Z ( n62 ) ) ;
aor22d1 U16 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n48 ) , .B1 ( pwm_duty[4] ) , 
    .B2 ( n68 ) , .Z ( n61 ) ) ;
aor22d1 U17 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n48 ) , .B1 ( pwm_duty[5] ) , 
    .B2 ( n68 ) , .Z ( n60 ) ) ;
aor22d1 U18 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n48 ) , .B1 ( pwm_duty[6] ) , 
    .B2 ( n68 ) , .Z ( n59 ) ) ;
aor22d1 U19 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n48 ) , .B1 ( pwm_duty[7] ) , 
    .B2 ( n68 ) , .Z ( n58 ) ) ;
aor22d1 U24 ( .A1 ( duty_sync_reg[0] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[0] ) , .B2 ( n69 ) , .Z ( n57 ) ) ;
an02d0 U3 ( .A1 ( pwm_out_reg ) , .A2 ( clk_en ) , .Z ( pwm_out ) ) ;
an02d2 U27 ( .A1 ( latch_en ) , .A2 ( clk_pwm ) , .Z ( gated_clk_pwm ) ) ;
actuator_pwm_gen_DATA_WIDTH8_7_DW01_inc_0_DW01_inc_7 add_676 ( 
    .A ( pwm_counter ) ,
    .SUM ( { N10 , N9 , N8 , N7 , N6 , N5 , N4 , N3 } ) ) ;
dfcrq1 pwm_out_reg_reg ( .D ( N2 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_out_reg ) ) ;
dfcrq1 \duty_sync_reg_reg[7] ( .D ( n50 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[7] ) ) ;
dfcrq1 \duty_sync_reg_reg[6] ( .D ( n51 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( duty_sync_reg[6] ) ) ;
dfcrq1 \duty_sync_reg_reg[5] ( .D ( n52 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[5] ) ) ;
dfcrq1 \duty_sync_reg_reg[4] ( .D ( n53 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[4] ) ) ;
dfcrq1 \duty_sync_reg_reg[3] ( .D ( n54 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( duty_sync_reg[3] ) ) ;
dfcrq1 \duty_sync_reg_reg[2] ( .D ( n55 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( duty_sync_reg[2] ) ) ;
dfcrq1 \duty_sync_reg_reg[1] ( .D ( n56 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( duty_sync_reg[1] ) ) ;
dfcrq1 \duty_sync_reg_reg[0] ( .D ( n57 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( duty_sync_reg[0] ) ) ;
dfcrq1 \pwm_duty_reg[7] ( .D ( n58 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[7] ) ) ;
dfcrq1 \pwm_duty_reg[6] ( .D ( n59 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[6] ) ) ;
dfcrq1 \pwm_duty_reg[5] ( .D ( n60 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[5] ) ) ;
dfcrq1 \toggle_sync_reg[2] ( .D ( toggle_sync[1] ) , .CP ( clk_pwm ) , 
    .CDN ( rst ) , .Q ( toggle_sync[2] ) ) ;
dfcrq1 \pwm_duty_reg[4] ( .D ( n61 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[4] ) ) ;
dfcrq1 \toggle_sync_reg[1] ( .D ( toggle_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( rst ) , .Q ( toggle_sync[1] ) ) ;
dfcrq1 \pwm_duty_reg[3] ( .D ( n62 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[3] ) ) ;
dfcrq1 \pwm_duty_reg[1] ( .D ( n64 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[1] ) ) ;
dfcrq1 \pwm_duty_reg[2] ( .D ( n63 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[2] ) ) ;
dfcrq1 \pwm_counter_reg[7] ( .D ( N10 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[7] ) ) ;
dfcrq1 \pwm_counter_reg[6] ( .D ( N9 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[6] ) ) ;
dfcrq1 \pwm_counter_reg[5] ( .D ( N8 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[5] ) ) ;
dfcrq1 \pwm_counter_reg[4] ( .D ( N7 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[4] ) ) ;
dfcrq1 \pwm_duty_reg[0] ( .D ( n65 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[0] ) ) ;
dfcrq1 \pwm_counter_reg[3] ( .D ( N6 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[3] ) ) ;
dfcrq1 \pwm_counter_reg[2] ( .D ( N5 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[2] ) ) ;
dfcrq1 \pwm_counter_reg[1] ( .D ( N4 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[1] ) ) ;
dfcrq1 \pwm_counter_reg[0] ( .D ( N3 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[0] ) ) ;
dfcrn2 \active_sync_reg[1] ( .D ( \active_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( rst ) , .QN ( n49 ) ) ;
dfcrq1 \freeze_sync_reg[1] ( .D ( freeze_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( rst ) , .Q ( freeze_sync[1] ) ) ;
dfcrq1 \toggle_sync_reg[0] ( .D ( duty_update_toggle ) , .CP ( clk_pwm ) , 
    .CDN ( rst ) , .Q ( toggle_sync[0] ) ) ;
dfcrq1 \active_sync_reg[0] ( .D ( active ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( \active_sync[0] ) ) ;
dfcrq1 \freeze_sync_reg[0] ( .D ( freeze ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( freeze_sync[0] ) ) ;
inv0d0 U25 ( .I ( n68 ) , .ZN ( n48 ) ) ;
inv0d0 U26 ( .I ( n69 ) , .ZN ( n47 ) ) ;
nr02d0 U28 ( .A1 ( n49 ) , .A2 ( freeze_sync[1] ) , .ZN ( clk_en ) ) ;
inv0d0 U29 ( .I ( pwm_duty[6] ) , .ZN ( n40 ) ) ;
inv0d0 U30 ( .I ( pwm_duty[5] ) , .ZN ( n39 ) ) ;
inv0d0 U31 ( .I ( pwm_duty[2] ) , .ZN ( n36 ) ) ;
inv0d0 U32 ( .I ( pwm_duty[4] ) , .ZN ( n38 ) ) ;
inv0d0 U33 ( .I ( pwm_duty[3] ) , .ZN ( n37 ) ) ;
inv0d0 U34 ( .I ( pwm_counter[6] ) , .ZN ( n42 ) ) ;
nd02d0 U35 ( .A1 ( n67_CDR1 ) , .A2 ( n66_CDR1 ) , .ZN ( n68 ) ) ;
nr04d0 U36 ( .A1 ( pwm_counter[1] ) , .A2 ( pwm_counter[3] ) , 
    .A3 ( pwm_counter[2] ) , .A4 ( pwm_counter[0] ) , .ZN ( n67_CDR1 ) ) ;
nr04d0 U37 ( .A1 ( pwm_counter[7] ) , .A2 ( pwm_counter[6] ) , 
    .A3 ( pwm_counter[5] ) , .A4 ( pwm_counter[4] ) , .ZN ( n66_CDR1 ) ) ;
inv0d0 U38 ( .I ( pwm_counter[2] ) , .ZN ( n46 ) ) ;
inv0d0 U39 ( .I ( pwm_counter[3] ) , .ZN ( n45 ) ) ;
xr02d1 U40 ( .A1 ( toggle_sync[2] ) , .A2 ( toggle_sync[1] ) , .Z ( n69 ) ) ;
inv0d0 U41 ( .I ( pwm_counter[4] ) , .ZN ( n44 ) ) ;
inv0d0 U42 ( .I ( pwm_counter[5] ) , .ZN ( n43 ) ) ;
inv0d0 U43 ( .I ( pwm_duty[7] ) , .ZN ( n41 ) ) ;
nd12d0 U44 ( .A1 ( pwm_counter[0] ) , .A2 ( pwm_duty[0] ) , .ZN ( n28 ) ) ;
aoim21d1 U45 ( .B1 ( n28 ) , .B2 ( pwm_counter[1] ) , .A ( pwm_duty[1] ) , 
    .ZN ( n27 ) ) ;
aoi221d1 U46 ( .B1 ( n36 ) , .B2 ( pwm_counter[2] ) , .C1 ( pwm_counter[1] ) , 
    .C2 ( n28 ) , .A ( n27 ) , .ZN ( n29 ) ) ;
aoi221d1 U47 ( .B1 ( n46 ) , .B2 ( pwm_duty[2] ) , .C1 ( pwm_duty[3] ) , 
    .C2 ( n45 ) , .A ( n29 ) , .ZN ( n30 ) ) ;
aoi221d1 U48 ( .B1 ( n38 ) , .B2 ( pwm_counter[4] ) , .C1 ( pwm_counter[3] ) , 
    .C2 ( n37 ) , .A ( n30 ) , .ZN ( n31 ) ) ;
aoi221d1 U49 ( .B1 ( n44 ) , .B2 ( pwm_duty[4] ) , .C1 ( pwm_duty[5] ) , 
    .C2 ( n43 ) , .A ( n31 ) , .ZN ( n32 ) ) ;
aoi221d1 U50 ( .B1 ( n40 ) , .B2 ( pwm_counter[6] ) , .C1 ( pwm_counter[5] ) , 
    .C2 ( n39 ) , .A ( n32 ) , .ZN ( n34 ) ) ;
nd02d0 U51 ( .A1 ( pwm_counter[7] ) , .A2 ( n41 ) , .ZN ( n33 ) ) ;
aon211d1 U52 ( .C1 ( n42 ) , .C2 ( pwm_duty[6] ) , .B ( n34 ) , .A ( n33 ) , 
    .ZN ( n35 ) ) ;
oai21d1 U53 ( .B1 ( n41 ) , .B2 ( pwm_counter[7] ) , .A ( n35 ) , .ZN ( N2 ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_8_DW01_inc_0_DW01_inc_8 ( A , SUM ) ;
input  [7:0] A ;
output [7:0] SUM ;

wire [6:2] carry ;

ah01d0 U1_1_5 ( .A ( A[5] ) , .B ( carry[5] ) , .CO ( carry[6] ) , 
    .S ( SUM[5] ) ) ;
ah01d0 U1_1_4 ( .A ( A[4] ) , .B ( carry[4] ) , .CO ( carry[5] ) , 
    .S ( SUM[4] ) ) ;
ah01d0 U1_1_3 ( .A ( A[3] ) , .B ( carry[3] ) , .CO ( carry[4] ) , 
    .S ( SUM[3] ) ) ;
ah01d0 U1_1_2 ( .A ( A[2] ) , .B ( carry[2] ) , .CO ( carry[3] ) , 
    .S ( SUM[2] ) ) ;
ah01d0 U1_1_1 ( .A ( A[1] ) , .B ( A[0] ) , .CO ( carry[2] ) , .S ( SUM[1] ) ) ;
inv0d0 U1 ( .I ( A[0] ) , .ZN ( SUM[0] ) ) ;
aoim22d1 ctmTdsLR_1_269 ( .A1 ( A[6] ) , .A2 ( carry[6] ) , .B1 ( A[6] ) , 
    .B2 ( carry[6] ) , .Z ( SUM[6] ) ) ;
nd02d0 ctmTdsLR_2_270 ( .A1 ( carry[6] ) , .A2 ( A[6] ) , .ZN ( tmp_net24 ) ) ;
oaim22d1 ctmTdsLR_3_271 ( .A1 ( A[7] ) , .A2 ( tmp_net24 ) , .B1 ( A[7] ) , 
    .B2 ( tmp_net24 ) , .ZN ( SUM[7] ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_8 ( clk_pwm , rst , duty_cycle_in , 
    duty_update_toggle , freeze , active , pwm_out , HFSNET_0 ) ;
input  clk_pwm ;
input  rst ;
input  [7:0] duty_cycle_in ;
input  duty_update_toggle ;
input  freeze ;
input  active ;
output pwm_out ;
input  HFSNET_0 ;

wire [2:0] toggle_sync ;
wire [7:0] duty_sync_reg ;
wire [1:0] freeze_sync ;
wire [7:0] pwm_counter ;
wire [7:0] pwm_duty ;

lanlq1 latch_en_reg ( .D ( clk_en ) , .EN ( clk_pwm ) , .Q ( latch_en ) ) ;
aor22d1 U4 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[1] ) , .B2 ( n69 ) , .Z ( n56 ) ) ;
aor22d1 U5 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[2] ) , .B2 ( n69 ) , .Z ( n55 ) ) ;
aor22d1 U6 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[3] ) , .B2 ( n69 ) , .Z ( n54 ) ) ;
aor22d1 U7 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[4] ) , .B2 ( n69 ) , .Z ( n53 ) ) ;
aor22d1 U8 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[5] ) , .B2 ( n69 ) , .Z ( n52 ) ) ;
aor22d1 U9 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[6] ) , .B2 ( n69 ) , .Z ( n51 ) ) ;
aor22d1 U10 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[7] ) , .B2 ( n69 ) , .Z ( n50 ) ) ;
aor22d1 U12 ( .A1 ( n48 ) , .A2 ( duty_sync_reg[0] ) , .B1 ( pwm_duty[0] ) , 
    .B2 ( n68 ) , .Z ( n65 ) ) ;
aor22d1 U13 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n48 ) , .B1 ( pwm_duty[1] ) , 
    .B2 ( n68 ) , .Z ( n64 ) ) ;
aor22d1 U14 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n48 ) , .B1 ( pwm_duty[2] ) , 
    .B2 ( n68 ) , .Z ( n63 ) ) ;
aor22d1 U15 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n48 ) , .B1 ( pwm_duty[3] ) , 
    .B2 ( n68 ) , .Z ( n62 ) ) ;
aor22d1 U16 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n48 ) , .B1 ( pwm_duty[4] ) , 
    .B2 ( n68 ) , .Z ( n61 ) ) ;
aor22d1 U17 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n48 ) , .B1 ( pwm_duty[5] ) , 
    .B2 ( n68 ) , .Z ( n60 ) ) ;
aor22d1 U18 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n48 ) , .B1 ( pwm_duty[6] ) , 
    .B2 ( n68 ) , .Z ( n59 ) ) ;
aor22d1 U19 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n48 ) , .B1 ( pwm_duty[7] ) , 
    .B2 ( n68 ) , .Z ( n58 ) ) ;
aor22d1 U24 ( .A1 ( duty_sync_reg[0] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[0] ) , .B2 ( n69 ) , .Z ( n57 ) ) ;
an02d0 U3 ( .A1 ( pwm_out_reg ) , .A2 ( clk_en ) , .Z ( pwm_out ) ) ;
an02d2 U27 ( .A1 ( latch_en ) , .A2 ( clk_pwm ) , .Z ( gated_clk_pwm ) ) ;
actuator_pwm_gen_DATA_WIDTH8_8_DW01_inc_0_DW01_inc_8 add_676 ( 
    .A ( pwm_counter ) ,
    .SUM ( { N10 , N9 , N8 , N7 , N6 , N5 , N4 , N3 } ) ) ;
dfcrq1 pwm_out_reg_reg ( .D ( N2 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_out_reg ) ) ;
dfcrq1 \duty_sync_reg_reg[7] ( .D ( n50 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[7] ) ) ;
dfcrq1 \duty_sync_reg_reg[6] ( .D ( n51 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[6] ) ) ;
dfcrq1 \duty_sync_reg_reg[5] ( .D ( n52 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[5] ) ) ;
dfcrq1 \duty_sync_reg_reg[4] ( .D ( n53 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[4] ) ) ;
dfcrq1 \duty_sync_reg_reg[3] ( .D ( n54 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[3] ) ) ;
dfcrq1 \duty_sync_reg_reg[2] ( .D ( n55 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[2] ) ) ;
dfcrq1 \duty_sync_reg_reg[1] ( .D ( n56 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[1] ) ) ;
dfcrq1 \duty_sync_reg_reg[0] ( .D ( n57 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[0] ) ) ;
dfcrq1 \pwm_duty_reg[7] ( .D ( n58 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[7] ) ) ;
dfcrq1 \pwm_duty_reg[6] ( .D ( n59 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[6] ) ) ;
dfcrq1 \pwm_duty_reg[5] ( .D ( n60 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[5] ) ) ;
dfcrq1 \toggle_sync_reg[2] ( .D ( toggle_sync[1] ) , .CP ( clk_pwm ) , 
    .CDN ( rst ) , .Q ( toggle_sync[2] ) ) ;
dfcrq1 \pwm_duty_reg[4] ( .D ( n61 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[4] ) ) ;
dfcrq1 \toggle_sync_reg[1] ( .D ( toggle_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( toggle_sync[1] ) ) ;
dfcrq1 \pwm_duty_reg[3] ( .D ( n62 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[3] ) ) ;
dfcrq1 \pwm_duty_reg[1] ( .D ( n64 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[1] ) ) ;
dfcrq1 \pwm_duty_reg[2] ( .D ( n63 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[2] ) ) ;
dfcrq1 \pwm_counter_reg[7] ( .D ( N10 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( rst ) , .Q ( pwm_counter[7] ) ) ;
dfcrq1 \pwm_counter_reg[6] ( .D ( N9 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( rst ) , .Q ( pwm_counter[6] ) ) ;
dfcrq1 \pwm_counter_reg[5] ( .D ( N8 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( rst ) , .Q ( pwm_counter[5] ) ) ;
dfcrq1 \pwm_counter_reg[4] ( .D ( N7 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( rst ) , .Q ( pwm_counter[4] ) ) ;
dfcrq1 \pwm_duty_reg[0] ( .D ( n65 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[0] ) ) ;
dfcrq1 \pwm_counter_reg[3] ( .D ( N6 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( rst ) , .Q ( pwm_counter[3] ) ) ;
dfcrq1 \pwm_counter_reg[2] ( .D ( N5 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( rst ) , .Q ( pwm_counter[2] ) ) ;
dfcrq1 \pwm_counter_reg[1] ( .D ( N4 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( rst ) , .Q ( pwm_counter[1] ) ) ;
dfcrq1 \pwm_counter_reg[0] ( .D ( N3 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( rst ) , .Q ( pwm_counter[0] ) ) ;
dfcrn2 \active_sync_reg[1] ( .D ( \active_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( rst ) , .QN ( n49 ) ) ;
dfcrq1 \freeze_sync_reg[1] ( .D ( freeze_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( freeze_sync[1] ) ) ;
dfcrq1 \toggle_sync_reg[0] ( .D ( duty_update_toggle ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( toggle_sync[0] ) ) ;
dfcrq1 \active_sync_reg[0] ( .D ( active ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( \active_sync[0] ) ) ;
dfcrq1 \freeze_sync_reg[0] ( .D ( freeze ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( freeze_sync[0] ) ) ;
inv0d0 U25 ( .I ( n68 ) , .ZN ( n48 ) ) ;
inv0d0 U26 ( .I ( n69 ) , .ZN ( n47 ) ) ;
nr02d0 U28 ( .A1 ( n49 ) , .A2 ( freeze_sync[1] ) , .ZN ( clk_en ) ) ;
inv0d0 U29 ( .I ( pwm_duty[6] ) , .ZN ( n40 ) ) ;
inv0d0 U30 ( .I ( pwm_duty[5] ) , .ZN ( n39 ) ) ;
inv0d0 U31 ( .I ( pwm_duty[2] ) , .ZN ( n36 ) ) ;
inv0d0 U32 ( .I ( pwm_duty[4] ) , .ZN ( n38 ) ) ;
inv0d0 U33 ( .I ( pwm_duty[3] ) , .ZN ( n37 ) ) ;
inv0d0 U34 ( .I ( pwm_counter[6] ) , .ZN ( n42 ) ) ;
nd02d0 U35 ( .A1 ( n66_CDR1 ) , .A2 ( n67_CDR1 ) , .ZN ( n68 ) ) ;
nr04d0 U36 ( .A1 ( pwm_counter[2] ) , .A2 ( pwm_counter[1] ) , 
    .A3 ( pwm_counter[3] ) , .A4 ( pwm_counter[0] ) , .ZN ( n67_CDR1 ) ) ;
nr04d0 U37 ( .A1 ( pwm_counter[7] ) , .A2 ( pwm_counter[5] ) , 
    .A3 ( pwm_counter[6] ) , .A4 ( pwm_counter[4] ) , .ZN ( n66_CDR1 ) ) ;
inv0d0 U38 ( .I ( pwm_counter[2] ) , .ZN ( n46 ) ) ;
inv0d0 U39 ( .I ( pwm_counter[3] ) , .ZN ( n45 ) ) ;
xr02d1 U40 ( .A1 ( toggle_sync[2] ) , .A2 ( toggle_sync[1] ) , .Z ( n69 ) ) ;
inv0d0 U41 ( .I ( pwm_counter[4] ) , .ZN ( n44 ) ) ;
inv0d0 U42 ( .I ( pwm_counter[5] ) , .ZN ( n43 ) ) ;
inv0d0 U43 ( .I ( pwm_duty[7] ) , .ZN ( n41 ) ) ;
nd12d0 U44 ( .A1 ( pwm_counter[0] ) , .A2 ( pwm_duty[0] ) , .ZN ( n28 ) ) ;
aoim21d1 U45 ( .B1 ( n28 ) , .B2 ( pwm_counter[1] ) , .A ( pwm_duty[1] ) , 
    .ZN ( n27 ) ) ;
aoi221d1 U46 ( .B1 ( pwm_counter[2] ) , .B2 ( n36 ) , .C1 ( pwm_counter[1] ) , 
    .C2 ( n28 ) , .A ( n27 ) , .ZN ( n29 ) ) ;
aoi221d1 U47 ( .B1 ( n46 ) , .B2 ( pwm_duty[2] ) , .C1 ( pwm_duty[3] ) , 
    .C2 ( n45 ) , .A ( n29 ) , .ZN ( n30 ) ) ;
aoi221d1 U48 ( .B1 ( n37 ) , .B2 ( pwm_counter[3] ) , .C1 ( pwm_counter[4] ) , 
    .C2 ( n38 ) , .A ( n30 ) , .ZN ( n31 ) ) ;
aoi221d1 U49 ( .B1 ( n44 ) , .B2 ( pwm_duty[4] ) , .C1 ( pwm_duty[5] ) , 
    .C2 ( n43 ) , .A ( n31 ) , .ZN ( n32 ) ) ;
aoi221d1 U50 ( .B1 ( n40 ) , .B2 ( pwm_counter[6] ) , .C1 ( pwm_counter[5] ) , 
    .C2 ( n39 ) , .A ( n32 ) , .ZN ( n34 ) ) ;
nd02d0 U51 ( .A1 ( pwm_counter[7] ) , .A2 ( n41 ) , .ZN ( n33 ) ) ;
aon211d1 U52 ( .C1 ( n42 ) , .C2 ( pwm_duty[6] ) , .B ( n34 ) , .A ( n33 ) , 
    .ZN ( n35 ) ) ;
oai21d1 U53 ( .B1 ( n41 ) , .B2 ( pwm_counter[7] ) , .A ( n35 ) , .ZN ( N2 ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_9_DW01_inc_0_DW01_inc_9 ( A , SUM ) ;
input  [7:0] A ;
output [7:0] SUM ;

wire [6:2] carry ;

ah01d0 U1_1_5 ( .A ( A[5] ) , .B ( carry[5] ) , .CO ( carry[6] ) , 
    .S ( SUM[5] ) ) ;
ah01d0 U1_1_4 ( .A ( A[4] ) , .B ( carry[4] ) , .CO ( carry[5] ) , 
    .S ( SUM[4] ) ) ;
ah01d0 U1_1_3 ( .A ( A[3] ) , .B ( carry[3] ) , .CO ( carry[4] ) , 
    .S ( SUM[3] ) ) ;
ah01d0 U1_1_2 ( .A ( A[2] ) , .B ( carry[2] ) , .CO ( carry[3] ) , 
    .S ( SUM[2] ) ) ;
ah01d0 U1_1_1 ( .A ( A[1] ) , .B ( A[0] ) , .CO ( carry[2] ) , .S ( SUM[1] ) ) ;
inv0d0 U1 ( .I ( A[0] ) , .ZN ( SUM[0] ) ) ;
aoim22d1 ctmTdsLR_1_266 ( .A1 ( A[6] ) , .A2 ( carry[6] ) , .B1 ( A[6] ) , 
    .B2 ( carry[6] ) , .Z ( SUM[6] ) ) ;
nd02d0 ctmTdsLR_2_267 ( .A1 ( carry[6] ) , .A2 ( A[6] ) , .ZN ( tmp_net23 ) ) ;
oaim22d1 ctmTdsLR_3_268 ( .A1 ( A[7] ) , .A2 ( tmp_net23 ) , .B1 ( A[7] ) , 
    .B2 ( tmp_net23 ) , .ZN ( SUM[7] ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_9 ( clk_pwm , rst , duty_cycle_in , 
    duty_update_toggle , freeze , active , pwm_out , HFSNET_0 , HFSNET_1 , 
    HFSNET_2 , HFSNET_3 , ZCTSNET_4 ) ;
input  clk_pwm ;
input  rst ;
input  [7:0] duty_cycle_in ;
input  duty_update_toggle ;
input  freeze ;
input  active ;
output pwm_out ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;
input  HFSNET_3 ;
input  ZCTSNET_4 ;

wire [2:0] toggle_sync ;
wire [7:0] duty_sync_reg ;
wire [1:0] freeze_sync ;
wire [7:0] pwm_counter ;
wire [7:0] pwm_duty ;

lanlq1 latch_en_reg ( .D ( clk_en ) , .EN ( clk_pwm ) , .Q ( latch_en ) ) ;
aor22d1 U4 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[1] ) , .B2 ( n69 ) , .Z ( n56 ) ) ;
aor22d1 U5 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[2] ) , .B2 ( n69 ) , .Z ( n55 ) ) ;
aor22d1 U6 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[3] ) , .B2 ( n69 ) , .Z ( n54 ) ) ;
aor22d1 U7 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[4] ) , .B2 ( n69 ) , .Z ( n53 ) ) ;
aor22d1 U8 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[5] ) , .B2 ( n69 ) , .Z ( n52 ) ) ;
aor22d1 U9 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[6] ) , .B2 ( n69 ) , .Z ( n51 ) ) ;
aor22d1 U10 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[7] ) , .B2 ( n69 ) , .Z ( n50 ) ) ;
aor22d1 U12 ( .A1 ( n48 ) , .A2 ( duty_sync_reg[0] ) , .B1 ( pwm_duty[0] ) , 
    .B2 ( n68 ) , .Z ( n65 ) ) ;
aor22d1 U13 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n48 ) , .B1 ( pwm_duty[1] ) , 
    .B2 ( n68 ) , .Z ( n64 ) ) ;
aor22d1 U14 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n48 ) , .B1 ( pwm_duty[2] ) , 
    .B2 ( n68 ) , .Z ( n63 ) ) ;
aor22d1 U15 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n48 ) , .B1 ( pwm_duty[3] ) , 
    .B2 ( n68 ) , .Z ( n62 ) ) ;
aor22d1 U16 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n48 ) , .B1 ( pwm_duty[4] ) , 
    .B2 ( n68 ) , .Z ( n61 ) ) ;
aor22d1 U17 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n48 ) , .B1 ( pwm_duty[5] ) , 
    .B2 ( n68 ) , .Z ( n60 ) ) ;
aor22d1 U18 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n48 ) , .B1 ( pwm_duty[6] ) , 
    .B2 ( n68 ) , .Z ( n59 ) ) ;
aor22d1 U19 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n48 ) , .B1 ( pwm_duty[7] ) , 
    .B2 ( n68 ) , .Z ( n58 ) ) ;
aor22d1 U24 ( .A1 ( duty_sync_reg[0] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[0] ) , .B2 ( n69 ) , .Z ( n57 ) ) ;
an02d0 U3 ( .A1 ( pwm_out_reg ) , .A2 ( clk_en ) , .Z ( pwm_out ) ) ;
an02d2 U27 ( .A1 ( latch_en ) , .A2 ( clk_pwm ) , .Z ( gated_clk_pwm ) ) ;
actuator_pwm_gen_DATA_WIDTH8_9_DW01_inc_0_DW01_inc_9 add_676 ( 
    .A ( pwm_counter ) ,
    .SUM ( { N10 , N9 , N8 , N7 , N6 , N5 , N4 , N3 } ) ) ;
dfcrq1 pwm_out_reg_reg ( .D ( N2 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_out_reg ) ) ;
dfcrq1 \duty_sync_reg_reg[7] ( .D ( n50 ) , .CP ( ZCTSNET_4 ) , 
    .CDN ( HFSNET_2 ) , .Q ( duty_sync_reg[7] ) ) ;
dfcrq1 \duty_sync_reg_reg[6] ( .D ( n51 ) , .CP ( ZCTSNET_4 ) , 
    .CDN ( HFSNET_2 ) , .Q ( duty_sync_reg[6] ) ) ;
dfcrq1 \duty_sync_reg_reg[5] ( .D ( n52 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( duty_sync_reg[5] ) ) ;
dfcrq1 \duty_sync_reg_reg[4] ( .D ( n53 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( duty_sync_reg[4] ) ) ;
dfcrq1 \duty_sync_reg_reg[3] ( .D ( n54 ) , .CP ( ZCTSNET_4 ) , 
    .CDN ( HFSNET_3 ) , .Q ( duty_sync_reg[3] ) ) ;
dfcrq1 \duty_sync_reg_reg[2] ( .D ( n55 ) , .CP ( ZCTSNET_4 ) , 
    .CDN ( HFSNET_2 ) , .Q ( duty_sync_reg[2] ) ) ;
dfcrq1 \duty_sync_reg_reg[1] ( .D ( n56 ) , .CP ( ZCTSNET_4 ) , 
    .CDN ( HFSNET_2 ) , .Q ( duty_sync_reg[1] ) ) ;
dfcrq1 \duty_sync_reg_reg[0] ( .D ( n57 ) , .CP ( ZCTSNET_4 ) , 
    .CDN ( HFSNET_2 ) , .Q ( duty_sync_reg[0] ) ) ;
dfcrq1 \pwm_duty_reg[7] ( .D ( n58 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[7] ) ) ;
dfcrq1 \pwm_duty_reg[6] ( .D ( n59 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[6] ) ) ;
dfcrq1 \pwm_duty_reg[5] ( .D ( n60 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[5] ) ) ;
dfcrq1 \toggle_sync_reg[2] ( .D ( toggle_sync[1] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( toggle_sync[2] ) ) ;
dfcrq1 \pwm_duty_reg[4] ( .D ( n61 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_duty[4] ) ) ;
dfcrq1 \toggle_sync_reg[1] ( .D ( toggle_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( toggle_sync[1] ) ) ;
dfcrq1 \pwm_duty_reg[3] ( .D ( n62 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_duty[3] ) ) ;
dfcrq1 \pwm_duty_reg[1] ( .D ( n64 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_duty[1] ) ) ;
dfcrq1 \pwm_duty_reg[2] ( .D ( n63 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[2] ) ) ;
dfcrq1 \pwm_counter_reg[7] ( .D ( N10 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[7] ) ) ;
dfcrq1 \pwm_counter_reg[6] ( .D ( N9 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[6] ) ) ;
dfcrq1 \pwm_counter_reg[5] ( .D ( N8 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[5] ) ) ;
dfcrq1 \pwm_counter_reg[4] ( .D ( N7 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[4] ) ) ;
dfcrq1 \pwm_duty_reg[0] ( .D ( n65 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[0] ) ) ;
dfcrq1 \pwm_counter_reg[3] ( .D ( N6 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[3] ) ) ;
dfcrq1 \pwm_counter_reg[2] ( .D ( N5 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[2] ) ) ;
dfcrq1 \pwm_counter_reg[1] ( .D ( N4 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[1] ) ) ;
dfcrq1 \pwm_counter_reg[0] ( .D ( N3 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( rst ) , .Q ( pwm_counter[0] ) ) ;
dfcrn2 \active_sync_reg[1] ( .D ( \active_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( rst ) , .QN ( n49 ) ) ;
dfcrq1 \freeze_sync_reg[1] ( .D ( freeze_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( freeze_sync[1] ) ) ;
dfcrq1 \toggle_sync_reg[0] ( .D ( duty_update_toggle ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( toggle_sync[0] ) ) ;
dfcrq1 \active_sync_reg[0] ( .D ( active ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( \active_sync[0] ) ) ;
dfcrq1 \freeze_sync_reg[0] ( .D ( freeze ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( freeze_sync[0] ) ) ;
inv0d0 U25 ( .I ( n68 ) , .ZN ( n48 ) ) ;
inv0d0 U26 ( .I ( n69 ) , .ZN ( n47 ) ) ;
nr02d0 U28 ( .A1 ( n49 ) , .A2 ( freeze_sync[1] ) , .ZN ( clk_en ) ) ;
inv0d0 U29 ( .I ( pwm_duty[6] ) , .ZN ( n40 ) ) ;
inv0d0 U30 ( .I ( pwm_duty[5] ) , .ZN ( n39 ) ) ;
inv0d0 U31 ( .I ( pwm_duty[2] ) , .ZN ( n36 ) ) ;
inv0d0 U32 ( .I ( pwm_duty[4] ) , .ZN ( n38 ) ) ;
inv0d0 U33 ( .I ( pwm_duty[3] ) , .ZN ( n37 ) ) ;
inv0d0 U34 ( .I ( pwm_counter[6] ) , .ZN ( n42 ) ) ;
nd02d0 U35 ( .A1 ( n67_CDR1 ) , .A2 ( n66_CDR1 ) , .ZN ( n68 ) ) ;
nr04d0 U36 ( .A1 ( pwm_counter[5] ) , .A2 ( pwm_counter[2] ) , 
    .A3 ( pwm_counter[3] ) , .A4 ( pwm_counter[4] ) , .ZN ( n67_CDR1 ) ) ;
nr04d0 U37 ( .A1 ( pwm_counter[6] ) , .A2 ( pwm_counter[7] ) , 
    .A3 ( pwm_counter[1] ) , .A4 ( pwm_counter[0] ) , .ZN ( n66_CDR1 ) ) ;
inv0d0 U38 ( .I ( pwm_counter[2] ) , .ZN ( n46 ) ) ;
inv0d0 U39 ( .I ( pwm_counter[3] ) , .ZN ( n45 ) ) ;
xr02d1 U40 ( .A1 ( toggle_sync[2] ) , .A2 ( toggle_sync[1] ) , .Z ( n69 ) ) ;
inv0d0 U41 ( .I ( pwm_counter[4] ) , .ZN ( n44 ) ) ;
inv0d0 U42 ( .I ( pwm_counter[5] ) , .ZN ( n43 ) ) ;
inv0d0 U43 ( .I ( pwm_duty[7] ) , .ZN ( n41 ) ) ;
nd12d0 U44 ( .A1 ( pwm_counter[0] ) , .A2 ( pwm_duty[0] ) , .ZN ( n28 ) ) ;
aoim21d1 U45 ( .B1 ( n28 ) , .B2 ( pwm_counter[1] ) , .A ( pwm_duty[1] ) , 
    .ZN ( n27 ) ) ;
aoi221d1 U46 ( .B1 ( n36 ) , .B2 ( pwm_counter[2] ) , .C1 ( pwm_counter[1] ) , 
    .C2 ( n28 ) , .A ( n27 ) , .ZN ( n29 ) ) ;
aoi221d1 U47 ( .B1 ( n46 ) , .B2 ( pwm_duty[2] ) , .C1 ( pwm_duty[3] ) , 
    .C2 ( n45 ) , .A ( n29 ) , .ZN ( n30 ) ) ;
aoi221d1 U48 ( .B1 ( n37 ) , .B2 ( pwm_counter[3] ) , .C1 ( pwm_counter[4] ) , 
    .C2 ( n38 ) , .A ( n30 ) , .ZN ( n31 ) ) ;
aoi221d1 U49 ( .B1 ( n44 ) , .B2 ( pwm_duty[4] ) , .C1 ( pwm_duty[5] ) , 
    .C2 ( n43 ) , .A ( n31 ) , .ZN ( n32 ) ) ;
aoi221d1 U50 ( .B1 ( n40 ) , .B2 ( pwm_counter[6] ) , .C1 ( pwm_counter[5] ) , 
    .C2 ( n39 ) , .A ( n32 ) , .ZN ( n34 ) ) ;
nd02d0 U51 ( .A1 ( pwm_counter[7] ) , .A2 ( n41 ) , .ZN ( n33 ) ) ;
aon211d1 U52 ( .C1 ( n42 ) , .C2 ( pwm_duty[6] ) , .B ( n34 ) , .A ( n33 ) , 
    .ZN ( n35 ) ) ;
oai21d1 U53 ( .B1 ( n41 ) , .B2 ( pwm_counter[7] ) , .A ( n35 ) , .ZN ( N2 ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_10_DW01_inc_0_DW01_inc_10 ( A , SUM ) ;
input  [7:0] A ;
output [7:0] SUM ;

wire [6:2] carry ;

ah01d0 U1_1_5 ( .A ( A[5] ) , .B ( carry[5] ) , .CO ( carry[6] ) , 
    .S ( SUM[5] ) ) ;
ah01d0 U1_1_4 ( .A ( A[4] ) , .B ( carry[4] ) , .CO ( carry[5] ) , 
    .S ( SUM[4] ) ) ;
ah01d0 U1_1_3 ( .A ( A[3] ) , .B ( carry[3] ) , .CO ( carry[4] ) , 
    .S ( SUM[3] ) ) ;
ah01d0 U1_1_2 ( .A ( A[2] ) , .B ( carry[2] ) , .CO ( carry[3] ) , 
    .S ( SUM[2] ) ) ;
ah01d0 U1_1_1 ( .A ( A[1] ) , .B ( A[0] ) , .CO ( carry[2] ) , .S ( SUM[1] ) ) ;
inv0d0 U1 ( .I ( A[0] ) , .ZN ( SUM[0] ) ) ;
aoim22d1 ctmTdsLR_1_263 ( .A1 ( A[6] ) , .A2 ( carry[6] ) , .B1 ( A[6] ) , 
    .B2 ( carry[6] ) , .Z ( SUM[6] ) ) ;
nd02d0 ctmTdsLR_2_264 ( .A1 ( carry[6] ) , .A2 ( A[6] ) , .ZN ( tmp_net22 ) ) ;
oaim22d1 ctmTdsLR_3_265 ( .A1 ( A[7] ) , .A2 ( tmp_net22 ) , .B1 ( A[7] ) , 
    .B2 ( tmp_net22 ) , .ZN ( SUM[7] ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_10 ( clk_pwm , rst , duty_cycle_in , 
    duty_update_toggle , freeze , active , pwm_out , HFSNET_0 , HFSNET_1 , 
    HFSNET_2 ) ;
input  clk_pwm ;
input  rst ;
input  [7:0] duty_cycle_in ;
input  duty_update_toggle ;
input  freeze ;
input  active ;
output pwm_out ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;

wire [2:0] toggle_sync ;
wire [7:0] duty_sync_reg ;
wire [1:0] freeze_sync ;
wire [7:0] pwm_counter ;
wire [7:0] pwm_duty ;

lanlq1 latch_en_reg ( .D ( clk_en ) , .EN ( clk_pwm ) , .Q ( latch_en ) ) ;
aor22d1 U4 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[1] ) , .B2 ( n69 ) , .Z ( n56 ) ) ;
aor22d1 U5 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[2] ) , .B2 ( n69 ) , .Z ( n55 ) ) ;
aor22d1 U6 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[3] ) , .B2 ( n69 ) , .Z ( n54 ) ) ;
aor22d1 U7 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[4] ) , .B2 ( n69 ) , .Z ( n53 ) ) ;
aor22d1 U8 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[5] ) , .B2 ( n69 ) , .Z ( n52 ) ) ;
aor22d1 U9 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[6] ) , .B2 ( n69 ) , .Z ( n51 ) ) ;
aor22d1 U10 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[7] ) , .B2 ( n69 ) , .Z ( n50 ) ) ;
aor22d1 U12 ( .A1 ( n48 ) , .A2 ( duty_sync_reg[0] ) , .B1 ( pwm_duty[0] ) , 
    .B2 ( n68 ) , .Z ( n65 ) ) ;
aor22d1 U13 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n48 ) , .B1 ( pwm_duty[1] ) , 
    .B2 ( n68 ) , .Z ( n64 ) ) ;
aor22d1 U14 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n48 ) , .B1 ( pwm_duty[2] ) , 
    .B2 ( n68 ) , .Z ( n63 ) ) ;
aor22d1 U15 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n48 ) , .B1 ( pwm_duty[3] ) , 
    .B2 ( n68 ) , .Z ( n62 ) ) ;
aor22d1 U16 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n48 ) , .B1 ( pwm_duty[4] ) , 
    .B2 ( n68 ) , .Z ( n61 ) ) ;
aor22d1 U17 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n48 ) , .B1 ( pwm_duty[5] ) , 
    .B2 ( n68 ) , .Z ( n60 ) ) ;
aor22d1 U18 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n48 ) , .B1 ( pwm_duty[6] ) , 
    .B2 ( n68 ) , .Z ( n59 ) ) ;
aor22d1 U19 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n48 ) , .B1 ( pwm_duty[7] ) , 
    .B2 ( n68 ) , .Z ( n58 ) ) ;
aor22d1 U24 ( .A1 ( duty_sync_reg[0] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[0] ) , .B2 ( n69 ) , .Z ( n57 ) ) ;
an02d0 U3 ( .A1 ( pwm_out_reg ) , .A2 ( clk_en ) , .Z ( pwm_out ) ) ;
an02d1 U27 ( .A1 ( latch_en ) , .A2 ( clk_pwm ) , .Z ( gated_clk_pwm ) ) ;
actuator_pwm_gen_DATA_WIDTH8_10_DW01_inc_0_DW01_inc_10 add_676 ( 
    .A ( pwm_counter ) ,
    .SUM ( { N10 , N9 , N8 , N7 , N6 , N5 , N4 , N3 } ) ) ;
dfcrq1 pwm_out_reg_reg ( .D ( N2 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_out_reg ) ) ;
dfcrq1 \duty_sync_reg_reg[7] ( .D ( n50 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[7] ) ) ;
dfcrq1 \duty_sync_reg_reg[6] ( .D ( n51 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[6] ) ) ;
dfcrq1 \duty_sync_reg_reg[5] ( .D ( n52 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( duty_sync_reg[5] ) ) ;
dfcrq1 \duty_sync_reg_reg[4] ( .D ( n53 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[4] ) ) ;
dfcrq1 \duty_sync_reg_reg[3] ( .D ( n54 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[3] ) ) ;
dfcrq1 \duty_sync_reg_reg[2] ( .D ( n55 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[2] ) ) ;
dfcrq1 \duty_sync_reg_reg[1] ( .D ( n56 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[1] ) ) ;
dfcrq1 \duty_sync_reg_reg[0] ( .D ( n57 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[0] ) ) ;
dfcrq1 \pwm_duty_reg[7] ( .D ( n58 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[7] ) ) ;
dfcrq1 \pwm_duty_reg[6] ( .D ( n59 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[6] ) ) ;
dfcrq1 \pwm_duty_reg[5] ( .D ( n60 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[5] ) ) ;
dfcrq1 \toggle_sync_reg[2] ( .D ( toggle_sync[1] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( toggle_sync[2] ) ) ;
dfcrq1 \pwm_duty_reg[4] ( .D ( n61 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[4] ) ) ;
dfcrq1 \toggle_sync_reg[1] ( .D ( toggle_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( toggle_sync[1] ) ) ;
dfcrq1 \pwm_duty_reg[3] ( .D ( n62 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[3] ) ) ;
dfcrq1 \pwm_duty_reg[1] ( .D ( n64 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[1] ) ) ;
dfcrq1 \pwm_duty_reg[2] ( .D ( n63 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[2] ) ) ;
dfcrq1 \pwm_counter_reg[7] ( .D ( N10 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( rst ) , .Q ( pwm_counter[7] ) ) ;
dfcrq1 \pwm_counter_reg[6] ( .D ( N9 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_counter[6] ) ) ;
dfcrq1 \pwm_counter_reg[5] ( .D ( N8 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( rst ) , .Q ( pwm_counter[5] ) ) ;
dfcrq1 \pwm_counter_reg[4] ( .D ( N7 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( rst ) , .Q ( pwm_counter[4] ) ) ;
dfcrq1 \pwm_duty_reg[0] ( .D ( n65 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[0] ) ) ;
dfcrq1 \pwm_counter_reg[3] ( .D ( N6 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( rst ) , .Q ( pwm_counter[3] ) ) ;
dfcrq1 \pwm_counter_reg[2] ( .D ( N5 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( rst ) , .Q ( pwm_counter[2] ) ) ;
dfcrq1 \pwm_counter_reg[1] ( .D ( N4 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( rst ) , .Q ( pwm_counter[1] ) ) ;
dfcrq1 \pwm_counter_reg[0] ( .D ( N3 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( rst ) , .Q ( pwm_counter[0] ) ) ;
dfcrn2 \active_sync_reg[1] ( .D ( \active_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( rst ) , .QN ( n49 ) ) ;
dfcrq1 \freeze_sync_reg[1] ( .D ( freeze_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( rst ) , .Q ( freeze_sync[1] ) ) ;
dfcrq1 \toggle_sync_reg[0] ( .D ( duty_update_toggle ) , .CP ( clk_pwm ) , 
    .CDN ( rst ) , .Q ( toggle_sync[0] ) ) ;
dfcrq1 \active_sync_reg[0] ( .D ( active ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( \active_sync[0] ) ) ;
dfcrq1 \freeze_sync_reg[0] ( .D ( freeze ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( freeze_sync[0] ) ) ;
inv0d0 U25 ( .I ( n68 ) , .ZN ( n48 ) ) ;
inv0d0 U26 ( .I ( n69 ) , .ZN ( n47 ) ) ;
nr02d0 U28 ( .A1 ( n49 ) , .A2 ( freeze_sync[1] ) , .ZN ( clk_en ) ) ;
inv0d0 U29 ( .I ( pwm_duty[6] ) , .ZN ( n40 ) ) ;
inv0d0 U30 ( .I ( pwm_duty[5] ) , .ZN ( n39 ) ) ;
inv0d0 U31 ( .I ( pwm_duty[2] ) , .ZN ( n36 ) ) ;
inv0d0 U32 ( .I ( pwm_duty[4] ) , .ZN ( n38 ) ) ;
inv0d0 U33 ( .I ( pwm_duty[3] ) , .ZN ( n37 ) ) ;
inv0d0 U34 ( .I ( pwm_counter[6] ) , .ZN ( n42 ) ) ;
nd02d0 U35 ( .A1 ( n66_CDR1 ) , .A2 ( n67_CDR1 ) , .ZN ( n68 ) ) ;
nr04d0 U36 ( .A1 ( pwm_counter[2] ) , .A2 ( pwm_counter[3] ) , 
    .A3 ( pwm_counter[1] ) , .A4 ( pwm_counter[0] ) , .ZN ( n67_CDR1 ) ) ;
nr04d0 U37 ( .A1 ( pwm_counter[6] ) , .A2 ( pwm_counter[7] ) , 
    .A3 ( pwm_counter[5] ) , .A4 ( pwm_counter[4] ) , .ZN ( n66_CDR1 ) ) ;
inv0d0 U38 ( .I ( pwm_counter[2] ) , .ZN ( n46 ) ) ;
inv0d0 U39 ( .I ( pwm_counter[3] ) , .ZN ( n45 ) ) ;
xr02d1 U40 ( .A1 ( toggle_sync[2] ) , .A2 ( toggle_sync[1] ) , .Z ( n69 ) ) ;
inv0d0 U41 ( .I ( pwm_counter[4] ) , .ZN ( n44 ) ) ;
inv0d0 U42 ( .I ( pwm_counter[5] ) , .ZN ( n43 ) ) ;
inv0d0 U43 ( .I ( pwm_duty[7] ) , .ZN ( n41 ) ) ;
nd12d0 U44 ( .A1 ( pwm_counter[0] ) , .A2 ( pwm_duty[0] ) , .ZN ( n28 ) ) ;
aoim21d1 U45 ( .B1 ( n28 ) , .B2 ( pwm_counter[1] ) , .A ( pwm_duty[1] ) , 
    .ZN ( n27 ) ) ;
aoi221d1 U46 ( .B1 ( n36 ) , .B2 ( pwm_counter[2] ) , .C1 ( pwm_counter[1] ) , 
    .C2 ( n28 ) , .A ( n27 ) , .ZN ( n29 ) ) ;
aoi221d1 U47 ( .B1 ( n46 ) , .B2 ( pwm_duty[2] ) , .C1 ( pwm_duty[3] ) , 
    .C2 ( n45 ) , .A ( n29 ) , .ZN ( n30 ) ) ;
aoi221d1 U48 ( .B1 ( n38 ) , .B2 ( pwm_counter[4] ) , .C1 ( pwm_counter[3] ) , 
    .C2 ( n37 ) , .A ( n30 ) , .ZN ( n31 ) ) ;
aoi221d1 U49 ( .B1 ( n44 ) , .B2 ( pwm_duty[4] ) , .C1 ( pwm_duty[5] ) , 
    .C2 ( n43 ) , .A ( n31 ) , .ZN ( n32 ) ) ;
aoi221d1 U50 ( .B1 ( n40 ) , .B2 ( pwm_counter[6] ) , .C1 ( pwm_counter[5] ) , 
    .C2 ( n39 ) , .A ( n32 ) , .ZN ( n34 ) ) ;
nd02d0 U51 ( .A1 ( pwm_counter[7] ) , .A2 ( n41 ) , .ZN ( n33 ) ) ;
aon211d1 U52 ( .C1 ( n42 ) , .C2 ( pwm_duty[6] ) , .B ( n34 ) , .A ( n33 ) , 
    .ZN ( n35 ) ) ;
oai21d1 U53 ( .B1 ( n41 ) , .B2 ( pwm_counter[7] ) , .A ( n35 ) , .ZN ( N2 ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_11_DW01_inc_0_DW01_inc_11 ( A , SUM ) ;
input  [7:0] A ;
output [7:0] SUM ;

wire [6:2] carry ;

ah01d0 U1_1_5 ( .A ( A[5] ) , .B ( carry[5] ) , .CO ( carry[6] ) , 
    .S ( SUM[5] ) ) ;
ah01d0 U1_1_4 ( .A ( A[4] ) , .B ( carry[4] ) , .CO ( carry[5] ) , 
    .S ( SUM[4] ) ) ;
ah01d0 U1_1_3 ( .A ( A[3] ) , .B ( carry[3] ) , .CO ( carry[4] ) , 
    .S ( SUM[3] ) ) ;
ah01d0 U1_1_2 ( .A ( A[2] ) , .B ( carry[2] ) , .CO ( carry[3] ) , 
    .S ( SUM[2] ) ) ;
ah01d0 U1_1_1 ( .A ( A[1] ) , .B ( A[0] ) , .CO ( carry[2] ) , .S ( SUM[1] ) ) ;
inv0d0 U1 ( .I ( A[0] ) , .ZN ( SUM[0] ) ) ;
aoim22d1 ctmTdsLR_1_260 ( .A1 ( A[6] ) , .A2 ( carry[6] ) , .B1 ( A[6] ) , 
    .B2 ( carry[6] ) , .Z ( SUM[6] ) ) ;
nd02d0 ctmTdsLR_2_261 ( .A1 ( carry[6] ) , .A2 ( A[6] ) , .ZN ( tmp_net21 ) ) ;
oaim22d1 ctmTdsLR_3_262 ( .A1 ( A[7] ) , .A2 ( tmp_net21 ) , .B1 ( A[7] ) , 
    .B2 ( tmp_net21 ) , .ZN ( SUM[7] ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_11 ( clk_pwm , rst , duty_cycle_in , 
    duty_update_toggle , freeze , active , pwm_out , HFSNET_0 , HFSNET_1 , 
    ZCTSNET_2 ) ;
input  clk_pwm ;
input  rst ;
input  [7:0] duty_cycle_in ;
input  duty_update_toggle ;
input  freeze ;
input  active ;
output pwm_out ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  ZCTSNET_2 ;

wire [2:0] toggle_sync ;
wire [7:0] duty_sync_reg ;
wire [1:0] freeze_sync ;
wire [7:0] pwm_counter ;
wire [7:0] pwm_duty ;

lanlq1 latch_en_reg ( .D ( clk_en ) , .EN ( clk_pwm ) , .Q ( latch_en ) ) ;
aor22d1 U4 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[1] ) , .B2 ( n69 ) , .Z ( n56 ) ) ;
aor22d1 U5 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[2] ) , .B2 ( n69 ) , .Z ( n55 ) ) ;
aor22d1 U6 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[3] ) , .B2 ( n69 ) , .Z ( n54 ) ) ;
aor22d1 U7 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[4] ) , .B2 ( n69 ) , .Z ( n53 ) ) ;
aor22d1 U8 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[5] ) , .B2 ( n69 ) , .Z ( n52 ) ) ;
aor22d1 U9 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[6] ) , .B2 ( n69 ) , .Z ( n51 ) ) ;
aor22d1 U10 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[7] ) , .B2 ( n69 ) , .Z ( n50 ) ) ;
aor22d1 U12 ( .A1 ( n48 ) , .A2 ( duty_sync_reg[0] ) , .B1 ( pwm_duty[0] ) , 
    .B2 ( n68 ) , .Z ( n65 ) ) ;
aor22d1 U13 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n48 ) , .B1 ( pwm_duty[1] ) , 
    .B2 ( n68 ) , .Z ( n64 ) ) ;
aor22d1 U14 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n48 ) , .B1 ( pwm_duty[2] ) , 
    .B2 ( n68 ) , .Z ( n63 ) ) ;
aor22d1 U15 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n48 ) , .B1 ( pwm_duty[3] ) , 
    .B2 ( n68 ) , .Z ( n62 ) ) ;
aor22d1 U16 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n48 ) , .B1 ( pwm_duty[4] ) , 
    .B2 ( n68 ) , .Z ( n61 ) ) ;
aor22d1 U17 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n48 ) , .B1 ( pwm_duty[5] ) , 
    .B2 ( n68 ) , .Z ( n60 ) ) ;
aor22d1 U18 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n48 ) , .B1 ( pwm_duty[6] ) , 
    .B2 ( n68 ) , .Z ( n59 ) ) ;
aor22d1 U19 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n48 ) , .B1 ( pwm_duty[7] ) , 
    .B2 ( n68 ) , .Z ( n58 ) ) ;
aor22d1 U24 ( .A1 ( duty_sync_reg[0] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[0] ) , .B2 ( n69 ) , .Z ( n57 ) ) ;
an02d0 U3 ( .A1 ( pwm_out_reg ) , .A2 ( clk_en ) , .Z ( pwm_out ) ) ;
an02d1 U27 ( .A1 ( latch_en ) , .A2 ( clk_pwm ) , .Z ( gated_clk_pwm ) ) ;
actuator_pwm_gen_DATA_WIDTH8_11_DW01_inc_0_DW01_inc_11 add_676 ( 
    .A ( pwm_counter ) ,
    .SUM ( { N10 , N9 , N8 , N7 , N6 , N5 , N4 , N3 } ) ) ;
dfcrq1 pwm_out_reg_reg ( .D ( N2 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_out_reg ) ) ;
dfcrq1 \duty_sync_reg_reg[7] ( .D ( n50 ) , .CP ( ZCTSNET_2 ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[7] ) ) ;
dfcrq1 \duty_sync_reg_reg[6] ( .D ( n51 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[6] ) ) ;
dfcrq1 \duty_sync_reg_reg[5] ( .D ( n52 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[5] ) ) ;
dfcrq1 \duty_sync_reg_reg[4] ( .D ( n53 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[4] ) ) ;
dfcrq1 \duty_sync_reg_reg[3] ( .D ( n54 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[3] ) ) ;
dfcrq1 \duty_sync_reg_reg[2] ( .D ( n55 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[2] ) ) ;
dfcrq1 \duty_sync_reg_reg[1] ( .D ( n56 ) , .CP ( ZCTSNET_2 ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[1] ) ) ;
dfcrq1 \duty_sync_reg_reg[0] ( .D ( n57 ) , .CP ( ZCTSNET_2 ) , 
    .CDN ( HFSNET_1 ) , .Q ( duty_sync_reg[0] ) ) ;
dfcrq1 \pwm_duty_reg[7] ( .D ( n58 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[7] ) ) ;
dfcrq1 \pwm_duty_reg[6] ( .D ( n59 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[6] ) ) ;
dfcrq1 \pwm_duty_reg[5] ( .D ( n60 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[5] ) ) ;
dfcrq1 \toggle_sync_reg[2] ( .D ( toggle_sync[1] ) , .CP ( ZCTSNET_2 ) , 
    .CDN ( HFSNET_1 ) , .Q ( toggle_sync[2] ) ) ;
dfcrq1 \pwm_duty_reg[4] ( .D ( n61 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[4] ) ) ;
dfcrq1 \toggle_sync_reg[1] ( .D ( toggle_sync[0] ) , .CP ( ZCTSNET_2 ) , 
    .CDN ( HFSNET_1 ) , .Q ( toggle_sync[1] ) ) ;
dfcrq1 \pwm_duty_reg[3] ( .D ( n62 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[3] ) ) ;
dfcrq1 \pwm_duty_reg[1] ( .D ( n64 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[1] ) ) ;
dfcrq1 \pwm_duty_reg[2] ( .D ( n63 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[2] ) ) ;
dfcrq1 \pwm_counter_reg[7] ( .D ( N10 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[7] ) ) ;
dfcrq1 \pwm_counter_reg[6] ( .D ( N9 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[6] ) ) ;
dfcrq1 \pwm_counter_reg[5] ( .D ( N8 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[5] ) ) ;
dfcrq1 \pwm_counter_reg[4] ( .D ( N7 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[4] ) ) ;
dfcrq1 \pwm_duty_reg[0] ( .D ( n65 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[0] ) ) ;
dfcrq1 \pwm_counter_reg[3] ( .D ( N6 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[3] ) ) ;
dfcrq1 \pwm_counter_reg[2] ( .D ( N5 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[2] ) ) ;
dfcrq1 \pwm_counter_reg[1] ( .D ( N4 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[1] ) ) ;
dfcrq1 \pwm_counter_reg[0] ( .D ( N3 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[0] ) ) ;
dfcrn2 \active_sync_reg[1] ( .D ( \active_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .QN ( n49 ) ) ;
dfcrq1 \freeze_sync_reg[1] ( .D ( freeze_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( freeze_sync[1] ) ) ;
dfcrq1 \toggle_sync_reg[0] ( .D ( duty_update_toggle ) , .CP ( ZCTSNET_2 ) , 
    .CDN ( HFSNET_1 ) , .Q ( toggle_sync[0] ) ) ;
dfcrq1 \active_sync_reg[0] ( .D ( active ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( \active_sync[0] ) ) ;
dfcrq1 \freeze_sync_reg[0] ( .D ( freeze ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( freeze_sync[0] ) ) ;
inv0d0 U25 ( .I ( n68 ) , .ZN ( n48 ) ) ;
inv0d0 U26 ( .I ( n69 ) , .ZN ( n47 ) ) ;
nr02d0 U28 ( .A1 ( n49 ) , .A2 ( freeze_sync[1] ) , .ZN ( clk_en ) ) ;
inv0d0 U29 ( .I ( pwm_duty[6] ) , .ZN ( n40 ) ) ;
inv0d0 U30 ( .I ( pwm_duty[5] ) , .ZN ( n39 ) ) ;
inv0d0 U31 ( .I ( pwm_duty[2] ) , .ZN ( n36 ) ) ;
inv0d0 U32 ( .I ( pwm_duty[4] ) , .ZN ( n38 ) ) ;
inv0d0 U33 ( .I ( pwm_duty[3] ) , .ZN ( n37 ) ) ;
inv0d0 U34 ( .I ( pwm_counter[6] ) , .ZN ( n42 ) ) ;
nd02d0 U35 ( .A1 ( n67_CDR1 ) , .A2 ( n66_CDR1 ) , .ZN ( n68 ) ) ;
nr04d0 U36 ( .A1 ( pwm_counter[7] ) , .A2 ( pwm_counter[1] ) , 
    .A3 ( pwm_counter[2] ) , .A4 ( pwm_counter[0] ) , .ZN ( n67_CDR1 ) ) ;
nr04d0 U37 ( .A1 ( pwm_counter[5] ) , .A2 ( pwm_counter[3] ) , 
    .A3 ( pwm_counter[4] ) , .A4 ( pwm_counter[6] ) , .ZN ( n66_CDR1 ) ) ;
inv0d0 U38 ( .I ( pwm_counter[2] ) , .ZN ( n46 ) ) ;
inv0d0 U39 ( .I ( pwm_counter[3] ) , .ZN ( n45 ) ) ;
xr02d1 U40 ( .A1 ( toggle_sync[2] ) , .A2 ( toggle_sync[1] ) , .Z ( n69 ) ) ;
inv0d0 U41 ( .I ( pwm_counter[4] ) , .ZN ( n44 ) ) ;
inv0d0 U42 ( .I ( pwm_counter[5] ) , .ZN ( n43 ) ) ;
inv0d0 U43 ( .I ( pwm_duty[7] ) , .ZN ( n41 ) ) ;
nd12d0 U44 ( .A1 ( pwm_counter[0] ) , .A2 ( pwm_duty[0] ) , .ZN ( n28 ) ) ;
aoim21d1 U45 ( .B1 ( n28 ) , .B2 ( pwm_counter[1] ) , .A ( pwm_duty[1] ) , 
    .ZN ( n27 ) ) ;
aoi221d1 U46 ( .B1 ( pwm_counter[2] ) , .B2 ( n36 ) , .C1 ( pwm_counter[1] ) , 
    .C2 ( n28 ) , .A ( n27 ) , .ZN ( n29 ) ) ;
aoi221d1 U47 ( .B1 ( pwm_duty[3] ) , .B2 ( n45 ) , .C1 ( pwm_duty[2] ) , 
    .C2 ( n46 ) , .A ( n29 ) , .ZN ( n30 ) ) ;
aoi221d1 U48 ( .B1 ( n38 ) , .B2 ( pwm_counter[4] ) , .C1 ( pwm_counter[3] ) , 
    .C2 ( n37 ) , .A ( n30 ) , .ZN ( n31 ) ) ;
aoi221d1 U49 ( .B1 ( n44 ) , .B2 ( pwm_duty[4] ) , .C1 ( pwm_duty[5] ) , 
    .C2 ( n43 ) , .A ( n31 ) , .ZN ( n32 ) ) ;
aoi221d1 U50 ( .B1 ( n40 ) , .B2 ( pwm_counter[6] ) , .C1 ( pwm_counter[5] ) , 
    .C2 ( n39 ) , .A ( n32 ) , .ZN ( n34 ) ) ;
nd02d0 U51 ( .A1 ( pwm_counter[7] ) , .A2 ( n41 ) , .ZN ( n33 ) ) ;
aon211d1 U52 ( .C1 ( n42 ) , .C2 ( pwm_duty[6] ) , .B ( n34 ) , .A ( n33 ) , 
    .ZN ( n35 ) ) ;
oai21d1 U53 ( .B1 ( n41 ) , .B2 ( pwm_counter[7] ) , .A ( n35 ) , .ZN ( N2 ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_12_DW01_inc_0_DW01_inc_12 ( A , SUM ) ;
input  [7:0] A ;
output [7:0] SUM ;

wire [6:2] carry ;

ah01d0 U1_1_5 ( .A ( A[5] ) , .B ( carry[5] ) , .CO ( carry[6] ) , 
    .S ( SUM[5] ) ) ;
ah01d0 U1_1_4 ( .A ( A[4] ) , .B ( carry[4] ) , .CO ( carry[5] ) , 
    .S ( SUM[4] ) ) ;
ah01d0 U1_1_3 ( .A ( A[3] ) , .B ( carry[3] ) , .CO ( carry[4] ) , 
    .S ( SUM[3] ) ) ;
ah01d0 U1_1_2 ( .A ( A[2] ) , .B ( carry[2] ) , .CO ( carry[3] ) , 
    .S ( SUM[2] ) ) ;
ah01d0 U1_1_1 ( .A ( A[1] ) , .B ( A[0] ) , .CO ( carry[2] ) , .S ( SUM[1] ) ) ;
inv0d0 U1 ( .I ( A[0] ) , .ZN ( SUM[0] ) ) ;
aoim22d1 ctmTdsLR_1_257 ( .A1 ( A[6] ) , .A2 ( carry[6] ) , .B1 ( A[6] ) , 
    .B2 ( carry[6] ) , .Z ( SUM[6] ) ) ;
nd02d0 ctmTdsLR_2_258 ( .A1 ( carry[6] ) , .A2 ( A[6] ) , .ZN ( tmp_net20 ) ) ;
oaim22d1 ctmTdsLR_3_259 ( .A1 ( A[7] ) , .A2 ( tmp_net20 ) , .B1 ( A[7] ) , 
    .B2 ( tmp_net20 ) , .ZN ( SUM[7] ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_12 ( clk_pwm , rst , duty_cycle_in , 
    duty_update_toggle , freeze , active , pwm_out , HFSNET_0 , HFSNET_1 , 
    HFSNET_2 ) ;
input  clk_pwm ;
input  rst ;
input  [7:0] duty_cycle_in ;
input  duty_update_toggle ;
input  freeze ;
input  active ;
output pwm_out ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;

wire [2:0] toggle_sync ;
wire [7:0] duty_sync_reg ;
wire [1:0] freeze_sync ;
wire [7:0] pwm_counter ;
wire [7:0] pwm_duty ;

lanlq1 latch_en_reg ( .D ( clk_en ) , .EN ( clk_pwm ) , .Q ( latch_en ) ) ;
aor22d1 U4 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[1] ) , .B2 ( n69 ) , .Z ( n56 ) ) ;
aor22d1 U5 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[2] ) , .B2 ( n69 ) , .Z ( n55 ) ) ;
aor22d1 U6 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[3] ) , .B2 ( n69 ) , .Z ( n54 ) ) ;
aor22d1 U7 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[4] ) , .B2 ( n69 ) , .Z ( n53 ) ) ;
aor22d1 U8 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[5] ) , .B2 ( n69 ) , .Z ( n52 ) ) ;
aor22d1 U9 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[6] ) , .B2 ( n69 ) , .Z ( n51 ) ) ;
aor22d1 U10 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[7] ) , .B2 ( n69 ) , .Z ( n50 ) ) ;
aor22d1 U12 ( .A1 ( n48 ) , .A2 ( duty_sync_reg[0] ) , .B1 ( pwm_duty[0] ) , 
    .B2 ( n68 ) , .Z ( n65 ) ) ;
aor22d1 U13 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n48 ) , .B1 ( pwm_duty[1] ) , 
    .B2 ( n68 ) , .Z ( n64 ) ) ;
aor22d1 U14 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n48 ) , .B1 ( pwm_duty[2] ) , 
    .B2 ( n68 ) , .Z ( n63 ) ) ;
aor22d1 U15 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n48 ) , .B1 ( pwm_duty[3] ) , 
    .B2 ( n68 ) , .Z ( n62 ) ) ;
aor22d1 U16 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n48 ) , .B1 ( pwm_duty[4] ) , 
    .B2 ( n68 ) , .Z ( n61 ) ) ;
aor22d1 U17 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n48 ) , .B1 ( pwm_duty[5] ) , 
    .B2 ( n68 ) , .Z ( n60 ) ) ;
aor22d1 U18 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n48 ) , .B1 ( pwm_duty[6] ) , 
    .B2 ( n68 ) , .Z ( n59 ) ) ;
aor22d1 U19 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n48 ) , .B1 ( pwm_duty[7] ) , 
    .B2 ( n68 ) , .Z ( n58 ) ) ;
aor22d1 U24 ( .A1 ( duty_sync_reg[0] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[0] ) , .B2 ( n69 ) , .Z ( n57 ) ) ;
an02d0 U3 ( .A1 ( pwm_out_reg ) , .A2 ( clk_en ) , .Z ( pwm_out ) ) ;
an02d1 U27 ( .A1 ( latch_en ) , .A2 ( clk_pwm ) , .Z ( gated_clk_pwm ) ) ;
actuator_pwm_gen_DATA_WIDTH8_12_DW01_inc_0_DW01_inc_12 add_676 ( 
    .A ( pwm_counter ) ,
    .SUM ( { N10 , N9 , N8 , N7 , N6 , N5 , N4 , N3 } ) ) ;
dfcrq1 pwm_out_reg_reg ( .D ( N2 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_out_reg ) ) ;
dfcrq1 \duty_sync_reg_reg[7] ( .D ( n50 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( duty_sync_reg[7] ) ) ;
dfcrq1 \duty_sync_reg_reg[6] ( .D ( n51 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( duty_sync_reg[6] ) ) ;
dfcrq1 \duty_sync_reg_reg[5] ( .D ( n52 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[5] ) ) ;
dfcrq1 \duty_sync_reg_reg[4] ( .D ( n53 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( duty_sync_reg[4] ) ) ;
dfcrq1 \duty_sync_reg_reg[3] ( .D ( n54 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( duty_sync_reg[3] ) ) ;
dfcrq1 \duty_sync_reg_reg[2] ( .D ( n55 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[2] ) ) ;
dfcrq1 \duty_sync_reg_reg[1] ( .D ( n56 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[1] ) ) ;
dfcrq1 \duty_sync_reg_reg[0] ( .D ( n57 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( duty_sync_reg[0] ) ) ;
dfcrq1 \pwm_duty_reg[7] ( .D ( n58 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_duty[7] ) ) ;
dfcrq1 \pwm_duty_reg[6] ( .D ( n59 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_duty[6] ) ) ;
dfcrq1 \pwm_duty_reg[5] ( .D ( n60 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_duty[5] ) ) ;
dfcrq1 \toggle_sync_reg[2] ( .D ( toggle_sync[1] ) , .CP ( clk_pwm ) , 
    .CDN ( rst ) , .Q ( toggle_sync[2] ) ) ;
dfcrq1 \pwm_duty_reg[4] ( .D ( n61 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_duty[4] ) ) ;
dfcrq1 \toggle_sync_reg[1] ( .D ( toggle_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( rst ) , .Q ( toggle_sync[1] ) ) ;
dfcrq1 \pwm_duty_reg[3] ( .D ( n62 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_duty[3] ) ) ;
dfcrq1 \pwm_duty_reg[1] ( .D ( n64 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_duty[1] ) ) ;
dfcrq1 \pwm_duty_reg[2] ( .D ( n63 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_duty[2] ) ) ;
dfcrq1 \pwm_counter_reg[7] ( .D ( N10 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_counter[7] ) ) ;
dfcrq1 \pwm_counter_reg[6] ( .D ( N9 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_counter[6] ) ) ;
dfcrq1 \pwm_counter_reg[5] ( .D ( N8 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[5] ) ) ;
dfcrq1 \pwm_counter_reg[4] ( .D ( N7 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( pwm_counter[4] ) ) ;
dfcrq1 \pwm_duty_reg[0] ( .D ( n65 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_duty[0] ) ) ;
dfcrq1 \pwm_counter_reg[3] ( .D ( N6 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[3] ) ) ;
dfcrq1 \pwm_counter_reg[2] ( .D ( N5 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[2] ) ) ;
dfcrq1 \pwm_counter_reg[1] ( .D ( N4 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[1] ) ) ;
dfcrq1 \pwm_counter_reg[0] ( .D ( N3 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[0] ) ) ;
dfcrn2 \active_sync_reg[1] ( .D ( \active_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .QN ( n49 ) ) ;
dfcrq1 \freeze_sync_reg[1] ( .D ( freeze_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( freeze_sync[1] ) ) ;
dfcrq1 \toggle_sync_reg[0] ( .D ( duty_update_toggle ) , .CP ( clk_pwm ) , 
    .CDN ( rst ) , .Q ( toggle_sync[0] ) ) ;
dfcrq1 \active_sync_reg[0] ( .D ( active ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( \active_sync[0] ) ) ;
dfcrq1 \freeze_sync_reg[0] ( .D ( freeze ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( freeze_sync[0] ) ) ;
inv0d0 U25 ( .I ( n68 ) , .ZN ( n48 ) ) ;
inv0d0 U26 ( .I ( n69 ) , .ZN ( n47 ) ) ;
nr02d0 U28 ( .A1 ( n49 ) , .A2 ( freeze_sync[1] ) , .ZN ( clk_en ) ) ;
inv0d0 U29 ( .I ( pwm_duty[6] ) , .ZN ( n40 ) ) ;
inv0d0 U30 ( .I ( pwm_duty[5] ) , .ZN ( n39 ) ) ;
inv0d0 U31 ( .I ( pwm_duty[2] ) , .ZN ( n36 ) ) ;
inv0d0 U32 ( .I ( pwm_duty[4] ) , .ZN ( n38 ) ) ;
inv0d0 U33 ( .I ( pwm_duty[3] ) , .ZN ( n37 ) ) ;
inv0d0 U34 ( .I ( pwm_counter[6] ) , .ZN ( n42 ) ) ;
nd02d0 U35 ( .A1 ( n67_CDR1 ) , .A2 ( n66_CDR1 ) , .ZN ( n68 ) ) ;
nr04d0 U36 ( .A1 ( pwm_counter[2] ) , .A2 ( pwm_counter[3] ) , 
    .A3 ( pwm_counter[1] ) , .A4 ( pwm_counter[0] ) , .ZN ( n67_CDR1 ) ) ;
nr04d0 U37 ( .A1 ( pwm_counter[5] ) , .A2 ( pwm_counter[7] ) , 
    .A3 ( pwm_counter[4] ) , .A4 ( pwm_counter[6] ) , .ZN ( n66_CDR1 ) ) ;
inv0d0 U38 ( .I ( pwm_counter[2] ) , .ZN ( n46 ) ) ;
inv0d0 U39 ( .I ( pwm_counter[3] ) , .ZN ( n45 ) ) ;
xr02d1 U40 ( .A1 ( toggle_sync[2] ) , .A2 ( toggle_sync[1] ) , .Z ( n69 ) ) ;
inv0d0 U41 ( .I ( pwm_counter[4] ) , .ZN ( n44 ) ) ;
inv0d0 U42 ( .I ( pwm_counter[5] ) , .ZN ( n43 ) ) ;
inv0d0 U43 ( .I ( pwm_duty[7] ) , .ZN ( n41 ) ) ;
nd12d0 U44 ( .A1 ( pwm_counter[0] ) , .A2 ( pwm_duty[0] ) , .ZN ( n28 ) ) ;
aoim21d1 U45 ( .B1 ( n28 ) , .B2 ( pwm_counter[1] ) , .A ( pwm_duty[1] ) , 
    .ZN ( n27 ) ) ;
aoi221d1 U46 ( .B1 ( n36 ) , .B2 ( pwm_counter[2] ) , .C1 ( pwm_counter[1] ) , 
    .C2 ( n28 ) , .A ( n27 ) , .ZN ( n29 ) ) ;
aoi221d1 U47 ( .B1 ( n46 ) , .B2 ( pwm_duty[2] ) , .C1 ( pwm_duty[3] ) , 
    .C2 ( n45 ) , .A ( n29 ) , .ZN ( n30 ) ) ;
aoi221d1 U48 ( .B1 ( n38 ) , .B2 ( pwm_counter[4] ) , .C1 ( pwm_counter[3] ) , 
    .C2 ( n37 ) , .A ( n30 ) , .ZN ( n31 ) ) ;
aoi221d1 U49 ( .B1 ( n44 ) , .B2 ( pwm_duty[4] ) , .C1 ( pwm_duty[5] ) , 
    .C2 ( n43 ) , .A ( n31 ) , .ZN ( n32 ) ) ;
aoi221d1 U50 ( .B1 ( n40 ) , .B2 ( pwm_counter[6] ) , .C1 ( pwm_counter[5] ) , 
    .C2 ( n39 ) , .A ( n32 ) , .ZN ( n34 ) ) ;
nd02d0 U51 ( .A1 ( pwm_counter[7] ) , .A2 ( n41 ) , .ZN ( n33 ) ) ;
aon211d1 U52 ( .C1 ( n42 ) , .C2 ( pwm_duty[6] ) , .B ( n34 ) , .A ( n33 ) , 
    .ZN ( n35 ) ) ;
oai21d1 U53 ( .B1 ( n41 ) , .B2 ( pwm_counter[7] ) , .A ( n35 ) , .ZN ( N2 ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_13_DW01_inc_0_DW01_inc_13 ( A , SUM ) ;
input  [7:0] A ;
output [7:0] SUM ;

wire [6:2] carry ;

ah01d0 U1_1_5 ( .A ( A[5] ) , .B ( carry[5] ) , .CO ( carry[6] ) , 
    .S ( SUM[5] ) ) ;
ah01d0 U1_1_4 ( .A ( A[4] ) , .B ( carry[4] ) , .CO ( carry[5] ) , 
    .S ( SUM[4] ) ) ;
ah01d0 U1_1_3 ( .A ( A[3] ) , .B ( carry[3] ) , .CO ( carry[4] ) , 
    .S ( SUM[3] ) ) ;
ah01d0 U1_1_2 ( .A ( A[2] ) , .B ( carry[2] ) , .CO ( carry[3] ) , 
    .S ( SUM[2] ) ) ;
ah01d0 U1_1_1 ( .A ( A[1] ) , .B ( A[0] ) , .CO ( carry[2] ) , .S ( SUM[1] ) ) ;
inv0d0 U1 ( .I ( A[0] ) , .ZN ( SUM[0] ) ) ;
aoim22d1 ctmTdsLR_1_254 ( .A1 ( A[6] ) , .A2 ( carry[6] ) , .B1 ( A[6] ) , 
    .B2 ( carry[6] ) , .Z ( SUM[6] ) ) ;
nd02d0 ctmTdsLR_2_255 ( .A1 ( carry[6] ) , .A2 ( A[6] ) , .ZN ( tmp_net19 ) ) ;
oaim22d1 ctmTdsLR_3_256 ( .A1 ( A[7] ) , .A2 ( tmp_net19 ) , .B1 ( A[7] ) , 
    .B2 ( tmp_net19 ) , .ZN ( SUM[7] ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_13 ( clk_pwm , rst , duty_cycle_in , 
    duty_update_toggle , freeze , active , pwm_out , HFSNET_0 , HFSNET_1 , 
    HFSNET_2 ) ;
input  clk_pwm ;
input  rst ;
input  [7:0] duty_cycle_in ;
input  duty_update_toggle ;
input  freeze ;
input  active ;
output pwm_out ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;

wire [2:0] toggle_sync ;
wire [7:0] duty_sync_reg ;
wire [1:0] freeze_sync ;
wire [7:0] pwm_counter ;
wire [7:0] pwm_duty ;

lanlq1 latch_en_reg ( .D ( clk_en ) , .EN ( clk_pwm ) , .Q ( latch_en ) ) ;
aor22d1 U4 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[1] ) , .B2 ( n69 ) , .Z ( n56 ) ) ;
aor22d1 U5 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[2] ) , .B2 ( n69 ) , .Z ( n55 ) ) ;
aor22d1 U6 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[3] ) , .B2 ( n69 ) , .Z ( n54 ) ) ;
aor22d1 U7 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[4] ) , .B2 ( n69 ) , .Z ( n53 ) ) ;
aor22d1 U8 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[5] ) , .B2 ( n69 ) , .Z ( n52 ) ) ;
aor22d1 U9 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[6] ) , .B2 ( n69 ) , .Z ( n51 ) ) ;
aor22d1 U10 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[7] ) , .B2 ( n69 ) , .Z ( n50 ) ) ;
aor22d1 U12 ( .A1 ( n48 ) , .A2 ( duty_sync_reg[0] ) , .B1 ( pwm_duty[0] ) , 
    .B2 ( n68 ) , .Z ( n65 ) ) ;
aor22d1 U13 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n48 ) , .B1 ( pwm_duty[1] ) , 
    .B2 ( n68 ) , .Z ( n64 ) ) ;
aor22d1 U14 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n48 ) , .B1 ( pwm_duty[2] ) , 
    .B2 ( n68 ) , .Z ( n63 ) ) ;
aor22d1 U15 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n48 ) , .B1 ( pwm_duty[3] ) , 
    .B2 ( n68 ) , .Z ( n62 ) ) ;
aor22d1 U16 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n48 ) , .B1 ( pwm_duty[4] ) , 
    .B2 ( n68 ) , .Z ( n61 ) ) ;
aor22d1 U17 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n48 ) , .B1 ( pwm_duty[5] ) , 
    .B2 ( n68 ) , .Z ( n60 ) ) ;
aor22d1 U18 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n48 ) , .B1 ( pwm_duty[6] ) , 
    .B2 ( n68 ) , .Z ( n59 ) ) ;
aor22d1 U19 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n48 ) , .B1 ( pwm_duty[7] ) , 
    .B2 ( n68 ) , .Z ( n58 ) ) ;
aor22d1 U24 ( .A1 ( duty_sync_reg[0] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[0] ) , .B2 ( n69 ) , .Z ( n57 ) ) ;
an02d0 U3 ( .A1 ( pwm_out_reg ) , .A2 ( clk_en ) , .Z ( pwm_out ) ) ;
an02d2 U27 ( .A1 ( latch_en ) , .A2 ( clk_pwm ) , .Z ( gated_clk_pwm ) ) ;
actuator_pwm_gen_DATA_WIDTH8_13_DW01_inc_0_DW01_inc_13 add_676 ( 
    .A ( pwm_counter ) ,
    .SUM ( { N10 , N9 , N8 , N7 , N6 , N5 , N4 , N3 } ) ) ;
dfcrq1 pwm_out_reg_reg ( .D ( N2 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_out_reg ) ) ;
dfcrq1 \duty_sync_reg_reg[7] ( .D ( n50 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( duty_sync_reg[7] ) ) ;
dfcrq1 \duty_sync_reg_reg[6] ( .D ( n51 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( duty_sync_reg[6] ) ) ;
dfcrq1 \duty_sync_reg_reg[5] ( .D ( n52 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( duty_sync_reg[5] ) ) ;
dfcrq1 \duty_sync_reg_reg[4] ( .D ( n53 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( duty_sync_reg[4] ) ) ;
dfcrq1 \duty_sync_reg_reg[3] ( .D ( n54 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( duty_sync_reg[3] ) ) ;
dfcrq1 \duty_sync_reg_reg[2] ( .D ( n55 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( duty_sync_reg[2] ) ) ;
dfcrq1 \duty_sync_reg_reg[1] ( .D ( n56 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[1] ) ) ;
dfcrq1 \duty_sync_reg_reg[0] ( .D ( n57 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( duty_sync_reg[0] ) ) ;
dfcrq1 \pwm_duty_reg[7] ( .D ( n58 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[7] ) ) ;
dfcrq1 \pwm_duty_reg[6] ( .D ( n59 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[6] ) ) ;
dfcrq1 \pwm_duty_reg[5] ( .D ( n60 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[5] ) ) ;
dfcrq1 \toggle_sync_reg[2] ( .D ( toggle_sync[1] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( toggle_sync[2] ) ) ;
dfcrq1 \pwm_duty_reg[4] ( .D ( n61 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[4] ) ) ;
dfcrq1 \toggle_sync_reg[1] ( .D ( toggle_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( toggle_sync[1] ) ) ;
dfcrq1 \pwm_duty_reg[3] ( .D ( n62 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[3] ) ) ;
dfcrq1 \pwm_duty_reg[1] ( .D ( n64 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[1] ) ) ;
dfcrq1 \pwm_duty_reg[2] ( .D ( n63 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[2] ) ) ;
dfcrq1 \pwm_counter_reg[7] ( .D ( N10 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[7] ) ) ;
dfcrq1 \pwm_counter_reg[6] ( .D ( N9 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[6] ) ) ;
dfcrq1 \pwm_counter_reg[5] ( .D ( N8 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[5] ) ) ;
dfcrq1 \pwm_counter_reg[4] ( .D ( N7 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[4] ) ) ;
dfcrq1 \pwm_duty_reg[0] ( .D ( n65 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[0] ) ) ;
dfcrq1 \pwm_counter_reg[3] ( .D ( N6 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[3] ) ) ;
dfcrq1 \pwm_counter_reg[2] ( .D ( N5 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[2] ) ) ;
dfcrq1 \pwm_counter_reg[1] ( .D ( N4 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[1] ) ) ;
dfcrq1 \pwm_counter_reg[0] ( .D ( N3 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[0] ) ) ;
dfcrn2 \active_sync_reg[1] ( .D ( \active_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .QN ( n49 ) ) ;
dfcrq1 \freeze_sync_reg[1] ( .D ( freeze_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( freeze_sync[1] ) ) ;
dfcrq1 \toggle_sync_reg[0] ( .D ( duty_update_toggle ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( toggle_sync[0] ) ) ;
dfcrq1 \active_sync_reg[0] ( .D ( active ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( \active_sync[0] ) ) ;
dfcrq1 \freeze_sync_reg[0] ( .D ( freeze ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_2 ) , .Q ( freeze_sync[0] ) ) ;
inv0d0 U25 ( .I ( n68 ) , .ZN ( n48 ) ) ;
inv0d0 U26 ( .I ( n69 ) , .ZN ( n47 ) ) ;
nr02d0 U28 ( .A1 ( n49 ) , .A2 ( freeze_sync[1] ) , .ZN ( clk_en ) ) ;
inv0d0 U29 ( .I ( pwm_duty[6] ) , .ZN ( n40 ) ) ;
inv0d0 U30 ( .I ( pwm_duty[5] ) , .ZN ( n39 ) ) ;
inv0d0 U31 ( .I ( pwm_duty[2] ) , .ZN ( n36 ) ) ;
inv0d0 U32 ( .I ( pwm_duty[4] ) , .ZN ( n38 ) ) ;
inv0d0 U33 ( .I ( pwm_duty[3] ) , .ZN ( n37 ) ) ;
inv0d0 U34 ( .I ( pwm_counter[6] ) , .ZN ( n42 ) ) ;
nd02d0 U35 ( .A1 ( n66_CDR1 ) , .A2 ( n67_CDR1 ) , .ZN ( n68 ) ) ;
nr04d0 U36 ( .A1 ( pwm_counter[2] ) , .A2 ( pwm_counter[1] ) , 
    .A3 ( pwm_counter[3] ) , .A4 ( pwm_counter[0] ) , .ZN ( n67_CDR1 ) ) ;
nr04d0 U37 ( .A1 ( pwm_counter[7] ) , .A2 ( pwm_counter[5] ) , 
    .A3 ( pwm_counter[6] ) , .A4 ( pwm_counter[4] ) , .ZN ( n66_CDR1 ) ) ;
inv0d0 U38 ( .I ( pwm_counter[2] ) , .ZN ( n46 ) ) ;
inv0d0 U39 ( .I ( pwm_counter[3] ) , .ZN ( n45 ) ) ;
xr02d1 U40 ( .A1 ( toggle_sync[2] ) , .A2 ( toggle_sync[1] ) , .Z ( n69 ) ) ;
inv0d0 U41 ( .I ( pwm_counter[4] ) , .ZN ( n44 ) ) ;
inv0d0 U42 ( .I ( pwm_counter[5] ) , .ZN ( n43 ) ) ;
inv0d0 U43 ( .I ( pwm_duty[7] ) , .ZN ( n41 ) ) ;
nd12d0 U44 ( .A1 ( pwm_counter[0] ) , .A2 ( pwm_duty[0] ) , .ZN ( n28 ) ) ;
aoim21d1 U45 ( .B1 ( n28 ) , .B2 ( pwm_counter[1] ) , .A ( pwm_duty[1] ) , 
    .ZN ( n27 ) ) ;
aoi221d1 U46 ( .B1 ( n36 ) , .B2 ( pwm_counter[2] ) , .C1 ( pwm_counter[1] ) , 
    .C2 ( n28 ) , .A ( n27 ) , .ZN ( n29 ) ) ;
aoi221d1 U47 ( .B1 ( n46 ) , .B2 ( pwm_duty[2] ) , .C1 ( pwm_duty[3] ) , 
    .C2 ( n45 ) , .A ( n29 ) , .ZN ( n30 ) ) ;
aoi221d1 U48 ( .B1 ( n38 ) , .B2 ( pwm_counter[4] ) , .C1 ( pwm_counter[3] ) , 
    .C2 ( n37 ) , .A ( n30 ) , .ZN ( n31 ) ) ;
aoi221d1 U49 ( .B1 ( n44 ) , .B2 ( pwm_duty[4] ) , .C1 ( pwm_duty[5] ) , 
    .C2 ( n43 ) , .A ( n31 ) , .ZN ( n32 ) ) ;
aoi221d1 U50 ( .B1 ( n40 ) , .B2 ( pwm_counter[6] ) , .C1 ( pwm_counter[5] ) , 
    .C2 ( n39 ) , .A ( n32 ) , .ZN ( n34 ) ) ;
nd02d0 U51 ( .A1 ( pwm_counter[7] ) , .A2 ( n41 ) , .ZN ( n33 ) ) ;
aon211d1 U52 ( .C1 ( n42 ) , .C2 ( pwm_duty[6] ) , .B ( n34 ) , .A ( n33 ) , 
    .ZN ( n35 ) ) ;
oai21d1 U53 ( .B1 ( n41 ) , .B2 ( pwm_counter[7] ) , .A ( n35 ) , .ZN ( N2 ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_14_DW01_inc_0_DW01_inc_14 ( A , SUM ) ;
input  [7:0] A ;
output [7:0] SUM ;

wire [6:2] carry ;

ah01d0 U1_1_5 ( .A ( A[5] ) , .B ( carry[5] ) , .CO ( carry[6] ) , 
    .S ( SUM[5] ) ) ;
ah01d0 U1_1_4 ( .A ( A[4] ) , .B ( carry[4] ) , .CO ( carry[5] ) , 
    .S ( SUM[4] ) ) ;
ah01d0 U1_1_3 ( .A ( A[3] ) , .B ( carry[3] ) , .CO ( carry[4] ) , 
    .S ( SUM[3] ) ) ;
ah01d0 U1_1_2 ( .A ( A[2] ) , .B ( carry[2] ) , .CO ( carry[3] ) , 
    .S ( SUM[2] ) ) ;
ah01d0 U1_1_1 ( .A ( A[1] ) , .B ( A[0] ) , .CO ( carry[2] ) , .S ( SUM[1] ) ) ;
inv0d0 U1 ( .I ( A[0] ) , .ZN ( SUM[0] ) ) ;
aoim22d1 ctmTdsLR_1_251 ( .A1 ( A[6] ) , .A2 ( carry[6] ) , .B1 ( A[6] ) , 
    .B2 ( carry[6] ) , .Z ( SUM[6] ) ) ;
nd02d0 ctmTdsLR_2_252 ( .A1 ( carry[6] ) , .A2 ( A[6] ) , .ZN ( tmp_net18 ) ) ;
oaim22d1 ctmTdsLR_3_253 ( .A1 ( A[7] ) , .A2 ( tmp_net18 ) , .B1 ( A[7] ) , 
    .B2 ( tmp_net18 ) , .ZN ( SUM[7] ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_14 ( clk_pwm , rst , duty_cycle_in , 
    duty_update_toggle , freeze , active , pwm_out , HFSNET_0 , HFSNET_1 ) ;
input  clk_pwm ;
input  rst ;
input  [7:0] duty_cycle_in ;
input  duty_update_toggle ;
input  freeze ;
input  active ;
output pwm_out ;
input  HFSNET_0 ;
input  HFSNET_1 ;

wire [2:0] toggle_sync ;
wire [7:0] duty_sync_reg ;
wire [1:0] freeze_sync ;
wire [7:0] pwm_counter ;
wire [7:0] pwm_duty ;

lanlq1 latch_en_reg ( .D ( clk_en ) , .EN ( clk_pwm ) , .Q ( latch_en ) ) ;
aor22d1 U4 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[1] ) , .B2 ( n69 ) , .Z ( n56 ) ) ;
aor22d1 U5 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[2] ) , .B2 ( n69 ) , .Z ( n55 ) ) ;
aor22d1 U6 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[3] ) , .B2 ( n69 ) , .Z ( n54 ) ) ;
aor22d1 U7 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[4] ) , .B2 ( n69 ) , .Z ( n53 ) ) ;
aor22d1 U8 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[5] ) , .B2 ( n69 ) , .Z ( n52 ) ) ;
aor22d1 U9 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[6] ) , .B2 ( n69 ) , .Z ( n51 ) ) ;
aor22d1 U10 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[7] ) , .B2 ( n69 ) , .Z ( n50 ) ) ;
aor22d1 U12 ( .A1 ( n48 ) , .A2 ( duty_sync_reg[0] ) , .B1 ( pwm_duty[0] ) , 
    .B2 ( n68 ) , .Z ( n65 ) ) ;
aor22d1 U13 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n48 ) , .B1 ( pwm_duty[1] ) , 
    .B2 ( n68 ) , .Z ( n64 ) ) ;
aor22d1 U14 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n48 ) , .B1 ( pwm_duty[2] ) , 
    .B2 ( n68 ) , .Z ( n63 ) ) ;
aor22d1 U15 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n48 ) , .B1 ( pwm_duty[3] ) , 
    .B2 ( n68 ) , .Z ( n62 ) ) ;
aor22d1 U16 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n48 ) , .B1 ( pwm_duty[4] ) , 
    .B2 ( n68 ) , .Z ( n61 ) ) ;
aor22d1 U17 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n48 ) , .B1 ( pwm_duty[5] ) , 
    .B2 ( n68 ) , .Z ( n60 ) ) ;
aor22d1 U18 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n48 ) , .B1 ( pwm_duty[6] ) , 
    .B2 ( n68 ) , .Z ( n59 ) ) ;
aor22d1 U19 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n48 ) , .B1 ( pwm_duty[7] ) , 
    .B2 ( n68 ) , .Z ( n58 ) ) ;
aor22d1 U24 ( .A1 ( duty_sync_reg[0] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[0] ) , .B2 ( n69 ) , .Z ( n57 ) ) ;
an02d0 U3 ( .A1 ( pwm_out_reg ) , .A2 ( clk_en ) , .Z ( pwm_out ) ) ;
an02d1 U27 ( .A1 ( latch_en ) , .A2 ( clk_pwm ) , .Z ( gated_clk_pwm ) ) ;
actuator_pwm_gen_DATA_WIDTH8_14_DW01_inc_0_DW01_inc_14 add_676 ( 
    .A ( pwm_counter ) ,
    .SUM ( { N10 , N9 , N8 , N7 , N6 , N5 , N4 , N3 } ) ) ;
dfcrq1 pwm_out_reg_reg ( .D ( N2 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_out_reg ) ) ;
dfcrq1 \duty_sync_reg_reg[7] ( .D ( n50 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[7] ) ) ;
dfcrq1 \duty_sync_reg_reg[6] ( .D ( n51 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( duty_sync_reg[6] ) ) ;
dfcrq1 \duty_sync_reg_reg[5] ( .D ( n52 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( duty_sync_reg[5] ) ) ;
dfcrq1 \duty_sync_reg_reg[4] ( .D ( n53 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( duty_sync_reg[4] ) ) ;
dfcrq1 \duty_sync_reg_reg[3] ( .D ( n54 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( duty_sync_reg[3] ) ) ;
dfcrq1 \duty_sync_reg_reg[2] ( .D ( n55 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( duty_sync_reg[2] ) ) ;
dfcrq1 \duty_sync_reg_reg[1] ( .D ( n56 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[1] ) ) ;
dfcrq1 \duty_sync_reg_reg[0] ( .D ( n57 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[0] ) ) ;
dfcrq1 \pwm_duty_reg[7] ( .D ( n58 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[7] ) ) ;
dfcrq1 \pwm_duty_reg[6] ( .D ( n59 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[6] ) ) ;
dfcrq1 \pwm_duty_reg[5] ( .D ( n60 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[5] ) ) ;
dfcrq1 \toggle_sync_reg[2] ( .D ( toggle_sync[1] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( toggle_sync[2] ) ) ;
dfcrq1 \pwm_duty_reg[4] ( .D ( n61 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[4] ) ) ;
dfcrq1 \toggle_sync_reg[1] ( .D ( toggle_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( toggle_sync[1] ) ) ;
dfcrq1 \pwm_duty_reg[3] ( .D ( n62 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_duty[3] ) ) ;
dfcrq1 \pwm_duty_reg[1] ( .D ( n64 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[1] ) ) ;
dfcrq1 \pwm_duty_reg[2] ( .D ( n63 ) , .CP ( gated_clk_pwm ) , .CDN ( rst ) , 
    .Q ( pwm_duty[2] ) ) ;
dfcrq1 \pwm_counter_reg[7] ( .D ( N10 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[7] ) ) ;
dfcrq1 \pwm_counter_reg[6] ( .D ( N9 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[6] ) ) ;
dfcrq1 \pwm_counter_reg[5] ( .D ( N8 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[5] ) ) ;
dfcrq1 \pwm_counter_reg[4] ( .D ( N7 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[4] ) ) ;
dfcrq1 \pwm_duty_reg[0] ( .D ( n65 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[0] ) ) ;
dfcrq1 \pwm_counter_reg[3] ( .D ( N6 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[3] ) ) ;
dfcrq1 \pwm_counter_reg[2] ( .D ( N5 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[2] ) ) ;
dfcrq1 \pwm_counter_reg[1] ( .D ( N4 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( rst ) , .Q ( pwm_counter[1] ) ) ;
dfcrq1 \pwm_counter_reg[0] ( .D ( N3 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( rst ) , .Q ( pwm_counter[0] ) ) ;
dfcrn2 \active_sync_reg[1] ( .D ( \active_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .QN ( n49 ) ) ;
dfcrq1 \freeze_sync_reg[1] ( .D ( freeze_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( freeze_sync[1] ) ) ;
dfcrq1 \toggle_sync_reg[0] ( .D ( duty_update_toggle ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( toggle_sync[0] ) ) ;
dfcrq1 \active_sync_reg[0] ( .D ( active ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( \active_sync[0] ) ) ;
dfcrq1 \freeze_sync_reg[0] ( .D ( freeze ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( freeze_sync[0] ) ) ;
inv0d0 U25 ( .I ( n68 ) , .ZN ( n48 ) ) ;
inv0d0 U26 ( .I ( n69 ) , .ZN ( n47 ) ) ;
nr02d0 U28 ( .A1 ( n49 ) , .A2 ( freeze_sync[1] ) , .ZN ( clk_en ) ) ;
inv0d0 U29 ( .I ( pwm_duty[6] ) , .ZN ( n40 ) ) ;
inv0d0 U30 ( .I ( pwm_duty[5] ) , .ZN ( n39 ) ) ;
inv0d0 U31 ( .I ( pwm_duty[2] ) , .ZN ( n36 ) ) ;
inv0d0 U32 ( .I ( pwm_duty[4] ) , .ZN ( n38 ) ) ;
inv0d0 U33 ( .I ( pwm_duty[3] ) , .ZN ( n37 ) ) ;
inv0d0 U34 ( .I ( pwm_counter[6] ) , .ZN ( n42 ) ) ;
nd02d0 U35 ( .A1 ( n66_CDR1 ) , .A2 ( n67_CDR1 ) , .ZN ( n68 ) ) ;
nr04d0 U36 ( .A1 ( pwm_counter[3] ) , .A2 ( pwm_counter[2] ) , 
    .A3 ( pwm_counter[1] ) , .A4 ( pwm_counter[0] ) , .ZN ( n67_CDR1 ) ) ;
nr04d0 U37 ( .A1 ( pwm_counter[6] ) , .A2 ( pwm_counter[7] ) , 
    .A3 ( pwm_counter[5] ) , .A4 ( pwm_counter[4] ) , .ZN ( n66_CDR1 ) ) ;
inv0d0 U38 ( .I ( pwm_counter[2] ) , .ZN ( n46 ) ) ;
inv0d0 U39 ( .I ( pwm_counter[3] ) , .ZN ( n45 ) ) ;
xr02d1 U40 ( .A1 ( toggle_sync[2] ) , .A2 ( toggle_sync[1] ) , .Z ( n69 ) ) ;
inv0d0 U41 ( .I ( pwm_counter[4] ) , .ZN ( n44 ) ) ;
inv0d0 U42 ( .I ( pwm_counter[5] ) , .ZN ( n43 ) ) ;
inv0d0 U43 ( .I ( pwm_duty[7] ) , .ZN ( n41 ) ) ;
nd12d0 U44 ( .A1 ( pwm_counter[0] ) , .A2 ( pwm_duty[0] ) , .ZN ( n28 ) ) ;
aoim21d1 U45 ( .B1 ( n28 ) , .B2 ( pwm_counter[1] ) , .A ( pwm_duty[1] ) , 
    .ZN ( n27 ) ) ;
aoi221d1 U46 ( .B1 ( n36 ) , .B2 ( pwm_counter[2] ) , .C1 ( pwm_counter[1] ) , 
    .C2 ( n28 ) , .A ( n27 ) , .ZN ( n29 ) ) ;
aoi221d1 U47 ( .B1 ( n46 ) , .B2 ( pwm_duty[2] ) , .C1 ( pwm_duty[3] ) , 
    .C2 ( n45 ) , .A ( n29 ) , .ZN ( n30 ) ) ;
aoi221d1 U48 ( .B1 ( n38 ) , .B2 ( pwm_counter[4] ) , .C1 ( pwm_counter[3] ) , 
    .C2 ( n37 ) , .A ( n30 ) , .ZN ( n31 ) ) ;
aoi221d1 U49 ( .B1 ( n44 ) , .B2 ( pwm_duty[4] ) , .C1 ( pwm_duty[5] ) , 
    .C2 ( n43 ) , .A ( n31 ) , .ZN ( n32 ) ) ;
aoi221d1 U50 ( .B1 ( n40 ) , .B2 ( pwm_counter[6] ) , .C1 ( pwm_counter[5] ) , 
    .C2 ( n39 ) , .A ( n32 ) , .ZN ( n34 ) ) ;
nd02d0 U51 ( .A1 ( pwm_counter[7] ) , .A2 ( n41 ) , .ZN ( n33 ) ) ;
aon211d1 U52 ( .C1 ( n42 ) , .C2 ( pwm_duty[6] ) , .B ( n34 ) , .A ( n33 ) , 
    .ZN ( n35 ) ) ;
oai21d1 U53 ( .B1 ( n41 ) , .B2 ( pwm_counter[7] ) , .A ( n35 ) , .ZN ( N2 ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_15_DW01_inc_0_DW01_inc_15 ( A , SUM ) ;
input  [7:0] A ;
output [7:0] SUM ;

wire [6:2] carry ;

ah01d0 U1_1_5 ( .A ( A[5] ) , .B ( carry[5] ) , .CO ( carry[6] ) , 
    .S ( SUM[5] ) ) ;
ah01d0 U1_1_4 ( .A ( A[4] ) , .B ( carry[4] ) , .CO ( carry[5] ) , 
    .S ( SUM[4] ) ) ;
ah01d0 U1_1_3 ( .A ( A[3] ) , .B ( carry[3] ) , .CO ( carry[4] ) , 
    .S ( SUM[3] ) ) ;
ah01d0 U1_1_2 ( .A ( A[2] ) , .B ( carry[2] ) , .CO ( carry[3] ) , 
    .S ( SUM[2] ) ) ;
ah01d0 U1_1_1 ( .A ( A[1] ) , .B ( A[0] ) , .CO ( carry[2] ) , .S ( SUM[1] ) ) ;
inv0d0 U1 ( .I ( A[0] ) , .ZN ( SUM[0] ) ) ;
aoim22d1 ctmTdsLR_1_248 ( .A1 ( A[6] ) , .A2 ( carry[6] ) , .B1 ( A[6] ) , 
    .B2 ( carry[6] ) , .Z ( SUM[6] ) ) ;
nd02d0 ctmTdsLR_2_249 ( .A1 ( carry[6] ) , .A2 ( A[6] ) , .ZN ( tmp_net17 ) ) ;
oaim22d1 ctmTdsLR_3_250 ( .A1 ( A[7] ) , .A2 ( tmp_net17 ) , .B1 ( A[7] ) , 
    .B2 ( tmp_net17 ) , .ZN ( SUM[7] ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_15 ( clk_pwm , rst , duty_cycle_in , 
    duty_update_toggle , freeze , active , pwm_out , HFSNET_0 , HFSNET_1 ) ;
input  clk_pwm ;
input  rst ;
input  [7:0] duty_cycle_in ;
input  duty_update_toggle ;
input  freeze ;
input  active ;
output pwm_out ;
input  HFSNET_0 ;
input  HFSNET_1 ;

wire [2:0] toggle_sync ;
wire [7:0] duty_sync_reg ;
wire [1:0] freeze_sync ;
wire [7:0] pwm_counter ;
wire [7:0] pwm_duty ;

lanlq1 latch_en_reg ( .D ( clk_en ) , .EN ( clk_pwm ) , .Q ( latch_en ) ) ;
aor22d1 U4 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[1] ) , .B2 ( n69 ) , .Z ( n56 ) ) ;
aor22d1 U5 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[2] ) , .B2 ( n69 ) , .Z ( n55 ) ) ;
aor22d1 U6 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[3] ) , .B2 ( n69 ) , .Z ( n54 ) ) ;
aor22d1 U7 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[4] ) , .B2 ( n69 ) , .Z ( n53 ) ) ;
aor22d1 U8 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[5] ) , .B2 ( n69 ) , .Z ( n52 ) ) ;
aor22d1 U9 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[6] ) , .B2 ( n69 ) , .Z ( n51 ) ) ;
aor22d1 U10 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[7] ) , .B2 ( n69 ) , .Z ( n50 ) ) ;
aor22d1 U12 ( .A1 ( n48 ) , .A2 ( duty_sync_reg[0] ) , .B1 ( pwm_duty[0] ) , 
    .B2 ( n68 ) , .Z ( n65 ) ) ;
aor22d1 U13 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n48 ) , .B1 ( pwm_duty[1] ) , 
    .B2 ( n68 ) , .Z ( n64 ) ) ;
aor22d1 U14 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n48 ) , .B1 ( pwm_duty[2] ) , 
    .B2 ( n68 ) , .Z ( n63 ) ) ;
aor22d1 U15 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n48 ) , .B1 ( pwm_duty[3] ) , 
    .B2 ( n68 ) , .Z ( n62 ) ) ;
aor22d1 U16 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n48 ) , .B1 ( pwm_duty[4] ) , 
    .B2 ( n68 ) , .Z ( n61 ) ) ;
aor22d1 U17 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n48 ) , .B1 ( pwm_duty[5] ) , 
    .B2 ( n68 ) , .Z ( n60 ) ) ;
aor22d1 U18 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n48 ) , .B1 ( pwm_duty[6] ) , 
    .B2 ( n68 ) , .Z ( n59 ) ) ;
aor22d1 U19 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n48 ) , .B1 ( pwm_duty[7] ) , 
    .B2 ( n68 ) , .Z ( n58 ) ) ;
aor22d1 U24 ( .A1 ( duty_sync_reg[0] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[0] ) , .B2 ( n69 ) , .Z ( n57 ) ) ;
an02d0 U3 ( .A1 ( pwm_out_reg ) , .A2 ( clk_en ) , .Z ( pwm_out ) ) ;
an02d1 U27 ( .A1 ( latch_en ) , .A2 ( clk_pwm ) , .Z ( gated_clk_pwm ) ) ;
actuator_pwm_gen_DATA_WIDTH8_15_DW01_inc_0_DW01_inc_15 add_676 ( 
    .A ( pwm_counter ) ,
    .SUM ( { N10 , N9 , N8 , N7 , N6 , N5 , N4 , N3 } ) ) ;
dfcrq1 pwm_out_reg_reg ( .D ( N2 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_out_reg ) ) ;
dfcrq1 \duty_sync_reg_reg[7] ( .D ( n50 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[7] ) ) ;
dfcrq1 \duty_sync_reg_reg[6] ( .D ( n51 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[6] ) ) ;
dfcrq1 \duty_sync_reg_reg[5] ( .D ( n52 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[5] ) ) ;
dfcrq1 \duty_sync_reg_reg[4] ( .D ( n53 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[4] ) ) ;
dfcrq1 \duty_sync_reg_reg[3] ( .D ( n54 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[3] ) ) ;
dfcrq1 \duty_sync_reg_reg[2] ( .D ( n55 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[2] ) ) ;
dfcrq1 \duty_sync_reg_reg[1] ( .D ( n56 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[1] ) ) ;
dfcrq1 \duty_sync_reg_reg[0] ( .D ( n57 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[0] ) ) ;
dfcrq1 \pwm_duty_reg[7] ( .D ( n58 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[7] ) ) ;
dfcrq1 \pwm_duty_reg[6] ( .D ( n59 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[6] ) ) ;
dfcrq1 \pwm_duty_reg[5] ( .D ( n60 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[5] ) ) ;
dfcrq1 \toggle_sync_reg[2] ( .D ( toggle_sync[1] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( toggle_sync[2] ) ) ;
dfcrq1 \pwm_duty_reg[4] ( .D ( n61 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[4] ) ) ;
dfcrq1 \toggle_sync_reg[1] ( .D ( toggle_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( toggle_sync[1] ) ) ;
dfcrq1 \pwm_duty_reg[3] ( .D ( n62 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[3] ) ) ;
dfcrq1 \pwm_duty_reg[1] ( .D ( n64 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[1] ) ) ;
dfcrq1 \pwm_duty_reg[2] ( .D ( n63 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[2] ) ) ;
dfcrq1 \pwm_counter_reg[7] ( .D ( N10 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[7] ) ) ;
dfcrq1 \pwm_counter_reg[6] ( .D ( N9 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[6] ) ) ;
dfcrq1 \pwm_counter_reg[5] ( .D ( N8 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[5] ) ) ;
dfcrq1 \pwm_counter_reg[4] ( .D ( N7 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[4] ) ) ;
dfcrq1 \pwm_duty_reg[0] ( .D ( n65 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_duty[0] ) ) ;
dfcrq1 \pwm_counter_reg[3] ( .D ( N6 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[3] ) ) ;
dfcrq1 \pwm_counter_reg[2] ( .D ( N5 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[2] ) ) ;
dfcrq1 \pwm_counter_reg[1] ( .D ( N4 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[1] ) ) ;
dfcrq1 \pwm_counter_reg[0] ( .D ( N3 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[0] ) ) ;
dfcrn2 \active_sync_reg[1] ( .D ( \active_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .QN ( n49 ) ) ;
dfcrq1 \freeze_sync_reg[1] ( .D ( freeze_sync[0] ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( freeze_sync[1] ) ) ;
dfcrq1 \toggle_sync_reg[0] ( .D ( duty_update_toggle ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( toggle_sync[0] ) ) ;
dfcrq1 \active_sync_reg[0] ( .D ( active ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( \active_sync[0] ) ) ;
dfcrq1 \freeze_sync_reg[0] ( .D ( freeze ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( freeze_sync[0] ) ) ;
inv0d0 U25 ( .I ( n68 ) , .ZN ( n48 ) ) ;
inv0d0 U26 ( .I ( n69 ) , .ZN ( n47 ) ) ;
nr02d0 U28 ( .A1 ( n49 ) , .A2 ( freeze_sync[1] ) , .ZN ( clk_en ) ) ;
inv0d0 U29 ( .I ( pwm_duty[6] ) , .ZN ( n40 ) ) ;
inv0d0 U30 ( .I ( pwm_duty[5] ) , .ZN ( n39 ) ) ;
inv0d0 U31 ( .I ( pwm_duty[2] ) , .ZN ( n36 ) ) ;
inv0d0 U32 ( .I ( pwm_duty[4] ) , .ZN ( n38 ) ) ;
inv0d0 U33 ( .I ( pwm_duty[3] ) , .ZN ( n37 ) ) ;
inv0d0 U34 ( .I ( pwm_counter[6] ) , .ZN ( n42 ) ) ;
nd02d0 U35 ( .A1 ( n66_CDR1 ) , .A2 ( n67_CDR1 ) , .ZN ( n68 ) ) ;
nr04d0 U36 ( .A1 ( pwm_counter[2] ) , .A2 ( pwm_counter[1] ) , 
    .A3 ( pwm_counter[3] ) , .A4 ( pwm_counter[0] ) , .ZN ( n67_CDR1 ) ) ;
nr04d0 U37 ( .A1 ( pwm_counter[4] ) , .A2 ( pwm_counter[5] ) , 
    .A3 ( pwm_counter[6] ) , .A4 ( pwm_counter[7] ) , .ZN ( n66_CDR1 ) ) ;
inv0d0 U38 ( .I ( pwm_counter[2] ) , .ZN ( n46 ) ) ;
inv0d0 U39 ( .I ( pwm_counter[3] ) , .ZN ( n45 ) ) ;
xr02d1 U40 ( .A1 ( toggle_sync[2] ) , .A2 ( toggle_sync[1] ) , .Z ( n69 ) ) ;
inv0d0 U41 ( .I ( pwm_counter[4] ) , .ZN ( n44 ) ) ;
inv0d0 U42 ( .I ( pwm_counter[5] ) , .ZN ( n43 ) ) ;
inv0d0 U43 ( .I ( pwm_duty[7] ) , .ZN ( n41 ) ) ;
nd12d0 U44 ( .A1 ( pwm_counter[0] ) , .A2 ( pwm_duty[0] ) , .ZN ( n28 ) ) ;
aoim21d1 U45 ( .B1 ( n28 ) , .B2 ( pwm_counter[1] ) , .A ( pwm_duty[1] ) , 
    .ZN ( n27 ) ) ;
aoi221d1 U46 ( .B1 ( n36 ) , .B2 ( pwm_counter[2] ) , .C1 ( pwm_counter[1] ) , 
    .C2 ( n28 ) , .A ( n27 ) , .ZN ( n29 ) ) ;
aoi221d1 U47 ( .B1 ( n46 ) , .B2 ( pwm_duty[2] ) , .C1 ( pwm_duty[3] ) , 
    .C2 ( n45 ) , .A ( n29 ) , .ZN ( n30 ) ) ;
aoi221d1 U48 ( .B1 ( n38 ) , .B2 ( pwm_counter[4] ) , .C1 ( pwm_counter[3] ) , 
    .C2 ( n37 ) , .A ( n30 ) , .ZN ( n31 ) ) ;
aoi221d1 U49 ( .B1 ( n44 ) , .B2 ( pwm_duty[4] ) , .C1 ( pwm_duty[5] ) , 
    .C2 ( n43 ) , .A ( n31 ) , .ZN ( n32 ) ) ;
aoi221d1 U50 ( .B1 ( n40 ) , .B2 ( pwm_counter[6] ) , .C1 ( pwm_counter[5] ) , 
    .C2 ( n39 ) , .A ( n32 ) , .ZN ( n34 ) ) ;
nd02d0 U51 ( .A1 ( pwm_counter[7] ) , .A2 ( n41 ) , .ZN ( n33 ) ) ;
aon211d1 U52 ( .C1 ( n42 ) , .C2 ( pwm_duty[6] ) , .B ( n34 ) , .A ( n33 ) , 
    .ZN ( n35 ) ) ;
oai21d1 U53 ( .B1 ( n41 ) , .B2 ( pwm_counter[7] ) , .A ( n35 ) , .ZN ( N2 ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_0_DW01_inc_0_DW01_inc_16 ( A , SUM ) ;
input  [7:0] A ;
output [7:0] SUM ;

wire [6:2] carry ;

ah01d0 U1_1_5 ( .A ( A[5] ) , .B ( carry[5] ) , .CO ( carry[6] ) , 
    .S ( SUM[5] ) ) ;
ah01d0 U1_1_4 ( .A ( A[4] ) , .B ( carry[4] ) , .CO ( carry[5] ) , 
    .S ( SUM[4] ) ) ;
ah01d0 U1_1_3 ( .A ( A[3] ) , .B ( carry[3] ) , .CO ( carry[4] ) , 
    .S ( SUM[3] ) ) ;
ah01d0 U1_1_2 ( .A ( A[2] ) , .B ( carry[2] ) , .CO ( carry[3] ) , 
    .S ( SUM[2] ) ) ;
ah01d0 U1_1_1 ( .A ( A[1] ) , .B ( A[0] ) , .CO ( carry[2] ) , .S ( SUM[1] ) ) ;
inv0d0 U1 ( .I ( A[0] ) , .ZN ( SUM[0] ) ) ;
aoim22d1 ctmTdsLR_1_245 ( .A1 ( A[6] ) , .A2 ( carry[6] ) , .B1 ( A[6] ) , 
    .B2 ( carry[6] ) , .Z ( SUM[6] ) ) ;
nd02d0 ctmTdsLR_2_246 ( .A1 ( carry[6] ) , .A2 ( A[6] ) , .ZN ( tmp_net16 ) ) ;
oaim22d1 ctmTdsLR_3_247 ( .A1 ( A[7] ) , .A2 ( tmp_net16 ) , .B1 ( A[7] ) , 
    .B2 ( tmp_net16 ) , .ZN ( SUM[7] ) ) ;
endmodule


module actuator_pwm_gen_DATA_WIDTH8_0 ( clk_pwm , rst , duty_cycle_in , 
    duty_update_toggle , freeze , active , pwm_out , HFSNET_0 , HFSNET_1 , 
    HFSNET_2 , ZCTSNET_3 ) ;
input  clk_pwm ;
input  rst ;
input  [7:0] duty_cycle_in ;
input  duty_update_toggle ;
input  freeze ;
input  active ;
output pwm_out ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;
input  ZCTSNET_3 ;

wire [2:0] toggle_sync ;
wire [7:0] duty_sync_reg ;
wire [1:0] freeze_sync ;
wire [7:0] pwm_counter ;
wire [7:0] pwm_duty ;

lanlq1 latch_en_reg ( .D ( clk_en ) , .EN ( ZCTSNET_3 ) , .Q ( latch_en ) ) ;
aor22d1 U4 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[1] ) , .B2 ( n2 ) , .Z ( n16 ) ) ;
aor22d1 U5 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[2] ) , .B2 ( n2 ) , .Z ( n17 ) ) ;
aor22d1 U6 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[3] ) , .B2 ( n2 ) , .Z ( n18 ) ) ;
aor22d1 U7 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[4] ) , .B2 ( n2 ) , .Z ( n19 ) ) ;
aor22d1 U8 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[5] ) , .B2 ( n2 ) , .Z ( n20 ) ) ;
aor22d1 U9 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[6] ) , .B2 ( n2 ) , .Z ( n21 ) ) ;
aor22d1 U10 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[7] ) , .B2 ( n2 ) , .Z ( n22 ) ) ;
aor22d1 U12 ( .A1 ( n48 ) , .A2 ( duty_sync_reg[0] ) , .B1 ( pwm_duty[0] ) , 
    .B2 ( n4 ) , .Z ( n7 ) ) ;
aor22d1 U13 ( .A1 ( duty_sync_reg[1] ) , .A2 ( n48 ) , .B1 ( pwm_duty[1] ) , 
    .B2 ( n4 ) , .Z ( n8 ) ) ;
aor22d1 U14 ( .A1 ( duty_sync_reg[2] ) , .A2 ( n48 ) , .B1 ( pwm_duty[2] ) , 
    .B2 ( n4 ) , .Z ( n9 ) ) ;
aor22d1 U15 ( .A1 ( duty_sync_reg[3] ) , .A2 ( n48 ) , .B1 ( pwm_duty[3] ) , 
    .B2 ( n4 ) , .Z ( n10 ) ) ;
aor22d1 U16 ( .A1 ( duty_sync_reg[4] ) , .A2 ( n48 ) , .B1 ( pwm_duty[4] ) , 
    .B2 ( n4 ) , .Z ( n11 ) ) ;
aor22d1 U17 ( .A1 ( duty_sync_reg[5] ) , .A2 ( n48 ) , .B1 ( pwm_duty[5] ) , 
    .B2 ( n4 ) , .Z ( n12 ) ) ;
aor22d1 U18 ( .A1 ( duty_sync_reg[6] ) , .A2 ( n48 ) , .B1 ( pwm_duty[6] ) , 
    .B2 ( n4 ) , .Z ( n13 ) ) ;
aor22d1 U19 ( .A1 ( duty_sync_reg[7] ) , .A2 ( n48 ) , .B1 ( pwm_duty[7] ) , 
    .B2 ( n4 ) , .Z ( n14 ) ) ;
aor22d1 U24 ( .A1 ( duty_sync_reg[0] ) , .A2 ( n47 ) , 
    .B1 ( duty_cycle_in[0] ) , .B2 ( n2 ) , .Z ( n15 ) ) ;
an02d0 U3 ( .A1 ( pwm_out_reg ) , .A2 ( clk_en ) , .Z ( pwm_out ) ) ;
an02d1 U27 ( .A1 ( latch_en ) , .A2 ( ZCTSNET_3 ) , .Z ( gated_clk_pwm ) ) ;
actuator_pwm_gen_DATA_WIDTH8_0_DW01_inc_0_DW01_inc_16 add_676 ( 
    .A ( pwm_counter ) ,
    .SUM ( { N10 , N9 , N8 , N7 , N6 , N5 , N4 , N3 } ) ) ;
dfcrq1 pwm_out_reg_reg ( .D ( N2 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_out_reg ) ) ;
dfcrq1 \duty_sync_reg_reg[7] ( .D ( n22 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[7] ) ) ;
dfcrq1 \duty_sync_reg_reg[6] ( .D ( n21 ) , .CP ( ZCTSNET_3 ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[6] ) ) ;
dfcrq1 \duty_sync_reg_reg[5] ( .D ( n20 ) , .CP ( ZCTSNET_3 ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[5] ) ) ;
dfcrq1 \duty_sync_reg_reg[4] ( .D ( n19 ) , .CP ( ZCTSNET_3 ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[4] ) ) ;
dfcrq1 \duty_sync_reg_reg[3] ( .D ( n18 ) , .CP ( clk_pwm ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[3] ) ) ;
dfcrq1 \duty_sync_reg_reg[2] ( .D ( n17 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[2] ) ) ;
dfcrq1 \duty_sync_reg_reg[1] ( .D ( n16 ) , .CP ( ZCTSNET_3 ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[1] ) ) ;
dfcrq1 \duty_sync_reg_reg[0] ( .D ( n15 ) , .CP ( ZCTSNET_3 ) , .CDN ( rst ) , 
    .Q ( duty_sync_reg[0] ) ) ;
dfcrq1 \pwm_duty_reg[7] ( .D ( n14 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_duty[7] ) ) ;
dfcrq1 \pwm_duty_reg[6] ( .D ( n13 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_duty[6] ) ) ;
dfcrq1 \pwm_duty_reg[5] ( .D ( n12 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_duty[5] ) ) ;
dfcrq1 \toggle_sync_reg[2] ( .D ( toggle_sync[1] ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( rst ) , .Q ( toggle_sync[2] ) ) ;
dfcrq1 \pwm_duty_reg[4] ( .D ( n11 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_duty[4] ) ) ;
dfcrq1 \toggle_sync_reg[1] ( .D ( toggle_sync[0] ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( HFSNET_2 ) , .Q ( toggle_sync[1] ) ) ;
dfcrq1 \pwm_duty_reg[3] ( .D ( n10 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_duty[3] ) ) ;
dfcrq1 \pwm_duty_reg[1] ( .D ( n8 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_duty[1] ) ) ;
dfcrq1 \pwm_duty_reg[2] ( .D ( n9 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_duty[2] ) ) ;
dfcrq1 \pwm_counter_reg[7] ( .D ( N10 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[7] ) ) ;
dfcrq1 \pwm_counter_reg[6] ( .D ( N9 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[6] ) ) ;
dfcrq1 \pwm_counter_reg[5] ( .D ( N8 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[5] ) ) ;
dfcrq1 \pwm_counter_reg[4] ( .D ( N7 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[4] ) ) ;
dfcrq1 \pwm_duty_reg[0] ( .D ( n7 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_duty[0] ) ) ;
dfcrq1 \pwm_counter_reg[3] ( .D ( N6 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[3] ) ) ;
dfcrq1 \pwm_counter_reg[2] ( .D ( N5 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[2] ) ) ;
dfcrq1 \pwm_counter_reg[1] ( .D ( N4 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[1] ) ) ;
dfcrq1 \pwm_counter_reg[0] ( .D ( N3 ) , .CP ( gated_clk_pwm ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[0] ) ) ;
dfcrn2 \active_sync_reg[1] ( .D ( \active_sync[0] ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( HFSNET_1 ) , .QN ( n24 ) ) ;
dfcrq1 \freeze_sync_reg[1] ( .D ( freeze_sync[0] ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( HFSNET_1 ) , .Q ( freeze_sync[1] ) ) ;
dfcrq1 \toggle_sync_reg[0] ( .D ( duty_update_toggle ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( HFSNET_2 ) , .Q ( toggle_sync[0] ) ) ;
dfcrq1 \active_sync_reg[0] ( .D ( active ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( HFSNET_1 ) , .Q ( \active_sync[0] ) ) ;
dfcrq1 \freeze_sync_reg[0] ( .D ( freeze ) , .CP ( ZCTSNET_3 ) , 
    .CDN ( rst ) , .Q ( freeze_sync[0] ) ) ;
inv0d0 U25 ( .I ( n4 ) , .ZN ( n48 ) ) ;
inv0d0 U26 ( .I ( n2 ) , .ZN ( n47 ) ) ;
nr02d0 U28 ( .A1 ( n24 ) , .A2 ( freeze_sync[1] ) , .ZN ( clk_en ) ) ;
inv0d0 U29 ( .I ( pwm_duty[6] ) , .ZN ( n40 ) ) ;
inv0d0 U30 ( .I ( pwm_duty[5] ) , .ZN ( n39 ) ) ;
inv0d0 U31 ( .I ( pwm_duty[2] ) , .ZN ( n36 ) ) ;
inv0d0 U32 ( .I ( pwm_duty[4] ) , .ZN ( n38 ) ) ;
inv0d0 U33 ( .I ( pwm_duty[3] ) , .ZN ( n37 ) ) ;
inv0d0 U34 ( .I ( pwm_counter[6] ) , .ZN ( n42 ) ) ;
nd02d0 U35 ( .A1 ( n5_CDR1 ) , .A2 ( n6_CDR1 ) , .ZN ( n4 ) ) ;
nr04d0 U36 ( .A1 ( pwm_counter[2] ) , .A2 ( pwm_counter[1] ) , 
    .A3 ( pwm_counter[0] ) , .A4 ( pwm_counter[7] ) , .ZN ( n5_CDR1 ) ) ;
nr04d0 U37 ( .A1 ( pwm_counter[5] ) , .A2 ( pwm_counter[6] ) , 
    .A3 ( pwm_counter[4] ) , .A4 ( pwm_counter[3] ) , .ZN ( n6_CDR1 ) ) ;
inv0d0 U38 ( .I ( pwm_counter[2] ) , .ZN ( n46 ) ) ;
inv0d0 U39 ( .I ( pwm_counter[3] ) , .ZN ( n45 ) ) ;
xr02d1 U40 ( .A1 ( toggle_sync[2] ) , .A2 ( toggle_sync[1] ) , .Z ( n2 ) ) ;
inv0d0 U41 ( .I ( pwm_counter[4] ) , .ZN ( n44 ) ) ;
inv0d0 U42 ( .I ( pwm_counter[5] ) , .ZN ( n43 ) ) ;
inv0d0 U43 ( .I ( pwm_duty[7] ) , .ZN ( n41 ) ) ;
nd12d0 U44 ( .A1 ( pwm_counter[0] ) , .A2 ( pwm_duty[0] ) , .ZN ( n28 ) ) ;
aoim21d1 U45 ( .B1 ( n28 ) , .B2 ( pwm_counter[1] ) , .A ( pwm_duty[1] ) , 
    .ZN ( n27 ) ) ;
aoi221d1 U46 ( .B1 ( n36 ) , .B2 ( pwm_counter[2] ) , .C1 ( pwm_counter[1] ) , 
    .C2 ( n28 ) , .A ( n27 ) , .ZN ( n29 ) ) ;
aoi221d1 U47 ( .B1 ( n46 ) , .B2 ( pwm_duty[2] ) , .C1 ( pwm_duty[3] ) , 
    .C2 ( n45 ) , .A ( n29 ) , .ZN ( n30 ) ) ;
aoi221d1 U48 ( .B1 ( n38 ) , .B2 ( pwm_counter[4] ) , .C1 ( pwm_counter[3] ) , 
    .C2 ( n37 ) , .A ( n30 ) , .ZN ( n31 ) ) ;
aoi221d1 U49 ( .B1 ( pwm_duty[5] ) , .B2 ( n43 ) , .C1 ( pwm_duty[4] ) , 
    .C2 ( n44 ) , .A ( n31 ) , .ZN ( n32 ) ) ;
aoi221d1 U50 ( .B1 ( n40 ) , .B2 ( pwm_counter[6] ) , .C1 ( pwm_counter[5] ) , 
    .C2 ( n39 ) , .A ( n32 ) , .ZN ( n34 ) ) ;
nd02d0 U51 ( .A1 ( pwm_counter[7] ) , .A2 ( n41 ) , .ZN ( n33 ) ) ;
aon211d1 U52 ( .C1 ( n42 ) , .C2 ( pwm_duty[6] ) , .B ( n34 ) , .A ( n33 ) , 
    .ZN ( n35 ) ) ;
oai21d1 U53 ( .B1 ( n41 ) , .B2 ( pwm_counter[7] ) , .A ( n35 ) , .ZN ( N2 ) ) ;
endmodule


module reconfigurable_signal_fixed_actuators_256_NUM_ACTUATORS16_DATA_WIDTH8_NUM_LANES16 ( 
    clk , clk_pwm , rst , mode , f_clk , sensor_sel , data_valid , 
    digital_data , freeze , pwm_out , HFSNET_2 , HFSNET_3 , HFSNET_6 , 
    HFSNET_7 , HFSNET_12 , HFSNET_13 , HFSNET_14 , HFSNET_16 , HFSNET_17 , 
    HFSNET_19 , HFSNET_21 ) ;
input  clk ;
input  clk_pwm ;
input  rst ;
input  [1:0] mode ;
input  [15:0] f_clk ;
input  [255:0] sensor_sel ;
input  data_valid ;
input  [127:0] digital_data ;
input  freeze ;
output [15:0] pwm_out ;
input  HFSNET_2 ;
input  HFSNET_3 ;
input  HFSNET_6 ;
input  HFSNET_7 ;
input  HFSNET_12 ;
input  HFSNET_13 ;
input  HFSNET_14 ;
input  HFSNET_16 ;
input  HFSNET_17 ;
input  HFSNET_19 ;
input  HFSNET_21 ;

wire [2:0] bank ;
wire [15:1] actuator_active_mask ;

aon211d1 U3 ( .C1 ( n429 ) , .C2 ( n65 ) , .B ( n74 ) , .A ( n4 ) , 
    .ZN ( n273 ) ) ;
aoi211d1 U6 ( .C1 ( n428 ) , .C2 ( bank[2] ) , .A ( n426 ) , .B ( n7 ) , 
    .ZN ( n5 ) ) ;
oai222d1 U7 ( .A1 ( n9 ) , .A2 ( n10 ) , .B1 ( n7 ) , .B2 ( n11 ) , 
    .C1 ( n429 ) , .C2 ( n73 ) , .ZN ( n274 ) ) ;
oai22d1 U8 ( .A1 ( n429 ) , .A2 ( n67 ) , .B1 ( n14 ) , .B2 ( n9 ) , 
    .ZN ( n275 ) ) ;
aoi21d1 U9 ( .B1 ( n15 ) , .B2 ( mode[0] ) , .A ( n16 ) , .ZN ( n14 ) ) ;
oan211d1 U10 ( .C1 ( bank[2] ) , .C2 ( n426 ) , .B ( n425 ) , .A ( bank[0] ) , 
    .ZN ( n16 ) ) ;
oaim22d1 U13 ( .A1 ( n18 ) , .A2 ( n468 ) , .B1 ( n18 ) , 
    .B2 ( \actuator_duty_cycles[1][1] ) , .ZN ( n278 ) ) ;
oaim22d1 U14 ( .A1 ( n18 ) , .A2 ( n467 ) , .B1 ( n18 ) , 
    .B2 ( \actuator_duty_cycles[1][2] ) , .ZN ( n279 ) ) ;
oaim22d1 U15 ( .A1 ( n18 ) , .A2 ( n466 ) , .B1 ( n18 ) , 
    .B2 ( \actuator_duty_cycles[1][3] ) , .ZN ( n280 ) ) ;
oaim22d1 U16 ( .A1 ( n18 ) , .A2 ( n465 ) , 
    .B1 ( \actuator_duty_cycles[1][4] ) , .B2 ( n18 ) , .ZN ( n281 ) ) ;
oaim22d1 U17 ( .A1 ( n18 ) , .A2 ( n464 ) , 
    .B1 ( \actuator_duty_cycles[1][5] ) , .B2 ( n18 ) , .ZN ( n282 ) ) ;
oaim22d1 U18 ( .A1 ( n18 ) , .A2 ( n463 ) , 
    .B1 ( \actuator_duty_cycles[1][6] ) , .B2 ( n18 ) , .ZN ( n283 ) ) ;
oaim22d1 U19 ( .A1 ( n18 ) , .A2 ( n462 ) , 
    .B1 ( \actuator_duty_cycles[1][7] ) , .B2 ( n18 ) , .ZN ( n284 ) ) ;
oaim22d1 U20 ( .A1 ( n18 ) , .A2 ( n477 ) , 
    .B1 ( \actuator_duty_cycles[0][0] ) , .B2 ( n18 ) , .ZN ( n285 ) ) ;
oaim22d1 U21 ( .A1 ( n18 ) , .A2 ( n476 ) , 
    .B1 ( \actuator_duty_cycles[0][1] ) , .B2 ( n18 ) , .ZN ( n286 ) ) ;
oaim22d1 U22 ( .A1 ( n18 ) , .A2 ( n475 ) , 
    .B1 ( \actuator_duty_cycles[0][2] ) , .B2 ( n18 ) , .ZN ( n287 ) ) ;
oaim22d1 U23 ( .A1 ( n18 ) , .A2 ( n474 ) , 
    .B1 ( \actuator_duty_cycles[0][3] ) , .B2 ( n18 ) , .ZN ( n288 ) ) ;
oaim22d1 U24 ( .A1 ( n18 ) , .A2 ( n473 ) , 
    .B1 ( \actuator_duty_cycles[0][4] ) , .B2 ( n18 ) , .ZN ( n289 ) ) ;
oaim22d1 U25 ( .A1 ( n18 ) , .A2 ( n472 ) , 
    .B1 ( \actuator_duty_cycles[0][5] ) , .B2 ( n18 ) , .ZN ( n290 ) ) ;
oaim22d1 U26 ( .A1 ( n18 ) , .A2 ( n471 ) , 
    .B1 ( \actuator_duty_cycles[0][6] ) , .B2 ( n18 ) , .ZN ( n291 ) ) ;
oaim22d1 U27 ( .A1 ( n18 ) , .A2 ( n470 ) , .B1 ( n18 ) , 
    .B2 ( \actuator_duty_cycles[0][7] ) , .ZN ( n292 ) ) ;
oaim22d1 U28 ( .A1 ( n18 ) , .A2 ( n469 ) , .B1 ( n18 ) , 
    .B2 ( \actuator_duty_cycles[1][0] ) , .ZN ( n293 ) ) ;
oai21d2 U29 ( .B1 ( n35 ) , .B2 ( n15 ) , .A ( n429 ) , .ZN ( n18 ) ) ;
oai222d1 U30 ( .A1 ( n468 ) , .A2 ( n36 ) , .B1 ( n37 ) , .B2 ( n452 ) , 
    .C1 ( n256 ) , .C2 ( n70 ) , .ZN ( n294 ) ) ;
oai222d1 U31 ( .A1 ( n467 ) , .A2 ( n36 ) , .B1 ( n37 ) , .B2 ( n451 ) , 
    .C1 ( n255 ) , .C2 ( n70 ) , .ZN ( n295 ) ) ;
oai222d1 U32 ( .A1 ( n466 ) , .A2 ( n36 ) , .B1 ( n37 ) , .B2 ( n450 ) , 
    .C1 ( n254 ) , .C2 ( n70 ) , .ZN ( n296 ) ) ;
oai222d1 U33 ( .A1 ( n465 ) , .A2 ( n36 ) , .B1 ( n37 ) , .B2 ( n449 ) , 
    .C1 ( n253 ) , .C2 ( n70 ) , .ZN ( n297 ) ) ;
oai222d1 U34 ( .A1 ( n464 ) , .A2 ( n36 ) , .B1 ( n37 ) , .B2 ( n448 ) , 
    .C1 ( n252 ) , .C2 ( n70 ) , .ZN ( n298 ) ) ;
oai222d1 U35 ( .A1 ( n463 ) , .A2 ( n36 ) , .B1 ( n37 ) , .B2 ( n447 ) , 
    .C1 ( n251 ) , .C2 ( n70 ) , .ZN ( n299 ) ) ;
oai222d1 U36 ( .A1 ( n462 ) , .A2 ( n36 ) , .B1 ( n37 ) , .B2 ( n446 ) , 
    .C1 ( n250 ) , .C2 ( n70 ) , .ZN ( n300 ) ) ;
oai222d1 U37 ( .A1 ( n477 ) , .A2 ( n36 ) , .B1 ( n37 ) , .B2 ( n461 ) , 
    .C1 ( n249 ) , .C2 ( n70 ) , .ZN ( n301 ) ) ;
oai222d1 U38 ( .A1 ( n476 ) , .A2 ( n36 ) , .B1 ( n37 ) , .B2 ( n460 ) , 
    .C1 ( n248 ) , .C2 ( n70 ) , .ZN ( n302 ) ) ;
oai222d1 U39 ( .A1 ( n475 ) , .A2 ( n36 ) , .B1 ( n37 ) , .B2 ( n459 ) , 
    .C1 ( n247 ) , .C2 ( n70 ) , .ZN ( n303 ) ) ;
oai222d1 U40 ( .A1 ( n474 ) , .A2 ( n36 ) , .B1 ( n37 ) , .B2 ( n458 ) , 
    .C1 ( n246 ) , .C2 ( n70 ) , .ZN ( n304 ) ) ;
oai222d1 U41 ( .A1 ( n473 ) , .A2 ( n36 ) , .B1 ( n37 ) , .B2 ( n457 ) , 
    .C1 ( n245 ) , .C2 ( n70 ) , .ZN ( n305 ) ) ;
oai222d1 U42 ( .A1 ( n472 ) , .A2 ( n36 ) , .B1 ( n37 ) , .B2 ( n456 ) , 
    .C1 ( n244 ) , .C2 ( n70 ) , .ZN ( n306 ) ) ;
oai222d1 U43 ( .A1 ( n471 ) , .A2 ( n36 ) , .B1 ( n37 ) , .B2 ( n455 ) , 
    .C1 ( n243 ) , .C2 ( n70 ) , .ZN ( n307 ) ) ;
oai222d1 U44 ( .A1 ( n470 ) , .A2 ( n36 ) , .B1 ( n37 ) , .B2 ( n454 ) , 
    .C1 ( n242 ) , .C2 ( n70 ) , .ZN ( n308 ) ) ;
oai222d1 U45 ( .A1 ( n469 ) , .A2 ( n36 ) , .B1 ( n37 ) , .B2 ( n453 ) , 
    .C1 ( n241 ) , .C2 ( n70 ) , .ZN ( n309 ) ) ;
aon211d1 U49 ( .C1 ( n55 ) , .C2 ( n15 ) , .B ( n58 ) , .A ( n429 ) , 
    .ZN ( n57 ) ) ;
oai222d1 U51 ( .A1 ( n468 ) , .A2 ( n61 ) , .B1 ( n62 ) , .B2 ( n436 ) , 
    .C1 ( n272 ) , .C2 ( n64 ) , .ZN ( n310 ) ) ;
oai222d1 U52 ( .A1 ( n467 ) , .A2 ( n61 ) , .B1 ( n62 ) , .B2 ( n435 ) , 
    .C1 ( n271 ) , .C2 ( n64 ) , .ZN ( n311 ) ) ;
oai222d1 U53 ( .A1 ( n466 ) , .A2 ( n61 ) , .B1 ( n62 ) , .B2 ( n434 ) , 
    .C1 ( n270 ) , .C2 ( n64 ) , .ZN ( n312 ) ) ;
oai222d1 U54 ( .A1 ( n465 ) , .A2 ( n61 ) , .B1 ( n62 ) , .B2 ( n433 ) , 
    .C1 ( n269 ) , .C2 ( n64 ) , .ZN ( n313 ) ) ;
oai222d1 U55 ( .A1 ( n464 ) , .A2 ( n61 ) , .B1 ( n62 ) , .B2 ( n432 ) , 
    .C1 ( n268 ) , .C2 ( n64 ) , .ZN ( n314 ) ) ;
oai222d1 U56 ( .A1 ( n463 ) , .A2 ( n61 ) , .B1 ( n62 ) , .B2 ( n431 ) , 
    .C1 ( n267 ) , .C2 ( n64 ) , .ZN ( n315 ) ) ;
oai222d1 U57 ( .A1 ( n462 ) , .A2 ( n61 ) , .B1 ( n62 ) , .B2 ( n430 ) , 
    .C1 ( n266 ) , .C2 ( n64 ) , .ZN ( n316 ) ) ;
oai222d1 U58 ( .A1 ( n61 ) , .A2 ( n477 ) , .B1 ( n62 ) , .B2 ( n445 ) , 
    .C1 ( n64 ) , .C2 ( n265 ) , .ZN ( n317 ) ) ;
oai222d1 U59 ( .A1 ( n476 ) , .A2 ( n61 ) , .B1 ( n62 ) , .B2 ( n444 ) , 
    .C1 ( n264 ) , .C2 ( n64 ) , .ZN ( n318 ) ) ;
oai222d1 U60 ( .A1 ( n475 ) , .A2 ( n61 ) , .B1 ( n62 ) , .B2 ( n443 ) , 
    .C1 ( n263 ) , .C2 ( n64 ) , .ZN ( n319 ) ) ;
oai222d1 U61 ( .A1 ( n474 ) , .A2 ( n61 ) , .B1 ( n62 ) , .B2 ( n442 ) , 
    .C1 ( n262 ) , .C2 ( n64 ) , .ZN ( n320 ) ) ;
oai222d1 U62 ( .A1 ( n473 ) , .A2 ( n61 ) , .B1 ( n62 ) , .B2 ( n441 ) , 
    .C1 ( n261 ) , .C2 ( n64 ) , .ZN ( n321 ) ) ;
oai222d1 U63 ( .A1 ( n472 ) , .A2 ( n61 ) , .B1 ( n62 ) , .B2 ( n440 ) , 
    .C1 ( n260 ) , .C2 ( n64 ) , .ZN ( n322 ) ) ;
oai222d1 U64 ( .A1 ( n471 ) , .A2 ( n61 ) , .B1 ( n62 ) , .B2 ( n439 ) , 
    .C1 ( n259 ) , .C2 ( n64 ) , .ZN ( n323 ) ) ;
oai222d1 U65 ( .A1 ( n470 ) , .A2 ( n61 ) , .B1 ( n62 ) , .B2 ( n438 ) , 
    .C1 ( n258 ) , .C2 ( n64 ) , .ZN ( n324 ) ) ;
oai222d1 U66 ( .A1 ( n469 ) , .A2 ( n61 ) , .B1 ( n62 ) , .B2 ( n437 ) , 
    .C1 ( n257 ) , .C2 ( n64 ) , .ZN ( n325 ) ) ;
oai221d1 U70 ( .B1 ( n83 ) , .B2 ( n452 ) , .C1 ( n84 ) , .C2 ( n468 ) , 
    .A ( n85 ) , .ZN ( n326 ) ) ;
aoi22d1 U71 ( .A1 ( digital_data[57] ) , .A2 ( n86 ) , 
    .B1 ( \actuator_duty_cycles[7][1] ) , .B2 ( n87 ) , .ZN ( n85 ) ) ;
oai221d1 U73 ( .B1 ( n83 ) , .B2 ( n451 ) , .C1 ( n84 ) , .C2 ( n467 ) , 
    .A ( n88 ) , .ZN ( n327 ) ) ;
aoi22d1 U74 ( .A1 ( digital_data[58] ) , .A2 ( n86 ) , 
    .B1 ( \actuator_duty_cycles[7][2] ) , .B2 ( n87 ) , .ZN ( n88 ) ) ;
oai221d1 U76 ( .B1 ( n83 ) , .B2 ( n450 ) , .C1 ( n84 ) , .C2 ( n466 ) , 
    .A ( n89 ) , .ZN ( n328 ) ) ;
aoi22d1 U77 ( .A1 ( digital_data[59] ) , .A2 ( n86 ) , 
    .B1 ( \actuator_duty_cycles[7][3] ) , .B2 ( n87 ) , .ZN ( n89 ) ) ;
oai221d1 U79 ( .B1 ( n83 ) , .B2 ( n449 ) , .C1 ( n84 ) , .C2 ( n465 ) , 
    .A ( n90 ) , .ZN ( n329 ) ) ;
aoi22d1 U80 ( .A1 ( digital_data[60] ) , .A2 ( n86 ) , 
    .B1 ( \actuator_duty_cycles[7][4] ) , .B2 ( n87 ) , .ZN ( n90 ) ) ;
oai221d1 U82 ( .B1 ( n83 ) , .B2 ( n448 ) , .C1 ( n84 ) , .C2 ( n464 ) , 
    .A ( n91 ) , .ZN ( n330 ) ) ;
aoi22d1 U83 ( .A1 ( digital_data[61] ) , .A2 ( n86 ) , 
    .B1 ( \actuator_duty_cycles[7][5] ) , .B2 ( n87 ) , .ZN ( n91 ) ) ;
oai221d1 U85 ( .B1 ( n83 ) , .B2 ( n447 ) , .C1 ( n84 ) , .C2 ( n463 ) , 
    .A ( n92 ) , .ZN ( n331 ) ) ;
aoi22d1 U86 ( .A1 ( digital_data[62] ) , .A2 ( n86 ) , 
    .B1 ( \actuator_duty_cycles[7][6] ) , .B2 ( n87 ) , .ZN ( n92 ) ) ;
oai221d1 U88 ( .B1 ( n83 ) , .B2 ( n446 ) , .C1 ( n84 ) , .C2 ( n462 ) , 
    .A ( n93 ) , .ZN ( n332 ) ) ;
aoi22d1 U89 ( .A1 ( digital_data[63] ) , .A2 ( n86 ) , 
    .B1 ( \actuator_duty_cycles[7][7] ) , .B2 ( n87 ) , .ZN ( n93 ) ) ;
oai221d1 U91 ( .B1 ( n83 ) , .B2 ( n461 ) , .C1 ( n84 ) , .C2 ( n477 ) , 
    .A ( n94 ) , .ZN ( n333 ) ) ;
aoi22d1 U92 ( .A1 ( digital_data[48] ) , .A2 ( n86 ) , 
    .B1 ( \actuator_duty_cycles[6][0] ) , .B2 ( n87 ) , .ZN ( n94 ) ) ;
oai221d1 U94 ( .B1 ( n83 ) , .B2 ( n460 ) , .C1 ( n84 ) , .C2 ( n476 ) , 
    .A ( n95 ) , .ZN ( n334 ) ) ;
aoi22d1 U95 ( .A1 ( digital_data[49] ) , .A2 ( n86 ) , 
    .B1 ( \actuator_duty_cycles[6][1] ) , .B2 ( n87 ) , .ZN ( n95 ) ) ;
oai221d1 U97 ( .B1 ( n83 ) , .B2 ( n459 ) , .C1 ( n84 ) , .C2 ( n475 ) , 
    .A ( n96 ) , .ZN ( n335 ) ) ;
aoi22d1 U98 ( .A1 ( digital_data[50] ) , .A2 ( n86 ) , 
    .B1 ( \actuator_duty_cycles[6][2] ) , .B2 ( n87 ) , .ZN ( n96 ) ) ;
oai221d1 U100 ( .B1 ( n83 ) , .B2 ( n458 ) , .C1 ( n84 ) , .C2 ( n474 ) , 
    .A ( n97 ) , .ZN ( n336 ) ) ;
aoi22d1 U101 ( .A1 ( digital_data[51] ) , .A2 ( n86 ) , 
    .B1 ( \actuator_duty_cycles[6][3] ) , .B2 ( n87 ) , .ZN ( n97 ) ) ;
oai221d1 U103 ( .B1 ( n83 ) , .B2 ( n457 ) , .C1 ( n84 ) , .C2 ( n473 ) , 
    .A ( n98 ) , .ZN ( n337 ) ) ;
aoi22d1 U104 ( .A1 ( digital_data[52] ) , .A2 ( n86 ) , 
    .B1 ( \actuator_duty_cycles[6][4] ) , .B2 ( n87 ) , .ZN ( n98 ) ) ;
oai221d1 U106 ( .B1 ( n83 ) , .B2 ( n456 ) , .C1 ( n84 ) , .C2 ( n472 ) , 
    .A ( n99 ) , .ZN ( n338 ) ) ;
aoi22d1 U107 ( .A1 ( digital_data[53] ) , .A2 ( n86 ) , 
    .B1 ( \actuator_duty_cycles[6][5] ) , .B2 ( n87 ) , .ZN ( n99 ) ) ;
oai221d1 U109 ( .B1 ( n455 ) , .B2 ( n83 ) , .C1 ( n471 ) , .C2 ( n84 ) , 
    .A ( n100 ) , .ZN ( n339 ) ) ;
aoi22d1 U110 ( .A1 ( digital_data[54] ) , .A2 ( n86 ) , 
    .B1 ( \actuator_duty_cycles[6][6] ) , .B2 ( n87 ) , .ZN ( n100 ) ) ;
oai221d1 U112 ( .B1 ( n83 ) , .B2 ( n454 ) , .C1 ( n84 ) , .C2 ( n470 ) , 
    .A ( n101 ) , .ZN ( n340 ) ) ;
aoi22d1 U113 ( .A1 ( digital_data[55] ) , .A2 ( n86 ) , 
    .B1 ( \actuator_duty_cycles[6][7] ) , .B2 ( n87 ) , .ZN ( n101 ) ) ;
oai221d1 U115 ( .B1 ( n83 ) , .B2 ( n453 ) , .C1 ( n84 ) , .C2 ( n469 ) , 
    .A ( n102 ) , .ZN ( n341 ) ) ;
aoi22d1 U116 ( .A1 ( digital_data[56] ) , .A2 ( n86 ) , 
    .B1 ( \actuator_duty_cycles[7][0] ) , .B2 ( n87 ) , .ZN ( n102 ) ) ;
oai221d1 U122 ( .B1 ( n72 ) , .B2 ( n107 ) , .C1 ( n108 ) , .C2 ( n109 ) , 
    .A ( n427 ) , .ZN ( n82 ) ) ;
aor222d1 U124 ( .A1 ( digital_data[73] ) , .A2 ( n110 ) , .B1 ( n111 ) , 
    .B2 ( digital_data[9] ) , .C1 ( \actuator_duty_cycles[9][1] ) , 
    .C2 ( n112 ) , .Z ( n342 ) ) ;
aor222d1 U125 ( .A1 ( digital_data[74] ) , .A2 ( n110 ) , .B1 ( n111 ) , 
    .B2 ( digital_data[10] ) , .C1 ( \actuator_duty_cycles[9][2] ) , 
    .C2 ( n112 ) , .Z ( n343 ) ) ;
aor222d1 U126 ( .A1 ( digital_data[75] ) , .A2 ( n110 ) , .B1 ( n111 ) , 
    .B2 ( digital_data[11] ) , .C1 ( \actuator_duty_cycles[9][3] ) , 
    .C2 ( n112 ) , .Z ( n344 ) ) ;
aor222d1 U127 ( .A1 ( digital_data[76] ) , .A2 ( n110 ) , .B1 ( n111 ) , 
    .B2 ( digital_data[12] ) , .C1 ( \actuator_duty_cycles[9][4] ) , 
    .C2 ( n112 ) , .Z ( n345 ) ) ;
aor222d1 U128 ( .A1 ( digital_data[77] ) , .A2 ( n110 ) , .B1 ( n111 ) , 
    .B2 ( digital_data[13] ) , .C1 ( \actuator_duty_cycles[9][5] ) , 
    .C2 ( n112 ) , .Z ( n346 ) ) ;
aor222d1 U129 ( .A1 ( digital_data[78] ) , .A2 ( n110 ) , .B1 ( n111 ) , 
    .B2 ( digital_data[14] ) , .C1 ( \actuator_duty_cycles[9][6] ) , 
    .C2 ( n112 ) , .Z ( n347 ) ) ;
aor222d1 U130 ( .A1 ( digital_data[79] ) , .A2 ( n110 ) , .B1 ( n111 ) , 
    .B2 ( digital_data[15] ) , .C1 ( \actuator_duty_cycles[9][7] ) , 
    .C2 ( n112 ) , .Z ( n348 ) ) ;
aor222d1 U131 ( .A1 ( digital_data[64] ) , .A2 ( n110 ) , .B1 ( n111 ) , 
    .B2 ( digital_data[0] ) , .C1 ( \actuator_duty_cycles[8][0] ) , 
    .C2 ( n112 ) , .Z ( n349 ) ) ;
aor222d1 U132 ( .A1 ( digital_data[65] ) , .A2 ( n110 ) , .B1 ( n111 ) , 
    .B2 ( digital_data[1] ) , .C1 ( \actuator_duty_cycles[8][1] ) , 
    .C2 ( n112 ) , .Z ( n350 ) ) ;
aor222d1 U133 ( .A1 ( digital_data[66] ) , .A2 ( n110 ) , .B1 ( n111 ) , 
    .B2 ( digital_data[2] ) , .C1 ( \actuator_duty_cycles[8][2] ) , 
    .C2 ( n112 ) , .Z ( n351 ) ) ;
aor222d1 U134 ( .A1 ( digital_data[67] ) , .A2 ( n110 ) , .B1 ( n111 ) , 
    .B2 ( digital_data[3] ) , .C1 ( \actuator_duty_cycles[8][3] ) , 
    .C2 ( n112 ) , .Z ( n352 ) ) ;
aor222d1 U135 ( .A1 ( digital_data[68] ) , .A2 ( n110 ) , .B1 ( n111 ) , 
    .B2 ( digital_data[4] ) , .C1 ( \actuator_duty_cycles[8][4] ) , 
    .C2 ( n112 ) , .Z ( n353 ) ) ;
aor222d1 U136 ( .A1 ( digital_data[69] ) , .A2 ( n110 ) , .B1 ( n111 ) , 
    .B2 ( digital_data[5] ) , .C1 ( \actuator_duty_cycles[8][5] ) , 
    .C2 ( n112 ) , .Z ( n354 ) ) ;
aor222d1 U137 ( .A1 ( digital_data[70] ) , .A2 ( n110 ) , .B1 ( n111 ) , 
    .B2 ( digital_data[6] ) , .C1 ( \actuator_duty_cycles[8][6] ) , 
    .C2 ( n112 ) , .Z ( n355 ) ) ;
aor222d1 U138 ( .A1 ( digital_data[71] ) , .A2 ( n110 ) , .B1 ( n111 ) , 
    .B2 ( digital_data[7] ) , .C1 ( \actuator_duty_cycles[8][7] ) , 
    .C2 ( n112 ) , .Z ( n356 ) ) ;
aor222d1 U139 ( .A1 ( digital_data[72] ) , .A2 ( n110 ) , .B1 ( n111 ) , 
    .B2 ( digital_data[8] ) , .C1 ( \actuator_duty_cycles[9][0] ) , 
    .C2 ( n112 ) , .Z ( n357 ) ) ;
oai211d1 U143 ( .C1 ( n468 ) , .C2 ( n115 ) , .A ( n116 ) , .B ( n117 ) , 
    .ZN ( n358 ) ) ;
aoi22d1 U144 ( .A1 ( n118 ) , .A2 ( digital_data[25] ) , 
    .B1 ( \actuator_duty_cycles[11][1] ) , .B2 ( n119 ) , .ZN ( n117 ) ) ;
oai211d1 U146 ( .C1 ( n467 ) , .C2 ( n115 ) , .A ( n121 ) , .B ( n122 ) , 
    .ZN ( n359 ) ) ;
aoi22d1 U147 ( .A1 ( n118 ) , .A2 ( digital_data[26] ) , 
    .B1 ( \actuator_duty_cycles[11][2] ) , .B2 ( n119 ) , .ZN ( n122 ) ) ;
oai211d1 U149 ( .C1 ( n466 ) , .C2 ( n115 ) , .A ( n123 ) , .B ( n124 ) , 
    .ZN ( n360 ) ) ;
aoi22d1 U150 ( .A1 ( n118 ) , .A2 ( digital_data[27] ) , 
    .B1 ( \actuator_duty_cycles[11][3] ) , .B2 ( n119 ) , .ZN ( n124 ) ) ;
oai211d1 U152 ( .C1 ( n465 ) , .C2 ( n115 ) , .A ( n125 ) , .B ( n126 ) , 
    .ZN ( n361 ) ) ;
aoi22d1 U153 ( .A1 ( n118 ) , .A2 ( digital_data[28] ) , 
    .B1 ( \actuator_duty_cycles[11][4] ) , .B2 ( n119 ) , .ZN ( n126 ) ) ;
oai211d1 U155 ( .C1 ( n464 ) , .C2 ( n115 ) , .A ( n127 ) , .B ( n128 ) , 
    .ZN ( n362 ) ) ;
aoi22d1 U156 ( .A1 ( n118 ) , .A2 ( digital_data[29] ) , 
    .B1 ( \actuator_duty_cycles[11][5] ) , .B2 ( n119 ) , .ZN ( n128 ) ) ;
oai211d1 U158 ( .C1 ( n463 ) , .C2 ( n115 ) , .A ( n129 ) , .B ( n130 ) , 
    .ZN ( n363 ) ) ;
aoi22d1 U159 ( .A1 ( n118 ) , .A2 ( digital_data[30] ) , 
    .B1 ( \actuator_duty_cycles[11][6] ) , .B2 ( n119 ) , .ZN ( n130 ) ) ;
oai211d1 U161 ( .C1 ( n462 ) , .C2 ( n115 ) , .A ( n131 ) , .B ( n132 ) , 
    .ZN ( n364 ) ) ;
aoi22d1 U162 ( .A1 ( n118 ) , .A2 ( digital_data[31] ) , 
    .B1 ( \actuator_duty_cycles[11][7] ) , .B2 ( n119 ) , .ZN ( n132 ) ) ;
oai211d1 U164 ( .C1 ( n477 ) , .C2 ( n115 ) , .A ( n133 ) , .B ( n134 ) , 
    .ZN ( n365 ) ) ;
aoi22d1 U165 ( .A1 ( n118 ) , .A2 ( digital_data[16] ) , 
    .B1 ( \actuator_duty_cycles[10][0] ) , .B2 ( n119 ) , .ZN ( n134 ) ) ;
buffda ZCTSBUF_3276_561 ( .I ( clk ) , .Z ( ZCTSNET_25 ) ) ;
buffda ZCTSBUF_1836_562 ( .I ( clk ) , .Z ( ZCTSNET_26 ) ) ;
oai211d1 U173 ( .C1 ( n474 ) , .C2 ( n115 ) , .A ( n139 ) , .B ( n140 ) , 
    .ZN ( n368 ) ) ;
aoi22d1 U174 ( .A1 ( n118 ) , .A2 ( digital_data[19] ) , 
    .B1 ( \actuator_duty_cycles[10][3] ) , .B2 ( n119 ) , .ZN ( n140 ) ) ;
oai211d1 U176 ( .C1 ( n473 ) , .C2 ( n115 ) , .A ( n141 ) , .B ( n142 ) , 
    .ZN ( n369 ) ) ;
aoi22d1 U177 ( .A1 ( n118 ) , .A2 ( digital_data[20] ) , 
    .B1 ( \actuator_duty_cycles[10][4] ) , .B2 ( n119 ) , .ZN ( n142 ) ) ;
oai211d1 U179 ( .C1 ( n472 ) , .C2 ( n115 ) , .A ( n143 ) , .B ( n144 ) , 
    .ZN ( n370 ) ) ;
aoi22d1 U180 ( .A1 ( n118 ) , .A2 ( digital_data[21] ) , 
    .B1 ( \actuator_duty_cycles[10][5] ) , .B2 ( n119 ) , .ZN ( n144 ) ) ;
oai211d1 U182 ( .C1 ( n471 ) , .C2 ( n115 ) , .A ( n145 ) , .B ( n146 ) , 
    .ZN ( n371 ) ) ;
aoi22d1 U183 ( .A1 ( n118 ) , .A2 ( digital_data[22] ) , 
    .B1 ( \actuator_duty_cycles[10][6] ) , .B2 ( n119 ) , .ZN ( n146 ) ) ;
oai211d1 U185 ( .C1 ( n470 ) , .C2 ( n115 ) , .A ( n147 ) , .B ( n148 ) , 
    .ZN ( n372 ) ) ;
aoi22d1 U186 ( .A1 ( n118 ) , .A2 ( digital_data[23] ) , 
    .B1 ( \actuator_duty_cycles[10][7] ) , .B2 ( n119 ) , .ZN ( n148 ) ) ;
oai211d1 U188 ( .C1 ( n469 ) , .C2 ( n115 ) , .A ( n149 ) , .B ( n150 ) , 
    .ZN ( n373 ) ) ;
aoi22d1 U189 ( .A1 ( n118 ) , .A2 ( digital_data[24] ) , 
    .B1 ( \actuator_duty_cycles[11][0] ) , .B2 ( n119 ) , .ZN ( n150 ) ) ;
oai31d1 U197 ( .B1 ( n424 ) , .B2 ( n153 ) , .B3 ( bank[2] ) , .A ( n155 ) , 
    .ZN ( n114 ) ) ;
aoi222d1 ctmTdsLR_1_237 ( .A1 ( digital_data[82] ) , .A2 ( n120 ) , 
    .B1 ( n118 ) , .B2 ( digital_data[18] ) , 
    .C1 ( \actuator_duty_cycles[10][2] ) , .C2 ( n119 ) , .ZN ( tmp_net13 ) ) ;
oai21d1 ctmTdsLR_2_238 ( .B1 ( n115 ) , .B2 ( n475 ) , .A ( tmp_net13 ) , 
    .ZN ( n367 ) ) ;
buffda ZCTSBUF_4826_563 ( .I ( clk ) , .Z ( ZCTSNET_27 ) ) ;
buffd7 ZCTSBUF_4761_566 ( .I ( clk_pwm ) , .Z ( ZCTSNET_28 ) ) ;
buffd7 ZCTSBUF_2845_567 ( .I ( clk_pwm ) , .Z ( ZCTSNET_29 ) ) ;
buffd7 ZCTSBUF_7558_568 ( .I ( clk_pwm ) , .Z ( ZCTSNET_30 ) ) ;
bufbd4 ZCTSBUF_11473_569 ( .I ( clk_pwm ) , .Z ( ZCTSNET_31 ) ) ;
buffd7 ZCTSBUF_10108_570 ( .I ( clk_pwm ) , .Z ( ZCTSNET_32 ) ) ;
oai21d1 ctmTdsLR_1_889 ( .B1 ( n115 ) , .B2 ( n476 ) , .A ( tmp_net31 ) , 
    .ZN ( n366 ) ) ;
aoi222d1 ctmTdsLR_2_890 ( .A1 ( digital_data[81] ) , .A2 ( n120 ) , 
    .B1 ( n118 ) , .B2 ( digital_data[17] ) , 
    .C1 ( \actuator_duty_cycles[10][1] ) , .C2 ( n119 ) , .ZN ( tmp_net31 ) ) ;
oai211d1 U218 ( .C1 ( n431 ) , .C2 ( n156 ) , .A ( n170 ) , .B ( n171 ) , 
    .ZN ( n379 ) ) ;
aoi22d1 U219 ( .A1 ( n159 ) , .A2 ( digital_data[14] ) , 
    .B1 ( \actuator_duty_cycles[13][6] ) , .B2 ( n160 ) , .ZN ( n171 ) ) ;
oai211d1 U250 ( .C1 ( n439 ) , .C2 ( n156 ) , .A ( n186 ) , .B ( n187 ) , 
    .ZN ( n387 ) ) ;
aoi22d1 U251 ( .A1 ( n159 ) , .A2 ( digital_data[6] ) , 
    .B1 ( \actuator_duty_cycles[12][6] ) , .B2 ( n160 ) , .ZN ( n187 ) ) ;
oai211d1 U258 ( .C1 ( n437 ) , .C2 ( n156 ) , .A ( n190 ) , .B ( n191 ) , 
    .ZN ( n389 ) ) ;
aoi22d1 U259 ( .A1 ( n159 ) , .A2 ( digital_data[8] ) , 
    .B1 ( \actuator_duty_cycles[13][0] ) , .B2 ( n160 ) , .ZN ( n191 ) ) ;
oai211d1 U267 ( .C1 ( n468 ) , .C2 ( n194 ) , .A ( n195 ) , .B ( n196 ) , 
    .ZN ( n390 ) ) ;
aoi22d1 U268 ( .A1 ( n197 ) , .A2 ( digital_data[57] ) , 
    .B1 ( \actuator_duty_cycles[15][1] ) , .B2 ( n63 ) , .ZN ( n196 ) ) ;
aoi22d1 U269 ( .A1 ( digital_data[121] ) , .A2 ( n199 ) , .B1 ( n200 ) , 
    .B2 ( digital_data[25] ) , .ZN ( n195 ) ) ;
oai211d1 U271 ( .C1 ( n467 ) , .C2 ( n194 ) , .A ( n201 ) , .B ( n202 ) , 
    .ZN ( n391 ) ) ;
aoi22d1 U272 ( .A1 ( n197 ) , .A2 ( digital_data[58] ) , 
    .B1 ( \actuator_duty_cycles[15][2] ) , .B2 ( n63 ) , .ZN ( n202 ) ) ;
aoi22d1 U273 ( .A1 ( digital_data[122] ) , .A2 ( n199 ) , .B1 ( n200 ) , 
    .B2 ( digital_data[26] ) , .ZN ( n201 ) ) ;
oai211d1 U275 ( .C1 ( n466 ) , .C2 ( n194 ) , .A ( n203 ) , .B ( n204 ) , 
    .ZN ( n392 ) ) ;
aoi22d1 U276 ( .A1 ( n197 ) , .A2 ( digital_data[59] ) , 
    .B1 ( \actuator_duty_cycles[15][3] ) , .B2 ( n63 ) , .ZN ( n204 ) ) ;
aoi22d1 U277 ( .A1 ( digital_data[123] ) , .A2 ( n199 ) , .B1 ( n200 ) , 
    .B2 ( digital_data[27] ) , .ZN ( n203 ) ) ;
oai211d1 U279 ( .C1 ( n465 ) , .C2 ( n194 ) , .A ( n205 ) , .B ( n206 ) , 
    .ZN ( n393 ) ) ;
aoi22d1 U280 ( .A1 ( n197 ) , .A2 ( digital_data[60] ) , 
    .B1 ( \actuator_duty_cycles[15][4] ) , .B2 ( n63 ) , .ZN ( n206 ) ) ;
aoi22d1 U281 ( .A1 ( digital_data[124] ) , .A2 ( n199 ) , .B1 ( n200 ) , 
    .B2 ( digital_data[28] ) , .ZN ( n205 ) ) ;
oai211d1 U283 ( .C1 ( n464 ) , .C2 ( n194 ) , .A ( n207 ) , .B ( n208 ) , 
    .ZN ( n394 ) ) ;
aoi22d1 U284 ( .A1 ( n197 ) , .A2 ( digital_data[61] ) , 
    .B1 ( \actuator_duty_cycles[15][5] ) , .B2 ( n63 ) , .ZN ( n208 ) ) ;
aoi22d1 U285 ( .A1 ( digital_data[125] ) , .A2 ( n199 ) , .B1 ( n200 ) , 
    .B2 ( digital_data[29] ) , .ZN ( n207 ) ) ;
oai211d1 U287 ( .C1 ( n463 ) , .C2 ( n194 ) , .A ( n209 ) , .B ( n210 ) , 
    .ZN ( n395 ) ) ;
aoi22d1 U288 ( .A1 ( n197 ) , .A2 ( digital_data[62] ) , 
    .B1 ( \actuator_duty_cycles[15][6] ) , .B2 ( n63 ) , .ZN ( n210 ) ) ;
aoi22d1 U289 ( .A1 ( digital_data[126] ) , .A2 ( n199 ) , .B1 ( n200 ) , 
    .B2 ( digital_data[30] ) , .ZN ( n209 ) ) ;
oai211d1 U291 ( .C1 ( n462 ) , .C2 ( n194 ) , .A ( n211 ) , .B ( n212 ) , 
    .ZN ( n396 ) ) ;
aoi22d1 U292 ( .A1 ( n197 ) , .A2 ( digital_data[63] ) , 
    .B1 ( \actuator_duty_cycles[15][7] ) , .B2 ( n63 ) , .ZN ( n212 ) ) ;
aoi22d1 U293 ( .A1 ( digital_data[127] ) , .A2 ( n199 ) , .B1 ( n200 ) , 
    .B2 ( digital_data[31] ) , .ZN ( n211 ) ) ;
oai211d1 U295 ( .C1 ( n477 ) , .C2 ( n194 ) , .A ( n213 ) , .B ( n214 ) , 
    .ZN ( n397 ) ) ;
aoi22d1 U296 ( .A1 ( n197 ) , .A2 ( digital_data[48] ) , 
    .B1 ( \actuator_duty_cycles[14][0] ) , .B2 ( n63 ) , .ZN ( n214 ) ) ;
aoi22d1 U297 ( .A1 ( digital_data[112] ) , .A2 ( n199 ) , .B1 ( n200 ) , 
    .B2 ( digital_data[16] ) , .ZN ( n213 ) ) ;
oai211d1 U299 ( .C1 ( n476 ) , .C2 ( n194 ) , .A ( n215 ) , .B ( n216 ) , 
    .ZN ( n398 ) ) ;
aoi22d1 U300 ( .A1 ( n197 ) , .A2 ( digital_data[49] ) , 
    .B1 ( \actuator_duty_cycles[14][1] ) , .B2 ( n63 ) , .ZN ( n216 ) ) ;
aoi22d1 U301 ( .A1 ( digital_data[113] ) , .A2 ( n199 ) , .B1 ( n200 ) , 
    .B2 ( digital_data[17] ) , .ZN ( n215 ) ) ;
oai211d1 U303 ( .C1 ( n475 ) , .C2 ( n194 ) , .A ( n217 ) , .B ( n218 ) , 
    .ZN ( n399 ) ) ;
aoi22d1 U304 ( .A1 ( n197 ) , .A2 ( digital_data[50] ) , 
    .B1 ( \actuator_duty_cycles[14][2] ) , .B2 ( n63 ) , .ZN ( n218 ) ) ;
aoi22d1 U305 ( .A1 ( digital_data[114] ) , .A2 ( n199 ) , .B1 ( n200 ) , 
    .B2 ( digital_data[18] ) , .ZN ( n217 ) ) ;
oai211d1 U307 ( .C1 ( n474 ) , .C2 ( n194 ) , .A ( n219 ) , .B ( n220 ) , 
    .ZN ( n400 ) ) ;
aoi22d1 U308 ( .A1 ( n197 ) , .A2 ( digital_data[51] ) , 
    .B1 ( \actuator_duty_cycles[14][3] ) , .B2 ( n63 ) , .ZN ( n220 ) ) ;
aoi22d1 U309 ( .A1 ( digital_data[115] ) , .A2 ( n199 ) , .B1 ( n200 ) , 
    .B2 ( digital_data[19] ) , .ZN ( n219 ) ) ;
oai211d1 U311 ( .C1 ( n473 ) , .C2 ( n194 ) , .A ( n221 ) , .B ( n222 ) , 
    .ZN ( n401 ) ) ;
aoi22d1 U312 ( .A1 ( n197 ) , .A2 ( digital_data[52] ) , 
    .B1 ( \actuator_duty_cycles[14][4] ) , .B2 ( n63 ) , .ZN ( n222 ) ) ;
aoi22d1 U313 ( .A1 ( digital_data[116] ) , .A2 ( n199 ) , .B1 ( n200 ) , 
    .B2 ( digital_data[20] ) , .ZN ( n221 ) ) ;
oai211d1 U315 ( .C1 ( n472 ) , .C2 ( n194 ) , .A ( n223 ) , .B ( n224 ) , 
    .ZN ( n402 ) ) ;
aoi22d1 U316 ( .A1 ( n197 ) , .A2 ( digital_data[53] ) , 
    .B1 ( \actuator_duty_cycles[14][5] ) , .B2 ( n63 ) , .ZN ( n224 ) ) ;
aoi22d1 U317 ( .A1 ( digital_data[117] ) , .A2 ( n199 ) , .B1 ( n200 ) , 
    .B2 ( digital_data[21] ) , .ZN ( n223 ) ) ;
oai211d1 U319 ( .C1 ( n471 ) , .C2 ( n194 ) , .A ( n225 ) , .B ( n226 ) , 
    .ZN ( n403 ) ) ;
aoi22d1 U320 ( .A1 ( n197 ) , .A2 ( digital_data[54] ) , 
    .B1 ( \actuator_duty_cycles[14][6] ) , .B2 ( n63 ) , .ZN ( n226 ) ) ;
aoi22d1 U321 ( .A1 ( digital_data[118] ) , .A2 ( n199 ) , .B1 ( n200 ) , 
    .B2 ( digital_data[22] ) , .ZN ( n225 ) ) ;
oai211d1 U323 ( .C1 ( n470 ) , .C2 ( n194 ) , .A ( n227 ) , .B ( n228 ) , 
    .ZN ( n404 ) ) ;
aoi22d1 U324 ( .A1 ( n197 ) , .A2 ( digital_data[55] ) , 
    .B1 ( \actuator_duty_cycles[14][7] ) , .B2 ( n63 ) , .ZN ( n228 ) ) ;
aoi22d1 U325 ( .A1 ( digital_data[119] ) , .A2 ( n199 ) , .B1 ( n200 ) , 
    .B2 ( digital_data[23] ) , .ZN ( n227 ) ) ;
oai211d1 U327 ( .C1 ( n469 ) , .C2 ( n194 ) , .A ( n229 ) , .B ( n230 ) , 
    .ZN ( n405 ) ) ;
aoi22d1 U328 ( .A1 ( n197 ) , .A2 ( digital_data[56] ) , 
    .B1 ( \actuator_duty_cycles[15][0] ) , .B2 ( n63 ) , .ZN ( n230 ) ) ;
aoi22d1 U330 ( .A1 ( digital_data[120] ) , .A2 ( n199 ) , .B1 ( n200 ) , 
    .B2 ( digital_data[24] ) , .ZN ( n229 ) ) ;
aoi21d1 U335 ( .B1 ( n193 ) , .B2 ( n232 ) , .A ( n9 ) , .ZN ( n231 ) ) ;
ora211d1 U337 ( .C1 ( n424 ) , .C2 ( n73 ) , .A ( n155 ) , .B ( n233 ) , 
    .Z ( n193 ) ) ;
oai21d1 U338 ( .B1 ( n35 ) , .B2 ( n72 ) , .A ( n80 ) , .ZN ( n155 ) ) ;
or02d0 U372 ( .A1 ( n113 ) , .A2 ( n234 ) , .Z ( actuator_active_mask[9] ) ) ;
or02d0 U374 ( .A1 ( n235 ) , .A2 ( n69 ) , .Z ( actuator_active_mask[7] ) ) ;
or02d0 U377 ( .A1 ( n81 ) , .A2 ( n235 ) , .Z ( actuator_active_mask[5] ) ) ;
oai21d1 U378 ( .B1 ( n109 ) , .B2 ( n67 ) , .A ( n237 ) , .ZN ( n235 ) ) ;
oai21d1 U390 ( .B1 ( bank[0] ) , .B2 ( n109 ) , .A ( n237 ) , .ZN ( n239 ) ) ;
oai21d1 U391 ( .B1 ( n35 ) , .B2 ( n67 ) , .A ( n80 ) , .ZN ( n237 ) ) ;
or02d0 U396 ( .A1 ( n153 ) , .A2 ( n11 ) , .Z ( n192 ) ) ;
or02d0 U400 ( .A1 ( n152 ) , .A2 ( n234 ) , .Z ( actuator_active_mask[11] ) ) ;
oai21d1 U401 ( .B1 ( n424 ) , .B2 ( n153 ) , .A ( n240 ) , .ZN ( n234 ) ) ;
oai21d1 U402 ( .B1 ( n35 ) , .B2 ( bank[0] ) , .A ( n80 ) , .ZN ( n240 ) ) ;
actuator_pwm_gen_DATA_WIDTH8_0 \PWM_GEN[0].pwm_inst ( 
    .clk_pwm ( ZCTSNET_28 ) , .rst ( HFSNET_8 ) ,
    .duty_cycle_in ( { \actuator_duty_cycles[0][7] , 
        \actuator_duty_cycles[0][6] , \actuator_duty_cycles[0][5] , 
        \actuator_duty_cycles[0][4] , \actuator_duty_cycles[0][3] , 
        \actuator_duty_cycles[0][2] , \actuator_duty_cycles[0][1] , 
        \actuator_duty_cycles[0][0] } ) ,
    .duty_update_toggle ( n33 ) , .freeze ( freeze ) , 
    .active ( actuator_active_mask[1] ) , .pwm_out ( pwm_out[0] ) , 
    .HFSNET_0 ( HFSNET_7 ) , .HFSNET_1 ( HFSNET_13 ) , 
    .HFSNET_2 ( HFSNET_15 ) , .ZCTSNET_3 ( ZCTSNET_29 ) ) ;
actuator_pwm_gen_DATA_WIDTH8_15 \PWM_GEN[1].pwm_inst ( 
    .clk_pwm ( ZCTSNET_28 ) , .rst ( HFSNET_8 ) ,
    .duty_cycle_in ( { \actuator_duty_cycles[1][7] , 
        \actuator_duty_cycles[1][6] , \actuator_duty_cycles[1][5] , 
        \actuator_duty_cycles[1][4] , \actuator_duty_cycles[1][3] , 
        \actuator_duty_cycles[1][2] , \actuator_duty_cycles[1][1] , 
        \actuator_duty_cycles[1][0] } ) ,
    .duty_update_toggle ( n33 ) , .freeze ( freeze ) , 
    .active ( actuator_active_mask[1] ) , .pwm_out ( pwm_out[1] ) , 
    .HFSNET_0 ( HFSNET_7 ) , .HFSNET_1 ( HFSNET_12 ) ) ;
actuator_pwm_gen_DATA_WIDTH8_14 \PWM_GEN[2].pwm_inst ( 
    .clk_pwm ( ZCTSNET_29 ) , .rst ( HFSNET_6 ) ,
    .duty_cycle_in ( { n422 , n421 , n420 , n419 , n418 , n417 , n416 , n415 } ) ,
    .duty_update_toggle ( n33 ) , .freeze ( freeze ) , 
    .active ( actuator_active_mask[3] ) , .pwm_out ( pwm_out[2] ) , 
    .HFSNET_0 ( HFSNET_13 ) , .HFSNET_1 ( HFSNET_15 ) ) ;
actuator_pwm_gen_DATA_WIDTH8_13 \PWM_GEN[3].pwm_inst ( 
    .clk_pwm ( ZCTSNET_29 ) , .rst ( HFSNET_3 ) ,
    .duty_cycle_in ( { n414 , n413 , n412 , n411 , n410 , n409 , n408 , n423 } ) ,
    .duty_update_toggle ( n33 ) , .freeze ( freeze ) , 
    .active ( actuator_active_mask[3] ) , .pwm_out ( pwm_out[3] ) , 
    .HFSNET_0 ( HFSNET_6 ) , .HFSNET_1 ( HFSNET_10 ) , 
    .HFSNET_2 ( HFSNET_15 ) ) ;
actuator_pwm_gen_DATA_WIDTH8_12 \PWM_GEN[4].pwm_inst ( 
    .clk_pwm ( ZCTSNET_28 ) , .rst ( HFSNET_7 ) ,
    .duty_cycle_in ( { n406 , n276 , n238 , n236 , n198 , n154 , n151 , n106 } ) ,
    .duty_update_toggle ( n33 ) , .freeze ( freeze ) , 
    .active ( actuator_active_mask[5] ) , .pwm_out ( pwm_out[4] ) , 
    .HFSNET_0 ( HFSNET_16 ) , .HFSNET_1 ( HFSNET_17 ) , 
    .HFSNET_2 ( HFSNET_20 ) ) ;
actuator_pwm_gen_DATA_WIDTH8_11 \PWM_GEN[5].pwm_inst ( 
    .clk_pwm ( ZCTSNET_31 ) , .rst ( HFSNET_0 ) ,
    .duty_cycle_in ( { n105 , n103 , n79 , n78 , n77 , n76 , n75 , n407 } ) ,
    .duty_update_toggle ( n33 ) , .freeze ( freeze ) , 
    .active ( actuator_active_mask[5] ) , .pwm_out ( pwm_out[5] ) , 
    .HFSNET_0 ( HFSNET_1 ) , .HFSNET_1 ( HFSNET_4 ) , 
    .ZCTSNET_2 ( ZCTSNET_32 ) ) ;
actuator_pwm_gen_DATA_WIDTH8_10 \PWM_GEN[6].pwm_inst ( 
    .clk_pwm ( ZCTSNET_31 ) , .rst ( rst ) ,
    .duty_cycle_in ( { \actuator_duty_cycles[6][7] , 
        \actuator_duty_cycles[6][6] , \actuator_duty_cycles[6][5] , 
        \actuator_duty_cycles[6][4] , \actuator_duty_cycles[6][3] , 
        \actuator_duty_cycles[6][2] , \actuator_duty_cycles[6][1] , 
        \actuator_duty_cycles[6][0] } ) ,
    .duty_update_toggle ( n33 ) , .freeze ( freeze ) , 
    .active ( actuator_active_mask[7] ) , .pwm_out ( pwm_out[6] ) , 
    .HFSNET_0 ( HFSNET_4 ) , .HFSNET_1 ( HFSNET_3 ) , .HFSNET_2 ( HFSNET_6 ) ) ;
actuator_pwm_gen_DATA_WIDTH8_9 \PWM_GEN[7].pwm_inst ( 
    .clk_pwm ( ZCTSNET_31 ) , .rst ( HFSNET_1 ) ,
    .duty_cycle_in ( { \actuator_duty_cycles[7][7] , 
        \actuator_duty_cycles[7][6] , \actuator_duty_cycles[7][5] , 
        \actuator_duty_cycles[7][4] , \actuator_duty_cycles[7][3] , 
        \actuator_duty_cycles[7][2] , \actuator_duty_cycles[7][1] , 
        \actuator_duty_cycles[7][0] } ) ,
    .duty_update_toggle ( n33 ) , .freeze ( freeze ) , 
    .active ( actuator_active_mask[7] ) , .pwm_out ( pwm_out[7] ) , 
    .HFSNET_0 ( rst ) , .HFSNET_1 ( HFSNET_2 ) , .HFSNET_2 ( HFSNET_4 ) , 
    .HFSNET_3 ( HFSNET_3 ) , .ZCTSNET_4 ( ZCTSNET_32 ) ) ;
actuator_pwm_gen_DATA_WIDTH8_8 \PWM_GEN[8].pwm_inst ( 
    .clk_pwm ( ZCTSNET_32 ) , .rst ( HFSNET_0 ) ,
    .duty_cycle_in ( { \actuator_duty_cycles[8][7] , 
        \actuator_duty_cycles[8][6] , \actuator_duty_cycles[8][5] , 
        \actuator_duty_cycles[8][4] , \actuator_duty_cycles[8][3] , 
        \actuator_duty_cycles[8][2] , \actuator_duty_cycles[8][1] , 
        \actuator_duty_cycles[8][0] } ) ,
    .duty_update_toggle ( n33 ) , .freeze ( freeze ) , 
    .active ( actuator_active_mask[9] ) , .pwm_out ( pwm_out[8] ) , 
    .HFSNET_0 ( HFSNET_4 ) ) ;
actuator_pwm_gen_DATA_WIDTH8_7 \PWM_GEN[9].pwm_inst ( 
    .clk_pwm ( ZCTSNET_32 ) , .rst ( HFSNET_4 ) ,
    .duty_cycle_in ( { \actuator_duty_cycles[9][7] , 
        \actuator_duty_cycles[9][6] , \actuator_duty_cycles[9][5] , 
        \actuator_duty_cycles[9][4] , \actuator_duty_cycles[9][3] , 
        \actuator_duty_cycles[9][2] , \actuator_duty_cycles[9][1] , 
        \actuator_duty_cycles[9][0] } ) ,
    .duty_update_toggle ( n33 ) , .freeze ( freeze ) , 
    .active ( actuator_active_mask[9] ) , .pwm_out ( pwm_out[9] ) , 
    .HFSNET_0 ( HFSNET_5 ) , .HFSNET_1 ( HFSNET_10 ) ) ;
actuator_pwm_gen_DATA_WIDTH8_6 \PWM_GEN[10].pwm_inst ( 
    .clk_pwm ( ZCTSNET_30 ) , .rst ( HFSNET_22 ) ,
    .duty_cycle_in ( { \actuator_duty_cycles[10][7] , 
        \actuator_duty_cycles[10][6] , \actuator_duty_cycles[10][5] , 
        \actuator_duty_cycles[10][4] , \actuator_duty_cycles[10][3] , 
        \actuator_duty_cycles[10][2] , \actuator_duty_cycles[10][1] , 
        \actuator_duty_cycles[10][0] } ) ,
    .duty_update_toggle ( n33 ) , .freeze ( freeze ) , 
    .active ( actuator_active_mask[11] ) , .pwm_out ( pwm_out[10] ) , 
    .HFSNET_0 ( HFSNET_24 ) ) ;
actuator_pwm_gen_DATA_WIDTH8_5 \PWM_GEN[11].pwm_inst ( 
    .clk_pwm ( ZCTSNET_28 ) , .rst ( HFSNET_14 ) ,
    .duty_cycle_in ( { \actuator_duty_cycles[11][7] , 
        \actuator_duty_cycles[11][6] , \actuator_duty_cycles[11][5] , 
        \actuator_duty_cycles[11][4] , \actuator_duty_cycles[11][3] , 
        \actuator_duty_cycles[11][2] , \actuator_duty_cycles[11][1] , 
        \actuator_duty_cycles[11][0] } ) ,
    .duty_update_toggle ( n33 ) , .freeze ( freeze ) , 
    .active ( actuator_active_mask[11] ) , .pwm_out ( pwm_out[11] ) , 
    .HFSNET_0 ( HFSNET_18 ) , .HFSNET_1 ( HFSNET_22 ) , 
    .HFSNET_2 ( HFSNET_23 ) , .ZCTSNET_3 ( ZCTSNET_30 ) ) ;
actuator_pwm_gen_DATA_WIDTH8_4 \PWM_GEN[12].pwm_inst ( 
    .clk_pwm ( ZCTSNET_28 ) , .rst ( HFSNET_7 ) ,
    .duty_cycle_in ( { \actuator_duty_cycles[12][7] , 
        \actuator_duty_cycles[12][6] , \actuator_duty_cycles[12][5] , 
        \actuator_duty_cycles[12][4] , \actuator_duty_cycles[12][3] , 
        \actuator_duty_cycles[12][2] , \actuator_duty_cycles[12][1] , 
        \actuator_duty_cycles[12][0] } ) ,
    .duty_update_toggle ( n33 ) , .freeze ( freeze ) , 
    .active ( actuator_active_mask[13] ) , .pwm_out ( pwm_out[12] ) , 
    .HFSNET_0 ( HFSNET_14 ) , .HFSNET_1 ( HFSNET_18 ) , 
    .HFSNET_2 ( HFSNET_20 ) ) ;
actuator_pwm_gen_DATA_WIDTH8_3 \PWM_GEN[13].pwm_inst ( 
    .clk_pwm ( ZCTSNET_29 ) , .rst ( HFSNET_4 ) ,
    .duty_cycle_in ( { \actuator_duty_cycles[13][7] , 
        \actuator_duty_cycles[13][6] , \actuator_duty_cycles[13][5] , 
        \actuator_duty_cycles[13][4] , \actuator_duty_cycles[13][3] , 
        \actuator_duty_cycles[13][2] , \actuator_duty_cycles[13][1] , 
        \actuator_duty_cycles[13][0] } ) ,
    .duty_update_toggle ( n33 ) , .freeze ( freeze ) , 
    .active ( actuator_active_mask[13] ) , .pwm_out ( pwm_out[13] ) , 
    .HFSNET_0 ( HFSNET_3 ) , .HFSNET_1 ( HFSNET_6 ) , 
    .HFSNET_2 ( HFSNET_10 ) , .ZCTSNET_3 ( ZCTSNET_32 ) ) ;
actuator_pwm_gen_DATA_WIDTH8_2 \PWM_GEN[14].pwm_inst ( 
    .clk_pwm ( ZCTSNET_30 ) , .rst ( HFSNET_19 ) ,
    .duty_cycle_in ( { \actuator_duty_cycles[14][7] , 
        \actuator_duty_cycles[14][6] , \actuator_duty_cycles[14][5] , 
        \actuator_duty_cycles[14][4] , \actuator_duty_cycles[14][3] , 
        \actuator_duty_cycles[14][2] , \actuator_duty_cycles[14][1] , 
        \actuator_duty_cycles[14][0] } ) ,
    .duty_update_toggle ( n33 ) , .freeze ( freeze ) , 
    .active ( actuator_active_mask[15] ) , .pwm_out ( pwm_out[14] ) , 
    .HFSNET_0 ( HFSNET_22 ) , .HFSNET_1 ( HFSNET_24 ) , 
    .HFSNET_2 ( HFSNET_21 ) ) ;
actuator_pwm_gen_DATA_WIDTH8_1 \PWM_GEN[15].pwm_inst ( 
    .clk_pwm ( ZCTSNET_30 ) , .rst ( HFSNET_18 ) ,
    .duty_cycle_in ( { \actuator_duty_cycles[15][7] , 
        \actuator_duty_cycles[15][6] , \actuator_duty_cycles[15][5] , 
        \actuator_duty_cycles[15][4] , \actuator_duty_cycles[15][3] , 
        \actuator_duty_cycles[15][2] , \actuator_duty_cycles[15][1] , 
        \actuator_duty_cycles[15][0] } ) ,
    .duty_update_toggle ( n33 ) , .freeze ( freeze ) , 
    .active ( actuator_active_mask[15] ) , .pwm_out ( pwm_out[15] ) , 
    .HFSNET_0 ( HFSNET_19 ) , .HFSNET_1 ( HFSNET_22 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[5][1] ( .D ( n310 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_10 ) , .QN ( n272 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[5][2] ( .D ( n311 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_9 ) , .QN ( n271 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[5][3] ( .D ( n312 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_10 ) , .QN ( n270 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[5][4] ( .D ( n313 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_10 ) , .QN ( n269 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[5][5] ( .D ( n314 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_10 ) , .QN ( n268 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[5][6] ( .D ( n315 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_10 ) , .QN ( n267 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[5][7] ( .D ( n316 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_10 ) , .QN ( n266 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[4][0] ( .D ( n317 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_14 ) , .QN ( n265 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[4][1] ( .D ( n318 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_8 ) , .QN ( n264 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[4][2] ( .D ( n319 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_8 ) , .QN ( n263 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[4][3] ( .D ( n320 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_14 ) , .QN ( n262 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[4][4] ( .D ( n321 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_14 ) , .QN ( n261 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[4][5] ( .D ( n322 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_14 ) , .QN ( n260 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[4][6] ( .D ( n323 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_11 ) , .QN ( n259 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[4][7] ( .D ( n324 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_11 ) , .QN ( n258 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[5][0] ( .D ( n325 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_10 ) , .QN ( n257 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[3][1] ( .D ( n294 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_9 ) , .QN ( n256 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[3][2] ( .D ( n295 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_10 ) , .QN ( n255 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[3][3] ( .D ( n296 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_10 ) , .QN ( n254 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[3][4] ( .D ( n297 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_10 ) , .QN ( n253 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[3][5] ( .D ( n298 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_10 ) , .QN ( n252 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[3][6] ( .D ( n299 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_9 ) , .QN ( n251 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[3][7] ( .D ( n300 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_9 ) , .QN ( n250 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[2][0] ( .D ( n301 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_8 ) , .QN ( n249 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[2][1] ( .D ( n302 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_15 ) , .QN ( n248 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[2][2] ( .D ( n303 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_8 ) , .QN ( n247 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[2][3] ( .D ( n304 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_9 ) , .QN ( n246 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[2][4] ( .D ( n305 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_15 ) , .QN ( n245 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[2][5] ( .D ( n306 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_15 ) , .QN ( n244 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[2][6] ( .D ( n307 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_8 ) , .QN ( n243 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[2][7] ( .D ( n308 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_8 ) , .QN ( n242 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[3][0] ( .D ( n309 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_11 ) , .QN ( n241 ) ) ;
dfcrq1 \bank_reg[1] ( .D ( n273 ) , .CP ( ZCTSNET_26 ) , .CDN ( HFSNET_9 ) , 
    .Q ( bank[1] ) ) ;
dfcrq1 duty_update_toggle_reg ( .D ( n277 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_9 ) , .Q ( duty_update_toggle ) ) ;
dfcrq1 \bank_reg[2] ( .D ( n274 ) , .CP ( ZCTSNET_25 ) , .CDN ( HFSNET_9 ) , 
    .Q ( bank[2] ) ) ;
dfcrq1 \bank_reg[0] ( .D ( n275 ) , .CP ( ZCTSNET_25 ) , .CDN ( HFSNET_9 ) , 
    .Q ( bank[0] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[1][0] ( .D ( n293 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_8 ) , .Q ( \actuator_duty_cycles[1][0] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[0][7] ( .D ( n292 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_8 ) , .Q ( \actuator_duty_cycles[0][7] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[1][3] ( .D ( n280 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_8 ) , .Q ( \actuator_duty_cycles[1][3] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[1][2] ( .D ( n279 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_8 ) , .Q ( \actuator_duty_cycles[1][2] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[1][1] ( .D ( n278 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_14 ) , .Q ( \actuator_duty_cycles[1][1] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[1][7] ( .D ( n284 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_11 ) , .Q ( \actuator_duty_cycles[1][7] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[1][6] ( .D ( n283 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_11 ) , .Q ( \actuator_duty_cycles[1][6] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[1][5] ( .D ( n282 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_8 ) , .Q ( \actuator_duty_cycles[1][5] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[1][4] ( .D ( n281 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_8 ) , .Q ( \actuator_duty_cycles[1][4] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[0][6] ( .D ( n291 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_11 ) , .Q ( \actuator_duty_cycles[0][6] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[0][5] ( .D ( n290 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_8 ) , .Q ( \actuator_duty_cycles[0][5] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[0][4] ( .D ( n289 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_8 ) , .Q ( \actuator_duty_cycles[0][4] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[0][1] ( .D ( n286 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_8 ) , .Q ( \actuator_duty_cycles[0][1] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[0][0] ( .D ( n285 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_8 ) , .Q ( \actuator_duty_cycles[0][0] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[0][3] ( .D ( n288 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_8 ) , .Q ( \actuator_duty_cycles[0][3] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[0][2] ( .D ( n287 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_8 ) , .Q ( \actuator_duty_cycles[0][2] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[15][7] ( .D ( n396 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_11 ) , .Q ( \actuator_duty_cycles[15][7] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[15][6] ( .D ( n395 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_11 ) , .Q ( \actuator_duty_cycles[15][6] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[15][5] ( .D ( n394 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_23 ) , .Q ( \actuator_duty_cycles[15][5] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[15][4] ( .D ( n393 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_23 ) , .Q ( \actuator_duty_cycles[15][4] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[15][3] ( .D ( n392 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_11 ) , .Q ( \actuator_duty_cycles[15][3] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[15][2] ( .D ( n391 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_11 ) , .Q ( \actuator_duty_cycles[15][2] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[15][1] ( .D ( n390 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_23 ) , .Q ( \actuator_duty_cycles[15][1] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[15][0] ( .D ( n405 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_14 ) , .Q ( \actuator_duty_cycles[15][0] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[14][7] ( .D ( n404 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_23 ) , .Q ( \actuator_duty_cycles[14][7] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[14][6] ( .D ( n403 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_11 ) , .Q ( \actuator_duty_cycles[14][6] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[14][5] ( .D ( n402 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_23 ) , .Q ( \actuator_duty_cycles[14][5] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[14][4] ( .D ( n401 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_23 ) , .Q ( \actuator_duty_cycles[14][4] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[14][3] ( .D ( n400 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_11 ) , .Q ( \actuator_duty_cycles[14][3] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[14][2] ( .D ( n399 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_11 ) , .Q ( \actuator_duty_cycles[14][2] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[14][1] ( .D ( n398 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_23 ) , .Q ( \actuator_duty_cycles[14][1] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[14][0] ( .D ( n397 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_23 ) , .Q ( \actuator_duty_cycles[14][0] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[9][7] ( .D ( n348 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_9 ) , .Q ( \actuator_duty_cycles[9][7] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[9][6] ( .D ( n347 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_10 ) , .Q ( \actuator_duty_cycles[9][6] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[9][5] ( .D ( n346 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_9 ) , .Q ( \actuator_duty_cycles[9][5] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[9][4] ( .D ( n345 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_9 ) , .Q ( \actuator_duty_cycles[9][4] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[9][3] ( .D ( n344 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_9 ) , .Q ( \actuator_duty_cycles[9][3] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[9][2] ( .D ( n343 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_5 ) , .Q ( \actuator_duty_cycles[9][2] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[9][1] ( .D ( n342 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_10 ) , .Q ( \actuator_duty_cycles[9][1] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[9][0] ( .D ( n357 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_5 ) , .Q ( \actuator_duty_cycles[9][0] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[8][7] ( .D ( n356 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_5 ) , .Q ( \actuator_duty_cycles[8][7] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[8][6] ( .D ( n355 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_10 ) , .Q ( \actuator_duty_cycles[8][6] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[8][5] ( .D ( n354 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_5 ) , .Q ( \actuator_duty_cycles[8][5] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[8][4] ( .D ( n353 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_5 ) , .Q ( \actuator_duty_cycles[8][4] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[8][3] ( .D ( n352 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_5 ) , .Q ( \actuator_duty_cycles[8][3] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[8][2] ( .D ( n351 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_5 ) , .Q ( \actuator_duty_cycles[8][2] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[8][1] ( .D ( n350 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_5 ) , .Q ( \actuator_duty_cycles[8][1] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[8][0] ( .D ( n349 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_5 ) , .Q ( \actuator_duty_cycles[8][0] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[11][7] ( .D ( n364 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_11 ) , .Q ( \actuator_duty_cycles[11][7] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[11][6] ( .D ( n363 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_11 ) , .Q ( \actuator_duty_cycles[11][6] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[11][5] ( .D ( n362 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_11 ) , .Q ( \actuator_duty_cycles[11][5] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[11][4] ( .D ( n361 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_11 ) , .Q ( \actuator_duty_cycles[11][4] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[11][3] ( .D ( n360 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_11 ) , .Q ( \actuator_duty_cycles[11][3] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[11][2] ( .D ( n359 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_11 ) , .Q ( \actuator_duty_cycles[11][2] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[11][1] ( .D ( n358 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_11 ) , .Q ( \actuator_duty_cycles[11][1] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[11][0] ( .D ( n373 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_11 ) , .Q ( \actuator_duty_cycles[11][0] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[10][7] ( .D ( n372 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_11 ) , .Q ( \actuator_duty_cycles[10][7] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[10][6] ( .D ( n371 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_11 ) , .Q ( \actuator_duty_cycles[10][6] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[10][5] ( .D ( n370 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_11 ) , .Q ( \actuator_duty_cycles[10][5] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[10][4] ( .D ( n369 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_23 ) , .Q ( \actuator_duty_cycles[10][4] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[10][3] ( .D ( n368 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_23 ) , .Q ( \actuator_duty_cycles[10][3] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[10][2] ( .D ( n367 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_11 ) , .Q ( \actuator_duty_cycles[10][2] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[10][1] ( .D ( n366 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_23 ) , .Q ( \actuator_duty_cycles[10][1] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[10][0] ( .D ( n365 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_23 ) , .Q ( \actuator_duty_cycles[10][0] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[7][7] ( .D ( n332 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_9 ) , .Q ( \actuator_duty_cycles[7][7] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[7][6] ( .D ( n331 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_9 ) , .Q ( \actuator_duty_cycles[7][6] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[7][5] ( .D ( n330 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_9 ) , .Q ( \actuator_duty_cycles[7][5] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[7][4] ( .D ( n329 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_10 ) , .Q ( \actuator_duty_cycles[7][4] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[7][3] ( .D ( n328 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_15 ) , .Q ( \actuator_duty_cycles[7][3] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[7][2] ( .D ( n327 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_9 ) , .Q ( \actuator_duty_cycles[7][2] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[7][1] ( .D ( n326 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_9 ) , .Q ( \actuator_duty_cycles[7][1] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[7][0] ( .D ( n341 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_9 ) , .Q ( \actuator_duty_cycles[7][0] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[6][7] ( .D ( n340 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_15 ) , .Q ( \actuator_duty_cycles[6][7] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[6][6] ( .D ( n339 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_11 ) , .Q ( \actuator_duty_cycles[6][6] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[6][5] ( .D ( n338 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_9 ) , .Q ( \actuator_duty_cycles[6][5] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[6][4] ( .D ( n337 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_15 ) , .Q ( \actuator_duty_cycles[6][4] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[6][3] ( .D ( n336 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_8 ) , .Q ( \actuator_duty_cycles[6][3] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[6][2] ( .D ( n335 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_8 ) , .Q ( \actuator_duty_cycles[6][2] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[6][1] ( .D ( n334 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_8 ) , .Q ( \actuator_duty_cycles[6][1] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[6][0] ( .D ( n333 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_8 ) , .Q ( \actuator_duty_cycles[6][0] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[13][7] ( .D ( n380 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_9 ) , .Q ( \actuator_duty_cycles[13][7] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[13][6] ( .D ( n379 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_11 ) , .Q ( \actuator_duty_cycles[13][6] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[13][5] ( .D ( n378 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_9 ) , .Q ( \actuator_duty_cycles[13][5] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[13][4] ( .D ( n377 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_9 ) , .Q ( \actuator_duty_cycles[13][4] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[13][3] ( .D ( n376 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_9 ) , .Q ( \actuator_duty_cycles[13][3] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[13][2] ( .D ( n375 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_9 ) , .Q ( \actuator_duty_cycles[13][2] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[13][1] ( .D ( n374 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_9 ) , .Q ( \actuator_duty_cycles[13][1] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[13][0] ( .D ( n389 ) , .CP ( ZCTSNET_25 ) , 
    .CDN ( HFSNET_9 ) , .Q ( \actuator_duty_cycles[13][0] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[12][7] ( .D ( n388 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_14 ) , .Q ( \actuator_duty_cycles[12][7] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[12][6] ( .D ( n387 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_14 ) , .Q ( \actuator_duty_cycles[12][6] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[12][5] ( .D ( n386 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_14 ) , .Q ( \actuator_duty_cycles[12][5] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[12][4] ( .D ( n385 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_14 ) , .Q ( \actuator_duty_cycles[12][4] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[12][3] ( .D ( n384 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_14 ) , .Q ( \actuator_duty_cycles[12][3] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[12][2] ( .D ( n383 ) , .CP ( ZCTSNET_27 ) , 
    .CDN ( HFSNET_14 ) , .Q ( \actuator_duty_cycles[12][2] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[12][1] ( .D ( n382 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_14 ) , .Q ( \actuator_duty_cycles[12][1] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[12][0] ( .D ( n381 ) , .CP ( ZCTSNET_26 ) , 
    .CDN ( HFSNET_14 ) , .Q ( \actuator_duty_cycles[12][0] ) ) ;
buffd3 HFSBUF_41268_161 ( .I ( HFSNET_3 ) , .Z ( HFSNET_0 ) ) ;
aoi222d1 ctmTdsLR_1_211 ( .A1 ( digital_data[105] ) , .A2 ( n161 ) , 
    .B1 ( n159 ) , .B2 ( digital_data[9] ) , 
    .C1 ( \actuator_duty_cycles[13][1] ) , .C2 ( n160 ) , .ZN ( tmp_net0 ) ) ;
oai21d1 ctmTdsLR_2_212 ( .B1 ( n156 ) , .B2 ( n436 ) , .A ( tmp_net0 ) , 
    .ZN ( n374 ) ) ;
buffd3 HFSBUF_42288_162 ( .I ( HFSNET_3 ) , .Z ( HFSNET_1 ) ) ;
buffd3 HFSBUF_43591_165 ( .I ( HFSNET_3 ) , .Z ( HFSNET_4 ) ) ;
buffd1 HFSBUF_46092_166 ( .I ( HFSNET_3 ) , .Z ( HFSNET_5 ) ) ;
buffd3 HFSBUF_29243_190 ( .I ( HFSNET_14 ) , .Z ( HFSNET_8 ) ) ;
buffd3 HFSBUF_25700_191 ( .I ( HFSNET_14 ) , .Z ( HFSNET_9 ) ) ;
buffd3 HFSBUF_27269_192 ( .I ( HFSNET_14 ) , .Z ( HFSNET_10 ) ) ;
aoi222d1 ctmTdsLR_1_213 ( .A1 ( digital_data[106] ) , .A2 ( n161 ) , 
    .B1 ( n159 ) , .B2 ( digital_data[10] ) , 
    .C1 ( \actuator_duty_cycles[13][2] ) , .C2 ( n160 ) , .ZN ( tmp_net1 ) ) ;
oai21d1 ctmTdsLR_2_214 ( .B1 ( n156 ) , .B2 ( n435 ) , .A ( tmp_net1 ) , 
    .ZN ( n375 ) ) ;
aoi222d1 ctmTdsLR_1_215 ( .A1 ( digital_data[107] ) , .A2 ( n161 ) , 
    .B1 ( n159 ) , .B2 ( digital_data[11] ) , 
    .C1 ( \actuator_duty_cycles[13][3] ) , .C2 ( n160 ) , .ZN ( tmp_net2 ) ) ;
oai21d1 ctmTdsLR_2_216 ( .B1 ( n156 ) , .B2 ( n434 ) , .A ( tmp_net2 ) , 
    .ZN ( n376 ) ) ;
aoi222d1 ctmTdsLR_1_217 ( .A1 ( digital_data[108] ) , .A2 ( n161 ) , 
    .B1 ( n159 ) , .B2 ( digital_data[12] ) , 
    .C1 ( \actuator_duty_cycles[13][4] ) , .C2 ( n160 ) , .ZN ( tmp_net3 ) ) ;
oai21d1 ctmTdsLR_2_218 ( .B1 ( n156 ) , .B2 ( n433 ) , .A ( tmp_net3 ) , 
    .ZN ( n377 ) ) ;
nr02d0 U84 ( .A1 ( n428 ) , .A2 ( n426 ) , .ZN ( n56 ) ) ;
inv0d2 U87 ( .I ( n32 ) , .ZN ( n33 ) ) ;
inv0d0 U90 ( .I ( n104 ) , .ZN ( n424 ) ) ;
aoi222d1 ctmTdsLR_1_219 ( .A1 ( digital_data[109] ) , .A2 ( n161 ) , 
    .B1 ( n159 ) , .B2 ( digital_data[13] ) , 
    .C1 ( \actuator_duty_cycles[13][5] ) , .C2 ( n160 ) , .ZN ( tmp_net4 ) ) ;
oai21d1 ctmTdsLR_2_220 ( .B1 ( n156 ) , .B2 ( n432 ) , .A ( tmp_net4 ) , 
    .ZN ( n378 ) ) ;
aoi222d1 ctmTdsLR_1_221 ( .A1 ( digital_data[111] ) , .A2 ( n161 ) , 
    .B1 ( n159 ) , .B2 ( digital_data[15] ) , 
    .C1 ( \actuator_duty_cycles[13][7] ) , .C2 ( n160 ) , .ZN ( tmp_net5 ) ) ;
buffd3 HFSBUF_30207_193 ( .I ( HFSNET_14 ) , .Z ( HFSNET_11 ) ) ;
inv0d0 U105 ( .I ( bank[1] ) , .ZN ( n74 ) ) ;
oai21d1 ctmTdsLR_2_222 ( .B1 ( n156 ) , .B2 ( n430 ) , .A ( tmp_net5 ) , 
    .ZN ( n380 ) ) ;
inv0d0 U111 ( .I ( duty_update_toggle ) , .ZN ( n32 ) ) ;
inv0d0 U114 ( .I ( n87 ) , .ZN ( n68 ) ) ;
aoi222d1 ctmTdsLR_1_223 ( .A1 ( digital_data[96] ) , .A2 ( n161 ) , 
    .B1 ( n159 ) , .B2 ( digital_data[0] ) , 
    .C1 ( \actuator_duty_cycles[12][0] ) , .C2 ( n160 ) , .ZN ( tmp_net6 ) ) ;
oai21d1 ctmTdsLR_2_224 ( .B1 ( n156 ) , .B2 ( n445 ) , .A ( tmp_net6 ) , 
    .ZN ( n381 ) ) ;
aoi222d1 ctmTdsLR_1_225 ( .A1 ( digital_data[97] ) , .A2 ( n161 ) , 
    .B1 ( n159 ) , .B2 ( digital_data[1] ) , 
    .C1 ( \actuator_duty_cycles[12][1] ) , .C2 ( n160 ) , .ZN ( tmp_net7 ) ) ;
buffd3 HFSBUF_33986_197 ( .I ( HFSNET_14 ) , .Z ( HFSNET_15 ) ) ;
oai21d1 U121 ( .B1 ( n69 ) , .B2 ( n82 ) , .A ( n429 ) , .ZN ( n87 ) ) ;
aoim21d1 U123 ( .B1 ( n55 ) , .B2 ( n56 ) , .A ( n112 ) , .ZN ( n111 ) ) ;
nr02d1 U140 ( .A1 ( n160 ) , .A2 ( n427 ) , .ZN ( n161 ) ) ;
an02d0 U141 ( .A1 ( n66 ) , .A2 ( n55 ) , .Z ( n118 ) ) ;
an02d1 U142 ( .A1 ( n68 ) , .A2 ( n80 ) , .Z ( n86 ) ) ;
inv0d0 U145 ( .I ( n119 ) , .ZN ( n66 ) ) ;
oai21d1 ctmTdsLR_2_226 ( .B1 ( n156 ) , .B2 ( n444 ) , .A ( tmp_net7 ) , 
    .ZN ( n382 ) ) ;
inv0d1 U151 ( .I ( n231 ) , .ZN ( n63 ) ) ;
aoi222d1 ctmTdsLR_1_227 ( .A1 ( digital_data[98] ) , .A2 ( n161 ) , 
    .B1 ( n159 ) , .B2 ( digital_data[2] ) , 
    .C1 ( \actuator_duty_cycles[12][2] ) , .C2 ( n160 ) , .ZN ( tmp_net8 ) ) ;
nr02d1 U157 ( .A1 ( n119 ) , .A2 ( n427 ) , .ZN ( n120 ) ) ;
oai21d1 ctmTdsLR_2_228 ( .B1 ( n156 ) , .B2 ( n443 ) , .A ( tmp_net8 ) , 
    .ZN ( n383 ) ) ;
nd02d0 U163 ( .A1 ( n231 ) , .A2 ( n56 ) , .ZN ( n194 ) ) ;
aoi222d1 ctmTdsLR_1_229 ( .A1 ( digital_data[99] ) , .A2 ( n161 ) , 
    .B1 ( n159 ) , .B2 ( digital_data[3] ) , 
    .C1 ( \actuator_duty_cycles[12][3] ) , .C2 ( n160 ) , .ZN ( tmp_net9 ) ) ;
nd02d0 U169 ( .A1 ( n66 ) , .A2 ( n56 ) , .ZN ( n115 ) ) ;
nr02d0 U172 ( .A1 ( n63 ) , .A2 ( n424 ) , .ZN ( n200 ) ) ;
nd02d0 U175 ( .A1 ( n68 ) , .A2 ( n56 ) , .ZN ( n84 ) ) ;
nr02d1 U178 ( .A1 ( n63 ) , .A2 ( n427 ) , .ZN ( n199 ) ) ;
nd02d0 U181 ( .A1 ( n70 ) , .A2 ( n56 ) , .ZN ( n36 ) ) ;
nd02d1 U184 ( .A1 ( n64 ) , .A2 ( n80 ) , .ZN ( n62 ) ) ;
nr02d1 U187 ( .A1 ( n427 ) , .A2 ( n112 ) , .ZN ( n110 ) ) ;
buffd3 HFSBUF_84408_202 ( .I ( HFSNET_21 ) , .Z ( HFSNET_18 ) ) ;
buffd3 HFSBUF_86104_204 ( .I ( HFSNET_21 ) , .Z ( HFSNET_20 ) ) ;
buffd3 HFSBUF_82007_206 ( .I ( HFSNET_21 ) , .Z ( HFSNET_22 ) ) ;
buffd1 HFSBUF_80970_207 ( .I ( HFSNET_21 ) , .Z ( HFSNET_23 ) ) ;
buffd3 HFSBUF_83320_208 ( .I ( HFSNET_21 ) , .Z ( HFSNET_24 ) ) ;
oaim21d1 U195 ( .B1 ( n192 ) , .B2 ( n193 ) , .A ( n429 ) , .ZN ( n160 ) ) ;
inv0d0 U200 ( .I ( n56 ) , .ZN ( n425 ) ) ;
oai21d1 ctmTdsLR_2_230 ( .B1 ( n156 ) , .B2 ( n442 ) , .A ( tmp_net9 ) , 
    .ZN ( n384 ) ) ;
aoi222d1 ctmTdsLR_1_231 ( .A1 ( digital_data[100] ) , .A2 ( n161 ) , 
    .B1 ( n159 ) , .B2 ( digital_data[4] ) , 
    .C1 ( \actuator_duty_cycles[12][4] ) , .C2 ( n160 ) , .ZN ( tmp_net10 ) ) ;
inv0d1 U205 ( .I ( n57 ) , .ZN ( n70 ) ) ;
nd02d0 U208 ( .A1 ( n59 ) , .A2 ( n427 ) , .ZN ( n58 ) ) ;
oai21d1 U209 ( .B1 ( n152 ) , .B2 ( n114 ) , .A ( n429 ) , .ZN ( n119 ) ) ;
oai21d1 U212 ( .B1 ( n113 ) , .B2 ( n114 ) , .A ( n429 ) , .ZN ( n112 ) ) ;
nr02d0 U213 ( .A1 ( n74 ) , .A2 ( n67 ) , .ZN ( n7 ) ) ;
nr02d0 U216 ( .A1 ( n56 ) , .A2 ( n35 ) , .ZN ( n55 ) ) ;
nd02d1 U217 ( .A1 ( n427 ) , .A2 ( n107 ) , .ZN ( n80 ) ) ;
inv0d0 U220 ( .I ( n35 ) , .ZN ( n427 ) ) ;
nd03d0 U221 ( .A1 ( n233 ) , .A2 ( n192 ) , .A3 ( n240 ) , 
    .ZN ( actuator_active_mask[13] ) ) ;
nd03d0 U224 ( .A1 ( n233 ) , .A2 ( n232 ) , .A3 ( n240 ) , 
    .ZN ( actuator_active_mask[15] ) ) ;
nd02d1 U225 ( .A1 ( n7 ) , .A2 ( n104 ) , .ZN ( n233 ) ) ;
nr02d1 U228 ( .A1 ( n160 ) , .A2 ( n426 ) , .ZN ( n159 ) ) ;
nd02d1 U229 ( .A1 ( n104 ) , .A2 ( n74 ) , .ZN ( n109 ) ) ;
inv0d0 U232 ( .I ( n9 ) , .ZN ( n429 ) ) ;
nd03d1 U233 ( .A1 ( n56 ) , .A2 ( n74 ) , .A3 ( n71 ) , .ZN ( n59 ) ) ;
oai21d1 ctmTdsLR_2_232 ( .B1 ( n156 ) , .B2 ( n441 ) , .A ( tmp_net10 ) , 
    .ZN ( n385 ) ) ;
nd02d0 U237 ( .A1 ( n60 ) , .A2 ( n59 ) , .ZN ( actuator_active_mask[3] ) ) ;
nd02d0 U240 ( .A1 ( n68 ) , .A2 ( n104 ) , .ZN ( n83 ) ) ;
nr02d0 U241 ( .A1 ( n63 ) , .A2 ( n107 ) , .ZN ( n197 ) ) ;
nd02d0 U244 ( .A1 ( n60 ) , .A2 ( n72 ) , .ZN ( actuator_active_mask[1] ) ) ;
oai21d1 U245 ( .B1 ( n35 ) , .B2 ( n55 ) , .A ( n70 ) , .ZN ( n37 ) ) ;
inv0d0 U248 ( .I ( n15 ) , .ZN ( n72 ) ) ;
xn02d1 U249 ( .A1 ( n32 ) , .A2 ( n429 ) , .ZN ( n277 ) ) ;
aoim21d1 U252 ( .B1 ( n81 ) , .B2 ( n82 ) , .A ( n9 ) , .ZN ( n64 ) ) ;
inv0d0 U253 ( .I ( n108 ) , .ZN ( n71 ) ) ;
aoi222d1 ctmTdsLR_1_233 ( .A1 ( digital_data[101] ) , .A2 ( n161 ) , 
    .B1 ( n159 ) , .B2 ( digital_data[5] ) , 
    .C1 ( \actuator_duty_cycles[12][5] ) , .C2 ( n160 ) , .ZN ( tmp_net11 ) ) ;
oai21d1 ctmTdsLR_2_234 ( .B1 ( n156 ) , .B2 ( n440 ) , .A ( tmp_net11 ) , 
    .ZN ( n386 ) ) ;
inv0d0 U260 ( .I ( n10 ) , .ZN ( n69 ) ) ;
inv0d0 U261 ( .I ( n249 ) , .ZN ( n415 ) ) ;
inv0d0 U262 ( .I ( n248 ) , .ZN ( n416 ) ) ;
inv0d0 U263 ( .I ( n247 ) , .ZN ( n417 ) ) ;
inv0d0 U264 ( .I ( n246 ) , .ZN ( n418 ) ) ;
inv0d0 U265 ( .I ( n245 ) , .ZN ( n419 ) ) ;
inv0d0 U266 ( .I ( n244 ) , .ZN ( n420 ) ) ;
inv0d0 U270 ( .I ( n243 ) , .ZN ( n421 ) ) ;
inv0d0 U274 ( .I ( n242 ) , .ZN ( n422 ) ) ;
inv0d0 U278 ( .I ( n241 ) , .ZN ( n423 ) ) ;
inv0d0 U282 ( .I ( n256 ) , .ZN ( n408 ) ) ;
inv0d0 U286 ( .I ( n255 ) , .ZN ( n409 ) ) ;
inv0d0 U290 ( .I ( n254 ) , .ZN ( n410 ) ) ;
inv0d0 U294 ( .I ( n253 ) , .ZN ( n411 ) ) ;
inv0d0 U298 ( .I ( n252 ) , .ZN ( n412 ) ) ;
inv0d0 U302 ( .I ( n251 ) , .ZN ( n413 ) ) ;
inv0d0 U306 ( .I ( n250 ) , .ZN ( n414 ) ) ;
inv0d0 U310 ( .I ( n265 ) , .ZN ( n106 ) ) ;
inv0d0 U314 ( .I ( n264 ) , .ZN ( n151 ) ) ;
inv0d0 U318 ( .I ( n263 ) , .ZN ( n154 ) ) ;
inv0d0 U322 ( .I ( n262 ) , .ZN ( n198 ) ) ;
inv0d0 U326 ( .I ( n261 ) , .ZN ( n236 ) ) ;
inv0d0 U329 ( .I ( n260 ) , .ZN ( n238 ) ) ;
inv0d0 U331 ( .I ( n259 ) , .ZN ( n276 ) ) ;
inv0d0 U332 ( .I ( n258 ) , .ZN ( n406 ) ) ;
inv0d0 U333 ( .I ( n257 ) , .ZN ( n407 ) ) ;
inv0d0 U334 ( .I ( n272 ) , .ZN ( n75 ) ) ;
inv0d0 U336 ( .I ( n271 ) , .ZN ( n76 ) ) ;
inv0d0 U339 ( .I ( n270 ) , .ZN ( n77 ) ) ;
inv0d0 U340 ( .I ( n269 ) , .ZN ( n78 ) ) ;
inv0d0 U341 ( .I ( n268 ) , .ZN ( n79 ) ) ;
inv0d0 U342 ( .I ( n267 ) , .ZN ( n103 ) ) ;
inv0d0 U343 ( .I ( n266 ) , .ZN ( n105 ) ) ;
nr02d0 U344 ( .A1 ( mode[1] ) , .A2 ( mode[0] ) , .ZN ( n35 ) ) ;
nr02d0 U345 ( .A1 ( mode[0] ) , .A2 ( n426 ) , .ZN ( n104 ) ) ;
nd12d0 U346 ( .A1 ( freeze ) , .A2 ( data_valid ) , .ZN ( n9 ) ) ;
nd02d1 U347 ( .A1 ( mode[0] ) , .A2 ( n426 ) , .ZN ( n107 ) ) ;
inv0d0 U348 ( .I ( n5 ) , .ZN ( n65 ) ) ;
nd03d1 U349 ( .A1 ( n5 ) , .A2 ( bank[0] ) , .A3 ( n429 ) , .ZN ( n4 ) ) ;
nd02d1 U350 ( .A1 ( n56 ) , .A2 ( bank[2] ) , .ZN ( n11 ) ) ;
nd02d1 U351 ( .A1 ( bank[1] ) , .A2 ( n67 ) , .ZN ( n153 ) ) ;
nr03d1 U352 ( .A1 ( bank[1] ) , .A2 ( bank[2] ) , .A3 ( bank[0] ) , 
    .ZN ( n15 ) ) ;
nd02d0 U353 ( .A1 ( digital_data[88] ) , .A2 ( n120 ) , .ZN ( n149 ) ) ;
nd02d0 U354 ( .A1 ( digital_data[87] ) , .A2 ( n120 ) , .ZN ( n147 ) ) ;
nd02d0 U355 ( .A1 ( digital_data[86] ) , .A2 ( n120 ) , .ZN ( n145 ) ) ;
nd02d0 U356 ( .A1 ( digital_data[85] ) , .A2 ( n120 ) , .ZN ( n143 ) ) ;
nd02d0 U357 ( .A1 ( digital_data[84] ) , .A2 ( n120 ) , .ZN ( n141 ) ) ;
nd02d0 U358 ( .A1 ( digital_data[83] ) , .A2 ( n120 ) , .ZN ( n139 ) ) ;
nd02d1 U361 ( .A1 ( digital_data[80] ) , .A2 ( n120 ) , .ZN ( n133 ) ) ;
nd02d0 U362 ( .A1 ( digital_data[95] ) , .A2 ( n120 ) , .ZN ( n131 ) ) ;
nd02d0 U363 ( .A1 ( digital_data[94] ) , .A2 ( n120 ) , .ZN ( n129 ) ) ;
nd02d0 U364 ( .A1 ( digital_data[93] ) , .A2 ( n120 ) , .ZN ( n127 ) ) ;
nd02d0 U365 ( .A1 ( digital_data[92] ) , .A2 ( n120 ) , .ZN ( n125 ) ) ;
nd02d1 U366 ( .A1 ( digital_data[91] ) , .A2 ( n120 ) , .ZN ( n123 ) ) ;
nd02d0 U367 ( .A1 ( digital_data[90] ) , .A2 ( n120 ) , .ZN ( n121 ) ) ;
nd02d0 U368 ( .A1 ( digital_data[89] ) , .A2 ( n120 ) , .ZN ( n116 ) ) ;
nd02d0 U369 ( .A1 ( digital_data[104] ) , .A2 ( n161 ) , .ZN ( n190 ) ) ;
nd02d0 U371 ( .A1 ( digital_data[102] ) , .A2 ( n161 ) , .ZN ( n186 ) ) ;
nd02d0 U383 ( .A1 ( digital_data[110] ) , .A2 ( n161 ) , .ZN ( n170 ) ) ;
inv0d0 U389 ( .I ( bank[0] ) , .ZN ( n67 ) ) ;
inv0d0 U392 ( .I ( mode[1] ) , .ZN ( n426 ) ) ;
inv0d0 U393 ( .I ( digital_data[8] ) , .ZN ( n469 ) ) ;
inv0d0 U394 ( .I ( digital_data[7] ) , .ZN ( n470 ) ) ;
inv0d0 U395 ( .I ( digital_data[6] ) , .ZN ( n471 ) ) ;
inv0d0 U397 ( .I ( digital_data[5] ) , .ZN ( n472 ) ) ;
inv0d0 U398 ( .I ( digital_data[4] ) , .ZN ( n473 ) ) ;
inv0d0 U399 ( .I ( digital_data[3] ) , .ZN ( n474 ) ) ;
inv0d0 U403 ( .I ( digital_data[2] ) , .ZN ( n475 ) ) ;
inv0d0 U404 ( .I ( digital_data[1] ) , .ZN ( n476 ) ) ;
inv0d0 U405 ( .I ( digital_data[0] ) , .ZN ( n477 ) ) ;
inv0d0 U406 ( .I ( digital_data[15] ) , .ZN ( n462 ) ) ;
inv0d0 U407 ( .I ( digital_data[14] ) , .ZN ( n463 ) ) ;
inv0d0 U408 ( .I ( digital_data[13] ) , .ZN ( n464 ) ) ;
inv0d0 U409 ( .I ( digital_data[12] ) , .ZN ( n465 ) ) ;
inv0d0 U410 ( .I ( digital_data[11] ) , .ZN ( n466 ) ) ;
inv0d0 U411 ( .I ( digital_data[10] ) , .ZN ( n467 ) ) ;
inv0d0 U412 ( .I ( digital_data[9] ) , .ZN ( n468 ) ) ;
nd02d1 U413 ( .A1 ( n7 ) , .A2 ( bank[2] ) , .ZN ( n232 ) ) ;
nd02d1 U414 ( .A1 ( bank[0] ) , .A2 ( n73 ) , .ZN ( n108 ) ) ;
nd03d1 U415 ( .A1 ( n56 ) , .A2 ( bank[1] ) , .A3 ( n71 ) , .ZN ( n10 ) ) ;
inv0d0 U416 ( .I ( n239 ) , .ZN ( n60 ) ) ;
nd02d0 U417 ( .A1 ( n64 ) , .A2 ( mode[1] ) , .ZN ( n61 ) ) ;
inv0d0 U418 ( .I ( bank[2] ) , .ZN ( n73 ) ) ;
inv0d0 U419 ( .I ( mode[0] ) , .ZN ( n428 ) ) ;
nr03d1 U420 ( .A1 ( n425 ) , .A2 ( bank[2] ) , .A3 ( n153 ) , .ZN ( n81 ) ) ;
nr03d1 U421 ( .A1 ( n67 ) , .A2 ( bank[1] ) , .A3 ( n11 ) , .ZN ( n152 ) ) ;
nr03d1 U422 ( .A1 ( bank[0] ) , .A2 ( bank[1] ) , .A3 ( n11 ) , .ZN ( n113 ) ) ;
inv0d0 U423 ( .I ( digital_data[40] ) , .ZN ( n437 ) ) ;
inv0d0 U424 ( .I ( digital_data[39] ) , .ZN ( n438 ) ) ;
inv0d0 U425 ( .I ( digital_data[38] ) , .ZN ( n439 ) ) ;
inv0d0 U426 ( .I ( digital_data[37] ) , .ZN ( n440 ) ) ;
inv0d0 U427 ( .I ( digital_data[36] ) , .ZN ( n441 ) ) ;
inv0d0 U428 ( .I ( digital_data[35] ) , .ZN ( n442 ) ) ;
inv0d0 U429 ( .I ( digital_data[34] ) , .ZN ( n443 ) ) ;
inv0d0 U430 ( .I ( digital_data[33] ) , .ZN ( n444 ) ) ;
inv0d0 U431 ( .I ( digital_data[32] ) , .ZN ( n445 ) ) ;
inv0d0 U432 ( .I ( digital_data[47] ) , .ZN ( n430 ) ) ;
inv0d0 U433 ( .I ( digital_data[46] ) , .ZN ( n431 ) ) ;
inv0d0 U434 ( .I ( digital_data[45] ) , .ZN ( n432 ) ) ;
inv0d0 U435 ( .I ( digital_data[44] ) , .ZN ( n433 ) ) ;
inv0d0 U436 ( .I ( digital_data[43] ) , .ZN ( n434 ) ) ;
inv0d0 U437 ( .I ( digital_data[42] ) , .ZN ( n435 ) ) ;
inv0d0 U438 ( .I ( digital_data[41] ) , .ZN ( n436 ) ) ;
inv0d0 U439 ( .I ( digital_data[24] ) , .ZN ( n453 ) ) ;
inv0d0 U440 ( .I ( digital_data[23] ) , .ZN ( n454 ) ) ;
inv0d0 U441 ( .I ( digital_data[22] ) , .ZN ( n455 ) ) ;
inv0d0 U442 ( .I ( digital_data[21] ) , .ZN ( n456 ) ) ;
inv0d0 U443 ( .I ( digital_data[20] ) , .ZN ( n457 ) ) ;
inv0d0 U444 ( .I ( digital_data[19] ) , .ZN ( n458 ) ) ;
inv0d0 U445 ( .I ( digital_data[18] ) , .ZN ( n459 ) ) ;
inv0d0 U446 ( .I ( digital_data[17] ) , .ZN ( n460 ) ) ;
inv0d0 U447 ( .I ( digital_data[16] ) , .ZN ( n461 ) ) ;
inv0d0 U448 ( .I ( digital_data[31] ) , .ZN ( n446 ) ) ;
inv0d0 U449 ( .I ( digital_data[30] ) , .ZN ( n447 ) ) ;
inv0d0 U450 ( .I ( digital_data[29] ) , .ZN ( n448 ) ) ;
inv0d0 U451 ( .I ( digital_data[28] ) , .ZN ( n449 ) ) ;
inv0d0 U452 ( .I ( digital_data[27] ) , .ZN ( n450 ) ) ;
inv0d0 U453 ( .I ( digital_data[26] ) , .ZN ( n451 ) ) ;
inv0d0 U454 ( .I ( digital_data[25] ) , .ZN ( n452 ) ) ;
or02d0 U455 ( .A1 ( n107 ) , .A2 ( n160 ) , .Z ( n156 ) ) ;
aoi222d1 ctmTdsLR_1_235 ( .A1 ( digital_data[103] ) , .A2 ( n161 ) , 
    .B1 ( n159 ) , .B2 ( digital_data[7] ) , 
    .C1 ( \actuator_duty_cycles[12][7] ) , .C2 ( n160 ) , .ZN ( tmp_net12 ) ) ;
oai21d1 ctmTdsLR_2_236 ( .B1 ( n156 ) , .B2 ( n438 ) , .A ( tmp_net12 ) , 
    .ZN ( n388 ) ) ;
endmodule


module addr_counter_WIDTH7_MAX_COUNT127_1_DW01_inc_0_DW01_inc_17 ( A , SUM ) ;
input  [6:0] A ;
output [6:0] SUM ;

wire [6:2] carry ;

ah01d1 U1_1_5 ( .A ( A[5] ) , .B ( carry[5] ) , .CO ( carry[6] ) , 
    .S ( SUM[5] ) ) ;
ah01d1 U1_1_4 ( .A ( A[4] ) , .B ( carry[4] ) , .CO ( carry[5] ) , 
    .S ( SUM[4] ) ) ;
ah01d1 U1_1_3 ( .A ( A[3] ) , .B ( carry[3] ) , .CO ( carry[4] ) , 
    .S ( SUM[3] ) ) ;
ah01d1 U1_1_2 ( .A ( A[2] ) , .B ( carry[2] ) , .CO ( carry[3] ) , 
    .S ( SUM[2] ) ) ;
ah01d1 U1_1_1 ( .A ( A[1] ) , .B ( A[0] ) , .CO ( carry[2] ) , .S ( SUM[1] ) ) ;
inv0d0 U1 ( .I ( A[0] ) , .ZN ( SUM[0] ) ) ;
xr02d1 U2 ( .A1 ( carry[6] ) , .A2 ( A[6] ) , .Z ( SUM[6] ) ) ;
endmodule


module addr_counter_WIDTH7_MAX_COUNT127_1_DW01_ash_0 ( A , DATA_TC , SH , 
    SH_TC , B , HFSNET_8 ) ;
input  [127:0] A ;
input  DATA_TC ;
input  [6:0] SH ;
input  SH_TC ;
output [127:0] B ;
input  HFSNET_8 ;

nr02d0 ctmTdsLR_1_1393 ( .A1 ( tmp_net227 ) , .A2 ( n184 ) , .ZN ( B[64] ) ) ;
inv0d0 ctmTdsLR_2_1394 ( .I ( HFSNET_6 ) , .ZN ( tmp_net227 ) ) ;
inv0d0 U5 ( .I ( SH[4] ) , .ZN ( n152 ) ) ;
inv0d1 HFSINV_2863_24 ( .I ( SH[5] ) , .ZN ( HFSNET_1 ) ) ;
nr02d0 ctmTdsLR_1_1521 ( .A1 ( tmp_net291 ) , .A2 ( n173 ) , .ZN ( B[65] ) ) ;
inv0d0 ctmTdsLR_2_1522 ( .I ( HFSNET_7 ) , .ZN ( tmp_net291 ) ) ;
nr02d0 ctmTdsLR_1_1523 ( .A1 ( tmp_net292 ) , .A2 ( n162 ) , .ZN ( B[66] ) ) ;
inv0d0 ctmTdsLR_2_1524 ( .I ( HFSNET_6 ) , .ZN ( tmp_net292 ) ) ;
nr02d0 ctmTdsLR_1_1525 ( .A1 ( tmp_net293 ) , .A2 ( n157 ) , .ZN ( B[69] ) ) ;
inv0d0 ctmTdsLR_2_1526 ( .I ( HFSNET_7 ) , .ZN ( tmp_net293 ) ) ;
nr02d0 ctmTdsLR_1_1527 ( .A1 ( tmp_net294 ) , .A2 ( n156 ) , .ZN ( B[70] ) ) ;
inv0d0 ctmTdsLR_2_1528 ( .I ( HFSNET_6 ) , .ZN ( tmp_net294 ) ) ;
nr02d0 ctmTdsLR_1_1529 ( .A1 ( tmp_net295 ) , .A2 ( n153 ) , .ZN ( B[73] ) ) ;
inv0d0 ctmTdsLR_2_1530 ( .I ( HFSNET_6 ) , .ZN ( tmp_net295 ) ) ;
nr02d0 ctmTdsLR_1_1531 ( .A1 ( tmp_net296 ) , .A2 ( n183 ) , .ZN ( B[74] ) ) ;
inv0d0 ctmTdsLR_2_1532 ( .I ( HFSNET_6 ) , .ZN ( tmp_net296 ) ) ;
nr02d0 ctmTdsLR_1_1533 ( .A1 ( tmp_net297 ) , .A2 ( n180 ) , .ZN ( B[77] ) ) ;
inv0d0 ctmTdsLR_2_1534 ( .I ( HFSNET_6 ) , .ZN ( tmp_net297 ) ) ;
nr02d0 ctmTdsLR_1_1535 ( .A1 ( tmp_net298 ) , .A2 ( n179 ) , .ZN ( B[78] ) ) ;
inv0d0 ctmTdsLR_2_1536 ( .I ( HFSNET_6 ) , .ZN ( tmp_net298 ) ) ;
an02d0 U39 ( .A1 ( HFSNET_6 ) , .A2 ( n66 ) , .Z ( B[96] ) ) ;
an02d0 U40 ( .A1 ( HFSNET_7 ) , .A2 ( n67 ) , .Z ( B[97] ) ) ;
an02d0 U41 ( .A1 ( HFSNET_6 ) , .A2 ( n68 ) , .Z ( B[98] ) ) ;
an02d0 U42 ( .A1 ( HFSNET_7 ) , .A2 ( n69 ) , .Z ( B[99] ) ) ;
an02d0 U43 ( .A1 ( HFSNET_6 ) , .A2 ( n70 ) , .Z ( B[100] ) ) ;
an02d0 U44 ( .A1 ( SH[6] ) , .A2 ( n71 ) , .Z ( B[101] ) ) ;
an02d0 U45 ( .A1 ( HFSNET_6 ) , .A2 ( n72 ) , .Z ( B[102] ) ) ;
an02d0 U46 ( .A1 ( SH[6] ) , .A2 ( n73 ) , .Z ( B[103] ) ) ;
an02d0 U47 ( .A1 ( HFSNET_6 ) , .A2 ( n74 ) , .Z ( B[104] ) ) ;
an02d0 U48 ( .A1 ( SH[6] ) , .A2 ( n75 ) , .Z ( B[105] ) ) ;
an02d0 U49 ( .A1 ( HFSNET_6 ) , .A2 ( n76 ) , .Z ( B[106] ) ) ;
an02d0 U50 ( .A1 ( HFSNET_7 ) , .A2 ( n77 ) , .Z ( B[107] ) ) ;
an02d0 U51 ( .A1 ( HFSNET_6 ) , .A2 ( n78 ) , .Z ( B[108] ) ) ;
an02d0 U52 ( .A1 ( SH[6] ) , .A2 ( n79 ) , .Z ( B[109] ) ) ;
an02d0 U53 ( .A1 ( HFSNET_6 ) , .A2 ( n80 ) , .Z ( B[110] ) ) ;
an02d0 U54 ( .A1 ( SH[6] ) , .A2 ( n81 ) , .Z ( B[111] ) ) ;
an02d0 U55 ( .A1 ( SH[6] ) , .A2 ( n82 ) , .Z ( B[112] ) ) ;
an02d0 U56 ( .A1 ( SH[6] ) , .A2 ( n83 ) , .Z ( B[113] ) ) ;
an02d0 U57 ( .A1 ( HFSNET_6 ) , .A2 ( n84 ) , .Z ( B[114] ) ) ;
an02d0 U58 ( .A1 ( SH[6] ) , .A2 ( n85 ) , .Z ( B[115] ) ) ;
an02d0 U59 ( .A1 ( HFSNET_6 ) , .A2 ( n86 ) , .Z ( B[116] ) ) ;
an02d0 U60 ( .A1 ( SH[6] ) , .A2 ( n87 ) , .Z ( B[117] ) ) ;
an02d0 U61 ( .A1 ( SH[6] ) , .A2 ( n88 ) , .Z ( B[118] ) ) ;
an02d0 U62 ( .A1 ( SH[6] ) , .A2 ( n89 ) , .Z ( B[119] ) ) ;
an02d0 U63 ( .A1 ( SH[6] ) , .A2 ( n90 ) , .Z ( B[120] ) ) ;
an02d0 U64 ( .A1 ( SH[6] ) , .A2 ( n91 ) , .Z ( B[121] ) ) ;
an02d0 U65 ( .A1 ( SH[6] ) , .A2 ( n92 ) , .Z ( B[122] ) ) ;
an02d0 U66 ( .A1 ( SH[6] ) , .A2 ( n93 ) , .Z ( B[123] ) ) ;
an02d0 U67 ( .A1 ( SH[6] ) , .A2 ( n94 ) , .Z ( B[124] ) ) ;
an02d0 U68 ( .A1 ( SH[6] ) , .A2 ( n95 ) , .Z ( B[125] ) ) ;
an02d0 U69 ( .A1 ( SH[6] ) , .A2 ( n96 ) , .Z ( B[126] ) ) ;
an02d0 U70 ( .A1 ( SH[6] ) , .A2 ( n97 ) , .Z ( B[127] ) ) ;
an02d0 U71 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][0] ) , .Z ( n66 ) ) ;
an02d0 U72 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][1] ) , .Z ( n67 ) ) ;
an02d0 U73 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][2] ) , .Z ( n68 ) ) ;
an02d0 U74 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][3] ) , .Z ( n69 ) ) ;
an02d0 U75 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][4] ) , .Z ( n70 ) ) ;
an02d0 U76 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][5] ) , .Z ( n71 ) ) ;
an02d0 U77 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][6] ) , .Z ( n72 ) ) ;
an02d0 U78 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][7] ) , .Z ( n73 ) ) ;
an02d0 U79 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][8] ) , .Z ( n74 ) ) ;
an02d0 U80 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][9] ) , .Z ( n75 ) ) ;
an02d0 U81 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][10] ) , .Z ( n76 ) ) ;
an02d0 U82 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][11] ) , .Z ( n77 ) ) ;
an02d0 U83 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][12] ) , .Z ( n78 ) ) ;
an02d0 U84 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][13] ) , .Z ( n79 ) ) ;
an02d0 U85 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][14] ) , .Z ( n80 ) ) ;
an02d0 U86 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][15] ) , .Z ( n81 ) ) ;
an02d0 U87 ( .A1 ( SH[5] ) , .A2 ( n98 ) , .Z ( n82 ) ) ;
an02d0 U88 ( .A1 ( SH[5] ) , .A2 ( n99 ) , .Z ( n83 ) ) ;
an02d0 U89 ( .A1 ( SH[5] ) , .A2 ( n100 ) , .Z ( n84 ) ) ;
an02d0 U90 ( .A1 ( SH[5] ) , .A2 ( n101 ) , .Z ( n85 ) ) ;
an02d0 U91 ( .A1 ( SH[5] ) , .A2 ( n102 ) , .Z ( n86 ) ) ;
an02d0 U92 ( .A1 ( SH[5] ) , .A2 ( n103 ) , .Z ( n87 ) ) ;
an02d0 U93 ( .A1 ( SH[5] ) , .A2 ( n104 ) , .Z ( n88 ) ) ;
an02d0 U94 ( .A1 ( SH[5] ) , .A2 ( n105 ) , .Z ( n89 ) ) ;
an02d0 U95 ( .A1 ( SH[5] ) , .A2 ( n106 ) , .Z ( n90 ) ) ;
an02d0 U96 ( .A1 ( SH[5] ) , .A2 ( n107 ) , .Z ( n91 ) ) ;
an02d0 U97 ( .A1 ( SH[5] ) , .A2 ( n108 ) , .Z ( n92 ) ) ;
an02d0 U98 ( .A1 ( SH[5] ) , .A2 ( n109 ) , .Z ( n93 ) ) ;
an02d0 U99 ( .A1 ( SH[5] ) , .A2 ( n110 ) , .Z ( n94 ) ) ;
an02d0 U100 ( .A1 ( SH[5] ) , .A2 ( n111 ) , .Z ( n95 ) ) ;
an02d0 U101 ( .A1 ( SH[5] ) , .A2 ( n112 ) , .Z ( n96 ) ) ;
an02d0 U102 ( .A1 ( SH[5] ) , .A2 ( n113 ) , .Z ( n97 ) ) ;
nr02d0 ctmTdsLR_1_1395 ( .A1 ( tmp_net228 ) , .A2 ( n159 ) , .ZN ( B[67] ) ) ;
inv0d0 ctmTdsLR_2_1396 ( .I ( HFSNET_7 ) , .ZN ( tmp_net228 ) ) ;
inv0d1 HFSINV_3482_41 ( .I ( HFSNET_8 ) , .ZN ( HFSNET_5 ) ) ;
buffd1 HFSBUF_2707_42 ( .I ( HFSNET_8 ) , .Z ( HFSNET_6 ) ) ;
buffd1 HFSBUF_2989_43 ( .I ( HFSNET_8 ) , .Z ( HFSNET_7 ) ) ;
nr02d0 ctmTdsLR_1_1397 ( .A1 ( tmp_net229 ) , .A2 ( n158 ) , .ZN ( B[68] ) ) ;
inv0d0 ctmTdsLR_2_1398 ( .I ( HFSNET_6 ) , .ZN ( tmp_net229 ) ) ;
nr02d0 ctmTdsLR_1_1399 ( .A1 ( tmp_net230 ) , .A2 ( n155 ) , .ZN ( B[71] ) ) ;
inv0d0 ctmTdsLR_2_1400 ( .I ( HFSNET_7 ) , .ZN ( tmp_net230 ) ) ;
nr02d0 ctmTdsLR_1_1401 ( .A1 ( tmp_net231 ) , .A2 ( n154 ) , .ZN ( B[72] ) ) ;
inv0d0 ctmTdsLR_2_1402 ( .I ( HFSNET_6 ) , .ZN ( tmp_net231 ) ) ;
nr02d0 ctmTdsLR_1_1403 ( .A1 ( tmp_net232 ) , .A2 ( n182 ) , .ZN ( B[75] ) ) ;
inv0d0 ctmTdsLR_2_1404 ( .I ( HFSNET_6 ) , .ZN ( tmp_net232 ) ) ;
nr02d0 ctmTdsLR_1_1405 ( .A1 ( tmp_net233 ) , .A2 ( n181 ) , .ZN ( B[76] ) ) ;
inv0d0 ctmTdsLR_2_1406 ( .I ( HFSNET_6 ) , .ZN ( tmp_net233 ) ) ;
nr02d0 ctmTdsLR_1_1407 ( .A1 ( tmp_net234 ) , .A2 ( n178 ) , .ZN ( B[79] ) ) ;
inv0d0 ctmTdsLR_2_1408 ( .I ( HFSNET_6 ) , .ZN ( tmp_net234 ) ) ;
an02d0 U120 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][0] ) , .Z ( n98 ) ) ;
an02d0 U121 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][1] ) , .Z ( n99 ) ) ;
an02d0 U122 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][2] ) , .Z ( n100 ) ) ;
an02d0 U123 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][3] ) , .Z ( n101 ) ) ;
an02d0 U124 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][4] ) , .Z ( n102 ) ) ;
an02d0 U125 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][5] ) , .Z ( n103 ) ) ;
an02d0 U126 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][6] ) , .Z ( n104 ) ) ;
an02d0 U127 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][7] ) , .Z ( n105 ) ) ;
nr02d0 ctmTdsLR_1_1409 ( .A1 ( tmp_net235 ) , .A2 ( n177 ) , .ZN ( B[80] ) ) ;
an02d0 U129 ( .A1 ( SH[4] ) , .A2 ( n116 ) , .Z ( n106 ) ) ;
an02d0 U130 ( .A1 ( SH[4] ) , .A2 ( n117 ) , .Z ( n107 ) ) ;
an02d0 U131 ( .A1 ( SH[4] ) , .A2 ( n118 ) , .Z ( n108 ) ) ;
an02d0 U132 ( .A1 ( SH[4] ) , .A2 ( n119 ) , .Z ( n109 ) ) ;
an02d0 U133 ( .A1 ( SH[4] ) , .A2 ( n120 ) , .Z ( n110 ) ) ;
an02d0 U134 ( .A1 ( SH[4] ) , .A2 ( n121 ) , .Z ( n111 ) ) ;
an02d0 U135 ( .A1 ( SH[4] ) , .A2 ( n122 ) , .Z ( n112 ) ) ;
an02d0 U136 ( .A1 ( SH[4] ) , .A2 ( n123 ) , .Z ( n113 ) ) ;
inv0d0 U137 ( .I ( SH[3] ) , .ZN ( n151 ) ) ;
inv0d0 U138 ( .I ( SH[2] ) , .ZN ( n150 ) ) ;
an02d0 U139 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][0] ) , .Z ( n114 ) ) ;
an02d0 U140 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][1] ) , .Z ( n115 ) ) ;
inv0d0 U141 ( .I ( SH[0] ) , .ZN ( n149 ) ) ;
inv0d0 ctmTdsLR_2_1410 ( .I ( HFSNET_7 ) , .ZN ( tmp_net235 ) ) ;
an02d0 U143 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][0] ) , .Z ( n116 ) ) ;
an02d0 U144 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][1] ) , .Z ( n117 ) ) ;
an02d0 U145 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][2] ) , .Z ( n118 ) ) ;
an02d0 U146 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][3] ) , .Z ( n119 ) ) ;
an02d0 U147 ( .A1 ( SH[3] ) , .A2 ( n114 ) , .Z ( n120 ) ) ;
an02d0 U148 ( .A1 ( SH[3] ) , .A2 ( n115 ) , .Z ( n121 ) ) ;
an02d0 U149 ( .A1 ( SH[3] ) , .A2 ( n124 ) , .Z ( n122 ) ) ;
an02d0 U150 ( .A1 ( SH[3] ) , .A2 ( n125 ) , .Z ( n123 ) ) ;
an02d0 U151 ( .A1 ( SH[2] ) , .A2 ( n127 ) , .Z ( n124 ) ) ;
an02d0 U152 ( .A1 ( SH[2] ) , .A2 ( n126 ) , .Z ( n125 ) ) ;
an02d0 U153 ( .A1 ( SH[1] ) , .A2 ( SH[0] ) , .Z ( n126 ) ) ;
an02d0 U154 ( .A1 ( SH[1] ) , .A2 ( n149 ) , .Z ( n127 ) ) ;
nr02d0 U155 ( .A1 ( HFSNET_6 ) , .A2 ( n153 ) , .ZN ( B[9] ) ) ;
nr02d0 U156 ( .A1 ( HFSNET_6 ) , .A2 ( n154 ) , .ZN ( B[8] ) ) ;
nr02d0 U157 ( .A1 ( HFSNET_7 ) , .A2 ( n155 ) , .ZN ( B[7] ) ) ;
nr02d0 U158 ( .A1 ( HFSNET_6 ) , .A2 ( n156 ) , .ZN ( B[6] ) ) ;
an02d0 U159 ( .A1 ( n97 ) , .A2 ( HFSNET_5 ) , .Z ( B[63] ) ) ;
an02d0 U160 ( .A1 ( n96 ) , .A2 ( HFSNET_5 ) , .Z ( B[62] ) ) ;
an02d0 U161 ( .A1 ( n95 ) , .A2 ( HFSNET_5 ) , .Z ( B[61] ) ) ;
an02d0 U162 ( .A1 ( n94 ) , .A2 ( HFSNET_5 ) , .Z ( B[60] ) ) ;
nr02d0 U163 ( .A1 ( HFSNET_7 ) , .A2 ( n157 ) , .ZN ( B[5] ) ) ;
an02d0 U164 ( .A1 ( n93 ) , .A2 ( HFSNET_5 ) , .Z ( B[59] ) ) ;
an02d0 U165 ( .A1 ( n92 ) , .A2 ( HFSNET_5 ) , .Z ( B[58] ) ) ;
an02d0 U166 ( .A1 ( n91 ) , .A2 ( HFSNET_5 ) , .Z ( B[57] ) ) ;
an02d0 U167 ( .A1 ( n90 ) , .A2 ( HFSNET_5 ) , .Z ( B[56] ) ) ;
an02d0 U168 ( .A1 ( n89 ) , .A2 ( HFSNET_5 ) , .Z ( B[55] ) ) ;
an02d0 U169 ( .A1 ( n88 ) , .A2 ( HFSNET_5 ) , .Z ( B[54] ) ) ;
an02d0 U170 ( .A1 ( n87 ) , .A2 ( HFSNET_5 ) , .Z ( B[53] ) ) ;
an02d0 U171 ( .A1 ( n86 ) , .A2 ( HFSNET_5 ) , .Z ( B[52] ) ) ;
an02d0 U172 ( .A1 ( n85 ) , .A2 ( HFSNET_5 ) , .Z ( B[51] ) ) ;
an02d0 U173 ( .A1 ( n84 ) , .A2 ( HFSNET_5 ) , .Z ( B[50] ) ) ;
nr02d0 U174 ( .A1 ( HFSNET_6 ) , .A2 ( n158 ) , .ZN ( B[4] ) ) ;
an02d0 U175 ( .A1 ( n83 ) , .A2 ( HFSNET_5 ) , .Z ( B[49] ) ) ;
an02d0 U176 ( .A1 ( n82 ) , .A2 ( HFSNET_5 ) , .Z ( B[48] ) ) ;
an02d0 U177 ( .A1 ( n81 ) , .A2 ( HFSNET_5 ) , .Z ( B[47] ) ) ;
an02d0 U178 ( .A1 ( n80 ) , .A2 ( HFSNET_5 ) , .Z ( B[46] ) ) ;
an02d0 U179 ( .A1 ( n79 ) , .A2 ( HFSNET_5 ) , .Z ( B[45] ) ) ;
an02d0 U180 ( .A1 ( n78 ) , .A2 ( HFSNET_5 ) , .Z ( B[44] ) ) ;
an02d0 U181 ( .A1 ( n77 ) , .A2 ( HFSNET_5 ) , .Z ( B[43] ) ) ;
an02d0 U182 ( .A1 ( n76 ) , .A2 ( HFSNET_5 ) , .Z ( B[42] ) ) ;
an02d0 U183 ( .A1 ( n75 ) , .A2 ( HFSNET_5 ) , .Z ( B[41] ) ) ;
an02d0 U184 ( .A1 ( n74 ) , .A2 ( HFSNET_5 ) , .Z ( B[40] ) ) ;
nr02d0 U185 ( .A1 ( HFSNET_7 ) , .A2 ( n159 ) , .ZN ( B[3] ) ) ;
an02d0 U186 ( .A1 ( n73 ) , .A2 ( HFSNET_5 ) , .Z ( B[39] ) ) ;
an02d0 U187 ( .A1 ( n72 ) , .A2 ( HFSNET_5 ) , .Z ( B[38] ) ) ;
an02d0 U188 ( .A1 ( n71 ) , .A2 ( HFSNET_5 ) , .Z ( B[37] ) ) ;
an02d0 U189 ( .A1 ( n70 ) , .A2 ( HFSNET_5 ) , .Z ( B[36] ) ) ;
an02d0 U190 ( .A1 ( n69 ) , .A2 ( HFSNET_5 ) , .Z ( B[35] ) ) ;
an02d0 U191 ( .A1 ( n68 ) , .A2 ( HFSNET_5 ) , .Z ( B[34] ) ) ;
an02d0 U192 ( .A1 ( n67 ) , .A2 ( HFSNET_5 ) , .Z ( B[33] ) ) ;
an02d0 U193 ( .A1 ( n66 ) , .A2 ( HFSNET_5 ) , .Z ( B[32] ) ) ;
nr02d0 U194 ( .A1 ( HFSNET_7 ) , .A2 ( n160 ) , .ZN ( B[31] ) ) ;
nr02d0 U195 ( .A1 ( HFSNET_6 ) , .A2 ( n161 ) , .ZN ( B[30] ) ) ;
nr02d0 U196 ( .A1 ( HFSNET_6 ) , .A2 ( n162 ) , .ZN ( B[2] ) ) ;
nr02d0 U197 ( .A1 ( HFSNET_7 ) , .A2 ( n163 ) , .ZN ( B[29] ) ) ;
nr02d0 U198 ( .A1 ( HFSNET_6 ) , .A2 ( n164 ) , .ZN ( B[28] ) ) ;
nr02d0 U199 ( .A1 ( HFSNET_7 ) , .A2 ( n165 ) , .ZN ( B[27] ) ) ;
nr02d0 U200 ( .A1 ( HFSNET_7 ) , .A2 ( n166 ) , .ZN ( B[26] ) ) ;
nr02d0 U201 ( .A1 ( HFSNET_7 ) , .A2 ( n167 ) , .ZN ( B[25] ) ) ;
nr02d0 U202 ( .A1 ( HFSNET_7 ) , .A2 ( n168 ) , .ZN ( B[24] ) ) ;
nr02d0 U203 ( .A1 ( HFSNET_7 ) , .A2 ( n169 ) , .ZN ( B[23] ) ) ;
nr02d0 U204 ( .A1 ( HFSNET_7 ) , .A2 ( n170 ) , .ZN ( B[22] ) ) ;
nr02d0 U205 ( .A1 ( HFSNET_7 ) , .A2 ( n171 ) , .ZN ( B[21] ) ) ;
nr02d0 U206 ( .A1 ( HFSNET_7 ) , .A2 ( n172 ) , .ZN ( B[20] ) ) ;
nr02d0 U207 ( .A1 ( HFSNET_7 ) , .A2 ( n173 ) , .ZN ( B[1] ) ) ;
nr02d0 U208 ( .A1 ( HFSNET_7 ) , .A2 ( n174 ) , .ZN ( B[19] ) ) ;
nr02d0 U209 ( .A1 ( HFSNET_7 ) , .A2 ( n175 ) , .ZN ( B[18] ) ) ;
nr02d0 U210 ( .A1 ( HFSNET_7 ) , .A2 ( n176 ) , .ZN ( B[17] ) ) ;
nr02d0 U211 ( .A1 ( HFSNET_7 ) , .A2 ( n177 ) , .ZN ( B[16] ) ) ;
nr02d0 U212 ( .A1 ( HFSNET_6 ) , .A2 ( n178 ) , .ZN ( B[15] ) ) ;
nr02d0 U213 ( .A1 ( HFSNET_6 ) , .A2 ( n179 ) , .ZN ( B[14] ) ) ;
nr02d0 U214 ( .A1 ( HFSNET_6 ) , .A2 ( n180 ) , .ZN ( B[13] ) ) ;
nr02d0 U215 ( .A1 ( HFSNET_6 ) , .A2 ( n181 ) , .ZN ( B[12] ) ) ;
nr02d0 U216 ( .A1 ( HFSNET_6 ) , .A2 ( n182 ) , .ZN ( B[11] ) ) ;
nr02d0 U217 ( .A1 ( HFSNET_6 ) , .A2 ( n183 ) , .ZN ( B[10] ) ) ;
nr02d0 U218 ( .A1 ( HFSNET_6 ) , .A2 ( n184 ) , .ZN ( B[0] ) ) ;
nd02d0 U219 ( .A1 ( \ML_int[5][9] ) , .A2 ( HFSNET_1 ) , .ZN ( n153 ) ) ;
nd02d0 U220 ( .A1 ( \ML_int[5][8] ) , .A2 ( HFSNET_1 ) , .ZN ( n154 ) ) ;
nd02d0 U221 ( .A1 ( \ML_int[5][7] ) , .A2 ( HFSNET_1 ) , .ZN ( n155 ) ) ;
nd02d0 U222 ( .A1 ( \ML_int[5][6] ) , .A2 ( HFSNET_1 ) , .ZN ( n156 ) ) ;
nd02d0 U223 ( .A1 ( \ML_int[5][5] ) , .A2 ( HFSNET_1 ) , .ZN ( n157 ) ) ;
nd02d0 U224 ( .A1 ( \ML_int[5][4] ) , .A2 ( HFSNET_1 ) , .ZN ( n158 ) ) ;
nd02d0 U225 ( .A1 ( \ML_int[5][3] ) , .A2 ( HFSNET_1 ) , .ZN ( n159 ) ) ;
nd02d0 U226 ( .A1 ( n113 ) , .A2 ( HFSNET_1 ) , .ZN ( n160 ) ) ;
nd02d0 U227 ( .A1 ( n112 ) , .A2 ( HFSNET_1 ) , .ZN ( n161 ) ) ;
nd02d0 U228 ( .A1 ( \ML_int[5][2] ) , .A2 ( HFSNET_1 ) , .ZN ( n162 ) ) ;
nd02d0 U229 ( .A1 ( n111 ) , .A2 ( HFSNET_1 ) , .ZN ( n163 ) ) ;
nd02d0 U230 ( .A1 ( n110 ) , .A2 ( HFSNET_1 ) , .ZN ( n164 ) ) ;
nd02d0 U231 ( .A1 ( n109 ) , .A2 ( HFSNET_1 ) , .ZN ( n165 ) ) ;
nd02d0 U232 ( .A1 ( n108 ) , .A2 ( HFSNET_1 ) , .ZN ( n166 ) ) ;
nd02d0 U233 ( .A1 ( n107 ) , .A2 ( HFSNET_1 ) , .ZN ( n167 ) ) ;
nd02d0 U234 ( .A1 ( n106 ) , .A2 ( HFSNET_1 ) , .ZN ( n168 ) ) ;
nd02d0 U235 ( .A1 ( n105 ) , .A2 ( HFSNET_1 ) , .ZN ( n169 ) ) ;
nd02d0 U236 ( .A1 ( n104 ) , .A2 ( HFSNET_1 ) , .ZN ( n170 ) ) ;
nd02d0 U237 ( .A1 ( n103 ) , .A2 ( HFSNET_1 ) , .ZN ( n171 ) ) ;
nd02d0 U238 ( .A1 ( n102 ) , .A2 ( HFSNET_1 ) , .ZN ( n172 ) ) ;
nd02d0 U239 ( .A1 ( \ML_int[5][1] ) , .A2 ( HFSNET_1 ) , .ZN ( n173 ) ) ;
nd02d0 U240 ( .A1 ( n101 ) , .A2 ( HFSNET_1 ) , .ZN ( n174 ) ) ;
nd02d0 U241 ( .A1 ( n100 ) , .A2 ( HFSNET_1 ) , .ZN ( n175 ) ) ;
nd02d0 U242 ( .A1 ( n99 ) , .A2 ( HFSNET_1 ) , .ZN ( n176 ) ) ;
nd02d0 U243 ( .A1 ( n98 ) , .A2 ( HFSNET_1 ) , .ZN ( n177 ) ) ;
nd02d0 U244 ( .A1 ( \ML_int[5][15] ) , .A2 ( HFSNET_1 ) , .ZN ( n178 ) ) ;
nd02d0 U245 ( .A1 ( \ML_int[5][14] ) , .A2 ( HFSNET_1 ) , .ZN ( n179 ) ) ;
nd02d0 U246 ( .A1 ( \ML_int[5][13] ) , .A2 ( HFSNET_1 ) , .ZN ( n180 ) ) ;
nd02d0 U247 ( .A1 ( \ML_int[5][12] ) , .A2 ( HFSNET_1 ) , .ZN ( n181 ) ) ;
nd02d0 U248 ( .A1 ( \ML_int[5][11] ) , .A2 ( HFSNET_1 ) , .ZN ( n182 ) ) ;
nd02d0 U249 ( .A1 ( \ML_int[5][10] ) , .A2 ( HFSNET_1 ) , .ZN ( n183 ) ) ;
nd02d0 U250 ( .A1 ( \ML_int[5][0] ) , .A2 ( HFSNET_1 ) , .ZN ( n184 ) ) ;
an02d0 U251 ( .A1 ( n117 ) , .A2 ( n152 ) , .Z ( \ML_int[5][9] ) ) ;
an02d0 U252 ( .A1 ( n116 ) , .A2 ( n152 ) , .Z ( \ML_int[5][8] ) ) ;
an02d0 U253 ( .A1 ( \ML_int[4][7] ) , .A2 ( n152 ) , .Z ( \ML_int[5][7] ) ) ;
an02d0 U254 ( .A1 ( \ML_int[4][6] ) , .A2 ( n152 ) , .Z ( \ML_int[5][6] ) ) ;
an02d0 U255 ( .A1 ( \ML_int[4][5] ) , .A2 ( n152 ) , .Z ( \ML_int[5][5] ) ) ;
an02d0 U256 ( .A1 ( \ML_int[4][4] ) , .A2 ( n152 ) , .Z ( \ML_int[5][4] ) ) ;
an02d0 U257 ( .A1 ( \ML_int[4][3] ) , .A2 ( n152 ) , .Z ( \ML_int[5][3] ) ) ;
an02d0 U258 ( .A1 ( \ML_int[4][2] ) , .A2 ( n152 ) , .Z ( \ML_int[5][2] ) ) ;
an02d0 U259 ( .A1 ( \ML_int[4][1] ) , .A2 ( n152 ) , .Z ( \ML_int[5][1] ) ) ;
an02d0 U260 ( .A1 ( n123 ) , .A2 ( n152 ) , .Z ( \ML_int[5][15] ) ) ;
an02d0 U261 ( .A1 ( n122 ) , .A2 ( n152 ) , .Z ( \ML_int[5][14] ) ) ;
an02d0 U262 ( .A1 ( n121 ) , .A2 ( n152 ) , .Z ( \ML_int[5][13] ) ) ;
an02d0 U263 ( .A1 ( n120 ) , .A2 ( n152 ) , .Z ( \ML_int[5][12] ) ) ;
an02d0 U264 ( .A1 ( n119 ) , .A2 ( n152 ) , .Z ( \ML_int[5][11] ) ) ;
an02d0 U265 ( .A1 ( n118 ) , .A2 ( n152 ) , .Z ( \ML_int[5][10] ) ) ;
an02d0 U266 ( .A1 ( \ML_int[4][0] ) , .A2 ( n152 ) , .Z ( \ML_int[5][0] ) ) ;
an02d0 U267 ( .A1 ( n125 ) , .A2 ( n151 ) , .Z ( \ML_int[4][7] ) ) ;
an02d0 U268 ( .A1 ( n124 ) , .A2 ( n151 ) , .Z ( \ML_int[4][6] ) ) ;
an02d0 U269 ( .A1 ( n115 ) , .A2 ( n151 ) , .Z ( \ML_int[4][5] ) ) ;
an02d0 U270 ( .A1 ( n114 ) , .A2 ( n151 ) , .Z ( \ML_int[4][4] ) ) ;
an02d0 U271 ( .A1 ( \ML_int[3][3] ) , .A2 ( n151 ) , .Z ( \ML_int[4][3] ) ) ;
an02d0 U272 ( .A1 ( \ML_int[3][2] ) , .A2 ( n151 ) , .Z ( \ML_int[4][2] ) ) ;
an02d0 U273 ( .A1 ( \ML_int[3][1] ) , .A2 ( n151 ) , .Z ( \ML_int[4][1] ) ) ;
an02d0 U274 ( .A1 ( \ML_int[3][0] ) , .A2 ( n151 ) , .Z ( \ML_int[4][0] ) ) ;
an02d0 U275 ( .A1 ( n126 ) , .A2 ( n150 ) , .Z ( \ML_int[3][3] ) ) ;
an02d0 U276 ( .A1 ( n127 ) , .A2 ( n150 ) , .Z ( \ML_int[3][2] ) ) ;
an02d0 U277 ( .A1 ( \ML_int[2][1] ) , .A2 ( n150 ) , .Z ( \ML_int[3][1] ) ) ;
an02d0 U278 ( .A1 ( \ML_int[2][0] ) , .A2 ( n150 ) , .Z ( \ML_int[3][0] ) ) ;
nr02d0 U279 ( .A1 ( n149 ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][1] ) ) ;
nr02d0 U280 ( .A1 ( SH[0] ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][0] ) ) ;
nr02d0 ctmTdsLR_1_1411 ( .A1 ( tmp_net236 ) , .A2 ( n174 ) , .ZN ( B[83] ) ) ;
inv0d0 ctmTdsLR_2_1412 ( .I ( HFSNET_7 ) , .ZN ( tmp_net236 ) ) ;
nr02d0 ctmTdsLR_1_1413 ( .A1 ( tmp_net237 ) , .A2 ( n172 ) , .ZN ( B[84] ) ) ;
inv0d0 ctmTdsLR_2_1414 ( .I ( HFSNET_7 ) , .ZN ( tmp_net237 ) ) ;
nr02d0 ctmTdsLR_1_1415 ( .A1 ( tmp_net238 ) , .A2 ( n169 ) , .ZN ( B[87] ) ) ;
inv0d0 ctmTdsLR_2_1416 ( .I ( HFSNET_7 ) , .ZN ( tmp_net238 ) ) ;
nr02d0 ctmTdsLR_1_1417 ( .A1 ( tmp_net239 ) , .A2 ( n168 ) , .ZN ( B[88] ) ) ;
inv0d0 ctmTdsLR_2_1418 ( .I ( HFSNET_7 ) , .ZN ( tmp_net239 ) ) ;
nr02d0 ctmTdsLR_1_1419 ( .A1 ( tmp_net240 ) , .A2 ( n165 ) , .ZN ( B[91] ) ) ;
inv0d0 ctmTdsLR_2_1420 ( .I ( HFSNET_7 ) , .ZN ( tmp_net240 ) ) ;
nr02d0 ctmTdsLR_1_1421 ( .A1 ( tmp_net241 ) , .A2 ( n164 ) , .ZN ( B[92] ) ) ;
inv0d0 ctmTdsLR_2_1422 ( .I ( HFSNET_7 ) , .ZN ( tmp_net241 ) ) ;
nr02d0 ctmTdsLR_1_1423 ( .A1 ( tmp_net242 ) , .A2 ( n160 ) , .ZN ( B[95] ) ) ;
inv0d0 ctmTdsLR_2_1424 ( .I ( HFSNET_7 ) , .ZN ( tmp_net242 ) ) ;
nr02d0 ctmTdsLR_1_1537 ( .A1 ( tmp_net299 ) , .A2 ( n176 ) , .ZN ( B[81] ) ) ;
inv0d0 ctmTdsLR_2_1538 ( .I ( HFSNET_7 ) , .ZN ( tmp_net299 ) ) ;
nr02d0 ctmTdsLR_1_1539 ( .A1 ( tmp_net300 ) , .A2 ( n175 ) , .ZN ( B[82] ) ) ;
inv0d0 ctmTdsLR_2_1540 ( .I ( HFSNET_7 ) , .ZN ( tmp_net300 ) ) ;
nr02d0 ctmTdsLR_1_1541 ( .A1 ( tmp_net301 ) , .A2 ( n171 ) , .ZN ( B[85] ) ) ;
inv0d0 ctmTdsLR_2_1542 ( .I ( HFSNET_7 ) , .ZN ( tmp_net301 ) ) ;
nr02d0 ctmTdsLR_1_1543 ( .A1 ( tmp_net302 ) , .A2 ( n170 ) , .ZN ( B[86] ) ) ;
inv0d0 ctmTdsLR_2_1544 ( .I ( HFSNET_7 ) , .ZN ( tmp_net302 ) ) ;
nr02d0 ctmTdsLR_1_1545 ( .A1 ( tmp_net303 ) , .A2 ( n167 ) , .ZN ( B[89] ) ) ;
inv0d0 ctmTdsLR_2_1546 ( .I ( HFSNET_7 ) , .ZN ( tmp_net303 ) ) ;
nr02d0 ctmTdsLR_1_1547 ( .A1 ( tmp_net304 ) , .A2 ( n166 ) , .ZN ( B[90] ) ) ;
inv0d0 ctmTdsLR_2_1548 ( .I ( HFSNET_6 ) , .ZN ( tmp_net304 ) ) ;
nr02d0 ctmTdsLR_1_1549 ( .A1 ( tmp_net305 ) , .A2 ( n163 ) , .ZN ( B[93] ) ) ;
inv0d0 ctmTdsLR_2_1550 ( .I ( HFSNET_7 ) , .ZN ( tmp_net305 ) ) ;
nr02d0 ctmTdsLR_1_1551 ( .A1 ( tmp_net306 ) , .A2 ( n161 ) , .ZN ( B[94] ) ) ;
inv0d0 ctmTdsLR_2_1552 ( .I ( HFSNET_6 ) , .ZN ( tmp_net306 ) ) ;
endmodule


module addr_counter_WIDTH7_MAX_COUNT127_1 ( clk , rst , en , sensor_sel , 
    HFSNET_3 , HFSNET_4 , HFSNET_5 , HFSNET_8 , HFSNET_10 , HFSNET_11 , 
    HFSNET_12 , HFSNET_13 , HFSNET_14 , HFSNET_15 , HFSNET_16 , HFSNET_17 , 
    HFSNET_18 , HFSNET_19 , HFSNET_20 , HFSNET_21 ) ;
input  clk ;
input  rst ;
input  en ;
output [127:0] sensor_sel ;
input  HFSNET_3 ;
input  HFSNET_4 ;
input  HFSNET_5 ;
input  HFSNET_8 ;
input  HFSNET_10 ;
input  HFSNET_11 ;
input  HFSNET_12 ;
input  HFSNET_13 ;
input  HFSNET_14 ;
input  HFSNET_15 ;
input  HFSNET_16 ;
input  HFSNET_17 ;
input  HFSNET_18 ;
input  HFSNET_19 ;
input  HFSNET_20 ;
input  HFSNET_21 ;

wire [6:0] cnt ;

aor22d1 U3 ( .A1 ( HFSNET_7 ) , .A2 ( cnt[6] ) , .B1 ( N12 ) , .B2 ( n83 ) , 
    .Z ( n80 ) ) ;
aor22d1 U4 ( .A1 ( HFSNET_7 ) , .A2 ( cnt[5] ) , .B1 ( N11 ) , .B2 ( n83 ) , 
    .Z ( n79 ) ) ;
aor22d1 U5 ( .A1 ( HFSNET_7 ) , .A2 ( cnt[4] ) , .B1 ( N10 ) , .B2 ( n83 ) , 
    .Z ( n78 ) ) ;
aor22d1 U7 ( .A1 ( HFSNET_7 ) , .A2 ( cnt[3] ) , .B1 ( N9 ) , .B2 ( n83 ) , 
    .Z ( n77 ) ) ;
aor22d1 U8 ( .A1 ( HFSNET_7 ) , .A2 ( cnt[2] ) , .B1 ( N8 ) , .B2 ( n83 ) , 
    .Z ( n76 ) ) ;
aor22d1 U9 ( .A1 ( HFSNET_7 ) , .A2 ( cnt[1] ) , .B1 ( N7 ) , .B2 ( n83 ) , 
    .Z ( n75 ) ) ;
aor22d1 U11 ( .A1 ( HFSNET_7 ) , .A2 ( cnt[0] ) , .B1 ( N6 ) , .B2 ( n83 ) , 
    .Z ( n74 ) ) ;
aoim21d1 U12 ( .B1 ( n82 ) , .B2 ( n81 ) , .A ( HFSNET_7 ) , .ZN ( n83 ) ) ;
nd04d0 U14 ( .A1 ( cnt[3] ) , .A2 ( cnt[2] ) , .A3 ( cnt[1] ) , 
    .A4 ( cnt[0] ) , .ZN ( n82 ) ) ;
an02d0 U16 ( .A1 ( N149 ) , .A2 ( HFSNET_9 ) , .Z ( N277 ) ) ;
an02d0 U17 ( .A1 ( N148 ) , .A2 ( HFSNET_9 ) , .Z ( N276 ) ) ;
an02d0 U18 ( .A1 ( N147 ) , .A2 ( HFSNET_9 ) , .Z ( N275 ) ) ;
an02d0 U19 ( .A1 ( N146 ) , .A2 ( HFSNET_9 ) , .Z ( N274 ) ) ;
an02d0 U20 ( .A1 ( N145 ) , .A2 ( HFSNET_9 ) , .Z ( N273 ) ) ;
an02d0 U21 ( .A1 ( N144 ) , .A2 ( HFSNET_9 ) , .Z ( N272 ) ) ;
an02d0 U22 ( .A1 ( N143 ) , .A2 ( HFSNET_9 ) , .Z ( N271 ) ) ;
an02d0 U23 ( .A1 ( N142 ) , .A2 ( HFSNET_9 ) , .Z ( N270 ) ) ;
an02d0 U24 ( .A1 ( N141 ) , .A2 ( HFSNET_9 ) , .Z ( N269 ) ) ;
an02d0 U25 ( .A1 ( N140 ) , .A2 ( HFSNET_9 ) , .Z ( N268 ) ) ;
an02d0 U26 ( .A1 ( N139 ) , .A2 ( HFSNET_9 ) , .Z ( N267 ) ) ;
an02d0 U27 ( .A1 ( N138 ) , .A2 ( HFSNET_11 ) , .Z ( N266 ) ) ;
an02d0 U28 ( .A1 ( N137 ) , .A2 ( en ) , .Z ( N265 ) ) ;
an02d0 U29 ( .A1 ( N136 ) , .A2 ( HFSNET_8 ) , .Z ( N264 ) ) ;
an02d0 U30 ( .A1 ( N135 ) , .A2 ( en ) , .Z ( N263 ) ) ;
an02d0 U31 ( .A1 ( N134 ) , .A2 ( HFSNET_9 ) , .Z ( N262 ) ) ;
an02d0 U32 ( .A1 ( N133 ) , .A2 ( HFSNET_9 ) , .Z ( N261 ) ) ;
an02d0 U33 ( .A1 ( N132 ) , .A2 ( HFSNET_10 ) , .Z ( N260 ) ) ;
an02d0 U34 ( .A1 ( N131 ) , .A2 ( en ) , .Z ( N259 ) ) ;
an02d0 U35 ( .A1 ( N130 ) , .A2 ( HFSNET_11 ) , .Z ( N258 ) ) ;
an02d0 U36 ( .A1 ( N129 ) , .A2 ( HFSNET_11 ) , .Z ( N257 ) ) ;
an02d0 U37 ( .A1 ( N128 ) , .A2 ( HFSNET_10 ) , .Z ( N256 ) ) ;
an02d0 U38 ( .A1 ( N127 ) , .A2 ( en ) , .Z ( N255 ) ) ;
an02d0 U39 ( .A1 ( N126 ) , .A2 ( HFSNET_10 ) , .Z ( N254 ) ) ;
an02d0 U40 ( .A1 ( N125 ) , .A2 ( en ) , .Z ( N253 ) ) ;
an02d0 U41 ( .A1 ( N124 ) , .A2 ( HFSNET_10 ) , .Z ( N252 ) ) ;
an02d0 U42 ( .A1 ( N123 ) , .A2 ( HFSNET_9 ) , .Z ( N251 ) ) ;
an02d0 U43 ( .A1 ( N122 ) , .A2 ( HFSNET_8 ) , .Z ( N250 ) ) ;
an02d0 U44 ( .A1 ( N121 ) , .A2 ( en ) , .Z ( N249 ) ) ;
an02d0 U45 ( .A1 ( N120 ) , .A2 ( HFSNET_8 ) , .Z ( N248 ) ) ;
an02d0 U46 ( .A1 ( N119 ) , .A2 ( en ) , .Z ( N247 ) ) ;
an02d0 U47 ( .A1 ( N118 ) , .A2 ( HFSNET_8 ) , .Z ( N246 ) ) ;
an02d0 U48 ( .A1 ( N117 ) , .A2 ( en ) , .Z ( N245 ) ) ;
an02d0 U49 ( .A1 ( N116 ) , .A2 ( HFSNET_11 ) , .Z ( N244 ) ) ;
an02d0 U50 ( .A1 ( N115 ) , .A2 ( en ) , .Z ( N243 ) ) ;
an02d0 U51 ( .A1 ( N114 ) , .A2 ( HFSNET_11 ) , .Z ( N242 ) ) ;
an02d0 U52 ( .A1 ( N113 ) , .A2 ( en ) , .Z ( N241 ) ) ;
an02d0 U53 ( .A1 ( N112 ) , .A2 ( HFSNET_11 ) , .Z ( N240 ) ) ;
an02d0 U54 ( .A1 ( N111 ) , .A2 ( en ) , .Z ( N239 ) ) ;
an02d0 U55 ( .A1 ( N110 ) , .A2 ( HFSNET_11 ) , .Z ( N238 ) ) ;
an02d0 U56 ( .A1 ( N109 ) , .A2 ( en ) , .Z ( N237 ) ) ;
an02d0 U57 ( .A1 ( N108 ) , .A2 ( en ) , .Z ( N236 ) ) ;
an02d0 U58 ( .A1 ( N107 ) , .A2 ( en ) , .Z ( N235 ) ) ;
an02d0 U59 ( .A1 ( N106 ) , .A2 ( HFSNET_11 ) , .Z ( N234 ) ) ;
an02d0 U60 ( .A1 ( N105 ) , .A2 ( en ) , .Z ( N233 ) ) ;
an02d0 U61 ( .A1 ( N104 ) , .A2 ( HFSNET_11 ) , .Z ( N232 ) ) ;
an02d0 U62 ( .A1 ( N103 ) , .A2 ( HFSNET_11 ) , .Z ( N231 ) ) ;
an02d0 U63 ( .A1 ( N102 ) , .A2 ( HFSNET_11 ) , .Z ( N230 ) ) ;
an02d0 U64 ( .A1 ( N101 ) , .A2 ( HFSNET_10 ) , .Z ( N229 ) ) ;
an02d0 U65 ( .A1 ( N100 ) , .A2 ( HFSNET_10 ) , .Z ( N228 ) ) ;
an02d0 U66 ( .A1 ( N99 ) , .A2 ( HFSNET_10 ) , .Z ( N227 ) ) ;
an02d0 U67 ( .A1 ( N98 ) , .A2 ( HFSNET_10 ) , .Z ( N226 ) ) ;
an02d0 U68 ( .A1 ( N97 ) , .A2 ( HFSNET_10 ) , .Z ( N225 ) ) ;
an02d0 U69 ( .A1 ( N96 ) , .A2 ( HFSNET_10 ) , .Z ( N224 ) ) ;
an02d0 U70 ( .A1 ( N95 ) , .A2 ( HFSNET_10 ) , .Z ( N223 ) ) ;
an02d0 U71 ( .A1 ( N94 ) , .A2 ( HFSNET_10 ) , .Z ( N222 ) ) ;
an02d0 U72 ( .A1 ( N93 ) , .A2 ( en ) , .Z ( N221 ) ) ;
an02d0 U73 ( .A1 ( N92 ) , .A2 ( HFSNET_8 ) , .Z ( N220 ) ) ;
an02d0 U74 ( .A1 ( N91 ) , .A2 ( en ) , .Z ( N219 ) ) ;
an02d0 U75 ( .A1 ( N90 ) , .A2 ( HFSNET_8 ) , .Z ( N218 ) ) ;
an02d0 U76 ( .A1 ( N89 ) , .A2 ( en ) , .Z ( N217 ) ) ;
an02d0 U77 ( .A1 ( N88 ) , .A2 ( HFSNET_8 ) , .Z ( N216 ) ) ;
an02d0 U78 ( .A1 ( N87 ) , .A2 ( en ) , .Z ( N215 ) ) ;
an02d0 U79 ( .A1 ( N86 ) , .A2 ( HFSNET_8 ) , .Z ( N214 ) ) ;
an02d0 U80 ( .A1 ( N85 ) , .A2 ( HFSNET_9 ) , .Z ( N213 ) ) ;
an02d0 U81 ( .A1 ( N84 ) , .A2 ( HFSNET_9 ) , .Z ( N212 ) ) ;
an02d0 U82 ( .A1 ( N83 ) , .A2 ( HFSNET_9 ) , .Z ( N211 ) ) ;
an02d0 U83 ( .A1 ( N82 ) , .A2 ( HFSNET_9 ) , .Z ( N210 ) ) ;
an02d0 U84 ( .A1 ( N81 ) , .A2 ( HFSNET_9 ) , .Z ( N209 ) ) ;
an02d0 U85 ( .A1 ( N80 ) , .A2 ( HFSNET_9 ) , .Z ( N208 ) ) ;
an02d0 U86 ( .A1 ( N79 ) , .A2 ( HFSNET_9 ) , .Z ( N207 ) ) ;
an02d0 U87 ( .A1 ( N78 ) , .A2 ( HFSNET_9 ) , .Z ( N206 ) ) ;
an02d0 U88 ( .A1 ( N77 ) , .A2 ( HFSNET_9 ) , .Z ( N205 ) ) ;
an02d0 U89 ( .A1 ( N76 ) , .A2 ( HFSNET_9 ) , .Z ( N204 ) ) ;
an02d0 U90 ( .A1 ( N75 ) , .A2 ( HFSNET_9 ) , .Z ( N203 ) ) ;
an02d0 U91 ( .A1 ( N74 ) , .A2 ( HFSNET_9 ) , .Z ( N202 ) ) ;
an02d0 U92 ( .A1 ( N73 ) , .A2 ( HFSNET_9 ) , .Z ( N201 ) ) ;
an02d0 U93 ( .A1 ( N72 ) , .A2 ( HFSNET_9 ) , .Z ( N200 ) ) ;
an02d0 U94 ( .A1 ( N71 ) , .A2 ( HFSNET_9 ) , .Z ( N199 ) ) ;
an02d0 U95 ( .A1 ( N70 ) , .A2 ( HFSNET_9 ) , .Z ( N198 ) ) ;
an02d0 U96 ( .A1 ( N69 ) , .A2 ( HFSNET_9 ) , .Z ( N197 ) ) ;
an02d0 U97 ( .A1 ( N68 ) , .A2 ( HFSNET_10 ) , .Z ( N196 ) ) ;
an02d0 U98 ( .A1 ( N67 ) , .A2 ( HFSNET_9 ) , .Z ( N195 ) ) ;
an02d0 U99 ( .A1 ( N66 ) , .A2 ( HFSNET_10 ) , .Z ( N194 ) ) ;
an02d0 U100 ( .A1 ( N65 ) , .A2 ( HFSNET_8 ) , .Z ( N193 ) ) ;
an02d0 U101 ( .A1 ( N64 ) , .A2 ( HFSNET_10 ) , .Z ( N192 ) ) ;
an02d0 U102 ( .A1 ( N63 ) , .A2 ( HFSNET_9 ) , .Z ( N191 ) ) ;
an02d0 U103 ( .A1 ( N62 ) , .A2 ( HFSNET_10 ) , .Z ( N190 ) ) ;
an02d0 U104 ( .A1 ( N61 ) , .A2 ( HFSNET_9 ) , .Z ( N189 ) ) ;
an02d0 U105 ( .A1 ( N60 ) , .A2 ( HFSNET_10 ) , .Z ( N188 ) ) ;
an02d0 U106 ( .A1 ( N59 ) , .A2 ( HFSNET_9 ) , .Z ( N187 ) ) ;
an02d0 U107 ( .A1 ( N58 ) , .A2 ( HFSNET_8 ) , .Z ( N186 ) ) ;
an02d0 U108 ( .A1 ( N57 ) , .A2 ( en ) , .Z ( N185 ) ) ;
an02d0 U109 ( .A1 ( N56 ) , .A2 ( HFSNET_8 ) , .Z ( N184 ) ) ;
an02d0 U110 ( .A1 ( N55 ) , .A2 ( en ) , .Z ( N183 ) ) ;
an02d0 U111 ( .A1 ( N54 ) , .A2 ( HFSNET_8 ) , .Z ( N182 ) ) ;
an02d0 U112 ( .A1 ( N53 ) , .A2 ( en ) , .Z ( N181 ) ) ;
an02d0 U113 ( .A1 ( N52 ) , .A2 ( HFSNET_8 ) , .Z ( N180 ) ) ;
an02d0 U114 ( .A1 ( N51 ) , .A2 ( en ) , .Z ( N179 ) ) ;
an02d0 U115 ( .A1 ( N50 ) , .A2 ( HFSNET_11 ) , .Z ( N178 ) ) ;
an02d0 U116 ( .A1 ( N49 ) , .A2 ( en ) , .Z ( N177 ) ) ;
an02d0 U117 ( .A1 ( N48 ) , .A2 ( HFSNET_11 ) , .Z ( N176 ) ) ;
an02d0 U118 ( .A1 ( N47 ) , .A2 ( en ) , .Z ( N175 ) ) ;
an02d0 U119 ( .A1 ( N46 ) , .A2 ( HFSNET_11 ) , .Z ( N174 ) ) ;
an02d0 U120 ( .A1 ( N45 ) , .A2 ( en ) , .Z ( N173 ) ) ;
an02d0 U121 ( .A1 ( N44 ) , .A2 ( HFSNET_11 ) , .Z ( N172 ) ) ;
an02d0 U122 ( .A1 ( N43 ) , .A2 ( HFSNET_11 ) , .Z ( N171 ) ) ;
an02d0 U123 ( .A1 ( N42 ) , .A2 ( HFSNET_11 ) , .Z ( N170 ) ) ;
an02d0 U124 ( .A1 ( N41 ) , .A2 ( en ) , .Z ( N169 ) ) ;
an02d0 U125 ( .A1 ( N40 ) , .A2 ( HFSNET_11 ) , .Z ( N168 ) ) ;
an02d0 U126 ( .A1 ( N39 ) , .A2 ( HFSNET_11 ) , .Z ( N167 ) ) ;
an02d0 U127 ( .A1 ( N38 ) , .A2 ( HFSNET_11 ) , .Z ( N166 ) ) ;
an02d0 U128 ( .A1 ( N37 ) , .A2 ( HFSNET_8 ) , .Z ( N165 ) ) ;
an02d0 U129 ( .A1 ( N36 ) , .A2 ( HFSNET_8 ) , .Z ( N164 ) ) ;
an02d0 U130 ( .A1 ( N35 ) , .A2 ( HFSNET_8 ) , .Z ( N163 ) ) ;
an02d0 U131 ( .A1 ( N34 ) , .A2 ( HFSNET_8 ) , .Z ( N162 ) ) ;
an02d0 U132 ( .A1 ( N33 ) , .A2 ( HFSNET_8 ) , .Z ( N161 ) ) ;
an02d0 U133 ( .A1 ( N32 ) , .A2 ( HFSNET_8 ) , .Z ( N160 ) ) ;
an02d0 U134 ( .A1 ( N31 ) , .A2 ( HFSNET_8 ) , .Z ( N159 ) ) ;
an02d0 U135 ( .A1 ( N30 ) , .A2 ( HFSNET_8 ) , .Z ( N158 ) ) ;
an02d0 U136 ( .A1 ( N29 ) , .A2 ( HFSNET_11 ) , .Z ( N157 ) ) ;
an02d0 U137 ( .A1 ( N28 ) , .A2 ( HFSNET_11 ) , .Z ( N156 ) ) ;
an02d0 U138 ( .A1 ( N27 ) , .A2 ( HFSNET_11 ) , .Z ( N155 ) ) ;
an02d0 U139 ( .A1 ( N26 ) , .A2 ( HFSNET_11 ) , .Z ( N154 ) ) ;
an02d0 U140 ( .A1 ( N25 ) , .A2 ( en ) , .Z ( N153 ) ) ;
an02d0 U141 ( .A1 ( N24 ) , .A2 ( HFSNET_11 ) , .Z ( N152 ) ) ;
an02d0 U142 ( .A1 ( N23 ) , .A2 ( HFSNET_11 ) , .Z ( N151 ) ) ;
an02d0 U143 ( .A1 ( N22 ) , .A2 ( HFSNET_11 ) , .Z ( N150 ) ) ;
addr_counter_WIDTH7_MAX_COUNT127_1_DW01_ash_0 sll_320 (
    .A ( { 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b1 } ) ,
    .DATA_TC ( 1'b0 ) , .SH ( cnt ) , .SH_TC ( 1'b0 ) ,
    .B ( { N149 , N148 , N147 , N146 , N145 , N144 , N143 , N142 , N141 , 
        N140 , N139 , N138 , N137 , N136 , N135 , N134 , N133 , N132 , N131 , 
        N130 , N129 , N128 , N127 , N126 , N125 , N124 , N123 , N122 , N121 , 
        N120 , N119 , N118 , N117 , N116 , N115 , N114 , N113 , N112 , N111 , 
        N110 , N109 , N108 , N107 , N106 , N105 , N104 , N103 , N102 , N101 , 
        N100 , N99 , N98 , N97 , N96 , N95 , N94 , N93 , N92 , N91 , N90 , 
        N89 , N88 , N87 , N86 , N85 , N84 , N83 , N82 , N81 , N80 , N79 , 
        N78 , N77 , N76 , N75 , N74 , N73 , N72 , N71 , N70 , N69 , N68 , 
        N67 , N66 , N65 , N64 , N63 , N62 , N61 , N60 , N59 , N58 , N57 , 
        N56 , N55 , N54 , N53 , N52 , N51 , N50 , N49 , N48 , N47 , N46 , 
        N45 , N44 , N43 , N42 , N41 , N40 , N39 , N38 , N37 , N36 , N35 , 
        N34 , N33 , N32 , N31 , N30 , N29 , N28 , N27 , N26 , N25 , N24 , 
        N23 , N22 } ) ,
    .HFSNET_8 ( cnt[6] ) ) ;
addr_counter_WIDTH7_MAX_COUNT127_1_DW01_inc_0_DW01_inc_17 add_313 ( 
    .A ( cnt ) ,
    .SUM ( { N12 , N11 , N10 , N9 , N8 , N7 , N6 } ) ) ;
dfcrq1 \sensor_sel_reg[127] ( .D ( N277 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[127] ) ) ;
dfcrq1 \sensor_sel_reg[126] ( .D ( N276 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_16 ) , .Q ( sensor_sel[126] ) ) ;
dfcrq1 \sensor_sel_reg[125] ( .D ( N275 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[125] ) ) ;
dfcrq1 \sensor_sel_reg[124] ( .D ( N274 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_16 ) , .Q ( sensor_sel[124] ) ) ;
dfcrq1 \sensor_sel_reg[123] ( .D ( N273 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[123] ) ) ;
dfcrq1 \sensor_sel_reg[122] ( .D ( N272 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[122] ) ) ;
dfcrq1 \sensor_sel_reg[121] ( .D ( N271 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_16 ) , .Q ( sensor_sel[121] ) ) ;
dfcrq1 \sensor_sel_reg[120] ( .D ( N270 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_16 ) , .Q ( sensor_sel[120] ) ) ;
dfcrq1 \sensor_sel_reg[119] ( .D ( N269 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[119] ) ) ;
dfcrq1 \sensor_sel_reg[118] ( .D ( N268 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_16 ) , .Q ( sensor_sel[118] ) ) ;
dfcrq1 \sensor_sel_reg[117] ( .D ( N267 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[117] ) ) ;
dfcrq1 \sensor_sel_reg[116] ( .D ( N266 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_20 ) , .Q ( sensor_sel[116] ) ) ;
dfcrq1 \sensor_sel_reg[115] ( .D ( N265 ) , .CP ( HFSNET_5 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[115] ) ) ;
dfcrq1 \sensor_sel_reg[114] ( .D ( N264 ) , .CP ( clk ) , .CDN ( HFSNET_21 ) , 
    .Q ( sensor_sel[114] ) ) ;
dfcrq1 \sensor_sel_reg[113] ( .D ( N263 ) , .CP ( HFSNET_5 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[113] ) ) ;
dfcrq1 \sensor_sel_reg[112] ( .D ( N262 ) , .CP ( clk ) , .CDN ( HFSNET_21 ) , 
    .Q ( sensor_sel[112] ) ) ;
dfcrq1 \sensor_sel_reg[111] ( .D ( N261 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[111] ) ) ;
dfcrq1 \sensor_sel_reg[110] ( .D ( N260 ) , .CP ( clk ) , .CDN ( HFSNET_21 ) , 
    .Q ( sensor_sel[110] ) ) ;
dfcrq1 \sensor_sel_reg[109] ( .D ( N259 ) , .CP ( HFSNET_5 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[109] ) ) ;
dfcrq1 \sensor_sel_reg[108] ( .D ( N258 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_20 ) , .Q ( sensor_sel[108] ) ) ;
dfcrq1 \sensor_sel_reg[107] ( .D ( N257 ) , .CP ( HFSNET_2 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[107] ) ) ;
dfcrq1 \sensor_sel_reg[106] ( .D ( N256 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_17 ) , .Q ( sensor_sel[106] ) ) ;
dfcrq1 \sensor_sel_reg[105] ( .D ( N255 ) , .CP ( HFSNET_5 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[105] ) ) ;
dfcrq1 \sensor_sel_reg[104] ( .D ( N254 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_17 ) , .Q ( sensor_sel[104] ) ) ;
dfcrq1 \sensor_sel_reg[103] ( .D ( N253 ) , .CP ( HFSNET_5 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[103] ) ) ;
dfcrq1 \sensor_sel_reg[102] ( .D ( N252 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_19 ) , .Q ( sensor_sel[102] ) ) ;
dfcrq1 \sensor_sel_reg[101] ( .D ( N251 ) , .CP ( HFSNET_5 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[101] ) ) ;
dfcrq1 \sensor_sel_reg[100] ( .D ( N250 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_20 ) , .Q ( sensor_sel[100] ) ) ;
dfcrq1 \sensor_sel_reg[99] ( .D ( N249 ) , .CP ( HFSNET_2 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[99] ) ) ;
dfcrq1 \sensor_sel_reg[98] ( .D ( N248 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_20 ) , .Q ( sensor_sel[98] ) ) ;
dfcrq1 \sensor_sel_reg[97] ( .D ( N247 ) , .CP ( HFSNET_2 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[97] ) ) ;
dfcrq1 \sensor_sel_reg[96] ( .D ( N246 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_20 ) , .Q ( sensor_sel[96] ) ) ;
dfcrq1 \sensor_sel_reg[95] ( .D ( N245 ) , .CP ( HFSNET_2 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[95] ) ) ;
dfcrq1 \sensor_sel_reg[94] ( .D ( N244 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_20 ) , .Q ( sensor_sel[94] ) ) ;
dfcrq1 \sensor_sel_reg[93] ( .D ( N243 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_13 ) , .Q ( sensor_sel[93] ) ) ;
dfcrq1 \sensor_sel_reg[92] ( .D ( N242 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_20 ) , .Q ( sensor_sel[92] ) ) ;
dfcrq1 \sensor_sel_reg[91] ( .D ( N241 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_13 ) , .Q ( sensor_sel[91] ) ) ;
dfcrq1 \sensor_sel_reg[90] ( .D ( N240 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_20 ) , .Q ( sensor_sel[90] ) ) ;
dfcrq1 \sensor_sel_reg[89] ( .D ( N239 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_13 ) , .Q ( sensor_sel[89] ) ) ;
dfcrq1 \sensor_sel_reg[88] ( .D ( N238 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_14 ) , .Q ( sensor_sel[88] ) ) ;
dfcrq1 \sensor_sel_reg[87] ( .D ( N237 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_13 ) , .Q ( sensor_sel[87] ) ) ;
dfcrq1 \sensor_sel_reg[86] ( .D ( N236 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_13 ) , .Q ( sensor_sel[86] ) ) ;
dfcrq1 \sensor_sel_reg[85] ( .D ( N235 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_13 ) , .Q ( sensor_sel[85] ) ) ;
dfcrq1 \sensor_sel_reg[84] ( .D ( N234 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_13 ) , .Q ( sensor_sel[84] ) ) ;
dfcrq1 \sensor_sel_reg[83] ( .D ( N233 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_13 ) , .Q ( sensor_sel[83] ) ) ;
dfcrq1 \sensor_sel_reg[82] ( .D ( N232 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_14 ) , .Q ( sensor_sel[82] ) ) ;
dfcrq1 \sensor_sel_reg[81] ( .D ( N231 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_13 ) , .Q ( sensor_sel[81] ) ) ;
dfcrq1 \sensor_sel_reg[80] ( .D ( N230 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_17 ) , .Q ( sensor_sel[80] ) ) ;
dfcrq1 \sensor_sel_reg[79] ( .D ( N229 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_17 ) , .Q ( sensor_sel[79] ) ) ;
dfcrq1 \sensor_sel_reg[78] ( .D ( N228 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_19 ) , .Q ( sensor_sel[78] ) ) ;
dfcrq1 \sensor_sel_reg[77] ( .D ( N227 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_17 ) , .Q ( sensor_sel[77] ) ) ;
dfcrq1 \sensor_sel_reg[76] ( .D ( N226 ) , .CP ( clk ) , .CDN ( HFSNET_19 ) , 
    .Q ( sensor_sel[76] ) ) ;
dfcrq1 \sensor_sel_reg[75] ( .D ( N225 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_17 ) , .Q ( sensor_sel[75] ) ) ;
dfcrq1 \sensor_sel_reg[74] ( .D ( N224 ) , .CP ( clk ) , .CDN ( HFSNET_19 ) , 
    .Q ( sensor_sel[74] ) ) ;
dfcrq1 \sensor_sel_reg[73] ( .D ( N223 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_17 ) , .Q ( sensor_sel[73] ) ) ;
dfcrq1 \sensor_sel_reg[72] ( .D ( N222 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_19 ) , .Q ( sensor_sel[72] ) ) ;
dfcrq1 \sensor_sel_reg[71] ( .D ( N221 ) , .CP ( HFSNET_5 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[71] ) ) ;
dfcrq1 \sensor_sel_reg[70] ( .D ( N220 ) , .CP ( clk ) , .CDN ( HFSNET_21 ) , 
    .Q ( sensor_sel[70] ) ) ;
dfcrq1 \sensor_sel_reg[69] ( .D ( N219 ) , .CP ( HFSNET_2 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[69] ) ) ;
dfcrq1 \sensor_sel_reg[68] ( .D ( N218 ) , .CP ( clk ) , .CDN ( HFSNET_21 ) , 
    .Q ( sensor_sel[68] ) ) ;
dfcrq1 \sensor_sel_reg[67] ( .D ( N217 ) , .CP ( HFSNET_5 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[67] ) ) ;
dfcrq1 \sensor_sel_reg[66] ( .D ( N216 ) , .CP ( clk ) , .CDN ( HFSNET_21 ) , 
    .Q ( sensor_sel[66] ) ) ;
dfcrq1 \sensor_sel_reg[65] ( .D ( N215 ) , .CP ( HFSNET_5 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[65] ) ) ;
dfcrq1 \sensor_sel_reg[64] ( .D ( N214 ) , .CP ( clk ) , .CDN ( HFSNET_21 ) , 
    .Q ( sensor_sel[64] ) ) ;
dfcrq1 \sensor_sel_reg[63] ( .D ( N213 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[63] ) ) ;
dfcrq1 \sensor_sel_reg[62] ( .D ( N212 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_17 ) , .Q ( sensor_sel[62] ) ) ;
dfcrq1 \sensor_sel_reg[61] ( .D ( N211 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_16 ) , .Q ( sensor_sel[61] ) ) ;
dfcrq1 \sensor_sel_reg[60] ( .D ( N210 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_17 ) , .Q ( sensor_sel[60] ) ) ;
dfcrq1 \sensor_sel_reg[59] ( .D ( N209 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_16 ) , .Q ( sensor_sel[59] ) ) ;
dfcrq1 \sensor_sel_reg[58] ( .D ( N208 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_17 ) , .Q ( sensor_sel[58] ) ) ;
dfcrq1 \sensor_sel_reg[57] ( .D ( N207 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_16 ) , .Q ( sensor_sel[57] ) ) ;
dfcrq1 \sensor_sel_reg[56] ( .D ( N206 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_16 ) , .Q ( sensor_sel[56] ) ) ;
dfcrq1 \sensor_sel_reg[55] ( .D ( N205 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_16 ) , .Q ( sensor_sel[55] ) ) ;
dfcrq1 \sensor_sel_reg[54] ( .D ( N204 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_17 ) , .Q ( sensor_sel[54] ) ) ;
dfcrq1 \sensor_sel_reg[53] ( .D ( N203 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[53] ) ) ;
dfcrq1 \sensor_sel_reg[52] ( .D ( N202 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_17 ) , .Q ( sensor_sel[52] ) ) ;
dfcrq1 \sensor_sel_reg[51] ( .D ( N201 ) , .CP ( HFSNET_5 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[51] ) ) ;
dfcrq1 \sensor_sel_reg[50] ( .D ( N200 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_17 ) , .Q ( sensor_sel[50] ) ) ;
dfcrq1 \sensor_sel_reg[49] ( .D ( N199 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[49] ) ) ;
dfcrq1 \sensor_sel_reg[48] ( .D ( N198 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_17 ) , .Q ( sensor_sel[48] ) ) ;
dfcrq1 \sensor_sel_reg[47] ( .D ( N197 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[47] ) ) ;
dfcrq1 \sensor_sel_reg[46] ( .D ( N196 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_17 ) , .Q ( sensor_sel[46] ) ) ;
dfcrq1 \sensor_sel_reg[45] ( .D ( N195 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[45] ) ) ;
dfcrq1 \sensor_sel_reg[44] ( .D ( N194 ) , .CP ( clk ) , .CDN ( HFSNET_21 ) , 
    .Q ( sensor_sel[44] ) ) ;
dfcrq1 \sensor_sel_reg[43] ( .D ( N193 ) , .CP ( HFSNET_2 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[43] ) ) ;
dfcrq1 \sensor_sel_reg[42] ( .D ( N192 ) , .CP ( clk ) , .CDN ( HFSNET_19 ) , 
    .Q ( sensor_sel[42] ) ) ;
dfcrq1 \sensor_sel_reg[41] ( .D ( N191 ) , .CP ( HFSNET_5 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[41] ) ) ;
dfcrq1 \sensor_sel_reg[40] ( .D ( N190 ) , .CP ( clk ) , .CDN ( HFSNET_21 ) , 
    .Q ( sensor_sel[40] ) ) ;
dfcrq1 \sensor_sel_reg[39] ( .D ( N189 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[39] ) ) ;
dfcrq1 \sensor_sel_reg[38] ( .D ( N188 ) , .CP ( clk ) , .CDN ( HFSNET_19 ) , 
    .Q ( sensor_sel[38] ) ) ;
dfcrq1 \sensor_sel_reg[37] ( .D ( N187 ) , .CP ( HFSNET_5 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[37] ) ) ;
dfcrq1 \sensor_sel_reg[36] ( .D ( N186 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[36] ) ) ;
dfcrq1 \sensor_sel_reg[35] ( .D ( N185 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_13 ) , .Q ( sensor_sel[35] ) ) ;
dfcrq1 \sensor_sel_reg[34] ( .D ( N184 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[34] ) ) ;
dfcrq1 \sensor_sel_reg[33] ( .D ( N183 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_13 ) , .Q ( sensor_sel[33] ) ) ;
dfcrq1 \sensor_sel_reg[32] ( .D ( N182 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_20 ) , .Q ( sensor_sel[32] ) ) ;
dfcrq1 \sensor_sel_reg[31] ( .D ( N181 ) , .CP ( HFSNET_2 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[31] ) ) ;
dfcrq1 \sensor_sel_reg[30] ( .D ( N180 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_20 ) , .Q ( sensor_sel[30] ) ) ;
dfcrq1 \sensor_sel_reg[29] ( .D ( N179 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_13 ) , .Q ( sensor_sel[29] ) ) ;
dfcrq1 \sensor_sel_reg[28] ( .D ( N178 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_20 ) , .Q ( sensor_sel[28] ) ) ;
dfcrq1 \sensor_sel_reg[27] ( .D ( N177 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_13 ) , .Q ( sensor_sel[27] ) ) ;
dfcrq1 \sensor_sel_reg[26] ( .D ( N176 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_15 ) , .Q ( sensor_sel[26] ) ) ;
dfcrq1 \sensor_sel_reg[25] ( .D ( N175 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_13 ) , .Q ( sensor_sel[25] ) ) ;
dfcrq1 \sensor_sel_reg[24] ( .D ( N174 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_20 ) , .Q ( sensor_sel[24] ) ) ;
dfcrq1 \sensor_sel_reg[23] ( .D ( N173 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_13 ) , .Q ( sensor_sel[23] ) ) ;
dfcrq1 \sensor_sel_reg[22] ( .D ( N172 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_20 ) , .Q ( sensor_sel[22] ) ) ;
dfcrq1 \sensor_sel_reg[21] ( .D ( N171 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_14 ) , .Q ( sensor_sel[21] ) ) ;
dfcrq1 \sensor_sel_reg[20] ( .D ( N170 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_15 ) , .Q ( sensor_sel[20] ) ) ;
dfcrq1 \sensor_sel_reg[19] ( .D ( N169 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_13 ) , .Q ( sensor_sel[19] ) ) ;
dfcrq1 \sensor_sel_reg[18] ( .D ( N168 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_20 ) , .Q ( sensor_sel[18] ) ) ;
dfcrq1 \sensor_sel_reg[17] ( .D ( N167 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_14 ) , .Q ( sensor_sel[17] ) ) ;
dfcrq1 \sensor_sel_reg[16] ( .D ( N166 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_20 ) , .Q ( sensor_sel[16] ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N165 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_14 ) , .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N164 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_20 ) , .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N163 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_15 ) , .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N162 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_15 ) , .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N161 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_15 ) , .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N160 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_15 ) , .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N159 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_15 ) , .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N158 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_20 ) , .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N157 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_20 ) , .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N156 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_20 ) , .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N155 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_14 ) , .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N154 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_20 ) , .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N153 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_14 ) , .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N152 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_20 ) , .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N151 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_15 ) , .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N150 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_20 ) , .Q ( sensor_sel[0] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n75 ) , .CP ( HFSNET_5 ) , .CDN ( HFSNET_16 ) , 
    .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n74 ) , .CP ( HFSNET_5 ) , .CDN ( HFSNET_16 ) , 
    .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n76 ) , .CP ( HFSNET_5 ) , .CDN ( HFSNET_16 ) , 
    .Q ( cnt[2] ) ) ;
dfcrq1 \cnt_reg[6] ( .D ( n80 ) , .CP ( HFSNET_5 ) , .CDN ( HFSNET_18 ) , 
    .Q ( cnt[6] ) ) ;
dfcrq1 \cnt_reg[4] ( .D ( n78 ) , .CP ( HFSNET_5 ) , .CDN ( HFSNET_16 ) , 
    .Q ( cnt[4] ) ) ;
dfcrq1 \cnt_reg[5] ( .D ( n79 ) , .CP ( HFSNET_5 ) , .CDN ( HFSNET_18 ) , 
    .Q ( cnt[5] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n77 ) , .CP ( HFSNET_5 ) , .CDN ( HFSNET_16 ) , 
    .Q ( cnt[3] ) ) ;
inv0d0 HFSINV_4876_75 ( .I ( HFSNET_12 ) , .ZN ( HFSNET_7 ) ) ;
buffd1 HFSBUF_4899_77 ( .I ( HFSNET_11 ) , .Z ( HFSNET_9 ) ) ;
buffd3 HFSBUF_2136_45 ( .I ( HFSNET_5 ) , .Z ( HFSNET_1 ) ) ;
buffd3 HFSBUF_1760_46 ( .I ( HFSNET_4 ) , .Z ( HFSNET_2 ) ) ;
nd03d1 U203 ( .A1 ( cnt[5] ) , .A2 ( cnt[4] ) , .A3 ( cnt[6] ) , .ZN ( n81 ) ) ;
endmodule


module addr_counter_WIDTH7_MAX_COUNT127_0_DW01_inc_0_DW01_inc_18 ( A , SUM ) ;
input  [6:0] A ;
output [6:0] SUM ;

wire [6:2] carry ;

ah01d1 U1_1_5 ( .A ( A[5] ) , .B ( carry[5] ) , .CO ( carry[6] ) , 
    .S ( SUM[5] ) ) ;
ah01d1 U1_1_4 ( .A ( A[4] ) , .B ( carry[4] ) , .CO ( carry[5] ) , 
    .S ( SUM[4] ) ) ;
ah01d1 U1_1_3 ( .A ( A[3] ) , .B ( carry[3] ) , .CO ( carry[4] ) , 
    .S ( SUM[3] ) ) ;
ah01d1 U1_1_2 ( .A ( A[2] ) , .B ( carry[2] ) , .CO ( carry[3] ) , 
    .S ( SUM[2] ) ) ;
ah01d1 U1_1_1 ( .A ( A[1] ) , .B ( A[0] ) , .CO ( carry[2] ) , .S ( SUM[1] ) ) ;
inv0d0 U1 ( .I ( A[0] ) , .ZN ( SUM[0] ) ) ;
xr02d1 U2 ( .A1 ( carry[6] ) , .A2 ( A[6] ) , .Z ( SUM[6] ) ) ;
endmodule


module addr_counter_WIDTH7_MAX_COUNT127_0_DW01_ash_0_DW01_ash_1 ( A , 
    DATA_TC , SH , SH_TC , B , HFSNET_6 ) ;
input  [127:0] A ;
input  DATA_TC ;
input  [6:0] SH ;
input  SH_TC ;
output [127:0] B ;
input  HFSNET_6 ;

nr02d0 ctmTdsLR_1_1489 ( .A1 ( tmp_net275 ) , .A2 ( n184 ) , .ZN ( B[64] ) ) ;
inv0d0 ctmTdsLR_2_1490 ( .I ( HFSNET_6 ) , .ZN ( tmp_net275 ) ) ;
inv0d0 U5 ( .I ( SH[4] ) , .ZN ( n152 ) ) ;
inv0d1 HFSINV_3167_21 ( .I ( SH[5] ) , .ZN ( HFSNET_1 ) ) ;
nr02d0 ctmTdsLR_1_1553 ( .A1 ( tmp_net307 ) , .A2 ( n173 ) , .ZN ( B[65] ) ) ;
inv0d0 ctmTdsLR_2_1554 ( .I ( HFSNET_6 ) , .ZN ( tmp_net307 ) ) ;
nr02d0 ctmTdsLR_1_1555 ( .A1 ( tmp_net308 ) , .A2 ( n162 ) , .ZN ( B[66] ) ) ;
inv0d0 ctmTdsLR_2_1556 ( .I ( HFSNET_6 ) , .ZN ( tmp_net308 ) ) ;
nr02d0 ctmTdsLR_1_1557 ( .A1 ( tmp_net309 ) , .A2 ( n157 ) , .ZN ( B[69] ) ) ;
inv0d0 ctmTdsLR_2_1558 ( .I ( HFSNET_6 ) , .ZN ( tmp_net309 ) ) ;
nr02d0 ctmTdsLR_1_1559 ( .A1 ( tmp_net310 ) , .A2 ( n156 ) , .ZN ( B[70] ) ) ;
inv0d0 ctmTdsLR_2_1560 ( .I ( HFSNET_6 ) , .ZN ( tmp_net310 ) ) ;
nr02d0 ctmTdsLR_1_1561 ( .A1 ( tmp_net311 ) , .A2 ( n153 ) , .ZN ( B[73] ) ) ;
inv0d0 ctmTdsLR_2_1562 ( .I ( HFSNET_5 ) , .ZN ( tmp_net311 ) ) ;
nr02d0 ctmTdsLR_1_1563 ( .A1 ( tmp_net312 ) , .A2 ( n183 ) , .ZN ( B[74] ) ) ;
inv0d0 ctmTdsLR_2_1564 ( .I ( HFSNET_6 ) , .ZN ( tmp_net312 ) ) ;
nr02d0 ctmTdsLR_1_1565 ( .A1 ( tmp_net313 ) , .A2 ( n180 ) , .ZN ( B[77] ) ) ;
inv0d0 ctmTdsLR_2_1566 ( .I ( HFSNET_5 ) , .ZN ( tmp_net313 ) ) ;
nr02d0 ctmTdsLR_1_1567 ( .A1 ( tmp_net314 ) , .A2 ( n179 ) , .ZN ( B[78] ) ) ;
inv0d0 ctmTdsLR_2_1568 ( .I ( HFSNET_6 ) , .ZN ( tmp_net314 ) ) ;
an02d0 U39 ( .A1 ( SH[6] ) , .A2 ( n66 ) , .Z ( B[96] ) ) ;
an02d0 U40 ( .A1 ( HFSNET_5 ) , .A2 ( n67 ) , .Z ( B[97] ) ) ;
an02d0 U41 ( .A1 ( SH[6] ) , .A2 ( n68 ) , .Z ( B[98] ) ) ;
an02d0 U42 ( .A1 ( HFSNET_5 ) , .A2 ( n69 ) , .Z ( B[99] ) ) ;
an02d0 U43 ( .A1 ( SH[6] ) , .A2 ( n70 ) , .Z ( B[100] ) ) ;
an02d0 U44 ( .A1 ( SH[6] ) , .A2 ( n71 ) , .Z ( B[101] ) ) ;
an02d0 U45 ( .A1 ( SH[6] ) , .A2 ( n72 ) , .Z ( B[102] ) ) ;
an02d0 U46 ( .A1 ( SH[6] ) , .A2 ( n73 ) , .Z ( B[103] ) ) ;
an02d0 U47 ( .A1 ( SH[6] ) , .A2 ( n74 ) , .Z ( B[104] ) ) ;
an02d0 U48 ( .A1 ( SH[6] ) , .A2 ( n75 ) , .Z ( B[105] ) ) ;
an02d0 U49 ( .A1 ( SH[6] ) , .A2 ( n76 ) , .Z ( B[106] ) ) ;
an02d0 U50 ( .A1 ( SH[6] ) , .A2 ( n77 ) , .Z ( B[107] ) ) ;
an02d0 U51 ( .A1 ( SH[6] ) , .A2 ( n78 ) , .Z ( B[108] ) ) ;
an02d0 U52 ( .A1 ( SH[6] ) , .A2 ( n79 ) , .Z ( B[109] ) ) ;
an02d0 U53 ( .A1 ( SH[6] ) , .A2 ( n80 ) , .Z ( B[110] ) ) ;
an02d0 U54 ( .A1 ( SH[6] ) , .A2 ( n81 ) , .Z ( B[111] ) ) ;
an02d0 U55 ( .A1 ( SH[6] ) , .A2 ( n82 ) , .Z ( B[112] ) ) ;
an02d0 U56 ( .A1 ( SH[6] ) , .A2 ( n83 ) , .Z ( B[113] ) ) ;
an02d0 U57 ( .A1 ( SH[6] ) , .A2 ( n84 ) , .Z ( B[114] ) ) ;
an02d0 U58 ( .A1 ( SH[6] ) , .A2 ( n85 ) , .Z ( B[115] ) ) ;
an02d0 U59 ( .A1 ( SH[6] ) , .A2 ( n86 ) , .Z ( B[116] ) ) ;
an02d0 U60 ( .A1 ( SH[6] ) , .A2 ( n87 ) , .Z ( B[117] ) ) ;
an02d0 U61 ( .A1 ( SH[6] ) , .A2 ( n88 ) , .Z ( B[118] ) ) ;
an02d0 U62 ( .A1 ( SH[6] ) , .A2 ( n89 ) , .Z ( B[119] ) ) ;
an02d0 U63 ( .A1 ( SH[6] ) , .A2 ( n90 ) , .Z ( B[120] ) ) ;
an02d0 U64 ( .A1 ( SH[6] ) , .A2 ( n91 ) , .Z ( B[121] ) ) ;
an02d0 U65 ( .A1 ( SH[6] ) , .A2 ( n92 ) , .Z ( B[122] ) ) ;
an02d0 U66 ( .A1 ( SH[6] ) , .A2 ( n93 ) , .Z ( B[123] ) ) ;
an02d0 U67 ( .A1 ( SH[6] ) , .A2 ( n94 ) , .Z ( B[124] ) ) ;
an02d0 U68 ( .A1 ( SH[6] ) , .A2 ( n95 ) , .Z ( B[125] ) ) ;
an02d0 U69 ( .A1 ( SH[6] ) , .A2 ( n96 ) , .Z ( B[126] ) ) ;
an02d0 U70 ( .A1 ( SH[6] ) , .A2 ( n97 ) , .Z ( B[127] ) ) ;
an02d0 U71 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][0] ) , .Z ( n66 ) ) ;
an02d0 U72 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][1] ) , .Z ( n67 ) ) ;
an02d0 U73 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][2] ) , .Z ( n68 ) ) ;
an02d0 U74 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][3] ) , .Z ( n69 ) ) ;
an02d0 U75 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][4] ) , .Z ( n70 ) ) ;
an02d0 U76 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][5] ) , .Z ( n71 ) ) ;
an02d0 U77 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][6] ) , .Z ( n72 ) ) ;
an02d0 U78 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][7] ) , .Z ( n73 ) ) ;
an02d0 U79 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][8] ) , .Z ( n74 ) ) ;
an02d0 U80 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][9] ) , .Z ( n75 ) ) ;
an02d0 U81 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][10] ) , .Z ( n76 ) ) ;
an02d0 U82 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][11] ) , .Z ( n77 ) ) ;
an02d0 U83 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][12] ) , .Z ( n78 ) ) ;
an02d0 U84 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][13] ) , .Z ( n79 ) ) ;
an02d0 U85 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][14] ) , .Z ( n80 ) ) ;
an02d0 U86 ( .A1 ( SH[5] ) , .A2 ( \ML_int[5][15] ) , .Z ( n81 ) ) ;
an02d0 U87 ( .A1 ( SH[5] ) , .A2 ( n98 ) , .Z ( n82 ) ) ;
an02d0 U88 ( .A1 ( SH[5] ) , .A2 ( n99 ) , .Z ( n83 ) ) ;
an02d0 U89 ( .A1 ( SH[5] ) , .A2 ( n100 ) , .Z ( n84 ) ) ;
an02d0 U90 ( .A1 ( SH[5] ) , .A2 ( n101 ) , .Z ( n85 ) ) ;
an02d0 U91 ( .A1 ( SH[5] ) , .A2 ( n102 ) , .Z ( n86 ) ) ;
an02d0 U92 ( .A1 ( SH[5] ) , .A2 ( n103 ) , .Z ( n87 ) ) ;
an02d0 U93 ( .A1 ( SH[5] ) , .A2 ( n104 ) , .Z ( n88 ) ) ;
an02d0 U94 ( .A1 ( SH[5] ) , .A2 ( n105 ) , .Z ( n89 ) ) ;
an02d0 U95 ( .A1 ( SH[5] ) , .A2 ( n106 ) , .Z ( n90 ) ) ;
an02d0 U96 ( .A1 ( SH[5] ) , .A2 ( n107 ) , .Z ( n91 ) ) ;
an02d0 U97 ( .A1 ( SH[5] ) , .A2 ( n108 ) , .Z ( n92 ) ) ;
an02d0 U98 ( .A1 ( SH[5] ) , .A2 ( n109 ) , .Z ( n93 ) ) ;
an02d0 U99 ( .A1 ( SH[5] ) , .A2 ( n110 ) , .Z ( n94 ) ) ;
an02d0 U100 ( .A1 ( SH[5] ) , .A2 ( n111 ) , .Z ( n95 ) ) ;
an02d0 U101 ( .A1 ( SH[5] ) , .A2 ( n112 ) , .Z ( n96 ) ) ;
an02d0 U102 ( .A1 ( SH[5] ) , .A2 ( n113 ) , .Z ( n97 ) ) ;
nr02d0 ctmTdsLR_1_1491 ( .A1 ( tmp_net276 ) , .A2 ( n159 ) , .ZN ( B[67] ) ) ;
inv0d1 HFSINV_2954_36 ( .I ( HFSNET_6 ) , .ZN ( HFSNET_4 ) ) ;
buffd1 HFSBUF_3339_37 ( .I ( HFSNET_6 ) , .Z ( HFSNET_5 ) ) ;
inv0d0 ctmTdsLR_2_1492 ( .I ( HFSNET_6 ) , .ZN ( tmp_net276 ) ) ;
nr02d0 ctmTdsLR_1_1493 ( .A1 ( tmp_net277 ) , .A2 ( n158 ) , .ZN ( B[68] ) ) ;
inv0d0 ctmTdsLR_2_1494 ( .I ( HFSNET_6 ) , .ZN ( tmp_net277 ) ) ;
nr02d0 ctmTdsLR_1_1495 ( .A1 ( tmp_net278 ) , .A2 ( n155 ) , .ZN ( B[71] ) ) ;
inv0d0 ctmTdsLR_2_1496 ( .I ( HFSNET_6 ) , .ZN ( tmp_net278 ) ) ;
nr02d0 ctmTdsLR_1_1497 ( .A1 ( tmp_net279 ) , .A2 ( n154 ) , .ZN ( B[72] ) ) ;
inv0d0 ctmTdsLR_2_1498 ( .I ( HFSNET_6 ) , .ZN ( tmp_net279 ) ) ;
nr02d0 ctmTdsLR_1_1499 ( .A1 ( tmp_net280 ) , .A2 ( n182 ) , .ZN ( B[75] ) ) ;
inv0d0 ctmTdsLR_2_1500 ( .I ( HFSNET_5 ) , .ZN ( tmp_net280 ) ) ;
nr02d0 ctmTdsLR_1_1501 ( .A1 ( tmp_net281 ) , .A2 ( n181 ) , .ZN ( B[76] ) ) ;
inv0d0 ctmTdsLR_2_1502 ( .I ( HFSNET_5 ) , .ZN ( tmp_net281 ) ) ;
nr02d0 ctmTdsLR_1_1503 ( .A1 ( tmp_net282 ) , .A2 ( n178 ) , .ZN ( B[79] ) ) ;
inv0d0 ctmTdsLR_2_1504 ( .I ( HFSNET_5 ) , .ZN ( tmp_net282 ) ) ;
nr02d0 ctmTdsLR_1_1505 ( .A1 ( tmp_net283 ) , .A2 ( n177 ) , .ZN ( B[80] ) ) ;
an02d0 U120 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][0] ) , .Z ( n98 ) ) ;
an02d0 U121 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][1] ) , .Z ( n99 ) ) ;
an02d0 U122 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][2] ) , .Z ( n100 ) ) ;
an02d0 U123 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][3] ) , .Z ( n101 ) ) ;
an02d0 U124 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][4] ) , .Z ( n102 ) ) ;
an02d0 U125 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][5] ) , .Z ( n103 ) ) ;
an02d0 U126 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][6] ) , .Z ( n104 ) ) ;
an02d0 U127 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][7] ) , .Z ( n105 ) ) ;
inv0d0 ctmTdsLR_2_1506 ( .I ( HFSNET_5 ) , .ZN ( tmp_net283 ) ) ;
an02d0 U129 ( .A1 ( SH[4] ) , .A2 ( n116 ) , .Z ( n106 ) ) ;
an02d0 U130 ( .A1 ( SH[4] ) , .A2 ( n117 ) , .Z ( n107 ) ) ;
an02d0 U131 ( .A1 ( SH[4] ) , .A2 ( n118 ) , .Z ( n108 ) ) ;
an02d0 U132 ( .A1 ( SH[4] ) , .A2 ( n119 ) , .Z ( n109 ) ) ;
an02d0 U133 ( .A1 ( SH[4] ) , .A2 ( n120 ) , .Z ( n110 ) ) ;
an02d0 U134 ( .A1 ( SH[4] ) , .A2 ( n121 ) , .Z ( n111 ) ) ;
an02d0 U135 ( .A1 ( SH[4] ) , .A2 ( n122 ) , .Z ( n112 ) ) ;
an02d0 U136 ( .A1 ( SH[4] ) , .A2 ( n123 ) , .Z ( n113 ) ) ;
inv0d0 U137 ( .I ( SH[3] ) , .ZN ( n151 ) ) ;
inv0d0 U138 ( .I ( SH[2] ) , .ZN ( n150 ) ) ;
an02d0 U139 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][0] ) , .Z ( n114 ) ) ;
an02d0 U140 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][1] ) , .Z ( n115 ) ) ;
inv0d0 U141 ( .I ( SH[0] ) , .ZN ( n149 ) ) ;
nr02d0 ctmTdsLR_1_1507 ( .A1 ( tmp_net284 ) , .A2 ( n174 ) , .ZN ( B[83] ) ) ;
an02d0 U143 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][0] ) , .Z ( n116 ) ) ;
an02d0 U144 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][1] ) , .Z ( n117 ) ) ;
an02d0 U145 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][2] ) , .Z ( n118 ) ) ;
an02d0 U146 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][3] ) , .Z ( n119 ) ) ;
an02d0 U147 ( .A1 ( SH[3] ) , .A2 ( n114 ) , .Z ( n120 ) ) ;
an02d0 U148 ( .A1 ( SH[3] ) , .A2 ( n115 ) , .Z ( n121 ) ) ;
an02d0 U149 ( .A1 ( SH[3] ) , .A2 ( n124 ) , .Z ( n122 ) ) ;
an02d0 U150 ( .A1 ( SH[3] ) , .A2 ( n125 ) , .Z ( n123 ) ) ;
an02d0 U151 ( .A1 ( SH[2] ) , .A2 ( n127 ) , .Z ( n124 ) ) ;
an02d0 U152 ( .A1 ( SH[2] ) , .A2 ( n126 ) , .Z ( n125 ) ) ;
an02d0 U153 ( .A1 ( SH[1] ) , .A2 ( SH[0] ) , .Z ( n126 ) ) ;
an02d0 U154 ( .A1 ( SH[1] ) , .A2 ( n149 ) , .Z ( n127 ) ) ;
nr02d0 U155 ( .A1 ( HFSNET_5 ) , .A2 ( n153 ) , .ZN ( B[9] ) ) ;
nr02d0 U156 ( .A1 ( HFSNET_6 ) , .A2 ( n154 ) , .ZN ( B[8] ) ) ;
nr02d0 U157 ( .A1 ( HFSNET_6 ) , .A2 ( n155 ) , .ZN ( B[7] ) ) ;
nr02d0 U158 ( .A1 ( HFSNET_6 ) , .A2 ( n156 ) , .ZN ( B[6] ) ) ;
an02d0 U159 ( .A1 ( n97 ) , .A2 ( HFSNET_4 ) , .Z ( B[63] ) ) ;
an02d0 U160 ( .A1 ( n96 ) , .A2 ( HFSNET_4 ) , .Z ( B[62] ) ) ;
an02d0 U161 ( .A1 ( n95 ) , .A2 ( HFSNET_4 ) , .Z ( B[61] ) ) ;
an02d0 U162 ( .A1 ( n94 ) , .A2 ( HFSNET_4 ) , .Z ( B[60] ) ) ;
nr02d0 U163 ( .A1 ( HFSNET_6 ) , .A2 ( n157 ) , .ZN ( B[5] ) ) ;
an02d0 U164 ( .A1 ( n93 ) , .A2 ( HFSNET_4 ) , .Z ( B[59] ) ) ;
an02d0 U165 ( .A1 ( n92 ) , .A2 ( HFSNET_4 ) , .Z ( B[58] ) ) ;
an02d0 U166 ( .A1 ( n91 ) , .A2 ( HFSNET_4 ) , .Z ( B[57] ) ) ;
an02d0 U167 ( .A1 ( n90 ) , .A2 ( HFSNET_4 ) , .Z ( B[56] ) ) ;
an02d0 U168 ( .A1 ( n89 ) , .A2 ( HFSNET_4 ) , .Z ( B[55] ) ) ;
an02d0 U169 ( .A1 ( n88 ) , .A2 ( HFSNET_4 ) , .Z ( B[54] ) ) ;
an02d0 U170 ( .A1 ( n87 ) , .A2 ( HFSNET_4 ) , .Z ( B[53] ) ) ;
an02d0 U171 ( .A1 ( n86 ) , .A2 ( HFSNET_4 ) , .Z ( B[52] ) ) ;
an02d0 U172 ( .A1 ( n85 ) , .A2 ( HFSNET_4 ) , .Z ( B[51] ) ) ;
an02d0 U173 ( .A1 ( n84 ) , .A2 ( HFSNET_4 ) , .Z ( B[50] ) ) ;
nr02d0 U174 ( .A1 ( HFSNET_6 ) , .A2 ( n158 ) , .ZN ( B[4] ) ) ;
an02d0 U175 ( .A1 ( n83 ) , .A2 ( HFSNET_4 ) , .Z ( B[49] ) ) ;
an02d0 U176 ( .A1 ( n82 ) , .A2 ( HFSNET_4 ) , .Z ( B[48] ) ) ;
an02d0 U177 ( .A1 ( n81 ) , .A2 ( HFSNET_4 ) , .Z ( B[47] ) ) ;
an02d0 U178 ( .A1 ( n80 ) , .A2 ( HFSNET_4 ) , .Z ( B[46] ) ) ;
an02d0 U179 ( .A1 ( n79 ) , .A2 ( HFSNET_4 ) , .Z ( B[45] ) ) ;
an02d0 U180 ( .A1 ( n78 ) , .A2 ( HFSNET_4 ) , .Z ( B[44] ) ) ;
an02d0 U181 ( .A1 ( n77 ) , .A2 ( HFSNET_4 ) , .Z ( B[43] ) ) ;
an02d0 U182 ( .A1 ( n76 ) , .A2 ( HFSNET_4 ) , .Z ( B[42] ) ) ;
an02d0 U183 ( .A1 ( n75 ) , .A2 ( HFSNET_4 ) , .Z ( B[41] ) ) ;
an02d0 U184 ( .A1 ( n74 ) , .A2 ( HFSNET_4 ) , .Z ( B[40] ) ) ;
nr02d0 U185 ( .A1 ( HFSNET_6 ) , .A2 ( n159 ) , .ZN ( B[3] ) ) ;
an02d0 U186 ( .A1 ( n73 ) , .A2 ( HFSNET_4 ) , .Z ( B[39] ) ) ;
an02d0 U187 ( .A1 ( n72 ) , .A2 ( HFSNET_4 ) , .Z ( B[38] ) ) ;
an02d0 U188 ( .A1 ( n71 ) , .A2 ( HFSNET_4 ) , .Z ( B[37] ) ) ;
an02d0 U189 ( .A1 ( n70 ) , .A2 ( HFSNET_4 ) , .Z ( B[36] ) ) ;
an02d0 U190 ( .A1 ( n69 ) , .A2 ( HFSNET_4 ) , .Z ( B[35] ) ) ;
an02d0 U191 ( .A1 ( n68 ) , .A2 ( HFSNET_4 ) , .Z ( B[34] ) ) ;
an02d0 U192 ( .A1 ( n67 ) , .A2 ( HFSNET_4 ) , .Z ( B[33] ) ) ;
an02d0 U193 ( .A1 ( n66 ) , .A2 ( HFSNET_4 ) , .Z ( B[32] ) ) ;
nr02d0 U194 ( .A1 ( HFSNET_5 ) , .A2 ( n160 ) , .ZN ( B[31] ) ) ;
nr02d0 U195 ( .A1 ( SH[6] ) , .A2 ( n161 ) , .ZN ( B[30] ) ) ;
nr02d0 U196 ( .A1 ( HFSNET_6 ) , .A2 ( n162 ) , .ZN ( B[2] ) ) ;
nr02d0 U197 ( .A1 ( HFSNET_5 ) , .A2 ( n163 ) , .ZN ( B[29] ) ) ;
nr02d0 U198 ( .A1 ( SH[6] ) , .A2 ( n164 ) , .ZN ( B[28] ) ) ;
nr02d0 U199 ( .A1 ( HFSNET_5 ) , .A2 ( n165 ) , .ZN ( B[27] ) ) ;
nr02d0 U200 ( .A1 ( SH[6] ) , .A2 ( n166 ) , .ZN ( B[26] ) ) ;
nr02d0 U201 ( .A1 ( HFSNET_5 ) , .A2 ( n167 ) , .ZN ( B[25] ) ) ;
nr02d0 U202 ( .A1 ( HFSNET_5 ) , .A2 ( n168 ) , .ZN ( B[24] ) ) ;
nr02d0 U203 ( .A1 ( HFSNET_5 ) , .A2 ( n169 ) , .ZN ( B[23] ) ) ;
nr02d0 U204 ( .A1 ( HFSNET_5 ) , .A2 ( n170 ) , .ZN ( B[22] ) ) ;
nr02d0 U205 ( .A1 ( HFSNET_5 ) , .A2 ( n171 ) , .ZN ( B[21] ) ) ;
nr02d0 U206 ( .A1 ( HFSNET_5 ) , .A2 ( n172 ) , .ZN ( B[20] ) ) ;
nr02d0 U207 ( .A1 ( HFSNET_6 ) , .A2 ( n173 ) , .ZN ( B[1] ) ) ;
nr02d0 U208 ( .A1 ( HFSNET_5 ) , .A2 ( n174 ) , .ZN ( B[19] ) ) ;
nr02d0 U209 ( .A1 ( HFSNET_5 ) , .A2 ( n175 ) , .ZN ( B[18] ) ) ;
nr02d0 U210 ( .A1 ( HFSNET_5 ) , .A2 ( n176 ) , .ZN ( B[17] ) ) ;
nr02d0 U211 ( .A1 ( HFSNET_5 ) , .A2 ( n177 ) , .ZN ( B[16] ) ) ;
nr02d0 U212 ( .A1 ( HFSNET_5 ) , .A2 ( n178 ) , .ZN ( B[15] ) ) ;
nr02d0 U213 ( .A1 ( HFSNET_6 ) , .A2 ( n179 ) , .ZN ( B[14] ) ) ;
nr02d0 U214 ( .A1 ( HFSNET_5 ) , .A2 ( n180 ) , .ZN ( B[13] ) ) ;
nr02d0 U215 ( .A1 ( HFSNET_5 ) , .A2 ( n181 ) , .ZN ( B[12] ) ) ;
nr02d0 U216 ( .A1 ( HFSNET_5 ) , .A2 ( n182 ) , .ZN ( B[11] ) ) ;
nr02d0 U217 ( .A1 ( HFSNET_6 ) , .A2 ( n183 ) , .ZN ( B[10] ) ) ;
nr02d0 U218 ( .A1 ( HFSNET_6 ) , .A2 ( n184 ) , .ZN ( B[0] ) ) ;
nd02d0 U219 ( .A1 ( \ML_int[5][9] ) , .A2 ( HFSNET_1 ) , .ZN ( n153 ) ) ;
nd02d0 U220 ( .A1 ( \ML_int[5][8] ) , .A2 ( HFSNET_1 ) , .ZN ( n154 ) ) ;
nd02d0 U221 ( .A1 ( \ML_int[5][7] ) , .A2 ( HFSNET_1 ) , .ZN ( n155 ) ) ;
nd02d0 U222 ( .A1 ( \ML_int[5][6] ) , .A2 ( HFSNET_1 ) , .ZN ( n156 ) ) ;
nd02d0 U223 ( .A1 ( \ML_int[5][5] ) , .A2 ( HFSNET_1 ) , .ZN ( n157 ) ) ;
nd02d0 U224 ( .A1 ( \ML_int[5][4] ) , .A2 ( HFSNET_1 ) , .ZN ( n158 ) ) ;
nd02d0 U225 ( .A1 ( \ML_int[5][3] ) , .A2 ( HFSNET_1 ) , .ZN ( n159 ) ) ;
nd02d0 U226 ( .A1 ( n113 ) , .A2 ( HFSNET_1 ) , .ZN ( n160 ) ) ;
nd02d0 U227 ( .A1 ( n112 ) , .A2 ( HFSNET_1 ) , .ZN ( n161 ) ) ;
nd02d0 U228 ( .A1 ( \ML_int[5][2] ) , .A2 ( HFSNET_1 ) , .ZN ( n162 ) ) ;
nd02d0 U229 ( .A1 ( n111 ) , .A2 ( HFSNET_1 ) , .ZN ( n163 ) ) ;
nd02d0 U230 ( .A1 ( n110 ) , .A2 ( HFSNET_1 ) , .ZN ( n164 ) ) ;
nd02d0 U231 ( .A1 ( n109 ) , .A2 ( HFSNET_1 ) , .ZN ( n165 ) ) ;
nd02d0 U232 ( .A1 ( n108 ) , .A2 ( HFSNET_1 ) , .ZN ( n166 ) ) ;
nd02d0 U233 ( .A1 ( n107 ) , .A2 ( HFSNET_1 ) , .ZN ( n167 ) ) ;
nd02d0 U234 ( .A1 ( n106 ) , .A2 ( HFSNET_1 ) , .ZN ( n168 ) ) ;
nd02d0 U235 ( .A1 ( n105 ) , .A2 ( HFSNET_1 ) , .ZN ( n169 ) ) ;
nd02d0 U236 ( .A1 ( n104 ) , .A2 ( HFSNET_1 ) , .ZN ( n170 ) ) ;
nd02d0 U237 ( .A1 ( n103 ) , .A2 ( HFSNET_1 ) , .ZN ( n171 ) ) ;
nd02d0 U238 ( .A1 ( n102 ) , .A2 ( HFSNET_1 ) , .ZN ( n172 ) ) ;
nd02d0 U239 ( .A1 ( \ML_int[5][1] ) , .A2 ( HFSNET_1 ) , .ZN ( n173 ) ) ;
nd02d0 U240 ( .A1 ( n101 ) , .A2 ( HFSNET_1 ) , .ZN ( n174 ) ) ;
nd02d0 U241 ( .A1 ( n100 ) , .A2 ( HFSNET_1 ) , .ZN ( n175 ) ) ;
nd02d0 U242 ( .A1 ( n99 ) , .A2 ( HFSNET_1 ) , .ZN ( n176 ) ) ;
nd02d0 U243 ( .A1 ( n98 ) , .A2 ( HFSNET_1 ) , .ZN ( n177 ) ) ;
nd02d0 U244 ( .A1 ( \ML_int[5][15] ) , .A2 ( HFSNET_1 ) , .ZN ( n178 ) ) ;
nd02d0 U245 ( .A1 ( \ML_int[5][14] ) , .A2 ( HFSNET_1 ) , .ZN ( n179 ) ) ;
nd02d0 U246 ( .A1 ( \ML_int[5][13] ) , .A2 ( HFSNET_1 ) , .ZN ( n180 ) ) ;
nd02d0 U247 ( .A1 ( \ML_int[5][12] ) , .A2 ( HFSNET_1 ) , .ZN ( n181 ) ) ;
nd02d0 U248 ( .A1 ( \ML_int[5][11] ) , .A2 ( HFSNET_1 ) , .ZN ( n182 ) ) ;
nd02d0 U249 ( .A1 ( \ML_int[5][10] ) , .A2 ( HFSNET_1 ) , .ZN ( n183 ) ) ;
nd02d0 U250 ( .A1 ( \ML_int[5][0] ) , .A2 ( HFSNET_1 ) , .ZN ( n184 ) ) ;
an02d0 U251 ( .A1 ( n117 ) , .A2 ( n152 ) , .Z ( \ML_int[5][9] ) ) ;
an02d0 U252 ( .A1 ( n116 ) , .A2 ( n152 ) , .Z ( \ML_int[5][8] ) ) ;
an02d0 U253 ( .A1 ( \ML_int[4][7] ) , .A2 ( n152 ) , .Z ( \ML_int[5][7] ) ) ;
an02d0 U254 ( .A1 ( \ML_int[4][6] ) , .A2 ( n152 ) , .Z ( \ML_int[5][6] ) ) ;
an02d0 U255 ( .A1 ( \ML_int[4][5] ) , .A2 ( n152 ) , .Z ( \ML_int[5][5] ) ) ;
an02d0 U256 ( .A1 ( \ML_int[4][4] ) , .A2 ( n152 ) , .Z ( \ML_int[5][4] ) ) ;
an02d0 U257 ( .A1 ( \ML_int[4][3] ) , .A2 ( n152 ) , .Z ( \ML_int[5][3] ) ) ;
an02d0 U258 ( .A1 ( \ML_int[4][2] ) , .A2 ( n152 ) , .Z ( \ML_int[5][2] ) ) ;
an02d0 U259 ( .A1 ( \ML_int[4][1] ) , .A2 ( n152 ) , .Z ( \ML_int[5][1] ) ) ;
an02d0 U260 ( .A1 ( n123 ) , .A2 ( n152 ) , .Z ( \ML_int[5][15] ) ) ;
an02d0 U261 ( .A1 ( n122 ) , .A2 ( n152 ) , .Z ( \ML_int[5][14] ) ) ;
an02d0 U262 ( .A1 ( n121 ) , .A2 ( n152 ) , .Z ( \ML_int[5][13] ) ) ;
an02d0 U263 ( .A1 ( n120 ) , .A2 ( n152 ) , .Z ( \ML_int[5][12] ) ) ;
an02d0 U264 ( .A1 ( n119 ) , .A2 ( n152 ) , .Z ( \ML_int[5][11] ) ) ;
an02d0 U265 ( .A1 ( n118 ) , .A2 ( n152 ) , .Z ( \ML_int[5][10] ) ) ;
an02d0 U266 ( .A1 ( \ML_int[4][0] ) , .A2 ( n152 ) , .Z ( \ML_int[5][0] ) ) ;
an02d0 U267 ( .A1 ( n125 ) , .A2 ( n151 ) , .Z ( \ML_int[4][7] ) ) ;
an02d0 U268 ( .A1 ( n124 ) , .A2 ( n151 ) , .Z ( \ML_int[4][6] ) ) ;
an02d0 U269 ( .A1 ( n115 ) , .A2 ( n151 ) , .Z ( \ML_int[4][5] ) ) ;
an02d0 U270 ( .A1 ( n114 ) , .A2 ( n151 ) , .Z ( \ML_int[4][4] ) ) ;
an02d0 U271 ( .A1 ( \ML_int[3][3] ) , .A2 ( n151 ) , .Z ( \ML_int[4][3] ) ) ;
an02d0 U272 ( .A1 ( \ML_int[3][2] ) , .A2 ( n151 ) , .Z ( \ML_int[4][2] ) ) ;
an02d0 U273 ( .A1 ( \ML_int[3][1] ) , .A2 ( n151 ) , .Z ( \ML_int[4][1] ) ) ;
an02d0 U274 ( .A1 ( \ML_int[3][0] ) , .A2 ( n151 ) , .Z ( \ML_int[4][0] ) ) ;
an02d0 U275 ( .A1 ( n126 ) , .A2 ( n150 ) , .Z ( \ML_int[3][3] ) ) ;
an02d0 U276 ( .A1 ( n127 ) , .A2 ( n150 ) , .Z ( \ML_int[3][2] ) ) ;
an02d0 U277 ( .A1 ( \ML_int[2][1] ) , .A2 ( n150 ) , .Z ( \ML_int[3][1] ) ) ;
an02d0 U278 ( .A1 ( \ML_int[2][0] ) , .A2 ( n150 ) , .Z ( \ML_int[3][0] ) ) ;
nr02d0 U279 ( .A1 ( n149 ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][1] ) ) ;
nr02d0 U280 ( .A1 ( SH[0] ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][0] ) ) ;
inv0d0 ctmTdsLR_2_1508 ( .I ( HFSNET_5 ) , .ZN ( tmp_net284 ) ) ;
nr02d0 ctmTdsLR_1_1509 ( .A1 ( tmp_net285 ) , .A2 ( n172 ) , .ZN ( B[84] ) ) ;
inv0d0 ctmTdsLR_2_1510 ( .I ( HFSNET_5 ) , .ZN ( tmp_net285 ) ) ;
nr02d0 ctmTdsLR_1_1511 ( .A1 ( tmp_net286 ) , .A2 ( n169 ) , .ZN ( B[87] ) ) ;
inv0d0 ctmTdsLR_2_1512 ( .I ( HFSNET_5 ) , .ZN ( tmp_net286 ) ) ;
nr02d0 ctmTdsLR_1_1513 ( .A1 ( tmp_net287 ) , .A2 ( n168 ) , .ZN ( B[88] ) ) ;
inv0d0 ctmTdsLR_2_1514 ( .I ( HFSNET_5 ) , .ZN ( tmp_net287 ) ) ;
nr02d0 ctmTdsLR_1_1515 ( .A1 ( tmp_net288 ) , .A2 ( n165 ) , .ZN ( B[91] ) ) ;
inv0d0 ctmTdsLR_2_1516 ( .I ( HFSNET_5 ) , .ZN ( tmp_net288 ) ) ;
nr02d0 ctmTdsLR_1_1517 ( .A1 ( tmp_net289 ) , .A2 ( n164 ) , .ZN ( B[92] ) ) ;
inv0d0 ctmTdsLR_2_1518 ( .I ( SH[6] ) , .ZN ( tmp_net289 ) ) ;
nr02d0 ctmTdsLR_1_1519 ( .A1 ( tmp_net290 ) , .A2 ( n160 ) , .ZN ( B[95] ) ) ;
inv0d0 ctmTdsLR_2_1520 ( .I ( HFSNET_5 ) , .ZN ( tmp_net290 ) ) ;
nr02d0 ctmTdsLR_1_1569 ( .A1 ( tmp_net315 ) , .A2 ( n176 ) , .ZN ( B[81] ) ) ;
inv0d0 ctmTdsLR_2_1570 ( .I ( HFSNET_5 ) , .ZN ( tmp_net315 ) ) ;
nr02d0 ctmTdsLR_1_1571 ( .A1 ( tmp_net316 ) , .A2 ( n175 ) , .ZN ( B[82] ) ) ;
inv0d0 ctmTdsLR_2_1572 ( .I ( SH[6] ) , .ZN ( tmp_net316 ) ) ;
nr02d0 ctmTdsLR_1_1573 ( .A1 ( tmp_net317 ) , .A2 ( n171 ) , .ZN ( B[85] ) ) ;
inv0d0 ctmTdsLR_2_1574 ( .I ( HFSNET_5 ) , .ZN ( tmp_net317 ) ) ;
nr02d0 ctmTdsLR_1_1575 ( .A1 ( tmp_net318 ) , .A2 ( n170 ) , .ZN ( B[86] ) ) ;
inv0d0 ctmTdsLR_2_1576 ( .I ( HFSNET_5 ) , .ZN ( tmp_net318 ) ) ;
nr02d0 ctmTdsLR_1_1577 ( .A1 ( tmp_net319 ) , .A2 ( n167 ) , .ZN ( B[89] ) ) ;
inv0d0 ctmTdsLR_2_1578 ( .I ( HFSNET_5 ) , .ZN ( tmp_net319 ) ) ;
nr02d0 ctmTdsLR_1_1579 ( .A1 ( tmp_net320 ) , .A2 ( n166 ) , .ZN ( B[90] ) ) ;
inv0d0 ctmTdsLR_2_1580 ( .I ( SH[6] ) , .ZN ( tmp_net320 ) ) ;
nr02d0 ctmTdsLR_1_1581 ( .A1 ( tmp_net321 ) , .A2 ( n163 ) , .ZN ( B[93] ) ) ;
inv0d0 ctmTdsLR_2_1582 ( .I ( HFSNET_5 ) , .ZN ( tmp_net321 ) ) ;
nr02d0 ctmTdsLR_1_1583 ( .A1 ( tmp_net322 ) , .A2 ( n161 ) , .ZN ( B[94] ) ) ;
inv0d0 ctmTdsLR_2_1584 ( .I ( SH[6] ) , .ZN ( tmp_net322 ) ) ;
endmodule


module addr_counter_WIDTH7_MAX_COUNT127_0 ( clk , rst , en , sensor_sel , 
    HFSNET_2 , HFSNET_3 , HFSNET_6 , HFSNET_8 , HFSNET_9 , HFSNET_10 , 
    HFSNET_11 , HFSNET_12 , HFSNET_13 , HFSNET_14 , HFSNET_15 , HFSNET_19 , 
    HFSNET_20 , HFSNET_21 , HFSNET_22 , HFSNET_23 , HFSNET_24 , HFSNET_25 , 
    HFSNET_26 ) ;
input  clk ;
input  rst ;
input  en ;
output [127:0] sensor_sel ;
input  HFSNET_2 ;
input  HFSNET_3 ;
input  HFSNET_6 ;
input  HFSNET_8 ;
input  HFSNET_9 ;
input  HFSNET_10 ;
input  HFSNET_11 ;
input  HFSNET_12 ;
input  HFSNET_13 ;
input  HFSNET_14 ;
input  HFSNET_15 ;
input  HFSNET_19 ;
input  HFSNET_20 ;
input  HFSNET_21 ;
input  HFSNET_22 ;
input  HFSNET_23 ;
input  HFSNET_24 ;
input  HFSNET_25 ;
input  HFSNET_26 ;

wire [6:0] cnt ;

aor22d1 U3 ( .A1 ( HFSNET_17 ) , .A2 ( HFSNET_0 ) , .B1 ( N12 ) , .B2 ( n4 ) , 
    .Z ( n7 ) ) ;
aor22d1 U4 ( .A1 ( HFSNET_17 ) , .A2 ( cnt[5] ) , .B1 ( N11 ) , .B2 ( n4 ) , 
    .Z ( n8 ) ) ;
aor22d1 U5 ( .A1 ( HFSNET_17 ) , .A2 ( cnt[4] ) , .B1 ( N10 ) , .B2 ( n4 ) , 
    .Z ( n9 ) ) ;
aor22d1 U7 ( .A1 ( HFSNET_17 ) , .A2 ( cnt[3] ) , .B1 ( N9 ) , .B2 ( n4 ) , 
    .Z ( n10 ) ) ;
aor22d1 U8 ( .A1 ( HFSNET_17 ) , .A2 ( cnt[2] ) , .B1 ( N8 ) , .B2 ( n4 ) , 
    .Z ( n11 ) ) ;
aor22d1 U9 ( .A1 ( HFSNET_17 ) , .A2 ( cnt[1] ) , .B1 ( N7 ) , .B2 ( n4 ) , 
    .Z ( n12 ) ) ;
aor22d1 U11 ( .A1 ( HFSNET_17 ) , .A2 ( cnt[0] ) , .B1 ( N6 ) , .B2 ( n4 ) , 
    .Z ( n14 ) ) ;
aoim21d1 U12 ( .B1 ( n5 ) , .B2 ( n6 ) , .A ( HFSNET_17 ) , .ZN ( n4 ) ) ;
nd04d0 U14 ( .A1 ( cnt[3] ) , .A2 ( cnt[2] ) , .A3 ( cnt[1] ) , 
    .A4 ( cnt[0] ) , .ZN ( n5 ) ) ;
an02d0 U16 ( .A1 ( N149 ) , .A2 ( HFSNET_11 ) , .Z ( N277 ) ) ;
an02d0 U17 ( .A1 ( N148 ) , .A2 ( HFSNET_11 ) , .Z ( N276 ) ) ;
an02d0 U18 ( .A1 ( N147 ) , .A2 ( HFSNET_11 ) , .Z ( N275 ) ) ;
an02d0 U19 ( .A1 ( N146 ) , .A2 ( HFSNET_11 ) , .Z ( N274 ) ) ;
an02d0 U20 ( .A1 ( N145 ) , .A2 ( HFSNET_11 ) , .Z ( N273 ) ) ;
an02d0 U21 ( .A1 ( N144 ) , .A2 ( HFSNET_11 ) , .Z ( N272 ) ) ;
an02d0 U22 ( .A1 ( N143 ) , .A2 ( HFSNET_11 ) , .Z ( N271 ) ) ;
an02d0 U23 ( .A1 ( N142 ) , .A2 ( HFSNET_11 ) , .Z ( N270 ) ) ;
an02d0 U24 ( .A1 ( N141 ) , .A2 ( HFSNET_11 ) , .Z ( N269 ) ) ;
an02d0 U25 ( .A1 ( N140 ) , .A2 ( HFSNET_12 ) , .Z ( N268 ) ) ;
an02d0 U26 ( .A1 ( N139 ) , .A2 ( HFSNET_10 ) , .Z ( N267 ) ) ;
an02d0 U27 ( .A1 ( N138 ) , .A2 ( HFSNET_10 ) , .Z ( N266 ) ) ;
an02d0 U28 ( .A1 ( N137 ) , .A2 ( HFSNET_10 ) , .Z ( N265 ) ) ;
an02d0 U29 ( .A1 ( N136 ) , .A2 ( HFSNET_10 ) , .Z ( N264 ) ) ;
an02d0 U30 ( .A1 ( N135 ) , .A2 ( HFSNET_10 ) , .Z ( N263 ) ) ;
an02d0 U31 ( .A1 ( N134 ) , .A2 ( HFSNET_12 ) , .Z ( N262 ) ) ;
an02d0 U32 ( .A1 ( N133 ) , .A2 ( HFSNET_10 ) , .Z ( N261 ) ) ;
an02d0 U33 ( .A1 ( N132 ) , .A2 ( HFSNET_11 ) , .Z ( N260 ) ) ;
an02d0 U34 ( .A1 ( N131 ) , .A2 ( HFSNET_10 ) , .Z ( N259 ) ) ;
an02d0 U35 ( .A1 ( N130 ) , .A2 ( HFSNET_10 ) , .Z ( N258 ) ) ;
an02d0 U36 ( .A1 ( N129 ) , .A2 ( HFSNET_10 ) , .Z ( N257 ) ) ;
an02d0 U37 ( .A1 ( N128 ) , .A2 ( HFSNET_10 ) , .Z ( N256 ) ) ;
an02d0 U38 ( .A1 ( N127 ) , .A2 ( HFSNET_10 ) , .Z ( N255 ) ) ;
an02d0 U39 ( .A1 ( N126 ) , .A2 ( HFSNET_12 ) , .Z ( N254 ) ) ;
an02d0 U40 ( .A1 ( N125 ) , .A2 ( HFSNET_10 ) , .Z ( N253 ) ) ;
an02d0 U41 ( .A1 ( N124 ) , .A2 ( HFSNET_12 ) , .Z ( N252 ) ) ;
an02d0 U42 ( .A1 ( N123 ) , .A2 ( HFSNET_10 ) , .Z ( N251 ) ) ;
an02d0 U43 ( .A1 ( N122 ) , .A2 ( HFSNET_10 ) , .Z ( N250 ) ) ;
an02d0 U44 ( .A1 ( N121 ) , .A2 ( HFSNET_13 ) , .Z ( N249 ) ) ;
an02d0 U45 ( .A1 ( N120 ) , .A2 ( HFSNET_10 ) , .Z ( N248 ) ) ;
an02d0 U46 ( .A1 ( N119 ) , .A2 ( HFSNET_10 ) , .Z ( N247 ) ) ;
an02d0 U47 ( .A1 ( N118 ) , .A2 ( HFSNET_10 ) , .Z ( N246 ) ) ;
an02d0 U48 ( .A1 ( N117 ) , .A2 ( HFSNET_13 ) , .Z ( N245 ) ) ;
an02d0 U49 ( .A1 ( N116 ) , .A2 ( HFSNET_10 ) , .Z ( N244 ) ) ;
an02d0 U50 ( .A1 ( N115 ) , .A2 ( HFSNET_13 ) , .Z ( N243 ) ) ;
an02d0 U51 ( .A1 ( N114 ) , .A2 ( HFSNET_10 ) , .Z ( N242 ) ) ;
an02d0 U52 ( .A1 ( N113 ) , .A2 ( HFSNET_13 ) , .Z ( N241 ) ) ;
an02d0 U53 ( .A1 ( N112 ) , .A2 ( HFSNET_10 ) , .Z ( N240 ) ) ;
an02d0 U54 ( .A1 ( N111 ) , .A2 ( HFSNET_13 ) , .Z ( N239 ) ) ;
an02d0 U55 ( .A1 ( N110 ) , .A2 ( HFSNET_10 ) , .Z ( N238 ) ) ;
an02d0 U56 ( .A1 ( N109 ) , .A2 ( HFSNET_13 ) , .Z ( N237 ) ) ;
an02d0 U57 ( .A1 ( N108 ) , .A2 ( HFSNET_13 ) , .Z ( N236 ) ) ;
an02d0 U58 ( .A1 ( N107 ) , .A2 ( HFSNET_13 ) , .Z ( N235 ) ) ;
an02d0 U59 ( .A1 ( N106 ) , .A2 ( HFSNET_13 ) , .Z ( N234 ) ) ;
an02d0 U60 ( .A1 ( N105 ) , .A2 ( HFSNET_13 ) , .Z ( N233 ) ) ;
an02d0 U61 ( .A1 ( N104 ) , .A2 ( HFSNET_10 ) , .Z ( N232 ) ) ;
an02d0 U62 ( .A1 ( N103 ) , .A2 ( HFSNET_13 ) , .Z ( N231 ) ) ;
an02d0 U63 ( .A1 ( N102 ) , .A2 ( HFSNET_13 ) , .Z ( N230 ) ) ;
an02d0 U64 ( .A1 ( N101 ) , .A2 ( HFSNET_13 ) , .Z ( N229 ) ) ;
an02d0 U65 ( .A1 ( N100 ) , .A2 ( HFSNET_9 ) , .Z ( N228 ) ) ;
an02d0 U66 ( .A1 ( N99 ) , .A2 ( HFSNET_13 ) , .Z ( N227 ) ) ;
an02d0 U67 ( .A1 ( N98 ) , .A2 ( HFSNET_13 ) , .Z ( N226 ) ) ;
an02d0 U68 ( .A1 ( N97 ) , .A2 ( HFSNET_13 ) , .Z ( N225 ) ) ;
an02d0 U69 ( .A1 ( N96 ) , .A2 ( HFSNET_9 ) , .Z ( N224 ) ) ;
an02d0 U70 ( .A1 ( N95 ) , .A2 ( HFSNET_13 ) , .Z ( N223 ) ) ;
an02d0 U71 ( .A1 ( N94 ) , .A2 ( HFSNET_9 ) , .Z ( N222 ) ) ;
an02d0 U72 ( .A1 ( N93 ) , .A2 ( HFSNET_9 ) , .Z ( N221 ) ) ;
an02d0 U73 ( .A1 ( N92 ) , .A2 ( HFSNET_9 ) , .Z ( N220 ) ) ;
an02d0 U74 ( .A1 ( N91 ) , .A2 ( HFSNET_9 ) , .Z ( N219 ) ) ;
an02d0 U75 ( .A1 ( N90 ) , .A2 ( HFSNET_9 ) , .Z ( N218 ) ) ;
an02d0 U76 ( .A1 ( N89 ) , .A2 ( HFSNET_9 ) , .Z ( N217 ) ) ;
an02d0 U77 ( .A1 ( N88 ) , .A2 ( HFSNET_9 ) , .Z ( N216 ) ) ;
an02d0 U78 ( .A1 ( N87 ) , .A2 ( HFSNET_9 ) , .Z ( N215 ) ) ;
an02d0 U79 ( .A1 ( N86 ) , .A2 ( HFSNET_9 ) , .Z ( N214 ) ) ;
an02d0 U80 ( .A1 ( N85 ) , .A2 ( HFSNET_11 ) , .Z ( N213 ) ) ;
an02d0 U81 ( .A1 ( N84 ) , .A2 ( HFSNET_11 ) , .Z ( N212 ) ) ;
an02d0 U82 ( .A1 ( N83 ) , .A2 ( HFSNET_11 ) , .Z ( N211 ) ) ;
an02d0 U83 ( .A1 ( N82 ) , .A2 ( HFSNET_11 ) , .Z ( N210 ) ) ;
an02d0 U84 ( .A1 ( N81 ) , .A2 ( HFSNET_11 ) , .Z ( N209 ) ) ;
an02d0 U85 ( .A1 ( N80 ) , .A2 ( HFSNET_11 ) , .Z ( N208 ) ) ;
an02d0 U86 ( .A1 ( N79 ) , .A2 ( HFSNET_11 ) , .Z ( N207 ) ) ;
an02d0 U87 ( .A1 ( N78 ) , .A2 ( HFSNET_11 ) , .Z ( N206 ) ) ;
an02d0 U88 ( .A1 ( N77 ) , .A2 ( HFSNET_11 ) , .Z ( N205 ) ) ;
an02d0 U89 ( .A1 ( N76 ) , .A2 ( HFSNET_11 ) , .Z ( N204 ) ) ;
an02d0 U90 ( .A1 ( N75 ) , .A2 ( HFSNET_12 ) , .Z ( N203 ) ) ;
an02d0 U91 ( .A1 ( N74 ) , .A2 ( HFSNET_12 ) , .Z ( N202 ) ) ;
an02d0 U92 ( .A1 ( N73 ) , .A2 ( en ) , .Z ( N201 ) ) ;
an02d0 U93 ( .A1 ( N72 ) , .A2 ( HFSNET_12 ) , .Z ( N200 ) ) ;
an02d0 U94 ( .A1 ( N71 ) , .A2 ( en ) , .Z ( N199 ) ) ;
an02d0 U95 ( .A1 ( N70 ) , .A2 ( HFSNET_12 ) , .Z ( N198 ) ) ;
an02d0 U96 ( .A1 ( N69 ) , .A2 ( HFSNET_8 ) , .Z ( N197 ) ) ;
an02d0 U97 ( .A1 ( N68 ) , .A2 ( HFSNET_12 ) , .Z ( N196 ) ) ;
an02d0 U98 ( .A1 ( N67 ) , .A2 ( HFSNET_8 ) , .Z ( N195 ) ) ;
an02d0 U99 ( .A1 ( N66 ) , .A2 ( en ) , .Z ( N194 ) ) ;
an02d0 U100 ( .A1 ( N65 ) , .A2 ( en ) , .Z ( N193 ) ) ;
an02d0 U101 ( .A1 ( N64 ) , .A2 ( HFSNET_12 ) , .Z ( N192 ) ) ;
an02d0 U102 ( .A1 ( N63 ) , .A2 ( en ) , .Z ( N191 ) ) ;
an02d0 U103 ( .A1 ( N62 ) , .A2 ( HFSNET_12 ) , .Z ( N190 ) ) ;
an02d0 U104 ( .A1 ( N61 ) , .A2 ( HFSNET_10 ) , .Z ( N189 ) ) ;
an02d0 U105 ( .A1 ( N60 ) , .A2 ( HFSNET_12 ) , .Z ( N188 ) ) ;
an02d0 U106 ( .A1 ( N59 ) , .A2 ( HFSNET_10 ) , .Z ( N187 ) ) ;
an02d0 U107 ( .A1 ( N58 ) , .A2 ( HFSNET_12 ) , .Z ( N186 ) ) ;
an02d0 U108 ( .A1 ( N57 ) , .A2 ( HFSNET_10 ) , .Z ( N185 ) ) ;
an02d0 U109 ( .A1 ( N56 ) , .A2 ( HFSNET_10 ) , .Z ( N184 ) ) ;
an02d0 U110 ( .A1 ( N55 ) , .A2 ( HFSNET_10 ) , .Z ( N183 ) ) ;
an02d0 U111 ( .A1 ( N54 ) , .A2 ( HFSNET_10 ) , .Z ( N182 ) ) ;
an02d0 U112 ( .A1 ( N53 ) , .A2 ( HFSNET_13 ) , .Z ( N181 ) ) ;
an02d0 U113 ( .A1 ( N52 ) , .A2 ( HFSNET_10 ) , .Z ( N180 ) ) ;
an02d0 U114 ( .A1 ( N51 ) , .A2 ( HFSNET_13 ) , .Z ( N179 ) ) ;
an02d0 U115 ( .A1 ( N50 ) , .A2 ( HFSNET_10 ) , .Z ( N178 ) ) ;
an02d0 U116 ( .A1 ( N49 ) , .A2 ( HFSNET_13 ) , .Z ( N177 ) ) ;
an02d0 U117 ( .A1 ( N48 ) , .A2 ( HFSNET_10 ) , .Z ( N176 ) ) ;
an02d0 U118 ( .A1 ( N47 ) , .A2 ( HFSNET_13 ) , .Z ( N175 ) ) ;
an02d0 U119 ( .A1 ( N46 ) , .A2 ( HFSNET_13 ) , .Z ( N174 ) ) ;
an02d0 U120 ( .A1 ( N45 ) , .A2 ( HFSNET_13 ) , .Z ( N173 ) ) ;
an02d0 U121 ( .A1 ( N44 ) , .A2 ( HFSNET_13 ) , .Z ( N172 ) ) ;
an02d0 U122 ( .A1 ( N43 ) , .A2 ( HFSNET_13 ) , .Z ( N171 ) ) ;
an02d0 U123 ( .A1 ( N42 ) , .A2 ( HFSNET_13 ) , .Z ( N170 ) ) ;
an02d0 U124 ( .A1 ( N41 ) , .A2 ( HFSNET_13 ) , .Z ( N169 ) ) ;
an02d0 U125 ( .A1 ( N40 ) , .A2 ( HFSNET_10 ) , .Z ( N168 ) ) ;
an02d0 U126 ( .A1 ( N39 ) , .A2 ( HFSNET_13 ) , .Z ( N167 ) ) ;
an02d0 U127 ( .A1 ( N38 ) , .A2 ( HFSNET_13 ) , .Z ( N166 ) ) ;
an02d0 U128 ( .A1 ( N37 ) , .A2 ( HFSNET_14 ) , .Z ( N165 ) ) ;
an02d0 U129 ( .A1 ( N36 ) , .A2 ( HFSNET_13 ) , .Z ( N164 ) ) ;
an02d0 U130 ( .A1 ( N35 ) , .A2 ( HFSNET_14 ) , .Z ( N163 ) ) ;
an02d0 U131 ( .A1 ( N34 ) , .A2 ( HFSNET_13 ) , .Z ( N162 ) ) ;
an02d0 U132 ( .A1 ( N33 ) , .A2 ( HFSNET_14 ) , .Z ( N161 ) ) ;
an02d0 U133 ( .A1 ( N32 ) , .A2 ( HFSNET_13 ) , .Z ( N160 ) ) ;
an02d0 U134 ( .A1 ( N31 ) , .A2 ( HFSNET_14 ) , .Z ( N159 ) ) ;
an02d0 U135 ( .A1 ( N30 ) , .A2 ( HFSNET_9 ) , .Z ( N158 ) ) ;
an02d0 U136 ( .A1 ( N29 ) , .A2 ( HFSNET_9 ) , .Z ( N157 ) ) ;
an02d0 U137 ( .A1 ( N28 ) , .A2 ( HFSNET_9 ) , .Z ( N156 ) ) ;
an02d0 U138 ( .A1 ( N27 ) , .A2 ( HFSNET_9 ) , .Z ( N155 ) ) ;
an02d0 U139 ( .A1 ( N26 ) , .A2 ( HFSNET_9 ) , .Z ( N154 ) ) ;
an02d0 U140 ( .A1 ( N25 ) , .A2 ( HFSNET_9 ) , .Z ( N153 ) ) ;
an02d0 U141 ( .A1 ( N24 ) , .A2 ( HFSNET_9 ) , .Z ( N152 ) ) ;
an02d0 U142 ( .A1 ( N23 ) , .A2 ( HFSNET_9 ) , .Z ( N151 ) ) ;
an02d0 U143 ( .A1 ( N22 ) , .A2 ( HFSNET_9 ) , .Z ( N150 ) ) ;
addr_counter_WIDTH7_MAX_COUNT127_0_DW01_ash_0_DW01_ash_1 sll_320 (
    .A ( { 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b1 } ) ,
    .DATA_TC ( 1'b0 ) ,
    .SH ( { HFSNET_0 , cnt[5] , cnt[4] , cnt[3] , cnt[2] , cnt[1] , cnt[0] } ) ,
    .SH_TC ( 1'b0 ) ,
    .B ( { N149 , N148 , N147 , N146 , N145 , N144 , N143 , N142 , N141 , 
        N140 , N139 , N138 , N137 , N136 , N135 , N134 , N133 , N132 , N131 , 
        N130 , N129 , N128 , N127 , N126 , N125 , N124 , N123 , N122 , N121 , 
        N120 , N119 , N118 , N117 , N116 , N115 , N114 , N113 , N112 , N111 , 
        N110 , N109 , N108 , N107 , N106 , N105 , N104 , N103 , N102 , N101 , 
        N100 , N99 , N98 , N97 , N96 , N95 , N94 , N93 , N92 , N91 , N90 , 
        N89 , N88 , N87 , N86 , N85 , N84 , N83 , N82 , N81 , N80 , N79 , 
        N78 , N77 , N76 , N75 , N74 , N73 , N72 , N71 , N70 , N69 , N68 , 
        N67 , N66 , N65 , N64 , N63 , N62 , N61 , N60 , N59 , N58 , N57 , 
        N56 , N55 , N54 , N53 , N52 , N51 , N50 , N49 , N48 , N47 , N46 , 
        N45 , N44 , N43 , N42 , N41 , N40 , N39 , N38 , N37 , N36 , N35 , 
        N34 , N33 , N32 , N31 , N30 , N29 , N28 , N27 , N26 , N25 , N24 , 
        N23 , N22 } ) ,
    .HFSNET_6 ( cnt[6] ) ) ;
addr_counter_WIDTH7_MAX_COUNT127_0_DW01_inc_0_DW01_inc_18 add_313 (
    .A ( { HFSNET_0 , cnt[5] , cnt[4] , cnt[3] , cnt[2] , cnt[1] , cnt[0] } ) ,
    .SUM ( { N12 , N11 , N10 , N9 , N8 , N7 , N6 } ) ) ;
dfcrq1 \sensor_sel_reg[127] ( .D ( N277 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_25 ) , .Q ( sensor_sel[127] ) ) ;
dfcrq1 \sensor_sel_reg[126] ( .D ( N276 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_25 ) , .Q ( sensor_sel[126] ) ) ;
dfcrq1 \sensor_sel_reg[125] ( .D ( N275 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[125] ) ) ;
dfcrq1 \sensor_sel_reg[124] ( .D ( N274 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[124] ) ) ;
dfcrq1 \sensor_sel_reg[123] ( .D ( N273 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[123] ) ) ;
dfcrq1 \sensor_sel_reg[122] ( .D ( N272 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[122] ) ) ;
dfcrq1 \sensor_sel_reg[121] ( .D ( N271 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[121] ) ) ;
dfcrq1 \sensor_sel_reg[120] ( .D ( N270 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[120] ) ) ;
dfcrq1 \sensor_sel_reg[119] ( .D ( N269 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[119] ) ) ;
dfcrq1 \sensor_sel_reg[118] ( .D ( N268 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[118] ) ) ;
dfcrq1 \sensor_sel_reg[117] ( .D ( N267 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[117] ) ) ;
dfcrq1 \sensor_sel_reg[116] ( .D ( N266 ) , .CP ( clk ) , .CDN ( HFSNET_20 ) , 
    .Q ( sensor_sel[116] ) ) ;
dfcrq1 \sensor_sel_reg[115] ( .D ( N265 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[115] ) ) ;
dfcrq1 \sensor_sel_reg[114] ( .D ( N264 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[114] ) ) ;
dfcrq1 \sensor_sel_reg[113] ( .D ( N263 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[113] ) ) ;
dfcrq1 \sensor_sel_reg[112] ( .D ( N262 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_20 ) , .Q ( sensor_sel[112] ) ) ;
dfcrq1 \sensor_sel_reg[111] ( .D ( N261 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[111] ) ) ;
dfcrq1 \sensor_sel_reg[110] ( .D ( N260 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[110] ) ) ;
dfcrq1 \sensor_sel_reg[109] ( .D ( N259 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[109] ) ) ;
dfcrq1 \sensor_sel_reg[108] ( .D ( N258 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[108] ) ) ;
dfcrq1 \sensor_sel_reg[107] ( .D ( N257 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[107] ) ) ;
dfcrq1 \sensor_sel_reg[106] ( .D ( N256 ) , .CP ( clk ) , .CDN ( HFSNET_20 ) , 
    .Q ( sensor_sel[106] ) ) ;
dfcrq1 \sensor_sel_reg[105] ( .D ( N255 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[105] ) ) ;
dfcrq1 \sensor_sel_reg[104] ( .D ( N254 ) , .CP ( clk ) , .CDN ( HFSNET_20 ) , 
    .Q ( sensor_sel[104] ) ) ;
dfcrq1 \sensor_sel_reg[103] ( .D ( N253 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[103] ) ) ;
dfcrq1 \sensor_sel_reg[102] ( .D ( N252 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_20 ) , .Q ( sensor_sel[102] ) ) ;
dfcrq1 \sensor_sel_reg[101] ( .D ( N251 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[101] ) ) ;
dfcrq1 \sensor_sel_reg[100] ( .D ( N250 ) , .CP ( clk ) , .CDN ( HFSNET_20 ) , 
    .Q ( sensor_sel[100] ) ) ;
dfcrq1 \sensor_sel_reg[99] ( .D ( N249 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[99] ) ) ;
dfcrq1 \sensor_sel_reg[98] ( .D ( N248 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[98] ) ) ;
dfcrq1 \sensor_sel_reg[97] ( .D ( N247 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_23 ) , .Q ( sensor_sel[97] ) ) ;
dfcrq1 \sensor_sel_reg[96] ( .D ( N246 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[96] ) ) ;
dfcrq1 \sensor_sel_reg[95] ( .D ( N245 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_23 ) , .Q ( sensor_sel[95] ) ) ;
dfcrq1 \sensor_sel_reg[94] ( .D ( N244 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_20 ) , .Q ( sensor_sel[94] ) ) ;
dfcrq1 \sensor_sel_reg[93] ( .D ( N243 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_23 ) , .Q ( sensor_sel[93] ) ) ;
dfcrq1 \sensor_sel_reg[92] ( .D ( N242 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[92] ) ) ;
dfcrq1 \sensor_sel_reg[91] ( .D ( N241 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[91] ) ) ;
dfcrq1 \sensor_sel_reg[90] ( .D ( N240 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[90] ) ) ;
dfcrq1 \sensor_sel_reg[89] ( .D ( N239 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_23 ) , .Q ( sensor_sel[89] ) ) ;
dfcrq1 \sensor_sel_reg[88] ( .D ( N238 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[88] ) ) ;
dfcrq1 \sensor_sel_reg[87] ( .D ( N237 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_23 ) , .Q ( sensor_sel[87] ) ) ;
dfcrq1 \sensor_sel_reg[86] ( .D ( N236 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_24 ) , .Q ( sensor_sel[86] ) ) ;
dfcrq1 \sensor_sel_reg[85] ( .D ( N235 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_23 ) , .Q ( sensor_sel[85] ) ) ;
dfcrq1 \sensor_sel_reg[84] ( .D ( N234 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_24 ) , .Q ( sensor_sel[84] ) ) ;
dfcrq1 \sensor_sel_reg[83] ( .D ( N233 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_23 ) , .Q ( sensor_sel[83] ) ) ;
dfcrq1 \sensor_sel_reg[82] ( .D ( N232 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[82] ) ) ;
dfcrq1 \sensor_sel_reg[81] ( .D ( N231 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_23 ) , .Q ( sensor_sel[81] ) ) ;
dfcrq1 \sensor_sel_reg[80] ( .D ( N230 ) , .CP ( HFSNET_7 ) , 
    .CDN ( HFSNET_24 ) , .Q ( sensor_sel[80] ) ) ;
dfcrq1 \sensor_sel_reg[79] ( .D ( N229 ) , .CP ( HFSNET_7 ) , 
    .CDN ( HFSNET_22 ) , .Q ( sensor_sel[79] ) ) ;
dfcrq1 \sensor_sel_reg[78] ( .D ( N228 ) , .CP ( HFSNET_7 ) , 
    .CDN ( HFSNET_24 ) , .Q ( sensor_sel[78] ) ) ;
dfcrq1 \sensor_sel_reg[77] ( .D ( N227 ) , .CP ( HFSNET_7 ) , 
    .CDN ( HFSNET_22 ) , .Q ( sensor_sel[77] ) ) ;
dfcrq1 \sensor_sel_reg[76] ( .D ( N226 ) , .CP ( HFSNET_7 ) , 
    .CDN ( HFSNET_24 ) , .Q ( sensor_sel[76] ) ) ;
dfcrq1 \sensor_sel_reg[75] ( .D ( N225 ) , .CP ( HFSNET_7 ) , 
    .CDN ( HFSNET_24 ) , .Q ( sensor_sel[75] ) ) ;
dfcrq1 \sensor_sel_reg[74] ( .D ( N224 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_25 ) , .Q ( sensor_sel[74] ) ) ;
dfcrq1 \sensor_sel_reg[73] ( .D ( N223 ) , .CP ( HFSNET_7 ) , 
    .CDN ( HFSNET_22 ) , .Q ( sensor_sel[73] ) ) ;
dfcrq1 \sensor_sel_reg[72] ( .D ( N222 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_25 ) , .Q ( sensor_sel[72] ) ) ;
dfcrq1 \sensor_sel_reg[71] ( .D ( N221 ) , .CP ( HFSNET_7 ) , 
    .CDN ( HFSNET_24 ) , .Q ( sensor_sel[71] ) ) ;
dfcrq1 \sensor_sel_reg[70] ( .D ( N220 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_26 ) , .Q ( sensor_sel[70] ) ) ;
dfcrq1 \sensor_sel_reg[69] ( .D ( N219 ) , .CP ( HFSNET_7 ) , 
    .CDN ( HFSNET_26 ) , .Q ( sensor_sel[69] ) ) ;
dfcrq1 \sensor_sel_reg[68] ( .D ( N218 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_26 ) , .Q ( sensor_sel[68] ) ) ;
dfcrq1 \sensor_sel_reg[67] ( .D ( N217 ) , .CP ( HFSNET_7 ) , 
    .CDN ( HFSNET_24 ) , .Q ( sensor_sel[67] ) ) ;
dfcrq1 \sensor_sel_reg[66] ( .D ( N216 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_25 ) , .Q ( sensor_sel[66] ) ) ;
dfcrq1 \sensor_sel_reg[65] ( .D ( N215 ) , .CP ( HFSNET_7 ) , 
    .CDN ( HFSNET_24 ) , .Q ( sensor_sel[65] ) ) ;
dfcrq1 \sensor_sel_reg[64] ( .D ( N214 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_25 ) , .Q ( sensor_sel[64] ) ) ;
dfcrq1 \sensor_sel_reg[63] ( .D ( N213 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_25 ) , .Q ( sensor_sel[63] ) ) ;
dfcrq1 \sensor_sel_reg[62] ( .D ( N212 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[62] ) ) ;
dfcrq1 \sensor_sel_reg[61] ( .D ( N211 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[61] ) ) ;
dfcrq1 \sensor_sel_reg[60] ( .D ( N210 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[60] ) ) ;
dfcrq1 \sensor_sel_reg[59] ( .D ( N209 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[59] ) ) ;
dfcrq1 \sensor_sel_reg[58] ( .D ( N208 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[58] ) ) ;
dfcrq1 \sensor_sel_reg[57] ( .D ( N207 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[57] ) ) ;
dfcrq1 \sensor_sel_reg[56] ( .D ( N206 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[56] ) ) ;
dfcrq1 \sensor_sel_reg[55] ( .D ( N205 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[55] ) ) ;
dfcrq1 \sensor_sel_reg[54] ( .D ( N204 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[54] ) ) ;
dfcrq1 \sensor_sel_reg[53] ( .D ( N203 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[53] ) ) ;
dfcrq1 \sensor_sel_reg[52] ( .D ( N202 ) , .CP ( clk ) , .CDN ( HFSNET_20 ) , 
    .Q ( sensor_sel[52] ) ) ;
dfcrq1 \sensor_sel_reg[51] ( .D ( N201 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[51] ) ) ;
dfcrq1 \sensor_sel_reg[50] ( .D ( N200 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[50] ) ) ;
dfcrq1 \sensor_sel_reg[49] ( .D ( N199 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[49] ) ) ;
dfcrq1 \sensor_sel_reg[48] ( .D ( N198 ) , .CP ( clk ) , .CDN ( HFSNET_20 ) , 
    .Q ( sensor_sel[48] ) ) ;
dfcrq1 \sensor_sel_reg[47] ( .D ( N197 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[47] ) ) ;
dfcrq1 \sensor_sel_reg[46] ( .D ( N196 ) , .CP ( clk ) , .CDN ( HFSNET_20 ) , 
    .Q ( sensor_sel[46] ) ) ;
dfcrq1 \sensor_sel_reg[45] ( .D ( N195 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_19 ) , .Q ( sensor_sel[45] ) ) ;
dfcrq1 \sensor_sel_reg[44] ( .D ( N194 ) , .CP ( clk ) , .CDN ( HFSNET_20 ) , 
    .Q ( sensor_sel[44] ) ) ;
dfcrq1 \sensor_sel_reg[43] ( .D ( N193 ) , .CP ( clk ) , .CDN ( HFSNET_20 ) , 
    .Q ( sensor_sel[43] ) ) ;
dfcrq1 \sensor_sel_reg[42] ( .D ( N192 ) , .CP ( clk ) , .CDN ( HFSNET_20 ) , 
    .Q ( sensor_sel[42] ) ) ;
dfcrq1 \sensor_sel_reg[41] ( .D ( N191 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[41] ) ) ;
dfcrq1 \sensor_sel_reg[40] ( .D ( N190 ) , .CP ( clk ) , .CDN ( HFSNET_20 ) , 
    .Q ( sensor_sel[40] ) ) ;
dfcrq1 \sensor_sel_reg[39] ( .D ( N189 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[39] ) ) ;
dfcrq1 \sensor_sel_reg[38] ( .D ( N188 ) , .CP ( clk ) , .CDN ( HFSNET_20 ) , 
    .Q ( sensor_sel[38] ) ) ;
dfcrq1 \sensor_sel_reg[37] ( .D ( N187 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_20 ) , .Q ( sensor_sel[37] ) ) ;
dfcrq1 \sensor_sel_reg[36] ( .D ( N186 ) , .CP ( clk ) , .CDN ( HFSNET_20 ) , 
    .Q ( sensor_sel[36] ) ) ;
dfcrq1 \sensor_sel_reg[35] ( .D ( N185 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[35] ) ) ;
dfcrq1 \sensor_sel_reg[34] ( .D ( N184 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[34] ) ) ;
dfcrq1 \sensor_sel_reg[33] ( .D ( N183 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[33] ) ) ;
dfcrq1 \sensor_sel_reg[32] ( .D ( N182 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[32] ) ) ;
dfcrq1 \sensor_sel_reg[31] ( .D ( N181 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_23 ) , .Q ( sensor_sel[31] ) ) ;
dfcrq1 \sensor_sel_reg[30] ( .D ( N180 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[30] ) ) ;
dfcrq1 \sensor_sel_reg[29] ( .D ( N179 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_23 ) , .Q ( sensor_sel[29] ) ) ;
dfcrq1 \sensor_sel_reg[28] ( .D ( N178 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_21 ) , .Q ( sensor_sel[28] ) ) ;
dfcrq1 \sensor_sel_reg[27] ( .D ( N177 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_23 ) , .Q ( sensor_sel[27] ) ) ;
dfcrq1 \sensor_sel_reg[26] ( .D ( N176 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_18 ) , .Q ( sensor_sel[26] ) ) ;
dfcrq1 \sensor_sel_reg[25] ( .D ( N175 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_23 ) , .Q ( sensor_sel[25] ) ) ;
dfcrq1 \sensor_sel_reg[24] ( .D ( N174 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_23 ) , .Q ( sensor_sel[24] ) ) ;
dfcrq1 \sensor_sel_reg[23] ( .D ( N173 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_23 ) , .Q ( sensor_sel[23] ) ) ;
dfcrq1 \sensor_sel_reg[22] ( .D ( N172 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_24 ) , .Q ( sensor_sel[22] ) ) ;
dfcrq1 \sensor_sel_reg[21] ( .D ( N171 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_23 ) , .Q ( sensor_sel[21] ) ) ;
dfcrq1 \sensor_sel_reg[20] ( .D ( N170 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_24 ) , .Q ( sensor_sel[20] ) ) ;
dfcrq1 \sensor_sel_reg[19] ( .D ( N169 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_23 ) , .Q ( sensor_sel[19] ) ) ;
dfcrq1 \sensor_sel_reg[18] ( .D ( N168 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_24 ) , .Q ( sensor_sel[18] ) ) ;
dfcrq1 \sensor_sel_reg[17] ( .D ( N167 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_23 ) , .Q ( sensor_sel[17] ) ) ;
dfcrq1 \sensor_sel_reg[16] ( .D ( N166 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_24 ) , .Q ( sensor_sel[16] ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N165 ) , .CP ( HFSNET_7 ) , 
    .CDN ( HFSNET_22 ) , .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N164 ) , .CP ( HFSNET_7 ) , 
    .CDN ( HFSNET_24 ) , .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N163 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_22 ) , .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N162 ) , .CP ( HFSNET_7 ) , 
    .CDN ( HFSNET_24 ) , .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N161 ) , .CP ( HFSNET_6 ) , 
    .CDN ( HFSNET_22 ) , .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N160 ) , .CP ( HFSNET_7 ) , 
    .CDN ( HFSNET_24 ) , .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N159 ) , .CP ( HFSNET_7 ) , 
    .CDN ( HFSNET_22 ) , .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N158 ) , .CP ( HFSNET_7 ) , 
    .CDN ( HFSNET_24 ) , .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N157 ) , .CP ( HFSNET_7 ) , 
    .CDN ( HFSNET_22 ) , .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N156 ) , .CP ( HFSNET_7 ) , 
    .CDN ( HFSNET_24 ) , .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N155 ) , .CP ( HFSNET_7 ) , 
    .CDN ( HFSNET_24 ) , .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N154 ) , .CP ( HFSNET_7 ) , 
    .CDN ( HFSNET_24 ) , .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N153 ) , .CP ( HFSNET_7 ) , 
    .CDN ( HFSNET_24 ) , .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N152 ) , .CP ( HFSNET_7 ) , 
    .CDN ( HFSNET_24 ) , .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N151 ) , .CP ( HFSNET_7 ) , 
    .CDN ( HFSNET_24 ) , .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N150 ) , .CP ( HFSNET_7 ) , 
    .CDN ( HFSNET_24 ) , .Q ( sensor_sel[0] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n12 ) , .CP ( HFSNET_1 ) , .CDN ( HFSNET_25 ) , 
    .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n14 ) , .CP ( HFSNET_1 ) , .CDN ( HFSNET_25 ) , 
    .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n11 ) , .CP ( HFSNET_1 ) , .CDN ( HFSNET_25 ) , 
    .Q ( cnt[2] ) ) ;
dfcrq1 \cnt_reg[6] ( .D ( n7 ) , .CP ( HFSNET_2 ) , .CDN ( HFSNET_18 ) , 
    .Q ( cnt[6] ) ) ;
dfcrq1 \cnt_reg[4] ( .D ( n9 ) , .CP ( HFSNET_1 ) , .CDN ( HFSNET_25 ) , 
    .Q ( cnt[4] ) ) ;
dfcrq1 \cnt_reg[5] ( .D ( n8 ) , .CP ( HFSNET_1 ) , .CDN ( HFSNET_25 ) , 
    .Q ( cnt[5] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n10 ) , .CP ( HFSNET_1 ) , .CDN ( HFSNET_25 ) , 
    .Q ( cnt[3] ) ) ;
buffd3 HFSBUF_47384_168 ( .I ( rst ) , .Z ( HFSNET_18 ) ) ;
inv0d0 HFSINV_1169_72 ( .I ( HFSNET_15 ) , .ZN ( HFSNET_17 ) ) ;
buffd1 HFSBUF_971_53 ( .I ( HFSNET_2 ) , .Z ( HFSNET_1 ) ) ;
buffd3 HFSBUF_261_58 ( .I ( HFSNET_3 ) , .Z ( HFSNET_5 ) ) ;
buffd3 HFSBUF_139_62 ( .I ( HFSNET_6 ) , .Z ( HFSNET_7 ) ) ;
nd03d1 U203 ( .A1 ( cnt[5] ) , .A2 ( cnt[4] ) , .A3 ( HFSNET_0 ) , 
    .ZN ( n6 ) ) ;
buffd1 HFSBUF_3418_38 ( .I ( cnt[6] ) , .Z ( HFSNET_0 ) ) ;
endmodule


module addr_counter_WIDTH6_MAX_COUNT63_1_DW01_ash_0_DW01_ash_2 ( A , DATA_TC , 
    SH , SH_TC , B , HFSNET_0 , gre_a_INV_938_0 ) ;
input  [63:0] A ;
input  DATA_TC ;
input  [5:0] SH ;
input  SH_TC ;
output [63:0] B ;
input  HFSNET_0 ;
input  gre_a_INV_938_0 ;

nr02d0 ctmTdsLR_1_1374 ( .A1 ( gre_a_INV_2014_0 ) , .A2 ( n91 ) , 
    .ZN ( B[32] ) ) ;
nr02d0 ctmTdsLR_1_1376 ( .A1 ( gre_a_INV_1986_0 ) , .A2 ( n82 ) , 
    .ZN ( B[35] ) ) ;
nr02d0 ctmTdsLR_1_1473 ( .A1 ( gre_a_INV_2089_0 ) , .A2 ( n84 ) , 
    .ZN ( B[33] ) ) ;
inv0d0 gre_a_INV_1121_inst_1675 ( .I ( gre_a_BUF_2849_0 ) , 
    .ZN ( gre_a_INV_1121_0 ) ) ;
inv0d0 gre_a_INV_1986_inst_1676 ( .I ( gre_a_BUF_2849_0 ) , 
    .ZN ( gre_a_INV_1986_0 ) ) ;
nr02d0 ctmTdsLR_1_1475 ( .A1 ( gre_a_INV_1986_0 ) , .A2 ( n83 ) , 
    .ZN ( B[34] ) ) ;
inv0d0 gre_a_INV_2014_inst_1677 ( .I ( gre_a_BUF_2849_0 ) , 
    .ZN ( gre_a_INV_2014_0 ) ) ;
inv0d0 gre_a_INV_2089_inst_1678 ( .I ( gre_a_BUF_2849_0 ) , 
    .ZN ( gre_a_INV_2089_0 ) ) ;
nr02d0 ctmTdsLR_1_1378 ( .A1 ( gre_a_INV_1185_0 ) , .A2 ( n81 ) , 
    .ZN ( B[36] ) ) ;
nr02d0 ctmTdsLR_1_1380 ( .A1 ( gre_a_INV_1750_0 ) , .A2 ( n78 ) , 
    .ZN ( B[39] ) ) ;
nr02d0 ctmTdsLR_1_1477 ( .A1 ( gre_a_INV_1259_0 ) , .A2 ( n80 ) , 
    .ZN ( B[37] ) ) ;
inv0d0 gre_a_INV_2341_inst_1679 ( .I ( gre_a_BUF_2849_0 ) , 
    .ZN ( gre_a_INV_2341_0 ) ) ;
inv0d0 gre_a_INV_1750_inst_1680 ( .I ( gre_a_BUF_2849_0 ) , 
    .ZN ( gre_a_INV_1750_0 ) ) ;
nr02d0 ctmTdsLR_1_1479 ( .A1 ( gre_a_INV_1158_0 ) , .A2 ( n79 ) , 
    .ZN ( B[38] ) ) ;
inv0d0 gre_a_INV_1378_inst_1681 ( .I ( gre_a_BUF_2849_0 ) , 
    .ZN ( gre_a_INV_1378_0 ) ) ;
inv0d0 gre_a_INV_1259_inst_1682 ( .I ( gre_a_BUF_2849_0 ) , 
    .ZN ( gre_a_INV_1259_0 ) ) ;
an02d0 U28 ( .A1 ( gre_a_BUF_2849_0 ) , .A2 ( n34 ) , .Z ( B[48] ) ) ;
an02d0 U29 ( .A1 ( gre_a_BUF_2849_0 ) , .A2 ( n35 ) , .Z ( B[49] ) ) ;
an02d0 U30 ( .A1 ( gre_a_BUF_2849_0 ) , .A2 ( n36 ) , .Z ( B[50] ) ) ;
an02d0 U31 ( .A1 ( gre_a_BUF_2849_0 ) , .A2 ( n37 ) , .Z ( B[51] ) ) ;
an02d0 U32 ( .A1 ( gre_a_BUF_2849_0 ) , .A2 ( n38 ) , .Z ( B[52] ) ) ;
an02d0 U33 ( .A1 ( HFSNET_0 ) , .A2 ( n39 ) , .Z ( B[53] ) ) ;
an02d0 U34 ( .A1 ( gre_a_BUF_2849_0 ) , .A2 ( n40 ) , .Z ( B[54] ) ) ;
an02d0 U35 ( .A1 ( HFSNET_0 ) , .A2 ( n41 ) , .Z ( B[55] ) ) ;
an02d0 U36 ( .A1 ( gre_a_BUF_2849_0 ) , .A2 ( n42 ) , .Z ( B[56] ) ) ;
an02d0 U37 ( .A1 ( HFSNET_0 ) , .A2 ( n43 ) , .Z ( B[57] ) ) ;
an02d0 U38 ( .A1 ( HFSNET_0 ) , .A2 ( n44 ) , .Z ( B[58] ) ) ;
an02d0 U39 ( .A1 ( HFSNET_0 ) , .A2 ( n45 ) , .Z ( B[59] ) ) ;
an02d0 U40 ( .A1 ( HFSNET_0 ) , .A2 ( n46 ) , .Z ( B[60] ) ) ;
an02d0 U41 ( .A1 ( HFSNET_0 ) , .A2 ( n47 ) , .Z ( B[61] ) ) ;
an02d0 U42 ( .A1 ( HFSNET_0 ) , .A2 ( n48 ) , .Z ( B[62] ) ) ;
an02d0 U43 ( .A1 ( HFSNET_0 ) , .A2 ( n49 ) , .Z ( B[63] ) ) ;
an02d0 U44 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][0] ) , .Z ( n34 ) ) ;
an02d0 U45 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][1] ) , .Z ( n35 ) ) ;
an02d0 U46 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][2] ) , .Z ( n36 ) ) ;
an02d0 U47 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][3] ) , .Z ( n37 ) ) ;
an02d0 U48 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][4] ) , .Z ( n38 ) ) ;
an02d0 U49 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][5] ) , .Z ( n39 ) ) ;
an02d0 U50 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][6] ) , .Z ( n40 ) ) ;
an02d0 U51 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][7] ) , .Z ( n41 ) ) ;
inv0d0 U52 ( .I ( SH[4] ) , .ZN ( n75 ) ) ;
an02d0 U53 ( .A1 ( SH[4] ) , .A2 ( n52 ) , .Z ( n42 ) ) ;
an02d0 U54 ( .A1 ( SH[4] ) , .A2 ( n53 ) , .Z ( n43 ) ) ;
an02d0 U55 ( .A1 ( SH[4] ) , .A2 ( n54 ) , .Z ( n44 ) ) ;
an02d0 U56 ( .A1 ( SH[4] ) , .A2 ( n55 ) , .Z ( n45 ) ) ;
an02d0 U57 ( .A1 ( SH[4] ) , .A2 ( n56 ) , .Z ( n46 ) ) ;
an02d0 U58 ( .A1 ( SH[4] ) , .A2 ( n57 ) , .Z ( n47 ) ) ;
an02d0 U59 ( .A1 ( SH[4] ) , .A2 ( n58 ) , .Z ( n48 ) ) ;
an02d0 U60 ( .A1 ( SH[4] ) , .A2 ( n59 ) , .Z ( n49 ) ) ;
inv0d0 U61 ( .I ( SH[3] ) , .ZN ( n74 ) ) ;
inv0d0 U62 ( .I ( SH[2] ) , .ZN ( n73 ) ) ;
an02d0 U63 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][0] ) , .Z ( n50 ) ) ;
an02d0 U64 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][1] ) , .Z ( n51 ) ) ;
inv0d0 U65 ( .I ( SH[0] ) , .ZN ( n72 ) ) ;
an02d0 U66 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][0] ) , .Z ( n52 ) ) ;
an02d0 U67 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][1] ) , .Z ( n53 ) ) ;
an02d0 U68 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][2] ) , .Z ( n54 ) ) ;
an02d0 U69 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][3] ) , .Z ( n55 ) ) ;
an02d0 U70 ( .A1 ( SH[3] ) , .A2 ( n50 ) , .Z ( n56 ) ) ;
an02d0 U71 ( .A1 ( SH[3] ) , .A2 ( n51 ) , .Z ( n57 ) ) ;
an02d0 U72 ( .A1 ( SH[3] ) , .A2 ( n61 ) , .Z ( n58 ) ) ;
an02d0 U73 ( .A1 ( SH[3] ) , .A2 ( n62 ) , .Z ( n59 ) ) ;
an02d0 U74 ( .A1 ( SH[1] ) , .A2 ( SH[0] ) , .Z ( n60 ) ) ;
an02d0 U75 ( .A1 ( SH[2] ) , .A2 ( n63 ) , .Z ( n61 ) ) ;
an02d0 U76 ( .A1 ( SH[2] ) , .A2 ( n60 ) , .Z ( n62 ) ) ;
an02d0 U77 ( .A1 ( SH[1] ) , .A2 ( n72 ) , .Z ( n63 ) ) ;
nr02d0 U78 ( .A1 ( gre_a_BUF_2849_0 ) , .A2 ( n76 ) , .ZN ( B[9] ) ) ;
nr02d0 U79 ( .A1 ( gre_a_BUF_2849_0 ) , .A2 ( n77 ) , .ZN ( B[8] ) ) ;
nr02d0 U80 ( .A1 ( gre_a_BUF_2849_0 ) , .A2 ( n78 ) , .ZN ( B[7] ) ) ;
nr02d0 U81 ( .A1 ( gre_a_BUF_2849_0 ) , .A2 ( n79 ) , .ZN ( B[6] ) ) ;
nr02d0 U82 ( .A1 ( gre_a_BUF_2849_0 ) , .A2 ( n80 ) , .ZN ( B[5] ) ) ;
nr02d0 U83 ( .A1 ( gre_a_BUF_2849_0 ) , .A2 ( n81 ) , .ZN ( B[4] ) ) ;
nr02d0 U84 ( .A1 ( gre_a_BUF_2849_0 ) , .A2 ( n82 ) , .ZN ( B[3] ) ) ;
an02d0 U85 ( .A1 ( n49 ) , .A2 ( gre_a_INV_938_0 ) , .Z ( B[31] ) ) ;
an02d0 U86 ( .A1 ( n48 ) , .A2 ( gre_a_INV_938_0 ) , .Z ( B[30] ) ) ;
nr02d0 U87 ( .A1 ( gre_a_BUF_2849_0 ) , .A2 ( n83 ) , .ZN ( B[2] ) ) ;
an02d0 U88 ( .A1 ( n47 ) , .A2 ( gre_a_INV_938_0 ) , .Z ( B[29] ) ) ;
an02d0 U89 ( .A1 ( n46 ) , .A2 ( gre_a_INV_938_0 ) , .Z ( B[28] ) ) ;
an02d0 U90 ( .A1 ( n45 ) , .A2 ( gre_a_INV_938_0 ) , .Z ( B[27] ) ) ;
an02d0 U91 ( .A1 ( n44 ) , .A2 ( gre_a_INV_938_0 ) , .Z ( B[26] ) ) ;
an02d0 U92 ( .A1 ( n43 ) , .A2 ( gre_a_INV_938_0 ) , .Z ( B[25] ) ) ;
an02d0 U93 ( .A1 ( n42 ) , .A2 ( gre_a_INV_938_0 ) , .Z ( B[24] ) ) ;
an02d0 U94 ( .A1 ( n41 ) , .A2 ( gre_a_INV_938_0 ) , .Z ( B[23] ) ) ;
an02d0 U95 ( .A1 ( n40 ) , .A2 ( gre_a_INV_938_0 ) , .Z ( B[22] ) ) ;
an02d0 U96 ( .A1 ( n39 ) , .A2 ( gre_a_INV_938_0 ) , .Z ( B[21] ) ) ;
an02d0 U97 ( .A1 ( n38 ) , .A2 ( gre_a_INV_938_0 ) , .Z ( B[20] ) ) ;
nr02d0 U98 ( .A1 ( gre_a_BUF_2849_0 ) , .A2 ( n84 ) , .ZN ( B[1] ) ) ;
an02d0 U99 ( .A1 ( n37 ) , .A2 ( gre_a_INV_938_0 ) , .Z ( B[19] ) ) ;
an02d0 U100 ( .A1 ( n36 ) , .A2 ( gre_a_INV_938_0 ) , .Z ( B[18] ) ) ;
an02d0 U101 ( .A1 ( n35 ) , .A2 ( gre_a_INV_938_0 ) , .Z ( B[17] ) ) ;
an02d0 U102 ( .A1 ( n34 ) , .A2 ( gre_a_INV_938_0 ) , .Z ( B[16] ) ) ;
nr02d0 U103 ( .A1 ( gre_a_BUF_2849_0 ) , .A2 ( n85 ) , .ZN ( B[15] ) ) ;
nr02d0 U104 ( .A1 ( gre_a_BUF_2849_0 ) , .A2 ( n86 ) , .ZN ( B[14] ) ) ;
nr02d0 U105 ( .A1 ( gre_a_BUF_2849_0 ) , .A2 ( n87 ) , .ZN ( B[13] ) ) ;
nr02d0 U106 ( .A1 ( gre_a_BUF_2849_0 ) , .A2 ( n88 ) , .ZN ( B[12] ) ) ;
nr02d0 U107 ( .A1 ( gre_a_BUF_2849_0 ) , .A2 ( n89 ) , .ZN ( B[11] ) ) ;
nr02d0 U108 ( .A1 ( gre_a_BUF_2849_0 ) , .A2 ( n90 ) , .ZN ( B[10] ) ) ;
nr02d0 U109 ( .A1 ( gre_a_BUF_2849_0 ) , .A2 ( n91 ) , .ZN ( B[0] ) ) ;
nd02d0 U110 ( .A1 ( n53 ) , .A2 ( n75 ) , .ZN ( n76 ) ) ;
nd02d0 U111 ( .A1 ( n52 ) , .A2 ( n75 ) , .ZN ( n77 ) ) ;
nd02d0 U112 ( .A1 ( \ML_int[4][7] ) , .A2 ( n75 ) , .ZN ( n78 ) ) ;
nd02d0 U113 ( .A1 ( \ML_int[4][6] ) , .A2 ( n75 ) , .ZN ( n79 ) ) ;
nd02d0 U114 ( .A1 ( \ML_int[4][5] ) , .A2 ( n75 ) , .ZN ( n80 ) ) ;
nd02d0 U115 ( .A1 ( \ML_int[4][4] ) , .A2 ( n75 ) , .ZN ( n81 ) ) ;
nd02d0 U116 ( .A1 ( \ML_int[4][3] ) , .A2 ( n75 ) , .ZN ( n82 ) ) ;
nd02d0 U117 ( .A1 ( \ML_int[4][2] ) , .A2 ( n75 ) , .ZN ( n83 ) ) ;
nd02d0 U118 ( .A1 ( \ML_int[4][1] ) , .A2 ( n75 ) , .ZN ( n84 ) ) ;
nd02d0 U119 ( .A1 ( n59 ) , .A2 ( n75 ) , .ZN ( n85 ) ) ;
nd02d0 U120 ( .A1 ( n58 ) , .A2 ( n75 ) , .ZN ( n86 ) ) ;
nd02d0 U121 ( .A1 ( n57 ) , .A2 ( n75 ) , .ZN ( n87 ) ) ;
nd02d0 U122 ( .A1 ( n56 ) , .A2 ( n75 ) , .ZN ( n88 ) ) ;
nd02d0 U123 ( .A1 ( n55 ) , .A2 ( n75 ) , .ZN ( n89 ) ) ;
nd02d0 U124 ( .A1 ( n54 ) , .A2 ( n75 ) , .ZN ( n90 ) ) ;
nd02d0 U125 ( .A1 ( \ML_int[4][0] ) , .A2 ( n75 ) , .ZN ( n91 ) ) ;
an02d0 U126 ( .A1 ( n62 ) , .A2 ( n74 ) , .Z ( \ML_int[4][7] ) ) ;
an02d0 U127 ( .A1 ( n61 ) , .A2 ( n74 ) , .Z ( \ML_int[4][6] ) ) ;
an02d0 U128 ( .A1 ( n51 ) , .A2 ( n74 ) , .Z ( \ML_int[4][5] ) ) ;
an02d0 U129 ( .A1 ( n50 ) , .A2 ( n74 ) , .Z ( \ML_int[4][4] ) ) ;
an02d0 U130 ( .A1 ( \ML_int[3][3] ) , .A2 ( n74 ) , .Z ( \ML_int[4][3] ) ) ;
an02d0 U131 ( .A1 ( \ML_int[3][2] ) , .A2 ( n74 ) , .Z ( \ML_int[4][2] ) ) ;
an02d0 U132 ( .A1 ( \ML_int[3][1] ) , .A2 ( n74 ) , .Z ( \ML_int[4][1] ) ) ;
an02d0 U133 ( .A1 ( \ML_int[3][0] ) , .A2 ( n74 ) , .Z ( \ML_int[4][0] ) ) ;
an02d0 U134 ( .A1 ( n60 ) , .A2 ( n73 ) , .Z ( \ML_int[3][3] ) ) ;
an02d0 U135 ( .A1 ( n63 ) , .A2 ( n73 ) , .Z ( \ML_int[3][2] ) ) ;
an02d0 U136 ( .A1 ( \ML_int[2][1] ) , .A2 ( n73 ) , .Z ( \ML_int[3][1] ) ) ;
an02d0 U137 ( .A1 ( \ML_int[2][0] ) , .A2 ( n73 ) , .Z ( \ML_int[3][0] ) ) ;
nr02d0 U138 ( .A1 ( n72 ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][1] ) ) ;
nr02d0 U139 ( .A1 ( SH[0] ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][0] ) ) ;
nr02d0 ctmTdsLR_1_1382 ( .A1 ( gre_a_INV_1378_0 ) , .A2 ( n77 ) , 
    .ZN ( B[40] ) ) ;
nr02d0 ctmTdsLR_1_1384 ( .A1 ( gre_a_INV_1121_0 ) , .A2 ( n89 ) , 
    .ZN ( B[43] ) ) ;
nr02d0 ctmTdsLR_1_1386 ( .A1 ( gre_a_INV_1750_0 ) , .A2 ( n88 ) , 
    .ZN ( B[44] ) ) ;
nr02d0 ctmTdsLR_1_1388 ( .A1 ( gre_a_INV_2729_0 ) , .A2 ( n85 ) , 
    .ZN ( B[47] ) ) ;
nr02d0 ctmTdsLR_1_1481 ( .A1 ( gre_a_INV_1592_0 ) , .A2 ( n76 ) , 
    .ZN ( B[41] ) ) ;
nr02d0 ctmTdsLR_1_1483 ( .A1 ( gre_a_INV_1545_0 ) , .A2 ( n90 ) , 
    .ZN ( B[42] ) ) ;
nr02d0 ctmTdsLR_1_1485 ( .A1 ( gre_a_INV_2341_0 ) , .A2 ( n87 ) , 
    .ZN ( B[45] ) ) ;
nr02d0 ctmTdsLR_1_1487 ( .A1 ( gre_a_INV_1853_0 ) , .A2 ( n86 ) , 
    .ZN ( B[46] ) ) ;
inv0d0 gre_a_INV_1185_inst_1683 ( .I ( gre_a_BUF_2849_0 ) , 
    .ZN ( gre_a_INV_1185_0 ) ) ;
inv0d0 gre_a_INV_1158_inst_1684 ( .I ( gre_a_BUF_2849_0 ) , 
    .ZN ( gre_a_INV_1158_0 ) ) ;
inv0d0 gre_a_INV_1592_inst_1685 ( .I ( gre_a_BUF_2849_0 ) , 
    .ZN ( gre_a_INV_1592_0 ) ) ;
inv0d0 gre_a_INV_1545_inst_1686 ( .I ( gre_a_BUF_2849_0 ) , 
    .ZN ( gre_a_INV_1545_0 ) ) ;
inv0d0 gre_a_INV_1853_inst_1687 ( .I ( gre_a_BUF_2849_0 ) , 
    .ZN ( gre_a_INV_1853_0 ) ) ;
inv0d0 gre_a_INV_2729_inst_1688 ( .I ( gre_a_BUF_2849_0 ) , 
    .ZN ( gre_a_INV_2729_0 ) ) ;
buffd1 gre_a_BUF_2849_inst_1689 ( .I ( SH[5] ) , .Z ( gre_a_BUF_2849_0 ) ) ;
endmodule


module addr_counter_WIDTH6_MAX_COUNT63_1 ( clk , rst , en , sensor_sel , 
    HFSNET_2 , HFSNET_3 , HFSNET_7 , HFSNET_8 , HFSNET_9 , HFSNET_10 , 
    HFSNET_11 , HFSNET_12 , HFSNET_13 , HFSNET_14 , HFSNET_15 ) ;
input  clk ;
input  rst ;
input  en ;
output [63:0] sensor_sel ;
input  HFSNET_2 ;
input  HFSNET_3 ;
input  HFSNET_7 ;
input  HFSNET_8 ;
input  HFSNET_9 ;
input  HFSNET_10 ;
input  HFSNET_11 ;
input  HFSNET_12 ;
input  HFSNET_13 ;
input  HFSNET_14 ;
input  HFSNET_15 ;

wire [5:0] cnt ;

oan211d1 U3 ( .C1 ( HFSNET_6 ) , .C2 ( gre_a_INV_938_0 ) , .B ( n67 ) , 
    .A ( n66 ) , .ZN ( n59 ) ) ;
oan211d1 U7 ( .C1 ( HFSNET_6 ) , .C2 ( n53 ) , .B ( n65 ) , .A ( n66 ) , 
    .ZN ( n58 ) ) ;
oan211d1 U10 ( .C1 ( HFSNET_6 ) , .C2 ( n52 ) , .B ( n64 ) , .A ( n66 ) , 
    .ZN ( n57 ) ) ;
oan211d1 U12 ( .C1 ( HFSNET_6 ) , .C2 ( n51 ) , .B ( n63 ) , .A ( n66 ) , 
    .ZN ( n56 ) ) ;
oan211d1 U14 ( .C1 ( HFSNET_6 ) , .C2 ( n50 ) , .B ( n62 ) , .A ( n66 ) , 
    .ZN ( n55 ) ) ;
oan211d1 U17 ( .C1 ( HFSNET_6 ) , .C2 ( n49 ) , .B ( n61 ) , .A ( n66 ) , 
    .ZN ( n54 ) ) ;
an04d0 U18 ( .A1 ( cnt[5] ) , .A2 ( cnt[4] ) , .A3 ( HFSNET_6 ) , 
    .A4 ( n60 ) , .Z ( n66 ) ) ;
an02d0 U25 ( .A1 ( N35 ) , .A2 ( HFSNET_7 ) , .Z ( N99 ) ) ;
an02d0 U26 ( .A1 ( N34 ) , .A2 ( HFSNET_7 ) , .Z ( N98 ) ) ;
an02d0 U27 ( .A1 ( N33 ) , .A2 ( HFSNET_7 ) , .Z ( N97 ) ) ;
an02d0 U28 ( .A1 ( N32 ) , .A2 ( HFSNET_7 ) , .Z ( N96 ) ) ;
an02d0 U29 ( .A1 ( N31 ) , .A2 ( HFSNET_7 ) , .Z ( N95 ) ) ;
an02d0 U30 ( .A1 ( N30 ) , .A2 ( HFSNET_7 ) , .Z ( N94 ) ) ;
an02d0 U31 ( .A1 ( N29 ) , .A2 ( HFSNET_7 ) , .Z ( N93 ) ) ;
an02d0 U32 ( .A1 ( N28 ) , .A2 ( HFSNET_7 ) , .Z ( N92 ) ) ;
an02d0 U33 ( .A1 ( N27 ) , .A2 ( HFSNET_7 ) , .Z ( N91 ) ) ;
an02d0 U34 ( .A1 ( N26 ) , .A2 ( HFSNET_7 ) , .Z ( N90 ) ) ;
an02d0 U35 ( .A1 ( N25 ) , .A2 ( HFSNET_7 ) , .Z ( N89 ) ) ;
an02d0 U36 ( .A1 ( N24 ) , .A2 ( HFSNET_7 ) , .Z ( N88 ) ) ;
an02d0 U37 ( .A1 ( N23 ) , .A2 ( HFSNET_7 ) , .Z ( N87 ) ) ;
an02d0 U38 ( .A1 ( N22 ) , .A2 ( HFSNET_7 ) , .Z ( N86 ) ) ;
an02d0 U39 ( .A1 ( N21 ) , .A2 ( HFSNET_7 ) , .Z ( N85 ) ) ;
an02d0 U40 ( .A1 ( N20 ) , .A2 ( HFSNET_7 ) , .Z ( N84 ) ) ;
an02d0 U41 ( .A1 ( N83 ) , .A2 ( HFSNET_6 ) , .Z ( N147 ) ) ;
an02d0 U42 ( .A1 ( N82 ) , .A2 ( HFSNET_6 ) , .Z ( N146 ) ) ;
an02d0 U43 ( .A1 ( N81 ) , .A2 ( HFSNET_6 ) , .Z ( N145 ) ) ;
an02d0 U44 ( .A1 ( N80 ) , .A2 ( HFSNET_6 ) , .Z ( N144 ) ) ;
an02d0 U45 ( .A1 ( N79 ) , .A2 ( HFSNET_6 ) , .Z ( N143 ) ) ;
an02d0 U46 ( .A1 ( N78 ) , .A2 ( HFSNET_6 ) , .Z ( N142 ) ) ;
an02d0 U47 ( .A1 ( N77 ) , .A2 ( HFSNET_6 ) , .Z ( N141 ) ) ;
an02d0 U48 ( .A1 ( N76 ) , .A2 ( en ) , .Z ( N140 ) ) ;
an02d0 U49 ( .A1 ( N75 ) , .A2 ( HFSNET_6 ) , .Z ( N139 ) ) ;
an02d0 U50 ( .A1 ( N74 ) , .A2 ( en ) , .Z ( N138 ) ) ;
an02d0 U51 ( .A1 ( N73 ) , .A2 ( en ) , .Z ( N137 ) ) ;
an02d0 U52 ( .A1 ( N72 ) , .A2 ( en ) , .Z ( N136 ) ) ;
an02d0 U53 ( .A1 ( N71 ) , .A2 ( en ) , .Z ( N135 ) ) ;
an02d0 U54 ( .A1 ( N70 ) , .A2 ( en ) , .Z ( N134 ) ) ;
an02d0 U55 ( .A1 ( N69 ) , .A2 ( HFSNET_7 ) , .Z ( N133 ) ) ;
an02d0 U56 ( .A1 ( N68 ) , .A2 ( HFSNET_8 ) , .Z ( N132 ) ) ;
an02d0 U57 ( .A1 ( N67 ) , .A2 ( en ) , .Z ( N131 ) ) ;
an02d0 U58 ( .A1 ( N66 ) , .A2 ( HFSNET_7 ) , .Z ( N130 ) ) ;
an02d0 U59 ( .A1 ( N65 ) , .A2 ( HFSNET_7 ) , .Z ( N129 ) ) ;
an02d0 U60 ( .A1 ( N64 ) , .A2 ( HFSNET_7 ) , .Z ( N128 ) ) ;
an02d0 U61 ( .A1 ( N63 ) , .A2 ( HFSNET_7 ) , .Z ( N127 ) ) ;
an02d0 U62 ( .A1 ( N62 ) , .A2 ( HFSNET_7 ) , .Z ( N126 ) ) ;
an02d0 U63 ( .A1 ( N61 ) , .A2 ( HFSNET_7 ) , .Z ( N125 ) ) ;
an02d0 U64 ( .A1 ( N60 ) , .A2 ( HFSNET_7 ) , .Z ( N124 ) ) ;
an02d0 U65 ( .A1 ( N59 ) , .A2 ( HFSNET_7 ) , .Z ( N123 ) ) ;
an02d0 U66 ( .A1 ( N58 ) , .A2 ( HFSNET_7 ) , .Z ( N122 ) ) ;
an02d0 U67 ( .A1 ( N57 ) , .A2 ( HFSNET_7 ) , .Z ( N121 ) ) ;
an02d0 U68 ( .A1 ( N56 ) , .A2 ( HFSNET_7 ) , .Z ( N120 ) ) ;
an02d0 U69 ( .A1 ( N55 ) , .A2 ( HFSNET_7 ) , .Z ( N119 ) ) ;
an02d0 U70 ( .A1 ( N54 ) , .A2 ( HFSNET_7 ) , .Z ( N118 ) ) ;
an02d0 U71 ( .A1 ( N53 ) , .A2 ( HFSNET_7 ) , .Z ( N117 ) ) ;
an02d0 U72 ( .A1 ( N52 ) , .A2 ( HFSNET_7 ) , .Z ( N116 ) ) ;
an02d0 U73 ( .A1 ( N51 ) , .A2 ( HFSNET_6 ) , .Z ( N115 ) ) ;
an02d0 U74 ( .A1 ( N50 ) , .A2 ( HFSNET_6 ) , .Z ( N114 ) ) ;
an02d0 U75 ( .A1 ( N49 ) , .A2 ( HFSNET_6 ) , .Z ( N113 ) ) ;
an02d0 U76 ( .A1 ( N48 ) , .A2 ( HFSNET_7 ) , .Z ( N112 ) ) ;
an02d0 U77 ( .A1 ( N47 ) , .A2 ( HFSNET_6 ) , .Z ( N111 ) ) ;
an02d0 U78 ( .A1 ( N46 ) , .A2 ( HFSNET_6 ) , .Z ( N110 ) ) ;
an02d0 U79 ( .A1 ( N45 ) , .A2 ( HFSNET_6 ) , .Z ( N109 ) ) ;
an02d0 U80 ( .A1 ( N44 ) , .A2 ( en ) , .Z ( N108 ) ) ;
an02d0 U81 ( .A1 ( N43 ) , .A2 ( en ) , .Z ( N107 ) ) ;
an02d0 U82 ( .A1 ( N42 ) , .A2 ( en ) , .Z ( N106 ) ) ;
an02d0 U83 ( .A1 ( N41 ) , .A2 ( en ) , .Z ( N105 ) ) ;
an02d0 U84 ( .A1 ( N40 ) , .A2 ( en ) , .Z ( N104 ) ) ;
an02d0 U85 ( .A1 ( N39 ) , .A2 ( en ) , .Z ( N103 ) ) ;
an02d0 U86 ( .A1 ( N38 ) , .A2 ( en ) , .Z ( N102 ) ) ;
an02d0 U87 ( .A1 ( N37 ) , .A2 ( en ) , .Z ( N101 ) ) ;
an02d0 U88 ( .A1 ( N36 ) , .A2 ( en ) , .Z ( N100 ) ) ;
addr_counter_WIDTH6_MAX_COUNT63_1_DW01_ash_0_DW01_ash_2 sll_320 (
    .A ( { 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b1 } ) ,
    .DATA_TC ( 1'b0 ) , .SH ( cnt ) , .SH_TC ( 1'b0 ) ,
    .B ( { N83 , N82 , N81 , N80 , N79 , N78 , N77 , N76 , N75 , N74 , N73 , 
        N72 , N71 , N70 , N69 , N68 , N67 , N66 , N65 , N64 , N63 , N62 , 
        N61 , N60 , N59 , N58 , N57 , N56 , N55 , N54 , N53 , N52 , N51 , 
        N50 , N49 , N48 , N47 , N46 , N45 , N44 , N43 , N42 , N41 , N40 , 
        N39 , N38 , N37 , N36 , N35 , N34 , N33 , N32 , N31 , N30 , N29 , 
        N28 , N27 , N26 , N25 , N24 , N23 , N22 , N21 , N20 } ) ,
    .HFSNET_0 ( cnt[5] ) , .gre_a_INV_938_0 ( gre_a_INV_938_0 ) ) ;
ah01d0 \add_313/U1_1_1 ( .A ( cnt[1] ) , .B ( cnt[0] ) , 
    .CO ( \add_313/carry[2] ) , .S ( N6 ) ) ;
ah01d1 \add_313/U1_1_2 ( .A ( cnt[2] ) , .B ( \add_313/carry[2] ) , 
    .CO ( \add_313/carry[3] ) , .S ( N7 ) ) ;
ah01d1 \add_313/U1_1_3 ( .A ( cnt[3] ) , .B ( \add_313/carry[3] ) , 
    .CO ( \add_313/carry[4] ) , .S ( N8 ) ) ;
ah01d1 \add_313/U1_1_4 ( .A ( cnt[4] ) , .B ( \add_313/carry[4] ) , 
    .CO ( \add_313/carry[5] ) , .S ( N9 ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N90 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_15 ) , .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N89 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_15 ) , .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N88 ) , .CP ( clk ) , .CDN ( HFSNET_15 ) , 
    .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N87 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_15 ) , .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N86 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_15 ) , .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N85 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_15 ) , .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N84 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_15 ) , .Q ( sensor_sel[0] ) ) ;
dfcrq1 \sensor_sel_reg[63] ( .D ( N147 ) , .CP ( HFSNET_3 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[63] ) ) ;
dfcrq1 \sensor_sel_reg[62] ( .D ( N146 ) , .CP ( HFSNET_3 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[62] ) ) ;
dfcrq1 \sensor_sel_reg[61] ( .D ( N145 ) , .CP ( HFSNET_3 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[61] ) ) ;
dfcrq1 \sensor_sel_reg[60] ( .D ( N144 ) , .CP ( HFSNET_5 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[60] ) ) ;
dfcrq1 \sensor_sel_reg[59] ( .D ( N143 ) , .CP ( HFSNET_5 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[59] ) ) ;
dfcrq1 \sensor_sel_reg[58] ( .D ( N142 ) , .CP ( HFSNET_5 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[58] ) ) ;
dfcrq1 \sensor_sel_reg[57] ( .D ( N141 ) , .CP ( HFSNET_3 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[57] ) ) ;
dfcrq1 \sensor_sel_reg[56] ( .D ( N140 ) , .CP ( HFSNET_5 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[56] ) ) ;
dfcrq1 \sensor_sel_reg[55] ( .D ( N139 ) , .CP ( HFSNET_3 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[55] ) ) ;
dfcrq1 \sensor_sel_reg[54] ( .D ( N138 ) , .CP ( HFSNET_5 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[54] ) ) ;
dfcrq1 \sensor_sel_reg[53] ( .D ( N137 ) , .CP ( HFSNET_5 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[53] ) ) ;
dfcrq1 \sensor_sel_reg[52] ( .D ( N136 ) , .CP ( HFSNET_5 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[52] ) ) ;
dfcrq1 \sensor_sel_reg[51] ( .D ( N135 ) , .CP ( HFSNET_5 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[51] ) ) ;
dfcrq1 \sensor_sel_reg[50] ( .D ( N134 ) , .CP ( HFSNET_5 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[50] ) ) ;
dfcrq1 \sensor_sel_reg[49] ( .D ( N133 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_14 ) , .Q ( sensor_sel[49] ) ) ;
dfcrq1 \sensor_sel_reg[48] ( .D ( N132 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_14 ) , .Q ( sensor_sel[48] ) ) ;
dfcrq1 \sensor_sel_reg[47] ( .D ( N131 ) , .CP ( HFSNET_5 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[47] ) ) ;
dfcrq1 \sensor_sel_reg[46] ( .D ( N130 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_14 ) , .Q ( sensor_sel[46] ) ) ;
dfcrq1 \sensor_sel_reg[45] ( .D ( N129 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_14 ) , .Q ( sensor_sel[45] ) ) ;
dfcrq1 \sensor_sel_reg[44] ( .D ( N128 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_14 ) , .Q ( sensor_sel[44] ) ) ;
dfcrq1 \sensor_sel_reg[43] ( .D ( N127 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_14 ) , .Q ( sensor_sel[43] ) ) ;
dfcrq1 \sensor_sel_reg[42] ( .D ( N126 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_14 ) , .Q ( sensor_sel[42] ) ) ;
dfcrq1 \sensor_sel_reg[41] ( .D ( N125 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_15 ) , .Q ( sensor_sel[41] ) ) ;
dfcrq1 \sensor_sel_reg[40] ( .D ( N124 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_15 ) , .Q ( sensor_sel[40] ) ) ;
dfcrq1 \sensor_sel_reg[39] ( .D ( N123 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_15 ) , .Q ( sensor_sel[39] ) ) ;
dfcrq1 \sensor_sel_reg[38] ( .D ( N122 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_15 ) , .Q ( sensor_sel[38] ) ) ;
dfcrq1 \sensor_sel_reg[37] ( .D ( N121 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_15 ) , .Q ( sensor_sel[37] ) ) ;
dfcrq1 \sensor_sel_reg[36] ( .D ( N120 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_15 ) , .Q ( sensor_sel[36] ) ) ;
dfcrq1 \sensor_sel_reg[35] ( .D ( N119 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_14 ) , .Q ( sensor_sel[35] ) ) ;
dfcrq1 \sensor_sel_reg[34] ( .D ( N118 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_14 ) , .Q ( sensor_sel[34] ) ) ;
dfcrq1 \sensor_sel_reg[33] ( .D ( N117 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_14 ) , .Q ( sensor_sel[33] ) ) ;
dfcrq1 \sensor_sel_reg[32] ( .D ( N116 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_14 ) , .Q ( sensor_sel[32] ) ) ;
dfcrq1 \sensor_sel_reg[31] ( .D ( N115 ) , .CP ( HFSNET_3 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[31] ) ) ;
dfcrq1 \sensor_sel_reg[30] ( .D ( N114 ) , .CP ( HFSNET_3 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[30] ) ) ;
dfcrq1 \sensor_sel_reg[29] ( .D ( N113 ) , .CP ( HFSNET_3 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[29] ) ) ;
dfcrq1 \sensor_sel_reg[28] ( .D ( N112 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_14 ) , .Q ( sensor_sel[28] ) ) ;
dfcrq1 \sensor_sel_reg[27] ( .D ( N111 ) , .CP ( HFSNET_3 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[27] ) ) ;
dfcrq1 \sensor_sel_reg[26] ( .D ( N110 ) , .CP ( HFSNET_3 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[26] ) ) ;
dfcrq1 \sensor_sel_reg[25] ( .D ( N109 ) , .CP ( HFSNET_3 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[25] ) ) ;
dfcrq1 \sensor_sel_reg[24] ( .D ( N108 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_13 ) , .Q ( sensor_sel[24] ) ) ;
dfcrq1 \sensor_sel_reg[23] ( .D ( N107 ) , .CP ( HFSNET_5 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[23] ) ) ;
dfcrq1 \sensor_sel_reg[22] ( .D ( N106 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_14 ) , .Q ( sensor_sel[22] ) ) ;
dfcrq1 \sensor_sel_reg[21] ( .D ( N105 ) , .CP ( HFSNET_5 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[21] ) ) ;
dfcrq1 \sensor_sel_reg[20] ( .D ( N104 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_13 ) , .Q ( sensor_sel[20] ) ) ;
dfcrq1 \sensor_sel_reg[19] ( .D ( N103 ) , .CP ( HFSNET_5 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[19] ) ) ;
dfcrq1 \sensor_sel_reg[18] ( .D ( N102 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_14 ) , .Q ( sensor_sel[18] ) ) ;
dfcrq1 \sensor_sel_reg[17] ( .D ( N101 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_14 ) , .Q ( sensor_sel[17] ) ) ;
dfcrq1 \sensor_sel_reg[16] ( .D ( N100 ) , .CP ( HFSNET_5 ) , 
    .CDN ( HFSNET_13 ) , .Q ( sensor_sel[16] ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N99 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_12 ) , .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N98 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_11 ) , .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N97 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_12 ) , .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N96 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_15 ) , .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N95 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_12 ) , .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N94 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_15 ) , .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N93 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_11 ) , .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N92 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_15 ) , .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N91 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_12 ) , .Q ( sensor_sel[7] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n55 ) , .CP ( HFSNET_3 ) , .CDN ( HFSNET_10 ) , 
    .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[5] ( .D ( n59 ) , .CP ( HFSNET_3 ) , .CDN ( rst ) , 
    .Q ( cnt[5] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n54 ) , .CP ( HFSNET_3 ) , .CDN ( HFSNET_10 ) , 
    .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n56 ) , .CP ( HFSNET_3 ) , .CDN ( HFSNET_10 ) , 
    .Q ( cnt[2] ) ) ;
dfcrq1 \cnt_reg[4] ( .D ( n58 ) , .CP ( HFSNET_3 ) , .CDN ( HFSNET_10 ) , 
    .Q ( cnt[4] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n57 ) , .CP ( HFSNET_3 ) , .CDN ( HFSNET_10 ) , 
    .Q ( cnt[3] ) ) ;
aon211d1 ctmTdsLR_1_1390 ( .C1 ( cnt[5] ) , .C2 ( tmp_net225 ) , 
    .B ( tmp_net226 ) , .A ( HFSNET_6 ) , .ZN ( n67 ) ) ;
inv0d0 ctmTdsLR_2_1391 ( .I ( \add_313/carry[5] ) , .ZN ( tmp_net225 ) ) ;
buffd1 HFSBUF_1407_103 ( .I ( HFSNET_9 ) , .Z ( HFSNET_6 ) ) ;
nr02d0 ctmTdsLR_3_1392 ( .A1 ( tmp_net225 ) , .A2 ( cnt[5] ) , 
    .ZN ( tmp_net226 ) ) ;
inv0d0 gre_a_INV_938_inst_1690 ( .I ( cnt[5] ) , .ZN ( gre_a_INV_938_0 ) ) ;
buffd3 HFSBUF_147_30 ( .I ( HFSNET_3 ) , .Z ( HFSNET_5 ) ) ;
nd02d0 U106 ( .A1 ( N8 ) , .A2 ( HFSNET_6 ) , .ZN ( n64 ) ) ;
nd02d0 U107 ( .A1 ( N7 ) , .A2 ( HFSNET_6 ) , .ZN ( n63 ) ) ;
nd02d0 U108 ( .A1 ( N6 ) , .A2 ( HFSNET_6 ) , .ZN ( n62 ) ) ;
nr04d0 U112 ( .A1 ( n49 ) , .A2 ( n50 ) , .A3 ( n51 ) , .A4 ( n52 ) , 
    .ZN ( n60 ) ) ;
inv0d0 U113 ( .I ( cnt[4] ) , .ZN ( n53 ) ) ;
nd02d0 U114 ( .A1 ( N9 ) , .A2 ( HFSNET_6 ) , .ZN ( n65 ) ) ;
nd12d0 U115 ( .A1 ( cnt[0] ) , .A2 ( HFSNET_6 ) , .ZN ( n61 ) ) ;
inv0d0 U116 ( .I ( cnt[3] ) , .ZN ( n52 ) ) ;
inv0d0 U117 ( .I ( cnt[2] ) , .ZN ( n51 ) ) ;
inv0d0 U118 ( .I ( cnt[0] ) , .ZN ( n49 ) ) ;
inv0d0 U119 ( .I ( cnt[1] ) , .ZN ( n50 ) ) ;
endmodule


module addr_counter_WIDTH6_MAX_COUNT63_2_DW01_ash_0_DW01_ash_3 ( A , DATA_TC , 
    SH , SH_TC , B , HFSNET_0 , HFSNET_2 ) ;
input  [63:0] A ;
input  DATA_TC ;
input  [5:0] SH ;
input  SH_TC ;
output [63:0] B ;
input  HFSNET_0 ;
input  HFSNET_2 ;

nr02d0 ctmTdsLR_1_1355 ( .A1 ( tmp_net207 ) , .A2 ( n91 ) , .ZN ( B[32] ) ) ;
inv0d0 ctmTdsLR_2_1356 ( .I ( HFSNET_2 ) , .ZN ( tmp_net207 ) ) ;
nr02d0 ctmTdsLR_1_1357 ( .A1 ( tmp_net208 ) , .A2 ( n82 ) , .ZN ( B[35] ) ) ;
inv0d0 ctmTdsLR_2_1358 ( .I ( HFSNET_2 ) , .ZN ( tmp_net208 ) ) ;
nr02d0 ctmTdsLR_1_1457 ( .A1 ( tmp_net259 ) , .A2 ( n84 ) , .ZN ( B[33] ) ) ;
inv0d0 ctmTdsLR_2_1458 ( .I ( HFSNET_0 ) , .ZN ( tmp_net259 ) ) ;
nr02d0 ctmTdsLR_1_1459 ( .A1 ( tmp_net260 ) , .A2 ( n83 ) , .ZN ( B[34] ) ) ;
inv0d0 ctmTdsLR_2_1460 ( .I ( HFSNET_2 ) , .ZN ( tmp_net260 ) ) ;
nr02d0 ctmTdsLR_1_1359 ( .A1 ( tmp_net209 ) , .A2 ( n81 ) , .ZN ( B[36] ) ) ;
inv0d0 ctmTdsLR_2_1360 ( .I ( HFSNET_2 ) , .ZN ( tmp_net209 ) ) ;
nr02d0 ctmTdsLR_1_1361 ( .A1 ( tmp_net210 ) , .A2 ( n78 ) , .ZN ( B[39] ) ) ;
inv0d0 ctmTdsLR_2_1362 ( .I ( HFSNET_2 ) , .ZN ( tmp_net210 ) ) ;
nr02d0 ctmTdsLR_1_1363 ( .A1 ( tmp_net211 ) , .A2 ( n77 ) , .ZN ( B[40] ) ) ;
nr02d0 ctmTdsLR_1_1461 ( .A1 ( tmp_net261 ) , .A2 ( n80 ) , .ZN ( B[37] ) ) ;
inv0d0 ctmTdsLR_2_1462 ( .I ( HFSNET_2 ) , .ZN ( tmp_net261 ) ) ;
nr02d0 ctmTdsLR_1_1463 ( .A1 ( tmp_net262 ) , .A2 ( n79 ) , .ZN ( B[38] ) ) ;
inv0d0 ctmTdsLR_2_1464 ( .I ( HFSNET_2 ) , .ZN ( tmp_net262 ) ) ;
an02d0 U28 ( .A1 ( HFSNET_0 ) , .A2 ( n34 ) , .Z ( B[48] ) ) ;
an02d0 U29 ( .A1 ( HFSNET_0 ) , .A2 ( n35 ) , .Z ( B[49] ) ) ;
an02d0 U30 ( .A1 ( HFSNET_0 ) , .A2 ( n36 ) , .Z ( B[50] ) ) ;
an02d0 U31 ( .A1 ( HFSNET_0 ) , .A2 ( n37 ) , .Z ( B[51] ) ) ;
an02d0 U32 ( .A1 ( HFSNET_0 ) , .A2 ( n38 ) , .Z ( B[52] ) ) ;
an02d0 U33 ( .A1 ( HFSNET_0 ) , .A2 ( n39 ) , .Z ( B[53] ) ) ;
an02d0 U34 ( .A1 ( HFSNET_0 ) , .A2 ( n40 ) , .Z ( B[54] ) ) ;
an02d0 U35 ( .A1 ( HFSNET_0 ) , .A2 ( n41 ) , .Z ( B[55] ) ) ;
an02d0 U36 ( .A1 ( HFSNET_0 ) , .A2 ( n42 ) , .Z ( B[56] ) ) ;
an02d0 U37 ( .A1 ( HFSNET_0 ) , .A2 ( n43 ) , .Z ( B[57] ) ) ;
an02d0 U38 ( .A1 ( HFSNET_2 ) , .A2 ( n44 ) , .Z ( B[58] ) ) ;
an02d0 U39 ( .A1 ( HFSNET_2 ) , .A2 ( n45 ) , .Z ( B[59] ) ) ;
an02d0 U40 ( .A1 ( HFSNET_0 ) , .A2 ( n46 ) , .Z ( B[60] ) ) ;
an02d0 U41 ( .A1 ( HFSNET_0 ) , .A2 ( n47 ) , .Z ( B[61] ) ) ;
an02d0 U42 ( .A1 ( HFSNET_0 ) , .A2 ( n48 ) , .Z ( B[62] ) ) ;
an02d0 U43 ( .A1 ( HFSNET_0 ) , .A2 ( n49 ) , .Z ( B[63] ) ) ;
an02d0 U44 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][0] ) , .Z ( n34 ) ) ;
an02d0 U45 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][1] ) , .Z ( n35 ) ) ;
an02d0 U46 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][2] ) , .Z ( n36 ) ) ;
an02d0 U47 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][3] ) , .Z ( n37 ) ) ;
an02d0 U48 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][4] ) , .Z ( n38 ) ) ;
an02d0 U49 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][5] ) , .Z ( n39 ) ) ;
an02d0 U50 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][6] ) , .Z ( n40 ) ) ;
an02d0 U51 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][7] ) , .Z ( n41 ) ) ;
inv0d0 U52 ( .I ( SH[4] ) , .ZN ( n75 ) ) ;
an02d0 U53 ( .A1 ( SH[4] ) , .A2 ( n52 ) , .Z ( n42 ) ) ;
an02d0 U54 ( .A1 ( SH[4] ) , .A2 ( n53 ) , .Z ( n43 ) ) ;
an02d0 U55 ( .A1 ( SH[4] ) , .A2 ( n54 ) , .Z ( n44 ) ) ;
an02d0 U56 ( .A1 ( SH[4] ) , .A2 ( n55 ) , .Z ( n45 ) ) ;
an02d0 U57 ( .A1 ( SH[4] ) , .A2 ( n56 ) , .Z ( n46 ) ) ;
an02d0 U58 ( .A1 ( SH[4] ) , .A2 ( n57 ) , .Z ( n47 ) ) ;
an02d0 U59 ( .A1 ( SH[4] ) , .A2 ( n58 ) , .Z ( n48 ) ) ;
an02d0 U60 ( .A1 ( SH[4] ) , .A2 ( n59 ) , .Z ( n49 ) ) ;
inv0d0 U61 ( .I ( SH[3] ) , .ZN ( n74 ) ) ;
inv0d0 U62 ( .I ( SH[2] ) , .ZN ( n73 ) ) ;
an02d0 U63 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][0] ) , .Z ( n50 ) ) ;
an02d0 U64 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][1] ) , .Z ( n51 ) ) ;
inv0d0 U65 ( .I ( SH[0] ) , .ZN ( n72 ) ) ;
an02d0 U66 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][0] ) , .Z ( n52 ) ) ;
an02d0 U67 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][1] ) , .Z ( n53 ) ) ;
an02d0 U68 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][2] ) , .Z ( n54 ) ) ;
an02d0 U69 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][3] ) , .Z ( n55 ) ) ;
an02d0 U70 ( .A1 ( SH[3] ) , .A2 ( n50 ) , .Z ( n56 ) ) ;
an02d0 U71 ( .A1 ( SH[3] ) , .A2 ( n51 ) , .Z ( n57 ) ) ;
an02d0 U72 ( .A1 ( SH[3] ) , .A2 ( n61 ) , .Z ( n58 ) ) ;
an02d0 U73 ( .A1 ( SH[3] ) , .A2 ( n62 ) , .Z ( n59 ) ) ;
an02d0 U74 ( .A1 ( SH[1] ) , .A2 ( SH[0] ) , .Z ( n60 ) ) ;
an02d0 U75 ( .A1 ( SH[2] ) , .A2 ( n63 ) , .Z ( n61 ) ) ;
an02d0 U76 ( .A1 ( SH[2] ) , .A2 ( n60 ) , .Z ( n62 ) ) ;
an02d0 U77 ( .A1 ( SH[1] ) , .A2 ( n72 ) , .Z ( n63 ) ) ;
nr02d0 U78 ( .A1 ( HFSNET_2 ) , .A2 ( n76 ) , .ZN ( B[9] ) ) ;
nr02d0 U79 ( .A1 ( HFSNET_2 ) , .A2 ( n77 ) , .ZN ( B[8] ) ) ;
nr02d0 U80 ( .A1 ( HFSNET_2 ) , .A2 ( n78 ) , .ZN ( B[7] ) ) ;
nr02d0 U81 ( .A1 ( HFSNET_2 ) , .A2 ( n79 ) , .ZN ( B[6] ) ) ;
nr02d0 U82 ( .A1 ( HFSNET_2 ) , .A2 ( n80 ) , .ZN ( B[5] ) ) ;
nr02d0 U83 ( .A1 ( HFSNET_2 ) , .A2 ( n81 ) , .ZN ( B[4] ) ) ;
nr02d0 U84 ( .A1 ( HFSNET_2 ) , .A2 ( n82 ) , .ZN ( B[3] ) ) ;
an02d0 U85 ( .A1 ( n49 ) , .A2 ( SH[5] ) , .Z ( B[31] ) ) ;
an02d0 U86 ( .A1 ( n48 ) , .A2 ( SH[5] ) , .Z ( B[30] ) ) ;
nr02d0 U87 ( .A1 ( HFSNET_2 ) , .A2 ( n83 ) , .ZN ( B[2] ) ) ;
an02d0 U88 ( .A1 ( n47 ) , .A2 ( SH[5] ) , .Z ( B[29] ) ) ;
an02d0 U89 ( .A1 ( n46 ) , .A2 ( SH[5] ) , .Z ( B[28] ) ) ;
an02d0 U90 ( .A1 ( n45 ) , .A2 ( SH[5] ) , .Z ( B[27] ) ) ;
an02d0 U91 ( .A1 ( n44 ) , .A2 ( SH[5] ) , .Z ( B[26] ) ) ;
an02d0 U92 ( .A1 ( n43 ) , .A2 ( SH[5] ) , .Z ( B[25] ) ) ;
an02d0 U93 ( .A1 ( n42 ) , .A2 ( SH[5] ) , .Z ( B[24] ) ) ;
an02d0 U94 ( .A1 ( n41 ) , .A2 ( SH[5] ) , .Z ( B[23] ) ) ;
an02d0 U95 ( .A1 ( n40 ) , .A2 ( SH[5] ) , .Z ( B[22] ) ) ;
an02d0 U96 ( .A1 ( n39 ) , .A2 ( SH[5] ) , .Z ( B[21] ) ) ;
an02d0 U97 ( .A1 ( n38 ) , .A2 ( SH[5] ) , .Z ( B[20] ) ) ;
nr02d0 U98 ( .A1 ( HFSNET_2 ) , .A2 ( n84 ) , .ZN ( B[1] ) ) ;
an02d0 U99 ( .A1 ( n37 ) , .A2 ( SH[5] ) , .Z ( B[19] ) ) ;
an02d0 U100 ( .A1 ( n36 ) , .A2 ( SH[5] ) , .Z ( B[18] ) ) ;
an02d0 U101 ( .A1 ( n35 ) , .A2 ( SH[5] ) , .Z ( B[17] ) ) ;
an02d0 U102 ( .A1 ( n34 ) , .A2 ( SH[5] ) , .Z ( B[16] ) ) ;
nr02d0 U103 ( .A1 ( HFSNET_2 ) , .A2 ( n85 ) , .ZN ( B[15] ) ) ;
nr02d0 U104 ( .A1 ( HFSNET_2 ) , .A2 ( n86 ) , .ZN ( B[14] ) ) ;
nr02d0 U105 ( .A1 ( HFSNET_2 ) , .A2 ( n87 ) , .ZN ( B[13] ) ) ;
nr02d0 U106 ( .A1 ( HFSNET_2 ) , .A2 ( n88 ) , .ZN ( B[12] ) ) ;
nr02d0 U107 ( .A1 ( HFSNET_2 ) , .A2 ( n89 ) , .ZN ( B[11] ) ) ;
nr02d0 U108 ( .A1 ( HFSNET_2 ) , .A2 ( n90 ) , .ZN ( B[10] ) ) ;
nr02d0 U109 ( .A1 ( HFSNET_2 ) , .A2 ( n91 ) , .ZN ( B[0] ) ) ;
nd02d0 U110 ( .A1 ( n53 ) , .A2 ( n75 ) , .ZN ( n76 ) ) ;
nd02d0 U111 ( .A1 ( n52 ) , .A2 ( n75 ) , .ZN ( n77 ) ) ;
nd02d0 U112 ( .A1 ( \ML_int[4][7] ) , .A2 ( n75 ) , .ZN ( n78 ) ) ;
nd02d0 U113 ( .A1 ( \ML_int[4][6] ) , .A2 ( n75 ) , .ZN ( n79 ) ) ;
nd02d0 U114 ( .A1 ( \ML_int[4][5] ) , .A2 ( n75 ) , .ZN ( n80 ) ) ;
nd02d0 U115 ( .A1 ( \ML_int[4][4] ) , .A2 ( n75 ) , .ZN ( n81 ) ) ;
nd02d0 U116 ( .A1 ( \ML_int[4][3] ) , .A2 ( n75 ) , .ZN ( n82 ) ) ;
nd02d0 U117 ( .A1 ( \ML_int[4][2] ) , .A2 ( n75 ) , .ZN ( n83 ) ) ;
nd02d0 U118 ( .A1 ( \ML_int[4][1] ) , .A2 ( n75 ) , .ZN ( n84 ) ) ;
nd02d0 U119 ( .A1 ( n59 ) , .A2 ( n75 ) , .ZN ( n85 ) ) ;
nd02d0 U120 ( .A1 ( n58 ) , .A2 ( n75 ) , .ZN ( n86 ) ) ;
nd02d0 U121 ( .A1 ( n57 ) , .A2 ( n75 ) , .ZN ( n87 ) ) ;
nd02d0 U122 ( .A1 ( n56 ) , .A2 ( n75 ) , .ZN ( n88 ) ) ;
nd02d0 U123 ( .A1 ( n55 ) , .A2 ( n75 ) , .ZN ( n89 ) ) ;
nd02d0 U124 ( .A1 ( n54 ) , .A2 ( n75 ) , .ZN ( n90 ) ) ;
nd02d0 U125 ( .A1 ( \ML_int[4][0] ) , .A2 ( n75 ) , .ZN ( n91 ) ) ;
an02d0 U126 ( .A1 ( n62 ) , .A2 ( n74 ) , .Z ( \ML_int[4][7] ) ) ;
an02d0 U127 ( .A1 ( n61 ) , .A2 ( n74 ) , .Z ( \ML_int[4][6] ) ) ;
an02d0 U128 ( .A1 ( n51 ) , .A2 ( n74 ) , .Z ( \ML_int[4][5] ) ) ;
an02d0 U129 ( .A1 ( n50 ) , .A2 ( n74 ) , .Z ( \ML_int[4][4] ) ) ;
an02d0 U130 ( .A1 ( \ML_int[3][3] ) , .A2 ( n74 ) , .Z ( \ML_int[4][3] ) ) ;
an02d0 U131 ( .A1 ( \ML_int[3][2] ) , .A2 ( n74 ) , .Z ( \ML_int[4][2] ) ) ;
an02d0 U132 ( .A1 ( \ML_int[3][1] ) , .A2 ( n74 ) , .Z ( \ML_int[4][1] ) ) ;
an02d0 U133 ( .A1 ( \ML_int[3][0] ) , .A2 ( n74 ) , .Z ( \ML_int[4][0] ) ) ;
an02d0 U134 ( .A1 ( n60 ) , .A2 ( n73 ) , .Z ( \ML_int[3][3] ) ) ;
an02d0 U135 ( .A1 ( n63 ) , .A2 ( n73 ) , .Z ( \ML_int[3][2] ) ) ;
an02d0 U136 ( .A1 ( \ML_int[2][1] ) , .A2 ( n73 ) , .Z ( \ML_int[3][1] ) ) ;
an02d0 U137 ( .A1 ( \ML_int[2][0] ) , .A2 ( n73 ) , .Z ( \ML_int[3][0] ) ) ;
nr02d0 U138 ( .A1 ( n72 ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][1] ) ) ;
nr02d0 U139 ( .A1 ( SH[0] ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][0] ) ) ;
inv0d0 ctmTdsLR_2_1364 ( .I ( HFSNET_2 ) , .ZN ( tmp_net211 ) ) ;
nr02d0 ctmTdsLR_1_1365 ( .A1 ( tmp_net212 ) , .A2 ( n89 ) , .ZN ( B[43] ) ) ;
inv0d0 ctmTdsLR_2_1366 ( .I ( HFSNET_2 ) , .ZN ( tmp_net212 ) ) ;
nr02d0 ctmTdsLR_1_1367 ( .A1 ( tmp_net213 ) , .A2 ( n88 ) , .ZN ( B[44] ) ) ;
inv0d0 ctmTdsLR_2_1368 ( .I ( HFSNET_2 ) , .ZN ( tmp_net213 ) ) ;
nr02d0 ctmTdsLR_1_1369 ( .A1 ( tmp_net214 ) , .A2 ( n85 ) , .ZN ( B[47] ) ) ;
inv0d0 ctmTdsLR_2_1370 ( .I ( HFSNET_2 ) , .ZN ( tmp_net214 ) ) ;
nr02d0 ctmTdsLR_1_1465 ( .A1 ( tmp_net263 ) , .A2 ( n76 ) , .ZN ( B[41] ) ) ;
inv0d0 ctmTdsLR_2_1466 ( .I ( HFSNET_2 ) , .ZN ( tmp_net263 ) ) ;
nr02d0 ctmTdsLR_1_1467 ( .A1 ( tmp_net264 ) , .A2 ( n90 ) , .ZN ( B[42] ) ) ;
inv0d0 ctmTdsLR_2_1468 ( .I ( HFSNET_2 ) , .ZN ( tmp_net264 ) ) ;
nr02d0 ctmTdsLR_1_1469 ( .A1 ( tmp_net265 ) , .A2 ( n87 ) , .ZN ( B[45] ) ) ;
inv0d0 ctmTdsLR_2_1470 ( .I ( HFSNET_2 ) , .ZN ( tmp_net265 ) ) ;
nr02d0 ctmTdsLR_1_1471 ( .A1 ( tmp_net266 ) , .A2 ( n86 ) , .ZN ( B[46] ) ) ;
inv0d0 ctmTdsLR_2_1472 ( .I ( HFSNET_0 ) , .ZN ( tmp_net266 ) ) ;
endmodule


module addr_counter_WIDTH6_MAX_COUNT63_2 ( clk , rst , en , sensor_sel , 
    HFSNET_2 , HFSNET_3 , HFSNET_4 , HFSNET_5 , HFSNET_6 , HFSNET_7 , 
    HFSNET_8 , HFSNET_9 , HFSNET_10 , HFSNET_11 , HFSNET_12 ) ;
input  clk ;
input  rst ;
input  en ;
output [63:0] sensor_sel ;
input  HFSNET_2 ;
input  HFSNET_3 ;
input  HFSNET_4 ;
input  HFSNET_5 ;
input  HFSNET_6 ;
input  HFSNET_7 ;
input  HFSNET_8 ;
input  HFSNET_9 ;
input  HFSNET_10 ;
input  HFSNET_11 ;
input  HFSNET_12 ;

wire [5:0] cnt ;

oan211d1 U3 ( .C1 ( HFSNET_5 ) , .C2 ( HFSNET_0 ) , .B ( n68 ) , .A ( n67 ) , 
    .ZN ( n60 ) ) ;
oan211d1 U7 ( .C1 ( HFSNET_5 ) , .C2 ( n54 ) , .B ( n66 ) , .A ( n67 ) , 
    .ZN ( n59 ) ) ;
oan211d1 U10 ( .C1 ( HFSNET_5 ) , .C2 ( n53 ) , .B ( n65 ) , .A ( n67 ) , 
    .ZN ( n58 ) ) ;
oan211d1 U12 ( .C1 ( HFSNET_5 ) , .C2 ( n52 ) , .B ( n64 ) , .A ( n67 ) , 
    .ZN ( n57 ) ) ;
oan211d1 U14 ( .C1 ( HFSNET_5 ) , .C2 ( n51 ) , .B ( n63 ) , .A ( n67 ) , 
    .ZN ( n56 ) ) ;
oan211d1 U17 ( .C1 ( HFSNET_5 ) , .C2 ( n50 ) , .B ( n62 ) , .A ( n67 ) , 
    .ZN ( n55 ) ) ;
an04d0 U18 ( .A1 ( HFSNET_1 ) , .A2 ( cnt[4] ) , .A3 ( HFSNET_5 ) , 
    .A4 ( n61 ) , .Z ( n67 ) ) ;
an02d0 U25 ( .A1 ( N35 ) , .A2 ( HFSNET_4 ) , .Z ( N99 ) ) ;
an02d0 U26 ( .A1 ( N34 ) , .A2 ( en ) , .Z ( N98 ) ) ;
an02d0 U27 ( .A1 ( N33 ) , .A2 ( HFSNET_4 ) , .Z ( N97 ) ) ;
an02d0 U28 ( .A1 ( N32 ) , .A2 ( HFSNET_4 ) , .Z ( N96 ) ) ;
an02d0 U29 ( .A1 ( N31 ) , .A2 ( en ) , .Z ( N95 ) ) ;
an02d0 U30 ( .A1 ( N30 ) , .A2 ( en ) , .Z ( N94 ) ) ;
an02d0 U31 ( .A1 ( N29 ) , .A2 ( HFSNET_4 ) , .Z ( N93 ) ) ;
an02d0 U32 ( .A1 ( N28 ) , .A2 ( HFSNET_4 ) , .Z ( N92 ) ) ;
an02d0 U33 ( .A1 ( N27 ) , .A2 ( HFSNET_4 ) , .Z ( N91 ) ) ;
an02d0 U34 ( .A1 ( N26 ) , .A2 ( HFSNET_4 ) , .Z ( N90 ) ) ;
an02d0 U35 ( .A1 ( N25 ) , .A2 ( HFSNET_4 ) , .Z ( N89 ) ) ;
an02d0 U36 ( .A1 ( N24 ) , .A2 ( HFSNET_4 ) , .Z ( N88 ) ) ;
an02d0 U37 ( .A1 ( N23 ) , .A2 ( HFSNET_4 ) , .Z ( N87 ) ) ;
an02d0 U38 ( .A1 ( N22 ) , .A2 ( HFSNET_4 ) , .Z ( N86 ) ) ;
an02d0 U39 ( .A1 ( N21 ) , .A2 ( HFSNET_4 ) , .Z ( N85 ) ) ;
an02d0 U40 ( .A1 ( N20 ) , .A2 ( HFSNET_4 ) , .Z ( N84 ) ) ;
an02d0 U41 ( .A1 ( N83 ) , .A2 ( en ) , .Z ( N147 ) ) ;
an02d0 U42 ( .A1 ( N82 ) , .A2 ( HFSNET_5 ) , .Z ( N146 ) ) ;
an02d0 U43 ( .A1 ( N81 ) , .A2 ( HFSNET_6 ) , .Z ( N145 ) ) ;
an02d0 U44 ( .A1 ( N80 ) , .A2 ( HFSNET_3 ) , .Z ( N144 ) ) ;
an02d0 U45 ( .A1 ( N79 ) , .A2 ( en ) , .Z ( N143 ) ) ;
an02d0 U46 ( .A1 ( N78 ) , .A2 ( en ) , .Z ( N142 ) ) ;
an02d0 U47 ( .A1 ( N77 ) , .A2 ( HFSNET_3 ) , .Z ( N141 ) ) ;
an02d0 U48 ( .A1 ( N76 ) , .A2 ( HFSNET_3 ) , .Z ( N140 ) ) ;
an02d0 U49 ( .A1 ( N75 ) , .A2 ( en ) , .Z ( N139 ) ) ;
an02d0 U50 ( .A1 ( N74 ) , .A2 ( en ) , .Z ( N138 ) ) ;
an02d0 U51 ( .A1 ( N73 ) , .A2 ( HFSNET_3 ) , .Z ( N137 ) ) ;
an02d0 U52 ( .A1 ( N72 ) , .A2 ( HFSNET_3 ) , .Z ( N136 ) ) ;
an02d0 U53 ( .A1 ( N71 ) , .A2 ( en ) , .Z ( N135 ) ) ;
an02d0 U54 ( .A1 ( N70 ) , .A2 ( en ) , .Z ( N134 ) ) ;
an02d0 U55 ( .A1 ( N69 ) , .A2 ( HFSNET_3 ) , .Z ( N133 ) ) ;
an02d0 U56 ( .A1 ( N68 ) , .A2 ( HFSNET_3 ) , .Z ( N132 ) ) ;
an02d0 U57 ( .A1 ( N67 ) , .A2 ( en ) , .Z ( N131 ) ) ;
an02d0 U58 ( .A1 ( N66 ) , .A2 ( en ) , .Z ( N130 ) ) ;
an02d0 U59 ( .A1 ( N65 ) , .A2 ( HFSNET_3 ) , .Z ( N129 ) ) ;
an02d0 U60 ( .A1 ( N64 ) , .A2 ( HFSNET_4 ) , .Z ( N128 ) ) ;
an02d0 U61 ( .A1 ( N63 ) , .A2 ( en ) , .Z ( N127 ) ) ;
an02d0 U62 ( .A1 ( N62 ) , .A2 ( en ) , .Z ( N126 ) ) ;
an02d0 U63 ( .A1 ( N61 ) , .A2 ( HFSNET_4 ) , .Z ( N125 ) ) ;
an02d0 U64 ( .A1 ( N60 ) , .A2 ( HFSNET_4 ) , .Z ( N124 ) ) ;
an02d0 U65 ( .A1 ( N59 ) , .A2 ( HFSNET_4 ) , .Z ( N123 ) ) ;
an02d0 U66 ( .A1 ( N58 ) , .A2 ( en ) , .Z ( N122 ) ) ;
an02d0 U67 ( .A1 ( N57 ) , .A2 ( HFSNET_4 ) , .Z ( N121 ) ) ;
an02d0 U68 ( .A1 ( N56 ) , .A2 ( HFSNET_4 ) , .Z ( N120 ) ) ;
an02d0 U69 ( .A1 ( N55 ) , .A2 ( HFSNET_4 ) , .Z ( N119 ) ) ;
an02d0 U70 ( .A1 ( N54 ) , .A2 ( HFSNET_4 ) , .Z ( N118 ) ) ;
an02d0 U71 ( .A1 ( N53 ) , .A2 ( HFSNET_3 ) , .Z ( N117 ) ) ;
an02d0 U72 ( .A1 ( N52 ) , .A2 ( HFSNET_4 ) , .Z ( N116 ) ) ;
an02d0 U73 ( .A1 ( N51 ) , .A2 ( HFSNET_4 ) , .Z ( N115 ) ) ;
an02d0 U74 ( .A1 ( N50 ) , .A2 ( HFSNET_5 ) , .Z ( N114 ) ) ;
an02d0 U75 ( .A1 ( N49 ) , .A2 ( HFSNET_3 ) , .Z ( N113 ) ) ;
an02d0 U76 ( .A1 ( N48 ) , .A2 ( HFSNET_4 ) , .Z ( N112 ) ) ;
an02d0 U77 ( .A1 ( N47 ) , .A2 ( HFSNET_4 ) , .Z ( N111 ) ) ;
an02d0 U78 ( .A1 ( N46 ) , .A2 ( en ) , .Z ( N110 ) ) ;
an02d0 U79 ( .A1 ( N45 ) , .A2 ( HFSNET_5 ) , .Z ( N109 ) ) ;
an02d0 U80 ( .A1 ( N44 ) , .A2 ( HFSNET_3 ) , .Z ( N108 ) ) ;
an02d0 U81 ( .A1 ( N43 ) , .A2 ( en ) , .Z ( N107 ) ) ;
an02d0 U82 ( .A1 ( N42 ) , .A2 ( HFSNET_5 ) , .Z ( N106 ) ) ;
an02d0 U83 ( .A1 ( N41 ) , .A2 ( HFSNET_3 ) , .Z ( N105 ) ) ;
an02d0 U84 ( .A1 ( N40 ) , .A2 ( HFSNET_3 ) , .Z ( N104 ) ) ;
an02d0 U85 ( .A1 ( N39 ) , .A2 ( HFSNET_5 ) , .Z ( N103 ) ) ;
an02d0 U86 ( .A1 ( N38 ) , .A2 ( HFSNET_5 ) , .Z ( N102 ) ) ;
an02d0 U87 ( .A1 ( N37 ) , .A2 ( HFSNET_3 ) , .Z ( N101 ) ) ;
an02d0 U88 ( .A1 ( N36 ) , .A2 ( HFSNET_3 ) , .Z ( N100 ) ) ;
addr_counter_WIDTH6_MAX_COUNT63_2_DW01_ash_0_DW01_ash_3 sll_320 (
    .A ( { 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b1 } ) ,
    .DATA_TC ( 1'b0 ) ,
    .SH ( { HFSNET_0 , cnt[4] , cnt[3] , cnt[2] , cnt[1] , cnt[0] } ) ,
    .SH_TC ( 1'b0 ) ,
    .B ( { N83 , N82 , N81 , N80 , N79 , N78 , N77 , N76 , N75 , N74 , N73 , 
        N72 , N71 , N70 , N69 , N68 , N67 , N66 , N65 , N64 , N63 , N62 , 
        N61 , N60 , N59 , N58 , N57 , N56 , N55 , N54 , N53 , N52 , N51 , 
        N50 , N49 , N48 , N47 , N46 , N45 , N44 , N43 , N42 , N41 , N40 , 
        N39 , N38 , N37 , N36 , N35 , N34 , N33 , N32 , N31 , N30 , N29 , 
        N28 , N27 , N26 , N25 , N24 , N23 , N22 , N21 , N20 } ) ,
    .HFSNET_0 ( HFSNET_1 ) , .HFSNET_2 ( cnt[5] ) ) ;
ah01d0 \add_313/U1_1_1 ( .A ( cnt[1] ) , .B ( cnt[0] ) , 
    .CO ( \add_313/carry[2] ) , .S ( N6 ) ) ;
ah01d1 \add_313/U1_1_2 ( .A ( cnt[2] ) , .B ( \add_313/carry[2] ) , 
    .CO ( \add_313/carry[3] ) , .S ( N7 ) ) ;
ah01d1 \add_313/U1_1_3 ( .A ( cnt[3] ) , .B ( \add_313/carry[3] ) , 
    .CO ( \add_313/carry[4] ) , .S ( N8 ) ) ;
ah01d1 \add_313/U1_1_4 ( .A ( cnt[4] ) , .B ( \add_313/carry[4] ) , 
    .CO ( \add_313/carry[5] ) , .S ( N9 ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N90 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N89 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_8 ) , .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N88 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_8 ) , .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N87 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N86 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N85 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_8 ) , .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N84 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_8 ) , .Q ( sensor_sel[0] ) ) ;
dfcrq1 \sensor_sel_reg[63] ( .D ( N147 ) , .CP ( clk ) , .CDN ( HFSNET_11 ) , 
    .Q ( sensor_sel[63] ) ) ;
dfcrq1 \sensor_sel_reg[62] ( .D ( N146 ) , .CP ( clk ) , .CDN ( HFSNET_11 ) , 
    .Q ( sensor_sel[62] ) ) ;
dfcrq1 \sensor_sel_reg[61] ( .D ( N145 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[61] ) ) ;
dfcrq1 \sensor_sel_reg[60] ( .D ( N144 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[60] ) ) ;
dfcrq1 \sensor_sel_reg[59] ( .D ( N143 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_11 ) , .Q ( sensor_sel[59] ) ) ;
dfcrq1 \sensor_sel_reg[58] ( .D ( N142 ) , .CP ( clk ) , .CDN ( HFSNET_11 ) , 
    .Q ( sensor_sel[58] ) ) ;
dfcrq1 \sensor_sel_reg[57] ( .D ( N141 ) , .CP ( clk ) , .CDN ( HFSNET_7 ) , 
    .Q ( sensor_sel[57] ) ) ;
dfcrq1 \sensor_sel_reg[56] ( .D ( N140 ) , .CP ( clk ) , .CDN ( HFSNET_12 ) , 
    .Q ( sensor_sel[56] ) ) ;
dfcrq1 \sensor_sel_reg[55] ( .D ( N139 ) , .CP ( clk ) , .CDN ( HFSNET_11 ) , 
    .Q ( sensor_sel[55] ) ) ;
dfcrq1 \sensor_sel_reg[54] ( .D ( N138 ) , .CP ( clk ) , .CDN ( HFSNET_11 ) , 
    .Q ( sensor_sel[54] ) ) ;
dfcrq1 \sensor_sel_reg[53] ( .D ( N137 ) , .CP ( clk ) , .CDN ( HFSNET_12 ) , 
    .Q ( sensor_sel[53] ) ) ;
dfcrq1 \sensor_sel_reg[52] ( .D ( N136 ) , .CP ( clk ) , .CDN ( HFSNET_12 ) , 
    .Q ( sensor_sel[52] ) ) ;
dfcrq1 \sensor_sel_reg[51] ( .D ( N135 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_11 ) , .Q ( sensor_sel[51] ) ) ;
dfcrq1 \sensor_sel_reg[50] ( .D ( N134 ) , .CP ( clk ) , .CDN ( HFSNET_11 ) , 
    .Q ( sensor_sel[50] ) ) ;
dfcrq1 \sensor_sel_reg[49] ( .D ( N133 ) , .CP ( clk ) , .CDN ( HFSNET_12 ) , 
    .Q ( sensor_sel[49] ) ) ;
dfcrq1 \sensor_sel_reg[48] ( .D ( N132 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_12 ) , .Q ( sensor_sel[48] ) ) ;
dfcrq1 \sensor_sel_reg[47] ( .D ( N131 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_11 ) , .Q ( sensor_sel[47] ) ) ;
dfcrq1 \sensor_sel_reg[46] ( .D ( N130 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_11 ) , .Q ( sensor_sel[46] ) ) ;
dfcrq1 \sensor_sel_reg[45] ( .D ( N129 ) , .CP ( clk ) , .CDN ( HFSNET_12 ) , 
    .Q ( sensor_sel[45] ) ) ;
dfcrq1 \sensor_sel_reg[44] ( .D ( N128 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_12 ) , .Q ( sensor_sel[44] ) ) ;
dfcrq1 \sensor_sel_reg[43] ( .D ( N127 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[43] ) ) ;
dfcrq1 \sensor_sel_reg[42] ( .D ( N126 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[42] ) ) ;
dfcrq1 \sensor_sel_reg[41] ( .D ( N125 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_12 ) , .Q ( sensor_sel[41] ) ) ;
dfcrq1 \sensor_sel_reg[40] ( .D ( N124 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_12 ) , .Q ( sensor_sel[40] ) ) ;
dfcrq1 \sensor_sel_reg[39] ( .D ( N123 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[39] ) ) ;
dfcrq1 \sensor_sel_reg[38] ( .D ( N122 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[38] ) ) ;
dfcrq1 \sensor_sel_reg[37] ( .D ( N121 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_8 ) , .Q ( sensor_sel[37] ) ) ;
dfcrq1 \sensor_sel_reg[36] ( .D ( N120 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_8 ) , .Q ( sensor_sel[36] ) ) ;
dfcrq1 \sensor_sel_reg[35] ( .D ( N119 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[35] ) ) ;
dfcrq1 \sensor_sel_reg[34] ( .D ( N118 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[34] ) ) ;
dfcrq1 \sensor_sel_reg[33] ( .D ( N117 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[33] ) ) ;
dfcrq1 \sensor_sel_reg[32] ( .D ( N116 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[32] ) ) ;
dfcrq1 \sensor_sel_reg[31] ( .D ( N115 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[31] ) ) ;
dfcrq1 \sensor_sel_reg[30] ( .D ( N114 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[30] ) ) ;
dfcrq1 \sensor_sel_reg[29] ( .D ( N113 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[29] ) ) ;
dfcrq1 \sensor_sel_reg[28] ( .D ( N112 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_12 ) , .Q ( sensor_sel[28] ) ) ;
dfcrq1 \sensor_sel_reg[27] ( .D ( N111 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[27] ) ) ;
dfcrq1 \sensor_sel_reg[26] ( .D ( N110 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_12 ) , .Q ( sensor_sel[26] ) ) ;
dfcrq1 \sensor_sel_reg[25] ( .D ( N109 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[25] ) ) ;
dfcrq1 \sensor_sel_reg[24] ( .D ( N108 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[24] ) ) ;
dfcrq1 \sensor_sel_reg[23] ( .D ( N107 ) , .CP ( clk ) , .CDN ( HFSNET_11 ) , 
    .Q ( sensor_sel[23] ) ) ;
dfcrq1 \sensor_sel_reg[22] ( .D ( N106 ) , .CP ( clk ) , .CDN ( HFSNET_11 ) , 
    .Q ( sensor_sel[22] ) ) ;
dfcrq1 \sensor_sel_reg[21] ( .D ( N105 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[21] ) ) ;
dfcrq1 \sensor_sel_reg[20] ( .D ( N104 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[20] ) ) ;
dfcrq1 \sensor_sel_reg[19] ( .D ( N103 ) , .CP ( clk ) , .CDN ( HFSNET_11 ) , 
    .Q ( sensor_sel[19] ) ) ;
dfcrq1 \sensor_sel_reg[18] ( .D ( N102 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[18] ) ) ;
dfcrq1 \sensor_sel_reg[17] ( .D ( N101 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[17] ) ) ;
dfcrq1 \sensor_sel_reg[16] ( .D ( N100 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[16] ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N99 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N98 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N97 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_12 ) , .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N96 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_8 ) , .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N95 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N94 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N93 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_12 ) , .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N92 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_8 ) , .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N91 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[7] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n56 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[5] ( .D ( n60 ) , .CP ( clk ) , .CDN ( HFSNET_10 ) , 
    .Q ( cnt[5] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n55 ) , .CP ( clk ) , .CDN ( HFSNET_11 ) , 
    .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n57 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[2] ) ) ;
dfcrq1 \cnt_reg[4] ( .D ( n59 ) , .CP ( clk ) , .CDN ( HFSNET_11 ) , 
    .Q ( cnt[4] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n58 ) , .CP ( clk ) , .CDN ( HFSNET_11 ) , 
    .Q ( cnt[3] ) ) ;
aon211d1 ctmTdsLR_1_1371 ( .C1 ( HFSNET_1 ) , .C2 ( tmp_net215 ) , 
    .B ( tmp_net216 ) , .A ( HFSNET_5 ) , .ZN ( n68 ) ) ;
inv0d0 ctmTdsLR_2_1372 ( .I ( \add_313/carry[5] ) , .ZN ( tmp_net215 ) ) ;
inv0d0 HFSINV_1201_14 ( .I ( cnt[5] ) , .ZN ( HFSNET_0 ) ) ;
buffd1 HFSBUF_604_16 ( .I ( cnt[5] ) , .Z ( HFSNET_1 ) ) ;
nr02d0 ctmTdsLR_3_1373 ( .A1 ( tmp_net215 ) , .A2 ( HFSNET_1 ) , 
    .ZN ( tmp_net216 ) ) ;
nd02d0 U107 ( .A1 ( N8 ) , .A2 ( HFSNET_5 ) , .ZN ( n65 ) ) ;
nd02d0 U108 ( .A1 ( N7 ) , .A2 ( HFSNET_5 ) , .ZN ( n64 ) ) ;
nd02d0 U109 ( .A1 ( N6 ) , .A2 ( HFSNET_5 ) , .ZN ( n63 ) ) ;
nr04d0 U113 ( .A1 ( n50 ) , .A2 ( n51 ) , .A3 ( n52 ) , .A4 ( n53 ) , 
    .ZN ( n61 ) ) ;
inv0d0 U114 ( .I ( cnt[4] ) , .ZN ( n54 ) ) ;
nd02d0 U115 ( .A1 ( N9 ) , .A2 ( HFSNET_5 ) , .ZN ( n66 ) ) ;
nd12d0 U116 ( .A1 ( cnt[0] ) , .A2 ( HFSNET_5 ) , .ZN ( n62 ) ) ;
inv0d0 U117 ( .I ( cnt[3] ) , .ZN ( n53 ) ) ;
inv0d0 U118 ( .I ( cnt[2] ) , .ZN ( n52 ) ) ;
inv0d0 U119 ( .I ( cnt[0] ) , .ZN ( n50 ) ) ;
inv0d0 U120 ( .I ( cnt[1] ) , .ZN ( n51 ) ) ;
endmodule


module addr_counter_WIDTH6_MAX_COUNT63_3_DW01_ash_0_DW01_ash_4 ( A , DATA_TC , 
    SH , SH_TC , B , HFSNET_0 , HFSNET_2 ) ;
input  [63:0] A ;
input  DATA_TC ;
input  [5:0] SH ;
input  SH_TC ;
output [63:0] B ;
input  HFSNET_0 ;
input  HFSNET_2 ;

nr02d0 ctmTdsLR_1_1336 ( .A1 ( gre_a_INV_14_0 ) , .A2 ( n91 ) , 
    .ZN ( B[32] ) ) ;
nr02d0 ctmTdsLR_1_1338 ( .A1 ( gre_a_INV_84_0 ) , .A2 ( n82 ) , 
    .ZN ( B[35] ) ) ;
nr02d0 ctmTdsLR_1_1441 ( .A1 ( gre_a_INV_335_0 ) , .A2 ( n84 ) , 
    .ZN ( B[33] ) ) ;
inv0d0 gre_a_INV_1604_inst_1659 ( .I ( gre_a_BUF_1951_0 ) , 
    .ZN ( gre_a_INV_1604_0 ) ) ;
inv0d0 gre_a_INV_1464_inst_1660 ( .I ( gre_a_BUF_1951_0 ) , 
    .ZN ( gre_a_INV_1464_0 ) ) ;
nr02d0 ctmTdsLR_1_1443 ( .A1 ( gre_a_INV_166_0 ) , .A2 ( n83 ) , 
    .ZN ( B[34] ) ) ;
inv0d0 gre_a_INV_166_inst_1661 ( .I ( gre_a_BUF_1951_0 ) , 
    .ZN ( gre_a_INV_166_0 ) ) ;
inv0d0 gre_a_INV_335_inst_1662 ( .I ( gre_a_BUF_1951_0 ) , 
    .ZN ( gre_a_INV_335_0 ) ) ;
nr02d0 ctmTdsLR_1_1340 ( .A1 ( gre_a_INV_41_0 ) , .A2 ( n81 ) , 
    .ZN ( B[36] ) ) ;
nr02d0 ctmTdsLR_1_1342 ( .A1 ( gre_a_INV_1670_0 ) , .A2 ( n78 ) , 
    .ZN ( B[39] ) ) ;
nr02d0 ctmTdsLR_1_1445 ( .A1 ( gre_a_INV_1464_0 ) , .A2 ( n80 ) , 
    .ZN ( B[37] ) ) ;
inv0d0 gre_a_INV_685_inst_1663 ( .I ( gre_a_BUF_1951_0 ) , 
    .ZN ( gre_a_INV_685_0 ) ) ;
inv0d0 gre_a_INV_642_inst_1664 ( .I ( gre_a_BUF_1951_0 ) , 
    .ZN ( gre_a_INV_642_0 ) ) ;
nr02d0 ctmTdsLR_1_1447 ( .A1 ( gre_a_INV_556_0 ) , .A2 ( n79 ) , 
    .ZN ( B[38] ) ) ;
inv0d0 gre_a_INV_801_inst_1665 ( .I ( gre_a_BUF_1951_0 ) , 
    .ZN ( gre_a_INV_801_0 ) ) ;
inv0d0 gre_a_INV_739_inst_1666 ( .I ( gre_a_BUF_1951_0 ) , 
    .ZN ( gre_a_INV_739_0 ) ) ;
an02d0 U28 ( .A1 ( gre_a_BUF_1951_0 ) , .A2 ( n34 ) , .Z ( B[48] ) ) ;
an02d0 U29 ( .A1 ( gre_a_BUF_1951_0 ) , .A2 ( n35 ) , .Z ( B[49] ) ) ;
an02d0 U30 ( .A1 ( gre_a_BUF_1951_0 ) , .A2 ( n36 ) , .Z ( B[50] ) ) ;
an02d0 U31 ( .A1 ( gre_a_BUF_1951_0 ) , .A2 ( n37 ) , .Z ( B[51] ) ) ;
an02d0 U32 ( .A1 ( gre_a_BUF_1951_0 ) , .A2 ( n38 ) , .Z ( B[52] ) ) ;
an02d0 U33 ( .A1 ( HFSNET_2 ) , .A2 ( n39 ) , .Z ( B[53] ) ) ;
an02d0 U34 ( .A1 ( gre_a_BUF_1951_0 ) , .A2 ( n40 ) , .Z ( B[54] ) ) ;
an02d0 U35 ( .A1 ( HFSNET_2 ) , .A2 ( n41 ) , .Z ( B[55] ) ) ;
an02d0 U36 ( .A1 ( HFSNET_2 ) , .A2 ( n42 ) , .Z ( B[56] ) ) ;
an02d0 U37 ( .A1 ( HFSNET_2 ) , .A2 ( n43 ) , .Z ( B[57] ) ) ;
an02d0 U38 ( .A1 ( gre_a_BUF_1951_0 ) , .A2 ( n44 ) , .Z ( B[58] ) ) ;
an02d0 U39 ( .A1 ( HFSNET_2 ) , .A2 ( n45 ) , .Z ( B[59] ) ) ;
an02d0 U40 ( .A1 ( HFSNET_2 ) , .A2 ( n46 ) , .Z ( B[60] ) ) ;
an02d0 U41 ( .A1 ( HFSNET_2 ) , .A2 ( n47 ) , .Z ( B[61] ) ) ;
an02d0 U42 ( .A1 ( gre_a_BUF_1951_0 ) , .A2 ( n48 ) , .Z ( B[62] ) ) ;
an02d0 U43 ( .A1 ( HFSNET_2 ) , .A2 ( n49 ) , .Z ( B[63] ) ) ;
an02d0 U44 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][0] ) , .Z ( n34 ) ) ;
an02d0 U45 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][1] ) , .Z ( n35 ) ) ;
an02d0 U46 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][2] ) , .Z ( n36 ) ) ;
an02d0 U47 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][3] ) , .Z ( n37 ) ) ;
an02d0 U48 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][4] ) , .Z ( n38 ) ) ;
an02d0 U49 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][5] ) , .Z ( n39 ) ) ;
an02d0 U50 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][6] ) , .Z ( n40 ) ) ;
an02d0 U51 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][7] ) , .Z ( n41 ) ) ;
inv0d0 U52 ( .I ( SH[4] ) , .ZN ( n75 ) ) ;
an02d0 U53 ( .A1 ( SH[4] ) , .A2 ( n52 ) , .Z ( n42 ) ) ;
an02d0 U54 ( .A1 ( SH[4] ) , .A2 ( n53 ) , .Z ( n43 ) ) ;
an02d0 U55 ( .A1 ( SH[4] ) , .A2 ( n54 ) , .Z ( n44 ) ) ;
an02d0 U56 ( .A1 ( SH[4] ) , .A2 ( n55 ) , .Z ( n45 ) ) ;
an02d0 U57 ( .A1 ( SH[4] ) , .A2 ( n56 ) , .Z ( n46 ) ) ;
an02d0 U58 ( .A1 ( SH[4] ) , .A2 ( n57 ) , .Z ( n47 ) ) ;
an02d0 U59 ( .A1 ( SH[4] ) , .A2 ( n58 ) , .Z ( n48 ) ) ;
an02d0 U60 ( .A1 ( SH[4] ) , .A2 ( n59 ) , .Z ( n49 ) ) ;
inv0d0 U61 ( .I ( SH[3] ) , .ZN ( n74 ) ) ;
inv0d0 U62 ( .I ( SH[2] ) , .ZN ( n73 ) ) ;
an02d0 U63 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][0] ) , .Z ( n50 ) ) ;
an02d0 U64 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][1] ) , .Z ( n51 ) ) ;
inv0d0 U65 ( .I ( SH[0] ) , .ZN ( n72 ) ) ;
an02d0 U66 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][0] ) , .Z ( n52 ) ) ;
an02d0 U67 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][1] ) , .Z ( n53 ) ) ;
an02d0 U68 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][2] ) , .Z ( n54 ) ) ;
an02d0 U69 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][3] ) , .Z ( n55 ) ) ;
an02d0 U70 ( .A1 ( SH[3] ) , .A2 ( n50 ) , .Z ( n56 ) ) ;
an02d0 U71 ( .A1 ( SH[3] ) , .A2 ( n51 ) , .Z ( n57 ) ) ;
an02d0 U72 ( .A1 ( SH[3] ) , .A2 ( n61 ) , .Z ( n58 ) ) ;
an02d0 U73 ( .A1 ( SH[3] ) , .A2 ( n62 ) , .Z ( n59 ) ) ;
an02d0 U74 ( .A1 ( SH[1] ) , .A2 ( SH[0] ) , .Z ( n60 ) ) ;
an02d0 U75 ( .A1 ( SH[2] ) , .A2 ( n63 ) , .Z ( n61 ) ) ;
an02d0 U76 ( .A1 ( SH[2] ) , .A2 ( n60 ) , .Z ( n62 ) ) ;
an02d0 U77 ( .A1 ( SH[1] ) , .A2 ( n72 ) , .Z ( n63 ) ) ;
nr02d0 U78 ( .A1 ( gre_a_BUF_1951_0 ) , .A2 ( n76 ) , .ZN ( B[9] ) ) ;
nr02d0 U79 ( .A1 ( gre_a_BUF_1951_0 ) , .A2 ( n77 ) , .ZN ( B[8] ) ) ;
nr02d0 U80 ( .A1 ( gre_a_BUF_1951_0 ) , .A2 ( n78 ) , .ZN ( B[7] ) ) ;
nr02d0 U81 ( .A1 ( gre_a_BUF_1951_0 ) , .A2 ( n79 ) , .ZN ( B[6] ) ) ;
nr02d0 U82 ( .A1 ( gre_a_BUF_1951_0 ) , .A2 ( n80 ) , .ZN ( B[5] ) ) ;
nr02d0 U83 ( .A1 ( gre_a_BUF_1951_0 ) , .A2 ( n81 ) , .ZN ( B[4] ) ) ;
nr02d0 U84 ( .A1 ( gre_a_BUF_1951_0 ) , .A2 ( n82 ) , .ZN ( B[3] ) ) ;
an02d0 U85 ( .A1 ( n49 ) , .A2 ( HFSNET_0 ) , .Z ( B[31] ) ) ;
an02d0 U86 ( .A1 ( n48 ) , .A2 ( HFSNET_0 ) , .Z ( B[30] ) ) ;
nr02d0 U87 ( .A1 ( gre_a_BUF_1951_0 ) , .A2 ( n83 ) , .ZN ( B[2] ) ) ;
an02d0 U88 ( .A1 ( n47 ) , .A2 ( HFSNET_0 ) , .Z ( B[29] ) ) ;
an02d0 U89 ( .A1 ( n46 ) , .A2 ( HFSNET_0 ) , .Z ( B[28] ) ) ;
an02d0 U90 ( .A1 ( n45 ) , .A2 ( HFSNET_0 ) , .Z ( B[27] ) ) ;
an02d0 U91 ( .A1 ( n44 ) , .A2 ( HFSNET_0 ) , .Z ( B[26] ) ) ;
an02d0 U92 ( .A1 ( n43 ) , .A2 ( HFSNET_0 ) , .Z ( B[25] ) ) ;
an02d0 U93 ( .A1 ( n42 ) , .A2 ( HFSNET_0 ) , .Z ( B[24] ) ) ;
an02d0 U94 ( .A1 ( n41 ) , .A2 ( HFSNET_0 ) , .Z ( B[23] ) ) ;
an02d0 U95 ( .A1 ( n40 ) , .A2 ( HFSNET_0 ) , .Z ( B[22] ) ) ;
an02d0 U96 ( .A1 ( n39 ) , .A2 ( HFSNET_0 ) , .Z ( B[21] ) ) ;
an02d0 U97 ( .A1 ( n38 ) , .A2 ( HFSNET_0 ) , .Z ( B[20] ) ) ;
nr02d0 U98 ( .A1 ( gre_a_BUF_1951_0 ) , .A2 ( n84 ) , .ZN ( B[1] ) ) ;
an02d0 U99 ( .A1 ( n37 ) , .A2 ( HFSNET_0 ) , .Z ( B[19] ) ) ;
an02d0 U100 ( .A1 ( n36 ) , .A2 ( HFSNET_0 ) , .Z ( B[18] ) ) ;
an02d0 U101 ( .A1 ( n35 ) , .A2 ( HFSNET_0 ) , .Z ( B[17] ) ) ;
an02d0 U102 ( .A1 ( n34 ) , .A2 ( HFSNET_0 ) , .Z ( B[16] ) ) ;
nr02d0 U103 ( .A1 ( gre_a_BUF_1951_0 ) , .A2 ( n85 ) , .ZN ( B[15] ) ) ;
nr02d0 U104 ( .A1 ( gre_a_BUF_1951_0 ) , .A2 ( n86 ) , .ZN ( B[14] ) ) ;
nr02d0 U105 ( .A1 ( gre_a_BUF_1951_0 ) , .A2 ( n87 ) , .ZN ( B[13] ) ) ;
nr02d0 U106 ( .A1 ( gre_a_BUF_1951_0 ) , .A2 ( n88 ) , .ZN ( B[12] ) ) ;
nr02d0 U107 ( .A1 ( gre_a_BUF_1951_0 ) , .A2 ( n89 ) , .ZN ( B[11] ) ) ;
nr02d0 U108 ( .A1 ( gre_a_BUF_1951_0 ) , .A2 ( n90 ) , .ZN ( B[10] ) ) ;
nr02d0 U109 ( .A1 ( gre_a_BUF_1951_0 ) , .A2 ( n91 ) , .ZN ( B[0] ) ) ;
nd02d0 U110 ( .A1 ( n53 ) , .A2 ( n75 ) , .ZN ( n76 ) ) ;
nd02d0 U111 ( .A1 ( n52 ) , .A2 ( n75 ) , .ZN ( n77 ) ) ;
nd02d0 U112 ( .A1 ( \ML_int[4][7] ) , .A2 ( n75 ) , .ZN ( n78 ) ) ;
nd02d0 U113 ( .A1 ( \ML_int[4][6] ) , .A2 ( n75 ) , .ZN ( n79 ) ) ;
nd02d0 U114 ( .A1 ( \ML_int[4][5] ) , .A2 ( n75 ) , .ZN ( n80 ) ) ;
nd02d0 U115 ( .A1 ( \ML_int[4][4] ) , .A2 ( n75 ) , .ZN ( n81 ) ) ;
nd02d0 U116 ( .A1 ( \ML_int[4][3] ) , .A2 ( n75 ) , .ZN ( n82 ) ) ;
nd02d0 U117 ( .A1 ( \ML_int[4][2] ) , .A2 ( n75 ) , .ZN ( n83 ) ) ;
nd02d0 U118 ( .A1 ( \ML_int[4][1] ) , .A2 ( n75 ) , .ZN ( n84 ) ) ;
nd02d0 U119 ( .A1 ( n59 ) , .A2 ( n75 ) , .ZN ( n85 ) ) ;
nd02d0 U120 ( .A1 ( n58 ) , .A2 ( n75 ) , .ZN ( n86 ) ) ;
nd02d0 U121 ( .A1 ( n57 ) , .A2 ( n75 ) , .ZN ( n87 ) ) ;
nd02d0 U122 ( .A1 ( n56 ) , .A2 ( n75 ) , .ZN ( n88 ) ) ;
nd02d0 U123 ( .A1 ( n55 ) , .A2 ( n75 ) , .ZN ( n89 ) ) ;
nd02d0 U124 ( .A1 ( n54 ) , .A2 ( n75 ) , .ZN ( n90 ) ) ;
nd02d0 U125 ( .A1 ( \ML_int[4][0] ) , .A2 ( n75 ) , .ZN ( n91 ) ) ;
an02d0 U126 ( .A1 ( n62 ) , .A2 ( n74 ) , .Z ( \ML_int[4][7] ) ) ;
an02d0 U127 ( .A1 ( n61 ) , .A2 ( n74 ) , .Z ( \ML_int[4][6] ) ) ;
an02d0 U128 ( .A1 ( n51 ) , .A2 ( n74 ) , .Z ( \ML_int[4][5] ) ) ;
an02d0 U129 ( .A1 ( n50 ) , .A2 ( n74 ) , .Z ( \ML_int[4][4] ) ) ;
an02d0 U130 ( .A1 ( \ML_int[3][3] ) , .A2 ( n74 ) , .Z ( \ML_int[4][3] ) ) ;
an02d0 U131 ( .A1 ( \ML_int[3][2] ) , .A2 ( n74 ) , .Z ( \ML_int[4][2] ) ) ;
an02d0 U132 ( .A1 ( \ML_int[3][1] ) , .A2 ( n74 ) , .Z ( \ML_int[4][1] ) ) ;
an02d0 U133 ( .A1 ( \ML_int[3][0] ) , .A2 ( n74 ) , .Z ( \ML_int[4][0] ) ) ;
an02d0 U134 ( .A1 ( n60 ) , .A2 ( n73 ) , .Z ( \ML_int[3][3] ) ) ;
an02d0 U135 ( .A1 ( n63 ) , .A2 ( n73 ) , .Z ( \ML_int[3][2] ) ) ;
an02d0 U136 ( .A1 ( \ML_int[2][1] ) , .A2 ( n73 ) , .Z ( \ML_int[3][1] ) ) ;
an02d0 U137 ( .A1 ( \ML_int[2][0] ) , .A2 ( n73 ) , .Z ( \ML_int[3][0] ) ) ;
nr02d0 U138 ( .A1 ( n72 ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][1] ) ) ;
nr02d0 U139 ( .A1 ( SH[0] ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][0] ) ) ;
nr02d0 ctmTdsLR_1_1344 ( .A1 ( gre_a_INV_1604_0 ) , .A2 ( n77 ) , 
    .ZN ( B[40] ) ) ;
nr02d0 ctmTdsLR_1_1346 ( .A1 ( gre_a_INV_801_0 ) , .A2 ( n89 ) , 
    .ZN ( B[43] ) ) ;
nr02d0 ctmTdsLR_1_1348 ( .A1 ( gre_a_INV_739_0 ) , .A2 ( n88 ) , 
    .ZN ( B[44] ) ) ;
nr02d0 ctmTdsLR_1_1350 ( .A1 ( gre_a_INV_537_0 ) , .A2 ( n85 ) , 
    .ZN ( B[47] ) ) ;
nr02d0 ctmTdsLR_1_1449 ( .A1 ( gre_a_INV_537_0 ) , .A2 ( n76 ) , 
    .ZN ( B[41] ) ) ;
nr02d0 ctmTdsLR_1_1451 ( .A1 ( gre_a_INV_685_0 ) , .A2 ( n90 ) , 
    .ZN ( B[42] ) ) ;
nr02d0 ctmTdsLR_1_1453 ( .A1 ( gre_a_INV_537_0 ) , .A2 ( n87 ) , 
    .ZN ( B[45] ) ) ;
nr02d0 ctmTdsLR_1_1455 ( .A1 ( gre_a_INV_642_0 ) , .A2 ( n86 ) , 
    .ZN ( B[46] ) ) ;
inv0d0 gre_a_INV_537_inst_1667 ( .I ( gre_a_BUF_1951_0 ) , 
    .ZN ( gre_a_INV_537_0 ) ) ;
inv0d0 gre_a_INV_556_inst_1668 ( .I ( gre_a_BUF_1951_0 ) , 
    .ZN ( gre_a_INV_556_0 ) ) ;
inv0d0 gre_a_INV_1670_inst_1669 ( .I ( gre_a_BUF_1951_0 ) , 
    .ZN ( gre_a_INV_1670_0 ) ) ;
inv0d0 gre_a_INV_84_inst_1670 ( .I ( gre_a_BUF_1951_0 ) , 
    .ZN ( gre_a_INV_84_0 ) ) ;
inv0d0 gre_a_INV_41_inst_1671 ( .I ( gre_a_BUF_1951_0 ) , 
    .ZN ( gre_a_INV_41_0 ) ) ;
inv0d0 gre_a_INV_14_inst_1672 ( .I ( gre_a_BUF_1951_0 ) , 
    .ZN ( gre_a_INV_14_0 ) ) ;
buffd1 gre_a_BUF_1951_inst_1673 ( .I ( SH[5] ) , .Z ( gre_a_BUF_1951_0 ) ) ;
endmodule


module addr_counter_WIDTH6_MAX_COUNT63_3 ( clk , rst , en , sensor_sel , 
    HFSNET_2 , HFSNET_3 , HFSNET_4 , HFSNET_5 , HFSNET_6 , HFSNET_7 , 
    HFSNET_8 , HFSNET_9 , HFSNET_10 , HFSNET_11 , HFSNET_12 , HFSNET_13 ) ;
input  clk ;
input  rst ;
input  en ;
output [63:0] sensor_sel ;
input  HFSNET_2 ;
input  HFSNET_3 ;
input  HFSNET_4 ;
input  HFSNET_5 ;
input  HFSNET_6 ;
input  HFSNET_7 ;
input  HFSNET_8 ;
input  HFSNET_9 ;
input  HFSNET_10 ;
input  HFSNET_11 ;
input  HFSNET_12 ;
input  HFSNET_13 ;

wire [5:0] cnt ;

oan211d1 U3 ( .C1 ( HFSNET_7 ) , .C2 ( gre_a_INV_3039_0 ) , .B ( n68 ) , 
    .A ( n67 ) , .ZN ( n60 ) ) ;
oan211d1 U7 ( .C1 ( HFSNET_7 ) , .C2 ( n54 ) , .B ( n66 ) , .A ( n67 ) , 
    .ZN ( n59 ) ) ;
oan211d1 U10 ( .C1 ( HFSNET_7 ) , .C2 ( n53 ) , .B ( n65 ) , .A ( n67 ) , 
    .ZN ( n58 ) ) ;
oan211d1 U12 ( .C1 ( HFSNET_7 ) , .C2 ( n52 ) , .B ( n64 ) , .A ( n67 ) , 
    .ZN ( n57 ) ) ;
oan211d1 U14 ( .C1 ( HFSNET_7 ) , .C2 ( n51 ) , .B ( n63 ) , .A ( n67 ) , 
    .ZN ( n56 ) ) ;
oan211d1 U17 ( .C1 ( HFSNET_7 ) , .C2 ( n50 ) , .B ( n62 ) , .A ( n67 ) , 
    .ZN ( n55 ) ) ;
an04d0 U18 ( .A1 ( cnt[5] ) , .A2 ( cnt[4] ) , .A3 ( HFSNET_7 ) , 
    .A4 ( n61 ) , .Z ( n67 ) ) ;
an02d0 U25 ( .A1 ( N35 ) , .A2 ( en ) , .Z ( N99 ) ) ;
an02d0 U26 ( .A1 ( N34 ) , .A2 ( en ) , .Z ( N98 ) ) ;
an02d0 U27 ( .A1 ( N33 ) , .A2 ( en ) , .Z ( N97 ) ) ;
an02d0 U28 ( .A1 ( N32 ) , .A2 ( en ) , .Z ( N96 ) ) ;
an02d0 U29 ( .A1 ( N31 ) , .A2 ( en ) , .Z ( N95 ) ) ;
an02d0 U30 ( .A1 ( N30 ) , .A2 ( en ) , .Z ( N94 ) ) ;
an02d0 U31 ( .A1 ( N29 ) , .A2 ( HFSNET_7 ) , .Z ( N93 ) ) ;
an02d0 U32 ( .A1 ( N28 ) , .A2 ( en ) , .Z ( N92 ) ) ;
an02d0 U33 ( .A1 ( N27 ) , .A2 ( en ) , .Z ( N91 ) ) ;
an02d0 U34 ( .A1 ( N26 ) , .A2 ( en ) , .Z ( N90 ) ) ;
an02d0 U35 ( .A1 ( N25 ) , .A2 ( HFSNET_7 ) , .Z ( N89 ) ) ;
an02d0 U36 ( .A1 ( N24 ) , .A2 ( HFSNET_7 ) , .Z ( N88 ) ) ;
an02d0 U37 ( .A1 ( N23 ) , .A2 ( HFSNET_7 ) , .Z ( N87 ) ) ;
an02d0 U38 ( .A1 ( N22 ) , .A2 ( HFSNET_7 ) , .Z ( N86 ) ) ;
an02d0 U39 ( .A1 ( N21 ) , .A2 ( HFSNET_7 ) , .Z ( N85 ) ) ;
an02d0 U40 ( .A1 ( N20 ) , .A2 ( HFSNET_7 ) , .Z ( N84 ) ) ;
an02d0 U41 ( .A1 ( N83 ) , .A2 ( HFSNET_7 ) , .Z ( N147 ) ) ;
an02d0 U42 ( .A1 ( N82 ) , .A2 ( HFSNET_6 ) , .Z ( N146 ) ) ;
an02d0 U43 ( .A1 ( N81 ) , .A2 ( HFSNET_7 ) , .Z ( N145 ) ) ;
an02d0 U44 ( .A1 ( N80 ) , .A2 ( HFSNET_6 ) , .Z ( N144 ) ) ;
an02d0 U45 ( .A1 ( N79 ) , .A2 ( HFSNET_6 ) , .Z ( N143 ) ) ;
an02d0 U46 ( .A1 ( N78 ) , .A2 ( HFSNET_6 ) , .Z ( N142 ) ) ;
an02d0 U47 ( .A1 ( N77 ) , .A2 ( HFSNET_6 ) , .Z ( N141 ) ) ;
an02d0 U48 ( .A1 ( N76 ) , .A2 ( HFSNET_6 ) , .Z ( N140 ) ) ;
an02d0 U49 ( .A1 ( N75 ) , .A2 ( HFSNET_6 ) , .Z ( N139 ) ) ;
an02d0 U50 ( .A1 ( N74 ) , .A2 ( HFSNET_6 ) , .Z ( N138 ) ) ;
an02d0 U51 ( .A1 ( N73 ) , .A2 ( HFSNET_6 ) , .Z ( N137 ) ) ;
an02d0 U52 ( .A1 ( N72 ) , .A2 ( HFSNET_6 ) , .Z ( N136 ) ) ;
an02d0 U53 ( .A1 ( N71 ) , .A2 ( en ) , .Z ( N135 ) ) ;
an02d0 U54 ( .A1 ( N70 ) , .A2 ( en ) , .Z ( N134 ) ) ;
an02d0 U55 ( .A1 ( N69 ) , .A2 ( en ) , .Z ( N133 ) ) ;
an02d0 U56 ( .A1 ( N68 ) , .A2 ( en ) , .Z ( N132 ) ) ;
an02d0 U57 ( .A1 ( N67 ) , .A2 ( en ) , .Z ( N131 ) ) ;
an02d0 U58 ( .A1 ( N66 ) , .A2 ( en ) , .Z ( N130 ) ) ;
an02d0 U59 ( .A1 ( N65 ) , .A2 ( en ) , .Z ( N129 ) ) ;
an02d0 U60 ( .A1 ( N64 ) , .A2 ( en ) , .Z ( N128 ) ) ;
an02d0 U61 ( .A1 ( N63 ) , .A2 ( en ) , .Z ( N127 ) ) ;
an02d0 U62 ( .A1 ( N62 ) , .A2 ( en ) , .Z ( N126 ) ) ;
an02d0 U63 ( .A1 ( N61 ) , .A2 ( en ) , .Z ( N125 ) ) ;
an02d0 U64 ( .A1 ( N60 ) , .A2 ( HFSNET_6 ) , .Z ( N124 ) ) ;
an02d0 U65 ( .A1 ( N59 ) , .A2 ( HFSNET_6 ) , .Z ( N123 ) ) ;
an02d0 U66 ( .A1 ( N58 ) , .A2 ( en ) , .Z ( N122 ) ) ;
an02d0 U67 ( .A1 ( N57 ) , .A2 ( HFSNET_6 ) , .Z ( N121 ) ) ;
an02d0 U68 ( .A1 ( N56 ) , .A2 ( HFSNET_6 ) , .Z ( N120 ) ) ;
an02d0 U69 ( .A1 ( N55 ) , .A2 ( HFSNET_6 ) , .Z ( N119 ) ) ;
an02d0 U70 ( .A1 ( N54 ) , .A2 ( HFSNET_7 ) , .Z ( N118 ) ) ;
an02d0 U71 ( .A1 ( N53 ) , .A2 ( HFSNET_7 ) , .Z ( N117 ) ) ;
an02d0 U72 ( .A1 ( N52 ) , .A2 ( HFSNET_6 ) , .Z ( N116 ) ) ;
an02d0 U73 ( .A1 ( N51 ) , .A2 ( HFSNET_6 ) , .Z ( N115 ) ) ;
an02d0 U74 ( .A1 ( N50 ) , .A2 ( HFSNET_6 ) , .Z ( N114 ) ) ;
an02d0 U75 ( .A1 ( N49 ) , .A2 ( HFSNET_6 ) , .Z ( N113 ) ) ;
an02d0 U76 ( .A1 ( N48 ) , .A2 ( HFSNET_6 ) , .Z ( N112 ) ) ;
an02d0 U77 ( .A1 ( N47 ) , .A2 ( HFSNET_6 ) , .Z ( N111 ) ) ;
an02d0 U78 ( .A1 ( N46 ) , .A2 ( HFSNET_6 ) , .Z ( N110 ) ) ;
an02d0 U79 ( .A1 ( N45 ) , .A2 ( HFSNET_6 ) , .Z ( N109 ) ) ;
an02d0 U80 ( .A1 ( N44 ) , .A2 ( HFSNET_6 ) , .Z ( N108 ) ) ;
an02d0 U81 ( .A1 ( N43 ) , .A2 ( HFSNET_5 ) , .Z ( N107 ) ) ;
an02d0 U82 ( .A1 ( N42 ) , .A2 ( HFSNET_6 ) , .Z ( N106 ) ) ;
an02d0 U83 ( .A1 ( N41 ) , .A2 ( HFSNET_6 ) , .Z ( N105 ) ) ;
an02d0 U84 ( .A1 ( N40 ) , .A2 ( HFSNET_6 ) , .Z ( N104 ) ) ;
an02d0 U85 ( .A1 ( N39 ) , .A2 ( HFSNET_6 ) , .Z ( N103 ) ) ;
an02d0 U86 ( .A1 ( N38 ) , .A2 ( en ) , .Z ( N102 ) ) ;
an02d0 U87 ( .A1 ( N37 ) , .A2 ( en ) , .Z ( N101 ) ) ;
an02d0 U88 ( .A1 ( N36 ) , .A2 ( en ) , .Z ( N100 ) ) ;
addr_counter_WIDTH6_MAX_COUNT63_3_DW01_ash_0_DW01_ash_4 sll_320 (
    .A ( { 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b1 } ) ,
    .DATA_TC ( 1'b0 ) , .SH ( cnt ) , .SH_TC ( 1'b0 ) ,
    .B ( { N83 , N82 , N81 , N80 , N79 , N78 , N77 , N76 , N75 , N74 , N73 , 
        N72 , N71 , N70 , N69 , N68 , N67 , N66 , N65 , N64 , N63 , N62 , 
        N61 , N60 , N59 , N58 , N57 , N56 , N55 , N54 , N53 , N52 , N51 , 
        N50 , N49 , N48 , N47 , N46 , N45 , N44 , N43 , N42 , N41 , N40 , 
        N39 , N38 , N37 , N36 , N35 , N34 , N33 , N32 , N31 , N30 , N29 , 
        N28 , N27 , N26 , N25 , N24 , N23 , N22 , N21 , N20 } ) ,
    .HFSNET_0 ( gre_a_INV_3039_0 ) , .HFSNET_2 ( cnt[5] ) ) ;
ah01d0 \add_313/U1_1_1 ( .A ( cnt[1] ) , .B ( cnt[0] ) , 
    .CO ( \add_313/carry[2] ) , .S ( N6 ) ) ;
ah01d1 \add_313/U1_1_2 ( .A ( cnt[2] ) , .B ( \add_313/carry[2] ) , 
    .CO ( \add_313/carry[3] ) , .S ( N7 ) ) ;
ah01d1 \add_313/U1_1_3 ( .A ( cnt[3] ) , .B ( \add_313/carry[3] ) , 
    .CO ( \add_313/carry[4] ) , .S ( N8 ) ) ;
ah01d1 \add_313/U1_1_4 ( .A ( cnt[4] ) , .B ( \add_313/carry[4] ) , 
    .CO ( \add_313/carry[5] ) , .S ( N9 ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N90 ) , .CP ( HFSNET_2 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N89 ) , .CP ( HFSNET_2 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N88 ) , .CP ( HFSNET_2 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N87 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_12 ) , .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N86 ) , .CP ( HFSNET_2 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N85 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_12 ) , .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N84 ) , .CP ( HFSNET_2 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[0] ) ) ;
dfcrq1 \sensor_sel_reg[63] ( .D ( N147 ) , .CP ( HFSNET_4 ) , 
    .CDN ( HFSNET_13 ) , .Q ( sensor_sel[63] ) ) ;
dfcrq1 \sensor_sel_reg[62] ( .D ( N146 ) , .CP ( HFSNET_4 ) , 
    .CDN ( HFSNET_13 ) , .Q ( sensor_sel[62] ) ) ;
dfcrq1 \sensor_sel_reg[61] ( .D ( N145 ) , .CP ( HFSNET_4 ) , 
    .CDN ( HFSNET_13 ) , .Q ( sensor_sel[61] ) ) ;
dfcrq1 \sensor_sel_reg[60] ( .D ( N144 ) , .CP ( HFSNET_4 ) , 
    .CDN ( HFSNET_13 ) , .Q ( sensor_sel[60] ) ) ;
dfcrq1 \sensor_sel_reg[59] ( .D ( N143 ) , .CP ( HFSNET_4 ) , 
    .CDN ( HFSNET_13 ) , .Q ( sensor_sel[59] ) ) ;
dfcrq1 \sensor_sel_reg[58] ( .D ( N142 ) , .CP ( HFSNET_4 ) , 
    .CDN ( HFSNET_13 ) , .Q ( sensor_sel[58] ) ) ;
dfcrq1 \sensor_sel_reg[57] ( .D ( N141 ) , .CP ( clk ) , .CDN ( HFSNET_10 ) , 
    .Q ( sensor_sel[57] ) ) ;
dfcrq1 \sensor_sel_reg[56] ( .D ( N140 ) , .CP ( clk ) , .CDN ( HFSNET_10 ) , 
    .Q ( sensor_sel[56] ) ) ;
dfcrq1 \sensor_sel_reg[55] ( .D ( N139 ) , .CP ( clk ) , .CDN ( HFSNET_10 ) , 
    .Q ( sensor_sel[55] ) ) ;
dfcrq1 \sensor_sel_reg[54] ( .D ( N138 ) , .CP ( clk ) , .CDN ( HFSNET_10 ) , 
    .Q ( sensor_sel[54] ) ) ;
dfcrq1 \sensor_sel_reg[53] ( .D ( N137 ) , .CP ( clk ) , .CDN ( HFSNET_13 ) , 
    .Q ( sensor_sel[53] ) ) ;
dfcrq1 \sensor_sel_reg[52] ( .D ( N136 ) , .CP ( HFSNET_4 ) , 
    .CDN ( HFSNET_13 ) , .Q ( sensor_sel[52] ) ) ;
dfcrq1 \sensor_sel_reg[51] ( .D ( N135 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_10 ) , .Q ( sensor_sel[51] ) ) ;
dfcrq1 \sensor_sel_reg[50] ( .D ( N134 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_10 ) , .Q ( sensor_sel[50] ) ) ;
dfcrq1 \sensor_sel_reg[49] ( .D ( N133 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[49] ) ) ;
dfcrq1 \sensor_sel_reg[48] ( .D ( N132 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[48] ) ) ;
dfcrq1 \sensor_sel_reg[47] ( .D ( N131 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[47] ) ) ;
dfcrq1 \sensor_sel_reg[46] ( .D ( N130 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[46] ) ) ;
dfcrq1 \sensor_sel_reg[45] ( .D ( N129 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[45] ) ) ;
dfcrq1 \sensor_sel_reg[44] ( .D ( N128 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[44] ) ) ;
dfcrq1 \sensor_sel_reg[43] ( .D ( N127 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[43] ) ) ;
dfcrq1 \sensor_sel_reg[42] ( .D ( N126 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[42] ) ) ;
dfcrq1 \sensor_sel_reg[41] ( .D ( N125 ) , .CP ( HFSNET_2 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[41] ) ) ;
dfcrq1 \sensor_sel_reg[40] ( .D ( N124 ) , .CP ( clk ) , .CDN ( HFSNET_10 ) , 
    .Q ( sensor_sel[40] ) ) ;
dfcrq1 \sensor_sel_reg[39] ( .D ( N123 ) , .CP ( clk ) , .CDN ( HFSNET_10 ) , 
    .Q ( sensor_sel[39] ) ) ;
dfcrq1 \sensor_sel_reg[38] ( .D ( N122 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[38] ) ) ;
dfcrq1 \sensor_sel_reg[37] ( .D ( N121 ) , .CP ( clk ) , .CDN ( HFSNET_10 ) , 
    .Q ( sensor_sel[37] ) ) ;
dfcrq1 \sensor_sel_reg[36] ( .D ( N120 ) , .CP ( clk ) , .CDN ( HFSNET_10 ) , 
    .Q ( sensor_sel[36] ) ) ;
dfcrq1 \sensor_sel_reg[35] ( .D ( N119 ) , .CP ( clk ) , .CDN ( HFSNET_10 ) , 
    .Q ( sensor_sel[35] ) ) ;
dfcrq1 \sensor_sel_reg[34] ( .D ( N118 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[34] ) ) ;
dfcrq1 \sensor_sel_reg[33] ( .D ( N117 ) , .CP ( clk ) , .CDN ( HFSNET_10 ) , 
    .Q ( sensor_sel[33] ) ) ;
dfcrq1 \sensor_sel_reg[32] ( .D ( N116 ) , .CP ( clk ) , .CDN ( HFSNET_10 ) , 
    .Q ( sensor_sel[32] ) ) ;
dfcrq1 \sensor_sel_reg[31] ( .D ( N115 ) , .CP ( clk ) , .CDN ( HFSNET_8 ) , 
    .Q ( sensor_sel[31] ) ) ;
dfcrq1 \sensor_sel_reg[30] ( .D ( N114 ) , .CP ( clk ) , .CDN ( HFSNET_10 ) , 
    .Q ( sensor_sel[30] ) ) ;
dfcrq1 \sensor_sel_reg[29] ( .D ( N113 ) , .CP ( clk ) , .CDN ( HFSNET_8 ) , 
    .Q ( sensor_sel[29] ) ) ;
dfcrq1 \sensor_sel_reg[28] ( .D ( N112 ) , .CP ( clk ) , .CDN ( HFSNET_8 ) , 
    .Q ( sensor_sel[28] ) ) ;
dfcrq1 \sensor_sel_reg[27] ( .D ( N111 ) , .CP ( clk ) , .CDN ( HFSNET_8 ) , 
    .Q ( sensor_sel[27] ) ) ;
dfcrq1 \sensor_sel_reg[26] ( .D ( N110 ) , .CP ( clk ) , .CDN ( HFSNET_10 ) , 
    .Q ( sensor_sel[26] ) ) ;
dfcrq1 \sensor_sel_reg[25] ( .D ( N109 ) , .CP ( clk ) , .CDN ( HFSNET_8 ) , 
    .Q ( sensor_sel[25] ) ) ;
dfcrq1 \sensor_sel_reg[24] ( .D ( N108 ) , .CP ( clk ) , .CDN ( HFSNET_8 ) , 
    .Q ( sensor_sel[24] ) ) ;
dfcrq1 \sensor_sel_reg[23] ( .D ( N107 ) , .CP ( clk ) , .CDN ( HFSNET_8 ) , 
    .Q ( sensor_sel[23] ) ) ;
dfcrq1 \sensor_sel_reg[22] ( .D ( N106 ) , .CP ( clk ) , .CDN ( HFSNET_10 ) , 
    .Q ( sensor_sel[22] ) ) ;
dfcrq1 \sensor_sel_reg[21] ( .D ( N105 ) , .CP ( clk ) , .CDN ( HFSNET_8 ) , 
    .Q ( sensor_sel[21] ) ) ;
dfcrq1 \sensor_sel_reg[20] ( .D ( N104 ) , .CP ( clk ) , .CDN ( HFSNET_10 ) , 
    .Q ( sensor_sel[20] ) ) ;
dfcrq1 \sensor_sel_reg[19] ( .D ( N103 ) , .CP ( clk ) , .CDN ( HFSNET_8 ) , 
    .Q ( sensor_sel[19] ) ) ;
dfcrq1 \sensor_sel_reg[18] ( .D ( N102 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_10 ) , .Q ( sensor_sel[18] ) ) ;
dfcrq1 \sensor_sel_reg[17] ( .D ( N101 ) , .CP ( clk ) , .CDN ( HFSNET_10 ) , 
    .Q ( sensor_sel[17] ) ) ;
dfcrq1 \sensor_sel_reg[16] ( .D ( N100 ) , .CP ( clk ) , .CDN ( HFSNET_10 ) , 
    .Q ( sensor_sel[16] ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N99 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N98 ) , .CP ( HFSNET_2 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N97 ) , .CP ( HFSNET_2 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N96 ) , .CP ( HFSNET_2 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N95 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N94 ) , .CP ( HFSNET_2 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N93 ) , .CP ( HFSNET_2 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N92 ) , .CP ( HFSNET_2 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N91 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[7] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n56 ) , .CP ( HFSNET_4 ) , .CDN ( HFSNET_11 ) , 
    .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[5] ( .D ( n60 ) , .CP ( HFSNET_4 ) , .CDN ( HFSNET_13 ) , 
    .Q ( cnt[5] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n55 ) , .CP ( HFSNET_4 ) , .CDN ( HFSNET_11 ) , 
    .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n57 ) , .CP ( HFSNET_4 ) , .CDN ( HFSNET_11 ) , 
    .Q ( cnt[2] ) ) ;
dfcrq1 \cnt_reg[4] ( .D ( n59 ) , .CP ( HFSNET_4 ) , .CDN ( HFSNET_13 ) , 
    .Q ( cnt[4] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n58 ) , .CP ( HFSNET_4 ) , .CDN ( HFSNET_11 ) , 
    .Q ( cnt[3] ) ) ;
aon211d1 ctmTdsLR_1_1352 ( .C1 ( cnt[5] ) , .C2 ( tmp_net205 ) , 
    .B ( tmp_net206 ) , .A ( HFSNET_7 ) , .ZN ( n68 ) ) ;
inv0d0 ctmTdsLR_2_1353 ( .I ( \add_313/carry[5] ) , .ZN ( tmp_net205 ) ) ;
nr02d0 ctmTdsLR_3_1354 ( .A1 ( tmp_net205 ) , .A2 ( cnt[5] ) , 
    .ZN ( tmp_net206 ) ) ;
inv0d0 gre_a_INV_3039_inst_1674 ( .I ( cnt[5] ) , .ZN ( gre_a_INV_3039_0 ) ) ;
nd02d0 U107 ( .A1 ( N8 ) , .A2 ( HFSNET_7 ) , .ZN ( n65 ) ) ;
nd02d0 U108 ( .A1 ( N7 ) , .A2 ( HFSNET_7 ) , .ZN ( n64 ) ) ;
nd02d0 U109 ( .A1 ( N6 ) , .A2 ( HFSNET_7 ) , .ZN ( n63 ) ) ;
nr04d0 U113 ( .A1 ( n50 ) , .A2 ( n51 ) , .A3 ( n52 ) , .A4 ( n53 ) , 
    .ZN ( n61 ) ) ;
inv0d0 U114 ( .I ( cnt[4] ) , .ZN ( n54 ) ) ;
nd02d0 U115 ( .A1 ( N9 ) , .A2 ( HFSNET_7 ) , .ZN ( n66 ) ) ;
nd12d0 U116 ( .A1 ( cnt[0] ) , .A2 ( HFSNET_7 ) , .ZN ( n62 ) ) ;
inv0d0 U117 ( .I ( cnt[3] ) , .ZN ( n53 ) ) ;
inv0d0 U118 ( .I ( cnt[2] ) , .ZN ( n52 ) ) ;
inv0d0 U119 ( .I ( cnt[0] ) , .ZN ( n50 ) ) ;
inv0d0 U120 ( .I ( cnt[1] ) , .ZN ( n51 ) ) ;
endmodule


module addr_counter_WIDTH6_MAX_COUNT63_0_DW01_ash_0_DW01_ash_5 ( A , DATA_TC , 
    SH , SH_TC , B , HFSNET_0 , HFSNET_1 ) ;
input  [63:0] A ;
input  DATA_TC ;
input  [5:0] SH ;
input  SH_TC ;
output [63:0] B ;
input  HFSNET_0 ;
input  HFSNET_1 ;

nr02d0 ctmTdsLR_1_1317 ( .A1 ( tmp_net187 ) , .A2 ( n91 ) , .ZN ( B[32] ) ) ;
inv0d0 ctmTdsLR_2_1318 ( .I ( HFSNET_1 ) , .ZN ( tmp_net187 ) ) ;
nr02d0 ctmTdsLR_1_1319 ( .A1 ( tmp_net188 ) , .A2 ( n82 ) , .ZN ( B[35] ) ) ;
inv0d0 ctmTdsLR_2_1320 ( .I ( HFSNET_0 ) , .ZN ( tmp_net188 ) ) ;
nr02d0 ctmTdsLR_1_1425 ( .A1 ( tmp_net243 ) , .A2 ( n84 ) , .ZN ( B[33] ) ) ;
inv0d0 ctmTdsLR_2_1426 ( .I ( HFSNET_1 ) , .ZN ( tmp_net243 ) ) ;
nr02d0 ctmTdsLR_1_1427 ( .A1 ( tmp_net244 ) , .A2 ( n83 ) , .ZN ( B[34] ) ) ;
inv0d0 ctmTdsLR_2_1428 ( .I ( HFSNET_0 ) , .ZN ( tmp_net244 ) ) ;
nr02d0 ctmTdsLR_1_1321 ( .A1 ( tmp_net189 ) , .A2 ( n81 ) , .ZN ( B[36] ) ) ;
inv0d0 ctmTdsLR_2_1322 ( .I ( HFSNET_0 ) , .ZN ( tmp_net189 ) ) ;
nr02d0 ctmTdsLR_1_1323 ( .A1 ( tmp_net190 ) , .A2 ( n78 ) , .ZN ( B[39] ) ) ;
inv0d0 ctmTdsLR_2_1324 ( .I ( HFSNET_0 ) , .ZN ( tmp_net190 ) ) ;
nr02d0 ctmTdsLR_1_1325 ( .A1 ( tmp_net191 ) , .A2 ( n77 ) , .ZN ( B[40] ) ) ;
nr02d0 ctmTdsLR_1_1429 ( .A1 ( tmp_net245 ) , .A2 ( n80 ) , .ZN ( B[37] ) ) ;
inv0d0 ctmTdsLR_2_1430 ( .I ( HFSNET_0 ) , .ZN ( tmp_net245 ) ) ;
nr02d0 ctmTdsLR_1_1431 ( .A1 ( tmp_net246 ) , .A2 ( n79 ) , .ZN ( B[38] ) ) ;
inv0d0 ctmTdsLR_2_1432 ( .I ( HFSNET_0 ) , .ZN ( tmp_net246 ) ) ;
an02d0 U28 ( .A1 ( HFSNET_0 ) , .A2 ( n34 ) , .Z ( B[48] ) ) ;
an02d0 U29 ( .A1 ( HFSNET_1 ) , .A2 ( n35 ) , .Z ( B[49] ) ) ;
an02d0 U30 ( .A1 ( HFSNET_0 ) , .A2 ( n36 ) , .Z ( B[50] ) ) ;
an02d0 U31 ( .A1 ( HFSNET_0 ) , .A2 ( n37 ) , .Z ( B[51] ) ) ;
an02d0 U32 ( .A1 ( HFSNET_1 ) , .A2 ( n38 ) , .Z ( B[52] ) ) ;
an02d0 U33 ( .A1 ( HFSNET_1 ) , .A2 ( n39 ) , .Z ( B[53] ) ) ;
an02d0 U34 ( .A1 ( HFSNET_1 ) , .A2 ( n40 ) , .Z ( B[54] ) ) ;
an02d0 U35 ( .A1 ( HFSNET_1 ) , .A2 ( n41 ) , .Z ( B[55] ) ) ;
an02d0 U36 ( .A1 ( HFSNET_1 ) , .A2 ( n42 ) , .Z ( B[56] ) ) ;
an02d0 U37 ( .A1 ( HFSNET_1 ) , .A2 ( n43 ) , .Z ( B[57] ) ) ;
an02d0 U38 ( .A1 ( HFSNET_1 ) , .A2 ( n44 ) , .Z ( B[58] ) ) ;
an02d0 U39 ( .A1 ( HFSNET_1 ) , .A2 ( n45 ) , .Z ( B[59] ) ) ;
an02d0 U40 ( .A1 ( HFSNET_1 ) , .A2 ( n46 ) , .Z ( B[60] ) ) ;
an02d0 U41 ( .A1 ( HFSNET_1 ) , .A2 ( n47 ) , .Z ( B[61] ) ) ;
an02d0 U42 ( .A1 ( HFSNET_1 ) , .A2 ( n48 ) , .Z ( B[62] ) ) ;
an02d0 U43 ( .A1 ( HFSNET_1 ) , .A2 ( n49 ) , .Z ( B[63] ) ) ;
an02d0 U44 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][0] ) , .Z ( n34 ) ) ;
an02d0 U45 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][1] ) , .Z ( n35 ) ) ;
an02d0 U46 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][2] ) , .Z ( n36 ) ) ;
an02d0 U47 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][3] ) , .Z ( n37 ) ) ;
an02d0 U48 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][4] ) , .Z ( n38 ) ) ;
an02d0 U49 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][5] ) , .Z ( n39 ) ) ;
an02d0 U50 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][6] ) , .Z ( n40 ) ) ;
an02d0 U51 ( .A1 ( SH[4] ) , .A2 ( \ML_int[4][7] ) , .Z ( n41 ) ) ;
inv0d0 U52 ( .I ( SH[4] ) , .ZN ( n75 ) ) ;
an02d0 U53 ( .A1 ( SH[4] ) , .A2 ( n52 ) , .Z ( n42 ) ) ;
an02d0 U54 ( .A1 ( SH[4] ) , .A2 ( n53 ) , .Z ( n43 ) ) ;
an02d0 U55 ( .A1 ( SH[4] ) , .A2 ( n54 ) , .Z ( n44 ) ) ;
an02d0 U56 ( .A1 ( SH[4] ) , .A2 ( n55 ) , .Z ( n45 ) ) ;
an02d0 U57 ( .A1 ( SH[4] ) , .A2 ( n56 ) , .Z ( n46 ) ) ;
an02d0 U58 ( .A1 ( SH[4] ) , .A2 ( n57 ) , .Z ( n47 ) ) ;
an02d0 U59 ( .A1 ( SH[4] ) , .A2 ( n58 ) , .Z ( n48 ) ) ;
an02d0 U60 ( .A1 ( SH[4] ) , .A2 ( n59 ) , .Z ( n49 ) ) ;
inv0d0 U61 ( .I ( SH[3] ) , .ZN ( n74 ) ) ;
inv0d0 U62 ( .I ( SH[2] ) , .ZN ( n73 ) ) ;
an02d0 U63 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][0] ) , .Z ( n50 ) ) ;
an02d0 U64 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][1] ) , .Z ( n51 ) ) ;
inv0d0 U65 ( .I ( SH[0] ) , .ZN ( n72 ) ) ;
an02d0 U66 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][0] ) , .Z ( n52 ) ) ;
an02d0 U67 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][1] ) , .Z ( n53 ) ) ;
an02d0 U68 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][2] ) , .Z ( n54 ) ) ;
an02d0 U69 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][3] ) , .Z ( n55 ) ) ;
an02d0 U70 ( .A1 ( SH[3] ) , .A2 ( n50 ) , .Z ( n56 ) ) ;
an02d0 U71 ( .A1 ( SH[3] ) , .A2 ( n51 ) , .Z ( n57 ) ) ;
an02d0 U72 ( .A1 ( SH[3] ) , .A2 ( n61 ) , .Z ( n58 ) ) ;
an02d0 U73 ( .A1 ( SH[3] ) , .A2 ( n62 ) , .Z ( n59 ) ) ;
an02d0 U74 ( .A1 ( SH[1] ) , .A2 ( SH[0] ) , .Z ( n60 ) ) ;
an02d0 U75 ( .A1 ( SH[2] ) , .A2 ( n63 ) , .Z ( n61 ) ) ;
an02d0 U76 ( .A1 ( SH[2] ) , .A2 ( n60 ) , .Z ( n62 ) ) ;
an02d0 U77 ( .A1 ( SH[1] ) , .A2 ( n72 ) , .Z ( n63 ) ) ;
nr02d0 U78 ( .A1 ( HFSNET_0 ) , .A2 ( n76 ) , .ZN ( B[9] ) ) ;
nr02d0 U79 ( .A1 ( HFSNET_0 ) , .A2 ( n77 ) , .ZN ( B[8] ) ) ;
nr02d0 U80 ( .A1 ( HFSNET_0 ) , .A2 ( n78 ) , .ZN ( B[7] ) ) ;
nr02d0 U81 ( .A1 ( HFSNET_0 ) , .A2 ( n79 ) , .ZN ( B[6] ) ) ;
nr02d0 U82 ( .A1 ( HFSNET_0 ) , .A2 ( n80 ) , .ZN ( B[5] ) ) ;
nr02d0 U83 ( .A1 ( HFSNET_0 ) , .A2 ( n81 ) , .ZN ( B[4] ) ) ;
nr02d0 U84 ( .A1 ( HFSNET_0 ) , .A2 ( n82 ) , .ZN ( B[3] ) ) ;
an02d0 U85 ( .A1 ( n49 ) , .A2 ( SH[5] ) , .Z ( B[31] ) ) ;
an02d0 U86 ( .A1 ( n48 ) , .A2 ( SH[5] ) , .Z ( B[30] ) ) ;
nr02d0 U87 ( .A1 ( HFSNET_0 ) , .A2 ( n83 ) , .ZN ( B[2] ) ) ;
an02d0 U88 ( .A1 ( n47 ) , .A2 ( SH[5] ) , .Z ( B[29] ) ) ;
an02d0 U89 ( .A1 ( n46 ) , .A2 ( SH[5] ) , .Z ( B[28] ) ) ;
an02d0 U90 ( .A1 ( n45 ) , .A2 ( SH[5] ) , .Z ( B[27] ) ) ;
an02d0 U91 ( .A1 ( n44 ) , .A2 ( SH[5] ) , .Z ( B[26] ) ) ;
an02d0 U92 ( .A1 ( n43 ) , .A2 ( SH[5] ) , .Z ( B[25] ) ) ;
an02d0 U93 ( .A1 ( n42 ) , .A2 ( SH[5] ) , .Z ( B[24] ) ) ;
an02d0 U94 ( .A1 ( n41 ) , .A2 ( SH[5] ) , .Z ( B[23] ) ) ;
an02d0 U95 ( .A1 ( n40 ) , .A2 ( SH[5] ) , .Z ( B[22] ) ) ;
an02d0 U96 ( .A1 ( n39 ) , .A2 ( SH[5] ) , .Z ( B[21] ) ) ;
an02d0 U97 ( .A1 ( n38 ) , .A2 ( SH[5] ) , .Z ( B[20] ) ) ;
nr02d0 U98 ( .A1 ( HFSNET_0 ) , .A2 ( n84 ) , .ZN ( B[1] ) ) ;
an02d0 U99 ( .A1 ( n37 ) , .A2 ( SH[5] ) , .Z ( B[19] ) ) ;
an02d0 U100 ( .A1 ( n36 ) , .A2 ( SH[5] ) , .Z ( B[18] ) ) ;
an02d0 U101 ( .A1 ( n35 ) , .A2 ( SH[5] ) , .Z ( B[17] ) ) ;
an02d0 U102 ( .A1 ( n34 ) , .A2 ( SH[5] ) , .Z ( B[16] ) ) ;
nr02d0 U103 ( .A1 ( HFSNET_0 ) , .A2 ( n85 ) , .ZN ( B[15] ) ) ;
nr02d0 U104 ( .A1 ( HFSNET_0 ) , .A2 ( n86 ) , .ZN ( B[14] ) ) ;
nr02d0 U105 ( .A1 ( HFSNET_0 ) , .A2 ( n87 ) , .ZN ( B[13] ) ) ;
nr02d0 U106 ( .A1 ( HFSNET_0 ) , .A2 ( n88 ) , .ZN ( B[12] ) ) ;
nr02d0 U107 ( .A1 ( HFSNET_0 ) , .A2 ( n89 ) , .ZN ( B[11] ) ) ;
nr02d0 U108 ( .A1 ( HFSNET_0 ) , .A2 ( n90 ) , .ZN ( B[10] ) ) ;
nr02d0 U109 ( .A1 ( HFSNET_0 ) , .A2 ( n91 ) , .ZN ( B[0] ) ) ;
nd02d0 U110 ( .A1 ( n53 ) , .A2 ( n75 ) , .ZN ( n76 ) ) ;
nd02d0 U111 ( .A1 ( n52 ) , .A2 ( n75 ) , .ZN ( n77 ) ) ;
nd02d0 U112 ( .A1 ( \ML_int[4][7] ) , .A2 ( n75 ) , .ZN ( n78 ) ) ;
nd02d0 U113 ( .A1 ( \ML_int[4][6] ) , .A2 ( n75 ) , .ZN ( n79 ) ) ;
nd02d0 U114 ( .A1 ( \ML_int[4][5] ) , .A2 ( n75 ) , .ZN ( n80 ) ) ;
nd02d0 U115 ( .A1 ( \ML_int[4][4] ) , .A2 ( n75 ) , .ZN ( n81 ) ) ;
nd02d0 U116 ( .A1 ( \ML_int[4][3] ) , .A2 ( n75 ) , .ZN ( n82 ) ) ;
nd02d0 U117 ( .A1 ( \ML_int[4][2] ) , .A2 ( n75 ) , .ZN ( n83 ) ) ;
nd02d0 U118 ( .A1 ( \ML_int[4][1] ) , .A2 ( n75 ) , .ZN ( n84 ) ) ;
nd02d0 U119 ( .A1 ( n59 ) , .A2 ( n75 ) , .ZN ( n85 ) ) ;
nd02d0 U120 ( .A1 ( n58 ) , .A2 ( n75 ) , .ZN ( n86 ) ) ;
nd02d0 U121 ( .A1 ( n57 ) , .A2 ( n75 ) , .ZN ( n87 ) ) ;
nd02d0 U122 ( .A1 ( n56 ) , .A2 ( n75 ) , .ZN ( n88 ) ) ;
nd02d0 U123 ( .A1 ( n55 ) , .A2 ( n75 ) , .ZN ( n89 ) ) ;
nd02d0 U124 ( .A1 ( n54 ) , .A2 ( n75 ) , .ZN ( n90 ) ) ;
nd02d0 U125 ( .A1 ( \ML_int[4][0] ) , .A2 ( n75 ) , .ZN ( n91 ) ) ;
an02d0 U126 ( .A1 ( n62 ) , .A2 ( n74 ) , .Z ( \ML_int[4][7] ) ) ;
an02d0 U127 ( .A1 ( n61 ) , .A2 ( n74 ) , .Z ( \ML_int[4][6] ) ) ;
an02d0 U128 ( .A1 ( n51 ) , .A2 ( n74 ) , .Z ( \ML_int[4][5] ) ) ;
an02d0 U129 ( .A1 ( n50 ) , .A2 ( n74 ) , .Z ( \ML_int[4][4] ) ) ;
an02d0 U130 ( .A1 ( \ML_int[3][3] ) , .A2 ( n74 ) , .Z ( \ML_int[4][3] ) ) ;
an02d0 U131 ( .A1 ( \ML_int[3][2] ) , .A2 ( n74 ) , .Z ( \ML_int[4][2] ) ) ;
an02d0 U132 ( .A1 ( \ML_int[3][1] ) , .A2 ( n74 ) , .Z ( \ML_int[4][1] ) ) ;
an02d0 U133 ( .A1 ( \ML_int[3][0] ) , .A2 ( n74 ) , .Z ( \ML_int[4][0] ) ) ;
an02d0 U134 ( .A1 ( n60 ) , .A2 ( n73 ) , .Z ( \ML_int[3][3] ) ) ;
an02d0 U135 ( .A1 ( n63 ) , .A2 ( n73 ) , .Z ( \ML_int[3][2] ) ) ;
an02d0 U136 ( .A1 ( \ML_int[2][1] ) , .A2 ( n73 ) , .Z ( \ML_int[3][1] ) ) ;
an02d0 U137 ( .A1 ( \ML_int[2][0] ) , .A2 ( n73 ) , .Z ( \ML_int[3][0] ) ) ;
nr02d0 U138 ( .A1 ( n72 ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][1] ) ) ;
nr02d0 U139 ( .A1 ( SH[0] ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][0] ) ) ;
inv0d0 ctmTdsLR_2_1326 ( .I ( HFSNET_0 ) , .ZN ( tmp_net191 ) ) ;
nr02d0 ctmTdsLR_1_1327 ( .A1 ( tmp_net192 ) , .A2 ( n89 ) , .ZN ( B[43] ) ) ;
inv0d0 ctmTdsLR_2_1328 ( .I ( HFSNET_0 ) , .ZN ( tmp_net192 ) ) ;
nr02d0 ctmTdsLR_1_1329 ( .A1 ( tmp_net193 ) , .A2 ( n88 ) , .ZN ( B[44] ) ) ;
inv0d0 ctmTdsLR_2_1330 ( .I ( HFSNET_0 ) , .ZN ( tmp_net193 ) ) ;
nr02d0 ctmTdsLR_1_1331 ( .A1 ( tmp_net194 ) , .A2 ( n85 ) , .ZN ( B[47] ) ) ;
inv0d0 ctmTdsLR_2_1332 ( .I ( HFSNET_0 ) , .ZN ( tmp_net194 ) ) ;
nr02d0 ctmTdsLR_1_1433 ( .A1 ( tmp_net247 ) , .A2 ( n76 ) , .ZN ( B[41] ) ) ;
inv0d0 ctmTdsLR_2_1434 ( .I ( HFSNET_0 ) , .ZN ( tmp_net247 ) ) ;
nr02d0 ctmTdsLR_1_1435 ( .A1 ( tmp_net248 ) , .A2 ( n90 ) , .ZN ( B[42] ) ) ;
inv0d0 ctmTdsLR_2_1436 ( .I ( HFSNET_0 ) , .ZN ( tmp_net248 ) ) ;
nr02d0 ctmTdsLR_1_1437 ( .A1 ( tmp_net249 ) , .A2 ( n87 ) , .ZN ( B[45] ) ) ;
inv0d0 ctmTdsLR_2_1438 ( .I ( HFSNET_0 ) , .ZN ( tmp_net249 ) ) ;
nr02d0 ctmTdsLR_1_1439 ( .A1 ( tmp_net250 ) , .A2 ( n86 ) , .ZN ( B[46] ) ) ;
inv0d0 ctmTdsLR_2_1440 ( .I ( HFSNET_0 ) , .ZN ( tmp_net250 ) ) ;
endmodule


module addr_counter_WIDTH6_MAX_COUNT63_0 ( clk , rst , en , sensor_sel , 
    HFSNET_2 , HFSNET_4 , HFSNET_5 , HFSNET_6 , HFSNET_8 , HFSNET_9 , 
    HFSNET_10 , HFSNET_11 ) ;
input  clk ;
input  rst ;
input  en ;
output [63:0] sensor_sel ;
input  HFSNET_2 ;
input  HFSNET_4 ;
input  HFSNET_5 ;
input  HFSNET_6 ;
input  HFSNET_8 ;
input  HFSNET_9 ;
input  HFSNET_10 ;
input  HFSNET_11 ;

wire [5:0] cnt ;

oan211d1 U3 ( .C1 ( HFSNET_7 ) , .C2 ( HFSNET_0 ) , .B ( n4 ) , .A ( n5 ) , 
    .ZN ( n17 ) ) ;
oan211d1 U7 ( .C1 ( HFSNET_7 ) , .C2 ( n53 ) , .B ( n7 ) , .A ( n5 ) , 
    .ZN ( n18 ) ) ;
oan211d1 U10 ( .C1 ( HFSNET_7 ) , .C2 ( n52 ) , .B ( n9 ) , .A ( n5 ) , 
    .ZN ( n19 ) ) ;
oan211d1 U12 ( .C1 ( HFSNET_7 ) , .C2 ( n51 ) , .B ( n11 ) , .A ( n5 ) , 
    .ZN ( n20 ) ) ;
oan211d1 U14 ( .C1 ( HFSNET_7 ) , .C2 ( n50 ) , .B ( n13 ) , .A ( n5 ) , 
    .ZN ( n21 ) ) ;
oan211d1 U17 ( .C1 ( HFSNET_7 ) , .C2 ( n49 ) , .B ( n15 ) , .A ( n5 ) , 
    .ZN ( n23 ) ) ;
an04d0 U18 ( .A1 ( HFSNET_1 ) , .A2 ( cnt[4] ) , .A3 ( HFSNET_7 ) , 
    .A4 ( n16 ) , .Z ( n5 ) ) ;
an02d0 U25 ( .A1 ( N35 ) , .A2 ( HFSNET_6 ) , .Z ( N99 ) ) ;
an02d0 U26 ( .A1 ( N34 ) , .A2 ( HFSNET_6 ) , .Z ( N98 ) ) ;
an02d0 U27 ( .A1 ( N33 ) , .A2 ( HFSNET_6 ) , .Z ( N97 ) ) ;
an02d0 U28 ( .A1 ( N32 ) , .A2 ( HFSNET_6 ) , .Z ( N96 ) ) ;
an02d0 U29 ( .A1 ( N31 ) , .A2 ( HFSNET_6 ) , .Z ( N95 ) ) ;
an02d0 U30 ( .A1 ( N30 ) , .A2 ( HFSNET_6 ) , .Z ( N94 ) ) ;
an02d0 U31 ( .A1 ( N29 ) , .A2 ( HFSNET_6 ) , .Z ( N93 ) ) ;
an02d0 U32 ( .A1 ( N28 ) , .A2 ( HFSNET_6 ) , .Z ( N92 ) ) ;
an02d0 U33 ( .A1 ( N27 ) , .A2 ( HFSNET_6 ) , .Z ( N91 ) ) ;
an02d0 U34 ( .A1 ( N26 ) , .A2 ( HFSNET_6 ) , .Z ( N90 ) ) ;
an02d0 U35 ( .A1 ( N25 ) , .A2 ( HFSNET_6 ) , .Z ( N89 ) ) ;
an02d0 U36 ( .A1 ( N24 ) , .A2 ( HFSNET_6 ) , .Z ( N88 ) ) ;
an02d0 U37 ( .A1 ( N23 ) , .A2 ( HFSNET_6 ) , .Z ( N87 ) ) ;
an02d0 U38 ( .A1 ( N22 ) , .A2 ( HFSNET_6 ) , .Z ( N86 ) ) ;
an02d0 U39 ( .A1 ( N21 ) , .A2 ( HFSNET_6 ) , .Z ( N85 ) ) ;
an02d0 U40 ( .A1 ( N20 ) , .A2 ( HFSNET_6 ) , .Z ( N84 ) ) ;
an02d0 U41 ( .A1 ( N83 ) , .A2 ( HFSNET_7 ) , .Z ( N147 ) ) ;
an02d0 U42 ( .A1 ( N82 ) , .A2 ( HFSNET_7 ) , .Z ( N146 ) ) ;
an02d0 U43 ( .A1 ( N81 ) , .A2 ( HFSNET_7 ) , .Z ( N145 ) ) ;
an02d0 U44 ( .A1 ( N80 ) , .A2 ( en ) , .Z ( N144 ) ) ;
an02d0 U45 ( .A1 ( N79 ) , .A2 ( en ) , .Z ( N143 ) ) ;
an02d0 U46 ( .A1 ( N78 ) , .A2 ( en ) , .Z ( N142 ) ) ;
an02d0 U47 ( .A1 ( N77 ) , .A2 ( en ) , .Z ( N141 ) ) ;
an02d0 U48 ( .A1 ( N76 ) , .A2 ( en ) , .Z ( N140 ) ) ;
an02d0 U49 ( .A1 ( N75 ) , .A2 ( en ) , .Z ( N139 ) ) ;
an02d0 U50 ( .A1 ( N74 ) , .A2 ( en ) , .Z ( N138 ) ) ;
an02d0 U51 ( .A1 ( N73 ) , .A2 ( en ) , .Z ( N137 ) ) ;
an02d0 U52 ( .A1 ( N72 ) , .A2 ( en ) , .Z ( N136 ) ) ;
an02d0 U53 ( .A1 ( N71 ) , .A2 ( HFSNET_6 ) , .Z ( N135 ) ) ;
an02d0 U54 ( .A1 ( N70 ) , .A2 ( HFSNET_6 ) , .Z ( N134 ) ) ;
an02d0 U55 ( .A1 ( N69 ) , .A2 ( en ) , .Z ( N133 ) ) ;
an02d0 U56 ( .A1 ( N68 ) , .A2 ( en ) , .Z ( N132 ) ) ;
an02d0 U57 ( .A1 ( N67 ) , .A2 ( HFSNET_6 ) , .Z ( N131 ) ) ;
an02d0 U58 ( .A1 ( N66 ) , .A2 ( HFSNET_6 ) , .Z ( N130 ) ) ;
an02d0 U59 ( .A1 ( N65 ) , .A2 ( en ) , .Z ( N129 ) ) ;
an02d0 U60 ( .A1 ( N64 ) , .A2 ( HFSNET_6 ) , .Z ( N128 ) ) ;
an02d0 U61 ( .A1 ( N63 ) , .A2 ( HFSNET_6 ) , .Z ( N127 ) ) ;
an02d0 U62 ( .A1 ( N62 ) , .A2 ( HFSNET_6 ) , .Z ( N126 ) ) ;
an02d0 U63 ( .A1 ( N61 ) , .A2 ( HFSNET_7 ) , .Z ( N125 ) ) ;
an02d0 U64 ( .A1 ( N60 ) , .A2 ( HFSNET_6 ) , .Z ( N124 ) ) ;
an02d0 U65 ( .A1 ( N59 ) , .A2 ( HFSNET_6 ) , .Z ( N123 ) ) ;
an02d0 U66 ( .A1 ( N58 ) , .A2 ( HFSNET_6 ) , .Z ( N122 ) ) ;
an02d0 U67 ( .A1 ( N57 ) , .A2 ( HFSNET_7 ) , .Z ( N121 ) ) ;
an02d0 U68 ( .A1 ( N56 ) , .A2 ( HFSNET_7 ) , .Z ( N120 ) ) ;
an02d0 U69 ( .A1 ( N55 ) , .A2 ( HFSNET_7 ) , .Z ( N119 ) ) ;
an02d0 U70 ( .A1 ( N54 ) , .A2 ( HFSNET_6 ) , .Z ( N118 ) ) ;
an02d0 U71 ( .A1 ( N53 ) , .A2 ( en ) , .Z ( N117 ) ) ;
an02d0 U72 ( .A1 ( N52 ) , .A2 ( en ) , .Z ( N116 ) ) ;
an02d0 U73 ( .A1 ( N51 ) , .A2 ( en ) , .Z ( N115 ) ) ;
an02d0 U74 ( .A1 ( N50 ) , .A2 ( en ) , .Z ( N114 ) ) ;
an02d0 U75 ( .A1 ( N49 ) , .A2 ( en ) , .Z ( N113 ) ) ;
an02d0 U76 ( .A1 ( N48 ) , .A2 ( en ) , .Z ( N112 ) ) ;
an02d0 U77 ( .A1 ( N47 ) , .A2 ( en ) , .Z ( N111 ) ) ;
an02d0 U78 ( .A1 ( N46 ) , .A2 ( en ) , .Z ( N110 ) ) ;
an02d0 U79 ( .A1 ( N45 ) , .A2 ( en ) , .Z ( N109 ) ) ;
an02d0 U80 ( .A1 ( N44 ) , .A2 ( en ) , .Z ( N108 ) ) ;
an02d0 U81 ( .A1 ( N43 ) , .A2 ( en ) , .Z ( N107 ) ) ;
an02d0 U82 ( .A1 ( N42 ) , .A2 ( en ) , .Z ( N106 ) ) ;
an02d0 U83 ( .A1 ( N41 ) , .A2 ( en ) , .Z ( N105 ) ) ;
an02d0 U84 ( .A1 ( N40 ) , .A2 ( en ) , .Z ( N104 ) ) ;
an02d0 U85 ( .A1 ( N39 ) , .A2 ( HFSNET_6 ) , .Z ( N103 ) ) ;
an02d0 U86 ( .A1 ( N38 ) , .A2 ( HFSNET_6 ) , .Z ( N102 ) ) ;
an02d0 U87 ( .A1 ( N37 ) , .A2 ( en ) , .Z ( N101 ) ) ;
an02d0 U88 ( .A1 ( N36 ) , .A2 ( en ) , .Z ( N100 ) ) ;
addr_counter_WIDTH6_MAX_COUNT63_0_DW01_ash_0_DW01_ash_5 sll_320 (
    .A ( { 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b1 } ) ,
    .DATA_TC ( 1'b0 ) ,
    .SH ( { HFSNET_0 , cnt[4] , cnt[3] , cnt[2] , cnt[1] , cnt[0] } ) ,
    .SH_TC ( 1'b0 ) ,
    .B ( { N83 , N82 , N81 , N80 , N79 , N78 , N77 , N76 , N75 , N74 , N73 , 
        N72 , N71 , N70 , N69 , N68 , N67 , N66 , N65 , N64 , N63 , N62 , 
        N61 , N60 , N59 , N58 , N57 , N56 , N55 , N54 , N53 , N52 , N51 , 
        N50 , N49 , N48 , N47 , N46 , N45 , N44 , N43 , N42 , N41 , N40 , 
        N39 , N38 , N37 , N36 , N35 , N34 , N33 , N32 , N31 , N30 , N29 , 
        N28 , N27 , N26 , N25 , N24 , N23 , N22 , N21 , N20 } ) ,
    .HFSNET_0 ( HFSNET_1 ) , .HFSNET_1 ( cnt[5] ) ) ;
ah01d0 \add_313/U1_1_1 ( .A ( cnt[1] ) , .B ( cnt[0] ) , 
    .CO ( \add_313/carry[2] ) , .S ( N6 ) ) ;
ah01d1 \add_313/U1_1_2 ( .A ( cnt[2] ) , .B ( \add_313/carry[2] ) , 
    .CO ( \add_313/carry[3] ) , .S ( N7 ) ) ;
ah01d1 \add_313/U1_1_3 ( .A ( cnt[3] ) , .B ( \add_313/carry[3] ) , 
    .CO ( \add_313/carry[4] ) , .S ( N8 ) ) ;
ah01d1 \add_313/U1_1_4 ( .A ( cnt[4] ) , .B ( \add_313/carry[4] ) , 
    .CO ( \add_313/carry[5] ) , .S ( N9 ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N90 ) , .CP ( HFSNET_4 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N89 ) , .CP ( HFSNET_4 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N88 ) , .CP ( HFSNET_4 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N87 ) , .CP ( HFSNET_4 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N86 ) , .CP ( HFSNET_4 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N85 ) , .CP ( HFSNET_4 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N84 ) , .CP ( HFSNET_4 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[0] ) ) ;
dfcrq1 \sensor_sel_reg[63] ( .D ( N147 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[63] ) ) ;
dfcrq1 \sensor_sel_reg[62] ( .D ( N146 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[62] ) ) ;
dfcrq1 \sensor_sel_reg[61] ( .D ( N145 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[61] ) ) ;
dfcrq1 \sensor_sel_reg[60] ( .D ( N144 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_10 ) , .Q ( sensor_sel[60] ) ) ;
dfcrq1 \sensor_sel_reg[59] ( .D ( N143 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_10 ) , .Q ( sensor_sel[59] ) ) ;
dfcrq1 \sensor_sel_reg[58] ( .D ( N142 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_10 ) , .Q ( sensor_sel[58] ) ) ;
dfcrq1 \sensor_sel_reg[57] ( .D ( N141 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_10 ) , .Q ( sensor_sel[57] ) ) ;
dfcrq1 \sensor_sel_reg[56] ( .D ( N140 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_10 ) , .Q ( sensor_sel[56] ) ) ;
dfcrq1 \sensor_sel_reg[55] ( .D ( N139 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_10 ) , .Q ( sensor_sel[55] ) ) ;
dfcrq1 \sensor_sel_reg[54] ( .D ( N138 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_10 ) , .Q ( sensor_sel[54] ) ) ;
dfcrq1 \sensor_sel_reg[53] ( .D ( N137 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_10 ) , .Q ( sensor_sel[53] ) ) ;
dfcrq1 \sensor_sel_reg[52] ( .D ( N136 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_10 ) , .Q ( sensor_sel[52] ) ) ;
dfcrq1 \sensor_sel_reg[51] ( .D ( N135 ) , .CP ( clk ) , .CDN ( HFSNET_11 ) , 
    .Q ( sensor_sel[51] ) ) ;
dfcrq1 \sensor_sel_reg[50] ( .D ( N134 ) , .CP ( clk ) , .CDN ( HFSNET_11 ) , 
    .Q ( sensor_sel[50] ) ) ;
dfcrq1 \sensor_sel_reg[49] ( .D ( N133 ) , .CP ( clk ) , .CDN ( HFSNET_10 ) , 
    .Q ( sensor_sel[49] ) ) ;
dfcrq1 \sensor_sel_reg[48] ( .D ( N132 ) , .CP ( clk ) , .CDN ( HFSNET_11 ) , 
    .Q ( sensor_sel[48] ) ) ;
dfcrq1 \sensor_sel_reg[47] ( .D ( N131 ) , .CP ( clk ) , .CDN ( HFSNET_11 ) , 
    .Q ( sensor_sel[47] ) ) ;
dfcrq1 \sensor_sel_reg[46] ( .D ( N130 ) , .CP ( clk ) , .CDN ( HFSNET_11 ) , 
    .Q ( sensor_sel[46] ) ) ;
dfcrq1 \sensor_sel_reg[45] ( .D ( N129 ) , .CP ( clk ) , .CDN ( HFSNET_10 ) , 
    .Q ( sensor_sel[45] ) ) ;
dfcrq1 \sensor_sel_reg[44] ( .D ( N128 ) , .CP ( HFSNET_4 ) , 
    .CDN ( HFSNET_11 ) , .Q ( sensor_sel[44] ) ) ;
dfcrq1 \sensor_sel_reg[43] ( .D ( N127 ) , .CP ( HFSNET_4 ) , 
    .CDN ( HFSNET_11 ) , .Q ( sensor_sel[43] ) ) ;
dfcrq1 \sensor_sel_reg[42] ( .D ( N126 ) , .CP ( HFSNET_4 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[42] ) ) ;
dfcrq1 \sensor_sel_reg[41] ( .D ( N125 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[41] ) ) ;
dfcrq1 \sensor_sel_reg[40] ( .D ( N124 ) , .CP ( HFSNET_4 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[40] ) ) ;
dfcrq1 \sensor_sel_reg[39] ( .D ( N123 ) , .CP ( HFSNET_4 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[39] ) ) ;
dfcrq1 \sensor_sel_reg[38] ( .D ( N122 ) , .CP ( HFSNET_4 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[38] ) ) ;
dfcrq1 \sensor_sel_reg[37] ( .D ( N121 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[37] ) ) ;
dfcrq1 \sensor_sel_reg[36] ( .D ( N120 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_9 ) , .Q ( sensor_sel[36] ) ) ;
dfcrq1 \sensor_sel_reg[35] ( .D ( N119 ) , .CP ( HFSNET_4 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[35] ) ) ;
dfcrq1 \sensor_sel_reg[34] ( .D ( N118 ) , .CP ( HFSNET_4 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[34] ) ) ;
dfcrq1 \sensor_sel_reg[33] ( .D ( N117 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_10 ) , .Q ( sensor_sel[33] ) ) ;
dfcrq1 \sensor_sel_reg[32] ( .D ( N116 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_10 ) , .Q ( sensor_sel[32] ) ) ;
dfcrq1 \sensor_sel_reg[31] ( .D ( N115 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_10 ) , .Q ( sensor_sel[31] ) ) ;
dfcrq1 \sensor_sel_reg[30] ( .D ( N114 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_10 ) , .Q ( sensor_sel[30] ) ) ;
dfcrq1 \sensor_sel_reg[29] ( .D ( N113 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_10 ) , .Q ( sensor_sel[29] ) ) ;
dfcrq1 \sensor_sel_reg[28] ( .D ( N112 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_10 ) , .Q ( sensor_sel[28] ) ) ;
dfcrq1 \sensor_sel_reg[27] ( .D ( N111 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_10 ) , .Q ( sensor_sel[27] ) ) ;
dfcrq1 \sensor_sel_reg[26] ( .D ( N110 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_10 ) , .Q ( sensor_sel[26] ) ) ;
dfcrq1 \sensor_sel_reg[25] ( .D ( N109 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_10 ) , .Q ( sensor_sel[25] ) ) ;
dfcrq1 \sensor_sel_reg[24] ( .D ( N108 ) , .CP ( clk ) , .CDN ( HFSNET_10 ) , 
    .Q ( sensor_sel[24] ) ) ;
dfcrq1 \sensor_sel_reg[23] ( .D ( N107 ) , .CP ( clk ) , .CDN ( HFSNET_11 ) , 
    .Q ( sensor_sel[23] ) ) ;
dfcrq1 \sensor_sel_reg[22] ( .D ( N106 ) , .CP ( clk ) , .CDN ( HFSNET_11 ) , 
    .Q ( sensor_sel[22] ) ) ;
dfcrq1 \sensor_sel_reg[21] ( .D ( N105 ) , .CP ( HFSNET_3 ) , 
    .CDN ( HFSNET_10 ) , .Q ( sensor_sel[21] ) ) ;
dfcrq1 \sensor_sel_reg[20] ( .D ( N104 ) , .CP ( clk ) , .CDN ( HFSNET_11 ) , 
    .Q ( sensor_sel[20] ) ) ;
dfcrq1 \sensor_sel_reg[19] ( .D ( N103 ) , .CP ( clk ) , .CDN ( HFSNET_11 ) , 
    .Q ( sensor_sel[19] ) ) ;
dfcrq1 \sensor_sel_reg[18] ( .D ( N102 ) , .CP ( clk ) , .CDN ( HFSNET_11 ) , 
    .Q ( sensor_sel[18] ) ) ;
dfcrq1 \sensor_sel_reg[17] ( .D ( N101 ) , .CP ( clk ) , .CDN ( HFSNET_10 ) , 
    .Q ( sensor_sel[17] ) ) ;
dfcrq1 \sensor_sel_reg[16] ( .D ( N100 ) , .CP ( clk ) , .CDN ( HFSNET_11 ) , 
    .Q ( sensor_sel[16] ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N99 ) , .CP ( HFSNET_4 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N98 ) , .CP ( HFSNET_4 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N97 ) , .CP ( clk ) , .CDN ( HFSNET_11 ) , 
    .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N96 ) , .CP ( HFSNET_5 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N95 ) , .CP ( HFSNET_4 ) , 
    .CDN ( HFSNET_11 ) , .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N94 ) , .CP ( HFSNET_4 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N93 ) , .CP ( HFSNET_4 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N92 ) , .CP ( HFSNET_5 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N91 ) , .CP ( HFSNET_4 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[7] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n21 ) , .CP ( HFSNET_2 ) , .CDN ( HFSNET_9 ) , 
    .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[5] ( .D ( n17 ) , .CP ( HFSNET_2 ) , .CDN ( HFSNET_9 ) , 
    .Q ( cnt[5] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n23 ) , .CP ( HFSNET_2 ) , .CDN ( HFSNET_9 ) , 
    .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n20 ) , .CP ( HFSNET_2 ) , .CDN ( HFSNET_9 ) , 
    .Q ( cnt[2] ) ) ;
dfcrq1 \cnt_reg[4] ( .D ( n18 ) , .CP ( HFSNET_2 ) , .CDN ( HFSNET_9 ) , 
    .Q ( cnt[4] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n19 ) , .CP ( HFSNET_2 ) , .CDN ( HFSNET_9 ) , 
    .Q ( cnt[3] ) ) ;
aon211d1 ctmTdsLR_1_1333 ( .C1 ( HFSNET_1 ) , .C2 ( tmp_net195 ) , 
    .B ( tmp_net196 ) , .A ( HFSNET_7 ) , .ZN ( n4 ) ) ;
inv0d0 HFSINV_1322_8 ( .I ( cnt[5] ) , .ZN ( HFSNET_0 ) ) ;
buffd1 HFSBUF_256_9 ( .I ( cnt[5] ) , .Z ( HFSNET_1 ) ) ;
buffd1 HFSBUF_5082_114 ( .I ( HFSNET_8 ) , .Z ( HFSNET_7 ) ) ;
inv0d0 ctmTdsLR_2_1334 ( .I ( \add_313/carry[5] ) , .ZN ( tmp_net195 ) ) ;
nr02d0 ctmTdsLR_3_1335 ( .A1 ( tmp_net195 ) , .A2 ( HFSNET_1 ) , 
    .ZN ( tmp_net196 ) ) ;
buffd1 HFSBUF_1519_55 ( .I ( HFSNET_2 ) , .Z ( HFSNET_3 ) ) ;
nd02d0 U106 ( .A1 ( N8 ) , .A2 ( HFSNET_7 ) , .ZN ( n9 ) ) ;
nd02d0 U107 ( .A1 ( N7 ) , .A2 ( HFSNET_7 ) , .ZN ( n11 ) ) ;
nd02d0 U108 ( .A1 ( N6 ) , .A2 ( HFSNET_7 ) , .ZN ( n13 ) ) ;
nr04d0 U112 ( .A1 ( n49 ) , .A2 ( n50 ) , .A3 ( n51 ) , .A4 ( n52 ) , 
    .ZN ( n16 ) ) ;
inv0d0 U113 ( .I ( cnt[4] ) , .ZN ( n53 ) ) ;
nd02d0 U114 ( .A1 ( N9 ) , .A2 ( HFSNET_7 ) , .ZN ( n7 ) ) ;
nd12d0 U115 ( .A1 ( cnt[0] ) , .A2 ( HFSNET_7 ) , .ZN ( n15 ) ) ;
inv0d0 U116 ( .I ( cnt[3] ) , .ZN ( n52 ) ) ;
inv0d0 U117 ( .I ( cnt[2] ) , .ZN ( n51 ) ) ;
inv0d0 U118 ( .I ( cnt[0] ) , .ZN ( n49 ) ) ;
inv0d0 U119 ( .I ( cnt[1] ) , .ZN ( n50 ) ) ;
endmodule


module addr_counter_WIDTH5_MAX_COUNT31_1_DW01_ash_0_DW01_ash_6 ( A , DATA_TC , 
    SH , SH_TC , B ) ;
input  [31:0] A ;
input  DATA_TC ;
input  [4:0] SH ;
input  SH_TC ;
output [31:0] B ;

nr02d0 ctmTdsLR_1_1301 ( .A1 ( gre_a_INV_1487_0 ) , .A2 ( n47 ) , 
    .ZN ( B[16] ) ) ;
nr02d0 ctmTdsLR_1_1303 ( .A1 ( gre_a_INV_1487_0 ) , .A2 ( n46 ) , 
    .ZN ( B[17] ) ) ;
inv0d0 gre_a_INV_625_inst_1652 ( .I ( gre_a_INV_1487_0 ) , 
    .ZN ( gre_a_INV_625_0 ) ) ;
inv0d0 gre_a_INV_488_inst_1653 ( .I ( gre_a_INV_1487_0 ) , 
    .ZN ( gre_a_INV_488_0 ) ) ;
inv0d0 gre_a_INV_466_inst_1654 ( .I ( gre_a_INV_1487_0 ) , 
    .ZN ( gre_a_INV_466_0 ) ) ;
inv0d0 gre_a_INV_568_inst_1655 ( .I ( gre_a_INV_1487_0 ) , 
    .ZN ( gre_a_INV_568_0 ) ) ;
inv0d0 gre_a_INV_874_inst_1656 ( .I ( gre_a_INV_1245_0 ) , 
    .ZN ( gre_a_INV_874_0 ) ) ;
inv0d0 gre_a_INV_1245_inst_1657 ( .I ( gre_a_INV_1487_0 ) , 
    .ZN ( gre_a_INV_1245_0 ) ) ;
inv0d0 gre_a_INV_1487_inst_1658 ( .I ( SH[4] ) , .ZN ( gre_a_INV_1487_0 ) ) ;
an02d0 U17 ( .A1 ( gre_a_INV_1245_0 ) , .A2 ( n19 ) , .Z ( B[24] ) ) ;
an02d0 U18 ( .A1 ( gre_a_INV_1245_0 ) , .A2 ( n20 ) , .Z ( B[25] ) ) ;
an02d0 U19 ( .A1 ( gre_a_INV_1245_0 ) , .A2 ( n21 ) , .Z ( B[26] ) ) ;
an02d0 U20 ( .A1 ( gre_a_INV_1245_0 ) , .A2 ( n22 ) , .Z ( B[27] ) ) ;
an02d0 U21 ( .A1 ( gre_a_INV_1245_0 ) , .A2 ( n23 ) , .Z ( B[28] ) ) ;
an02d0 U22 ( .A1 ( gre_a_INV_1245_0 ) , .A2 ( n24 ) , .Z ( B[29] ) ) ;
an02d0 U23 ( .A1 ( gre_a_INV_1245_0 ) , .A2 ( n25 ) , .Z ( B[30] ) ) ;
an02d0 U24 ( .A1 ( gre_a_INV_1245_0 ) , .A2 ( n26 ) , .Z ( B[31] ) ) ;
inv0d0 U25 ( .I ( SH[3] ) , .ZN ( n39 ) ) ;
inv0d0 U26 ( .I ( SH[2] ) , .ZN ( n38 ) ) ;
an02d0 U27 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][0] ) , .Z ( n17 ) ) ;
an02d0 U28 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][1] ) , .Z ( n18 ) ) ;
inv0d0 U29 ( .I ( SH[0] ) , .ZN ( n37 ) ) ;
an02d0 U30 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][0] ) , .Z ( n19 ) ) ;
an02d0 U31 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][1] ) , .Z ( n20 ) ) ;
an02d0 U32 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][2] ) , .Z ( n21 ) ) ;
an02d0 U33 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][3] ) , .Z ( n22 ) ) ;
an02d0 U34 ( .A1 ( SH[3] ) , .A2 ( n17 ) , .Z ( n23 ) ) ;
an02d0 U35 ( .A1 ( SH[3] ) , .A2 ( n18 ) , .Z ( n24 ) ) ;
an02d0 U36 ( .A1 ( SH[3] ) , .A2 ( n29 ) , .Z ( n25 ) ) ;
an02d0 U37 ( .A1 ( SH[3] ) , .A2 ( n30 ) , .Z ( n26 ) ) ;
an02d0 U38 ( .A1 ( SH[1] ) , .A2 ( SH[0] ) , .Z ( n27 ) ) ;
an02d0 U39 ( .A1 ( SH[1] ) , .A2 ( n37 ) , .Z ( n28 ) ) ;
an02d0 U40 ( .A1 ( SH[2] ) , .A2 ( n28 ) , .Z ( n29 ) ) ;
an02d0 U41 ( .A1 ( SH[2] ) , .A2 ( n27 ) , .Z ( n30 ) ) ;
an02d0 U42 ( .A1 ( n20 ) , .A2 ( gre_a_INV_1487_0 ) , .Z ( B[9] ) ) ;
an02d0 U43 ( .A1 ( n19 ) , .A2 ( gre_a_INV_1487_0 ) , .Z ( B[8] ) ) ;
nr02d0 U44 ( .A1 ( SH[4] ) , .A2 ( n40 ) , .ZN ( B[7] ) ) ;
nr02d0 U45 ( .A1 ( SH[4] ) , .A2 ( n41 ) , .ZN ( B[6] ) ) ;
nr02d0 U46 ( .A1 ( gre_a_INV_1245_0 ) , .A2 ( n42 ) , .ZN ( B[5] ) ) ;
nr02d0 U47 ( .A1 ( gre_a_INV_466_0 ) , .A2 ( n43 ) , .ZN ( B[4] ) ) ;
nr02d0 U48 ( .A1 ( gre_a_INV_625_0 ) , .A2 ( n44 ) , .ZN ( B[3] ) ) ;
nr02d0 U49 ( .A1 ( gre_a_INV_488_0 ) , .A2 ( n45 ) , .ZN ( B[2] ) ) ;
nr02d0 U50 ( .A1 ( gre_a_INV_568_0 ) , .A2 ( n46 ) , .ZN ( B[1] ) ) ;
an02d0 U51 ( .A1 ( n26 ) , .A2 ( gre_a_INV_1487_0 ) , .Z ( B[15] ) ) ;
an02d0 U52 ( .A1 ( n25 ) , .A2 ( gre_a_INV_1487_0 ) , .Z ( B[14] ) ) ;
an02d0 U53 ( .A1 ( n24 ) , .A2 ( gre_a_INV_1487_0 ) , .Z ( B[13] ) ) ;
an02d0 U54 ( .A1 ( n23 ) , .A2 ( gre_a_INV_1487_0 ) , .Z ( B[12] ) ) ;
an02d0 U55 ( .A1 ( n22 ) , .A2 ( gre_a_INV_1487_0 ) , .Z ( B[11] ) ) ;
an02d0 U56 ( .A1 ( n21 ) , .A2 ( gre_a_INV_1487_0 ) , .Z ( B[10] ) ) ;
nr02d0 U57 ( .A1 ( gre_a_INV_1245_0 ) , .A2 ( n47 ) , .ZN ( B[0] ) ) ;
nd02d0 U58 ( .A1 ( n30 ) , .A2 ( n39 ) , .ZN ( n40 ) ) ;
nd02d0 U59 ( .A1 ( n29 ) , .A2 ( n39 ) , .ZN ( n41 ) ) ;
nd02d0 U60 ( .A1 ( n18 ) , .A2 ( n39 ) , .ZN ( n42 ) ) ;
nd02d0 U61 ( .A1 ( n17 ) , .A2 ( n39 ) , .ZN ( n43 ) ) ;
nd02d0 U62 ( .A1 ( \ML_int[3][3] ) , .A2 ( n39 ) , .ZN ( n44 ) ) ;
nd02d0 U63 ( .A1 ( \ML_int[3][2] ) , .A2 ( n39 ) , .ZN ( n45 ) ) ;
nd02d0 U64 ( .A1 ( \ML_int[3][1] ) , .A2 ( n39 ) , .ZN ( n46 ) ) ;
nd02d0 U65 ( .A1 ( \ML_int[3][0] ) , .A2 ( n39 ) , .ZN ( n47 ) ) ;
an02d0 U66 ( .A1 ( n27 ) , .A2 ( n38 ) , .Z ( \ML_int[3][3] ) ) ;
an02d0 U67 ( .A1 ( n28 ) , .A2 ( n38 ) , .Z ( \ML_int[3][2] ) ) ;
an02d0 U68 ( .A1 ( \ML_int[2][1] ) , .A2 ( n38 ) , .Z ( \ML_int[3][1] ) ) ;
an02d0 U69 ( .A1 ( \ML_int[2][0] ) , .A2 ( n38 ) , .Z ( \ML_int[3][0] ) ) ;
nr02d0 U70 ( .A1 ( n37 ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][1] ) ) ;
nr02d0 U71 ( .A1 ( SH[0] ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][0] ) ) ;
nr02d0 ctmTdsLR_1_1305 ( .A1 ( gre_a_INV_1487_0 ) , .A2 ( n45 ) , 
    .ZN ( B[18] ) ) ;
nr02d0 ctmTdsLR_1_1307 ( .A1 ( gre_a_INV_1487_0 ) , .A2 ( n44 ) , 
    .ZN ( B[19] ) ) ;
nr02d0 ctmTdsLR_1_1309 ( .A1 ( gre_a_INV_1487_0 ) , .A2 ( n43 ) , 
    .ZN ( B[20] ) ) ;
nr02d0 ctmTdsLR_1_1311 ( .A1 ( gre_a_INV_1487_0 ) , .A2 ( n42 ) , 
    .ZN ( B[21] ) ) ;
nr02d0 ctmTdsLR_1_1313 ( .A1 ( gre_a_INV_1487_0 ) , .A2 ( n41 ) , 
    .ZN ( B[22] ) ) ;
nr02d0 ctmTdsLR_1_1315 ( .A1 ( gre_a_INV_874_0 ) , .A2 ( n40 ) , 
    .ZN ( B[23] ) ) ;
endmodule


module addr_counter_WIDTH5_MAX_COUNT31_1 ( clk , rst , en , sensor_sel , 
    HFSNET_0 , HFSNET_1 , HFSNET_3 ) ;
input  clk ;
input  rst ;
input  en ;
output [31:0] sensor_sel ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_3 ;

wire [4:0] cnt ;

oan211d1 U3 ( .C1 ( HFSNET_2 ) , .C2 ( gre_a_INV_14_0 ) , .B ( n47 ) , 
    .A ( n46 ) , .ZN ( n40 ) ) ;
oan211d1 U7 ( .C1 ( HFSNET_2 ) , .C2 ( n35 ) , .B ( n45 ) , .A ( n46 ) , 
    .ZN ( n39 ) ) ;
oan211d1 U10 ( .C1 ( HFSNET_2 ) , .C2 ( n34 ) , .B ( n44 ) , .A ( n46 ) , 
    .ZN ( n38 ) ) ;
oan211d1 U12 ( .C1 ( HFSNET_2 ) , .C2 ( n33 ) , .B ( n43 ) , .A ( n46 ) , 
    .ZN ( n37 ) ) ;
oan211d1 U15 ( .C1 ( HFSNET_2 ) , .C2 ( n32 ) , .B ( n42 ) , .A ( n46 ) , 
    .ZN ( n36 ) ) ;
an04d0 U16 ( .A1 ( cnt[4] ) , .A2 ( cnt[3] ) , .A3 ( HFSNET_2 ) , 
    .A4 ( n41 ) , .Z ( n46 ) ) ;
an02d0 U22 ( .A1 ( N49 ) , .A2 ( HFSNET_2 ) , .Z ( N81 ) ) ;
an02d0 U23 ( .A1 ( N48 ) , .A2 ( en ) , .Z ( N80 ) ) ;
an02d0 U24 ( .A1 ( N47 ) , .A2 ( HFSNET_2 ) , .Z ( N79 ) ) ;
an02d0 U25 ( .A1 ( N46 ) , .A2 ( en ) , .Z ( N78 ) ) ;
an02d0 U26 ( .A1 ( N45 ) , .A2 ( HFSNET_2 ) , .Z ( N77 ) ) ;
an02d0 U27 ( .A1 ( N44 ) , .A2 ( HFSNET_2 ) , .Z ( N76 ) ) ;
an02d0 U28 ( .A1 ( N43 ) , .A2 ( HFSNET_2 ) , .Z ( N75 ) ) ;
an02d0 U29 ( .A1 ( N42 ) , .A2 ( HFSNET_2 ) , .Z ( N74 ) ) ;
an02d0 U30 ( .A1 ( N41 ) , .A2 ( HFSNET_2 ) , .Z ( N73 ) ) ;
an02d0 U31 ( .A1 ( N40 ) , .A2 ( HFSNET_2 ) , .Z ( N72 ) ) ;
an02d0 U32 ( .A1 ( N39 ) , .A2 ( HFSNET_2 ) , .Z ( N71 ) ) ;
an02d0 U33 ( .A1 ( N38 ) , .A2 ( en ) , .Z ( N70 ) ) ;
an02d0 U34 ( .A1 ( N37 ) , .A2 ( HFSNET_2 ) , .Z ( N69 ) ) ;
an02d0 U35 ( .A1 ( N36 ) , .A2 ( en ) , .Z ( N68 ) ) ;
an02d0 U36 ( .A1 ( N35 ) , .A2 ( HFSNET_2 ) , .Z ( N67 ) ) ;
an02d0 U37 ( .A1 ( N34 ) , .A2 ( en ) , .Z ( N66 ) ) ;
an02d0 U38 ( .A1 ( N33 ) , .A2 ( HFSNET_2 ) , .Z ( N65 ) ) ;
an02d0 U39 ( .A1 ( N32 ) , .A2 ( en ) , .Z ( N64 ) ) ;
an02d0 U40 ( .A1 ( N31 ) , .A2 ( HFSNET_2 ) , .Z ( N63 ) ) ;
an02d0 U41 ( .A1 ( N30 ) , .A2 ( en ) , .Z ( N62 ) ) ;
an02d0 U42 ( .A1 ( N29 ) , .A2 ( HFSNET_2 ) , .Z ( N61 ) ) ;
an02d0 U43 ( .A1 ( N28 ) , .A2 ( en ) , .Z ( N60 ) ) ;
an02d0 U44 ( .A1 ( N27 ) , .A2 ( HFSNET_2 ) , .Z ( N59 ) ) ;
an02d0 U45 ( .A1 ( N26 ) , .A2 ( en ) , .Z ( N58 ) ) ;
an02d0 U46 ( .A1 ( N25 ) , .A2 ( en ) , .Z ( N57 ) ) ;
an02d0 U47 ( .A1 ( N24 ) , .A2 ( en ) , .Z ( N56 ) ) ;
an02d0 U48 ( .A1 ( N23 ) , .A2 ( en ) , .Z ( N55 ) ) ;
an02d0 U49 ( .A1 ( N22 ) , .A2 ( en ) , .Z ( N54 ) ) ;
an02d0 U50 ( .A1 ( N21 ) , .A2 ( HFSNET_2 ) , .Z ( N53 ) ) ;
an02d0 U51 ( .A1 ( N20 ) , .A2 ( en ) , .Z ( N52 ) ) ;
an02d0 U52 ( .A1 ( N19 ) , .A2 ( en ) , .Z ( N51 ) ) ;
an02d0 U53 ( .A1 ( N18 ) , .A2 ( en ) , .Z ( N50 ) ) ;
addr_counter_WIDTH5_MAX_COUNT31_1_DW01_ash_0_DW01_ash_6 sll_320 (
    .A ( { 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b1 } ) ,
    .DATA_TC ( 1'b0 ) , .SH ( cnt ) , .SH_TC ( 1'b0 ) ,
    .B ( { N49 , N48 , N47 , N46 , N45 , N44 , N43 , N42 , N41 , N40 , N39 , 
        N38 , N37 , N36 , N35 , N34 , N33 , N32 , N31 , N30 , N29 , N28 , 
        N27 , N26 , N25 , N24 , N23 , N22 , N21 , N20 , N19 , N18 } ) ) ;
ah01d1 \add_313/U1_1_1 ( .A ( cnt[1] ) , .B ( cnt[0] ) , 
    .CO ( \add_313/carry[2] ) , .S ( N6 ) ) ;
ah01d1 \add_313/U1_1_2 ( .A ( cnt[2] ) , .B ( \add_313/carry[2] ) , 
    .CO ( \add_313/carry[3] ) , .S ( N7 ) ) ;
ah01d1 \add_313/U1_1_3 ( .A ( cnt[3] ) , .B ( \add_313/carry[3] ) , 
    .CO ( \add_313/carry[4] ) , .S ( N8 ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N50 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[0] ) ) ;
dfcrq1 \sensor_sel_reg[31] ( .D ( N81 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[31] ) ) ;
dfcrq1 \sensor_sel_reg[30] ( .D ( N80 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[30] ) ) ;
dfcrq1 \sensor_sel_reg[29] ( .D ( N79 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[29] ) ) ;
dfcrq1 \sensor_sel_reg[28] ( .D ( N78 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[28] ) ) ;
dfcrq1 \sensor_sel_reg[27] ( .D ( N77 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[27] ) ) ;
dfcrq1 \sensor_sel_reg[26] ( .D ( N76 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[26] ) ) ;
dfcrq1 \sensor_sel_reg[25] ( .D ( N75 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[25] ) ) ;
dfcrq1 \sensor_sel_reg[24] ( .D ( N74 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[24] ) ) ;
dfcrq1 \sensor_sel_reg[23] ( .D ( N73 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[23] ) ) ;
dfcrq1 \sensor_sel_reg[22] ( .D ( N72 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[22] ) ) ;
dfcrq1 \sensor_sel_reg[21] ( .D ( N71 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[21] ) ) ;
dfcrq1 \sensor_sel_reg[20] ( .D ( N70 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[20] ) ) ;
dfcrq1 \sensor_sel_reg[19] ( .D ( N69 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[19] ) ) ;
dfcrq1 \sensor_sel_reg[18] ( .D ( N68 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[18] ) ) ;
dfcrq1 \sensor_sel_reg[17] ( .D ( N67 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[17] ) ) ;
dfcrq1 \sensor_sel_reg[16] ( .D ( N66 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[16] ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N65 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N64 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N63 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N62 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N61 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N60 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N59 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N58 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N57 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N56 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N55 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N54 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N53 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N52 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N51 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[1] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n37 ) , .CP ( HFSNET_0 ) , .CDN ( HFSNET_3 ) , 
    .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[4] ( .D ( n40 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( cnt[4] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n36 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n38 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( cnt[2] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n39 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( cnt[3] ) ) ;
aon211d1 ctmTdsLR_1_1186 ( .C1 ( cnt[4] ) , .C2 ( tmp_net121 ) , 
    .B ( tmp_net122 ) , .A ( HFSNET_2 ) , .ZN ( n47 ) ) ;
buffd1 HFSBUF_517_134 ( .I ( HFSNET_1 ) , .Z ( HFSNET_2 ) ) ;
inv0d0 ctmTdsLR_2_1187 ( .I ( \add_313/carry[4] ) , .ZN ( tmp_net121 ) ) ;
nr02d0 ctmTdsLR_3_1188 ( .A1 ( tmp_net121 ) , .A2 ( cnt[4] ) , 
    .ZN ( tmp_net122 ) ) ;
inv0d0 gre_a_INV_14_inst_1651 ( .I ( cnt[4] ) , .ZN ( gre_a_INV_14_0 ) ) ;
nd02d0 U59 ( .A1 ( N7 ) , .A2 ( HFSNET_2 ) , .ZN ( n44 ) ) ;
nd02d0 U60 ( .A1 ( N6 ) , .A2 ( HFSNET_2 ) , .ZN ( n43 ) ) ;
nr03d0 U63 ( .A1 ( n34 ) , .A2 ( n32 ) , .A3 ( n33 ) , .ZN ( n41 ) ) ;
nd02d0 U64 ( .A1 ( N8 ) , .A2 ( HFSNET_2 ) , .ZN ( n45 ) ) ;
inv0d0 U65 ( .I ( cnt[3] ) , .ZN ( n35 ) ) ;
nd12d0 U66 ( .A1 ( cnt[0] ) , .A2 ( HFSNET_2 ) , .ZN ( n42 ) ) ;
inv0d0 U67 ( .I ( cnt[2] ) , .ZN ( n34 ) ) ;
inv0d0 U68 ( .I ( cnt[0] ) , .ZN ( n32 ) ) ;
inv0d0 U69 ( .I ( cnt[1] ) , .ZN ( n33 ) ) ;
endmodule


module addr_counter_WIDTH5_MAX_COUNT31_2_DW01_ash_0_DW01_ash_7 ( A , DATA_TC , 
    SH , SH_TC , B ) ;
input  [31:0] A ;
input  DATA_TC ;
input  [4:0] SH ;
input  SH_TC ;
output [31:0] B ;

nr02d0 ctmTdsLR_1_1285 ( .A1 ( gre_a_INV_1684_0 ) , .A2 ( n47 ) , 
    .ZN ( B[16] ) ) ;
nr02d0 ctmTdsLR_1_1287 ( .A1 ( gre_a_INV_1684_0 ) , .A2 ( n46 ) , 
    .ZN ( B[17] ) ) ;
inv0d0 gre_a_INV_751_inst_1644 ( .I ( gre_a_INV_1684_0 ) , 
    .ZN ( gre_a_INV_751_0 ) ) ;
inv0d0 gre_a_INV_760_inst_1645 ( .I ( gre_a_INV_1684_0 ) , 
    .ZN ( gre_a_INV_760_0 ) ) ;
inv0d0 gre_a_INV_983_inst_1646 ( .I ( gre_a_INV_1684_0 ) , 
    .ZN ( gre_a_INV_983_0 ) ) ;
inv0d0 gre_a_INV_956_inst_1647 ( .I ( gre_a_INV_1684_0 ) , 
    .ZN ( gre_a_INV_956_0 ) ) ;
inv0d0 gre_a_INV_276_inst_1648 ( .I ( gre_a_INV_684_0 ) , 
    .ZN ( gre_a_INV_276_0 ) ) ;
inv0d0 gre_a_INV_684_inst_1649 ( .I ( gre_a_INV_1684_0 ) , 
    .ZN ( gre_a_INV_684_0 ) ) ;
inv0d0 gre_a_INV_1684_inst_1650 ( .I ( SH[4] ) , .ZN ( gre_a_INV_1684_0 ) ) ;
an02d0 U17 ( .A1 ( gre_a_INV_684_0 ) , .A2 ( n19 ) , .Z ( B[24] ) ) ;
an02d0 U18 ( .A1 ( gre_a_INV_684_0 ) , .A2 ( n20 ) , .Z ( B[25] ) ) ;
an02d0 U19 ( .A1 ( gre_a_INV_684_0 ) , .A2 ( n21 ) , .Z ( B[26] ) ) ;
an02d0 U20 ( .A1 ( gre_a_INV_684_0 ) , .A2 ( n22 ) , .Z ( B[27] ) ) ;
an02d0 U21 ( .A1 ( gre_a_INV_684_0 ) , .A2 ( n23 ) , .Z ( B[28] ) ) ;
an02d0 U22 ( .A1 ( gre_a_INV_684_0 ) , .A2 ( n24 ) , .Z ( B[29] ) ) ;
an02d0 U23 ( .A1 ( gre_a_INV_684_0 ) , .A2 ( n25 ) , .Z ( B[30] ) ) ;
an02d0 U24 ( .A1 ( gre_a_INV_684_0 ) , .A2 ( n26 ) , .Z ( B[31] ) ) ;
inv0d0 U25 ( .I ( SH[3] ) , .ZN ( n39 ) ) ;
inv0d0 U26 ( .I ( SH[2] ) , .ZN ( n38 ) ) ;
an02d0 U27 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][0] ) , .Z ( n17 ) ) ;
an02d0 U28 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][1] ) , .Z ( n18 ) ) ;
inv0d0 U29 ( .I ( SH[0] ) , .ZN ( n37 ) ) ;
an02d0 U30 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][0] ) , .Z ( n19 ) ) ;
an02d0 U31 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][1] ) , .Z ( n20 ) ) ;
an02d0 U32 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][2] ) , .Z ( n21 ) ) ;
an02d0 U33 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][3] ) , .Z ( n22 ) ) ;
an02d0 U34 ( .A1 ( SH[3] ) , .A2 ( n17 ) , .Z ( n23 ) ) ;
an02d0 U35 ( .A1 ( SH[3] ) , .A2 ( n18 ) , .Z ( n24 ) ) ;
an02d0 U36 ( .A1 ( SH[3] ) , .A2 ( n29 ) , .Z ( n25 ) ) ;
an02d0 U37 ( .A1 ( SH[3] ) , .A2 ( n30 ) , .Z ( n26 ) ) ;
an02d0 U38 ( .A1 ( SH[1] ) , .A2 ( SH[0] ) , .Z ( n27 ) ) ;
an02d0 U39 ( .A1 ( SH[1] ) , .A2 ( n37 ) , .Z ( n28 ) ) ;
an02d0 U40 ( .A1 ( SH[2] ) , .A2 ( n28 ) , .Z ( n29 ) ) ;
an02d0 U41 ( .A1 ( SH[2] ) , .A2 ( n27 ) , .Z ( n30 ) ) ;
an02d0 U42 ( .A1 ( n20 ) , .A2 ( gre_a_INV_1684_0 ) , .Z ( B[9] ) ) ;
an02d0 U43 ( .A1 ( n19 ) , .A2 ( gre_a_INV_1684_0 ) , .Z ( B[8] ) ) ;
nr02d0 U44 ( .A1 ( SH[4] ) , .A2 ( n40 ) , .ZN ( B[7] ) ) ;
nr02d0 U45 ( .A1 ( SH[4] ) , .A2 ( n41 ) , .ZN ( B[6] ) ) ;
nr02d0 U46 ( .A1 ( gre_a_INV_684_0 ) , .A2 ( n42 ) , .ZN ( B[5] ) ) ;
nr02d0 U47 ( .A1 ( gre_a_INV_983_0 ) , .A2 ( n43 ) , .ZN ( B[4] ) ) ;
nr02d0 U48 ( .A1 ( gre_a_INV_760_0 ) , .A2 ( n44 ) , .ZN ( B[3] ) ) ;
nr02d0 U49 ( .A1 ( gre_a_INV_956_0 ) , .A2 ( n45 ) , .ZN ( B[2] ) ) ;
nr02d0 U50 ( .A1 ( gre_a_INV_751_0 ) , .A2 ( n46 ) , .ZN ( B[1] ) ) ;
an02d0 U51 ( .A1 ( n26 ) , .A2 ( gre_a_INV_1684_0 ) , .Z ( B[15] ) ) ;
an02d0 U52 ( .A1 ( n25 ) , .A2 ( gre_a_INV_1684_0 ) , .Z ( B[14] ) ) ;
an02d0 U53 ( .A1 ( n24 ) , .A2 ( gre_a_INV_1684_0 ) , .Z ( B[13] ) ) ;
an02d0 U54 ( .A1 ( n23 ) , .A2 ( gre_a_INV_1684_0 ) , .Z ( B[12] ) ) ;
an02d0 U55 ( .A1 ( n22 ) , .A2 ( gre_a_INV_1684_0 ) , .Z ( B[11] ) ) ;
an02d0 U56 ( .A1 ( n21 ) , .A2 ( gre_a_INV_1684_0 ) , .Z ( B[10] ) ) ;
nr02d0 U57 ( .A1 ( gre_a_INV_684_0 ) , .A2 ( n47 ) , .ZN ( B[0] ) ) ;
nd02d0 U58 ( .A1 ( n30 ) , .A2 ( n39 ) , .ZN ( n40 ) ) ;
nd02d0 U59 ( .A1 ( n29 ) , .A2 ( n39 ) , .ZN ( n41 ) ) ;
nd02d0 U60 ( .A1 ( n18 ) , .A2 ( n39 ) , .ZN ( n42 ) ) ;
nd02d0 U61 ( .A1 ( n17 ) , .A2 ( n39 ) , .ZN ( n43 ) ) ;
nd02d0 U62 ( .A1 ( \ML_int[3][3] ) , .A2 ( n39 ) , .ZN ( n44 ) ) ;
nd02d0 U63 ( .A1 ( \ML_int[3][2] ) , .A2 ( n39 ) , .ZN ( n45 ) ) ;
nd02d0 U64 ( .A1 ( \ML_int[3][1] ) , .A2 ( n39 ) , .ZN ( n46 ) ) ;
nd02d0 U65 ( .A1 ( \ML_int[3][0] ) , .A2 ( n39 ) , .ZN ( n47 ) ) ;
an02d0 U66 ( .A1 ( n27 ) , .A2 ( n38 ) , .Z ( \ML_int[3][3] ) ) ;
an02d0 U67 ( .A1 ( n28 ) , .A2 ( n38 ) , .Z ( \ML_int[3][2] ) ) ;
an02d0 U68 ( .A1 ( \ML_int[2][1] ) , .A2 ( n38 ) , .Z ( \ML_int[3][1] ) ) ;
an02d0 U69 ( .A1 ( \ML_int[2][0] ) , .A2 ( n38 ) , .Z ( \ML_int[3][0] ) ) ;
nr02d0 U70 ( .A1 ( n37 ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][1] ) ) ;
nr02d0 U71 ( .A1 ( SH[0] ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][0] ) ) ;
nr02d0 ctmTdsLR_1_1289 ( .A1 ( gre_a_INV_1684_0 ) , .A2 ( n45 ) , 
    .ZN ( B[18] ) ) ;
nr02d0 ctmTdsLR_1_1291 ( .A1 ( gre_a_INV_1684_0 ) , .A2 ( n44 ) , 
    .ZN ( B[19] ) ) ;
nr02d0 ctmTdsLR_1_1293 ( .A1 ( gre_a_INV_1684_0 ) , .A2 ( n43 ) , 
    .ZN ( B[20] ) ) ;
nr02d0 ctmTdsLR_1_1295 ( .A1 ( gre_a_INV_1684_0 ) , .A2 ( n42 ) , 
    .ZN ( B[21] ) ) ;
nr02d0 ctmTdsLR_1_1297 ( .A1 ( gre_a_INV_1684_0 ) , .A2 ( n41 ) , 
    .ZN ( B[22] ) ) ;
nr02d0 ctmTdsLR_1_1299 ( .A1 ( gre_a_INV_276_0 ) , .A2 ( n40 ) , 
    .ZN ( B[23] ) ) ;
endmodule


module addr_counter_WIDTH5_MAX_COUNT31_2 ( clk , rst , en , sensor_sel , 
    HFSNET_0 , HFSNET_2 , HFSNET_4 , HFSNET_5 , HFSNET_6 ) ;
input  clk ;
input  rst ;
input  en ;
output [31:0] sensor_sel ;
input  HFSNET_0 ;
input  HFSNET_2 ;
input  HFSNET_4 ;
input  HFSNET_5 ;
input  HFSNET_6 ;

wire [4:0] cnt ;

oan211d1 U3 ( .C1 ( HFSNET_3 ) , .C2 ( gre_a_INV_14_0 ) , .B ( n47 ) , 
    .A ( n46 ) , .ZN ( n40 ) ) ;
oan211d1 U7 ( .C1 ( HFSNET_3 ) , .C2 ( n35 ) , .B ( n45 ) , .A ( n46 ) , 
    .ZN ( n39 ) ) ;
oan211d1 U10 ( .C1 ( HFSNET_3 ) , .C2 ( n34 ) , .B ( n44 ) , .A ( n46 ) , 
    .ZN ( n38 ) ) ;
oan211d1 U12 ( .C1 ( HFSNET_3 ) , .C2 ( n33 ) , .B ( n43 ) , .A ( n46 ) , 
    .ZN ( n37 ) ) ;
oan211d1 U15 ( .C1 ( HFSNET_3 ) , .C2 ( n32 ) , .B ( n42 ) , .A ( n46 ) , 
    .ZN ( n36 ) ) ;
an04d0 U16 ( .A1 ( cnt[4] ) , .A2 ( cnt[3] ) , .A3 ( HFSNET_3 ) , 
    .A4 ( n41 ) , .Z ( n46 ) ) ;
an02d0 U22 ( .A1 ( N49 ) , .A2 ( HFSNET_3 ) , .Z ( N81 ) ) ;
an02d0 U23 ( .A1 ( N48 ) , .A2 ( en ) , .Z ( N80 ) ) ;
an02d0 U24 ( .A1 ( N47 ) , .A2 ( HFSNET_3 ) , .Z ( N79 ) ) ;
an02d0 U25 ( .A1 ( N46 ) , .A2 ( en ) , .Z ( N78 ) ) ;
an02d0 U26 ( .A1 ( N45 ) , .A2 ( HFSNET_3 ) , .Z ( N77 ) ) ;
an02d0 U27 ( .A1 ( N44 ) , .A2 ( HFSNET_3 ) , .Z ( N76 ) ) ;
an02d0 U28 ( .A1 ( N43 ) , .A2 ( HFSNET_3 ) , .Z ( N75 ) ) ;
an02d0 U29 ( .A1 ( N42 ) , .A2 ( en ) , .Z ( N74 ) ) ;
an02d0 U30 ( .A1 ( N41 ) , .A2 ( HFSNET_3 ) , .Z ( N73 ) ) ;
an02d0 U31 ( .A1 ( N40 ) , .A2 ( en ) , .Z ( N72 ) ) ;
an02d0 U32 ( .A1 ( N39 ) , .A2 ( HFSNET_3 ) , .Z ( N71 ) ) ;
an02d0 U33 ( .A1 ( N38 ) , .A2 ( en ) , .Z ( N70 ) ) ;
an02d0 U34 ( .A1 ( N37 ) , .A2 ( HFSNET_3 ) , .Z ( N69 ) ) ;
an02d0 U35 ( .A1 ( N36 ) , .A2 ( en ) , .Z ( N68 ) ) ;
an02d0 U36 ( .A1 ( N35 ) , .A2 ( HFSNET_3 ) , .Z ( N67 ) ) ;
an02d0 U37 ( .A1 ( N34 ) , .A2 ( en ) , .Z ( N66 ) ) ;
an02d0 U38 ( .A1 ( N33 ) , .A2 ( HFSNET_3 ) , .Z ( N65 ) ) ;
an02d0 U39 ( .A1 ( N32 ) , .A2 ( en ) , .Z ( N64 ) ) ;
an02d0 U40 ( .A1 ( N31 ) , .A2 ( HFSNET_3 ) , .Z ( N63 ) ) ;
an02d0 U41 ( .A1 ( N30 ) , .A2 ( en ) , .Z ( N62 ) ) ;
an02d0 U42 ( .A1 ( N29 ) , .A2 ( HFSNET_3 ) , .Z ( N61 ) ) ;
an02d0 U43 ( .A1 ( N28 ) , .A2 ( en ) , .Z ( N60 ) ) ;
an02d0 U44 ( .A1 ( N27 ) , .A2 ( HFSNET_3 ) , .Z ( N59 ) ) ;
an02d0 U45 ( .A1 ( N26 ) , .A2 ( en ) , .Z ( N58 ) ) ;
an02d0 U46 ( .A1 ( N25 ) , .A2 ( HFSNET_3 ) , .Z ( N57 ) ) ;
an02d0 U47 ( .A1 ( N24 ) , .A2 ( HFSNET_3 ) , .Z ( N56 ) ) ;
an02d0 U48 ( .A1 ( N23 ) , .A2 ( HFSNET_3 ) , .Z ( N55 ) ) ;
an02d0 U49 ( .A1 ( N22 ) , .A2 ( en ) , .Z ( N54 ) ) ;
an02d0 U50 ( .A1 ( N21 ) , .A2 ( HFSNET_3 ) , .Z ( N53 ) ) ;
an02d0 U51 ( .A1 ( N20 ) , .A2 ( en ) , .Z ( N52 ) ) ;
an02d0 U52 ( .A1 ( N19 ) , .A2 ( HFSNET_3 ) , .Z ( N51 ) ) ;
an02d0 U53 ( .A1 ( N18 ) , .A2 ( en ) , .Z ( N50 ) ) ;
addr_counter_WIDTH5_MAX_COUNT31_2_DW01_ash_0_DW01_ash_7 sll_320 (
    .A ( { 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b1 } ) ,
    .DATA_TC ( 1'b0 ) , .SH ( cnt ) , .SH_TC ( 1'b0 ) ,
    .B ( { N49 , N48 , N47 , N46 , N45 , N44 , N43 , N42 , N41 , N40 , N39 , 
        N38 , N37 , N36 , N35 , N34 , N33 , N32 , N31 , N30 , N29 , N28 , 
        N27 , N26 , N25 , N24 , N23 , N22 , N21 , N20 , N19 , N18 } ) ) ;
ah01d1 \add_313/U1_1_1 ( .A ( cnt[1] ) , .B ( cnt[0] ) , 
    .CO ( \add_313/carry[2] ) , .S ( N6 ) ) ;
ah01d1 \add_313/U1_1_2 ( .A ( cnt[2] ) , .B ( \add_313/carry[2] ) , 
    .CO ( \add_313/carry[3] ) , .S ( N7 ) ) ;
ah01d1 \add_313/U1_1_3 ( .A ( cnt[3] ) , .B ( \add_313/carry[3] ) , 
    .CO ( \add_313/carry[4] ) , .S ( N8 ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N50 ) , .CP ( clk ) , .CDN ( HFSNET_5 ) , 
    .Q ( sensor_sel[0] ) ) ;
dfcrq1 \sensor_sel_reg[31] ( .D ( N81 ) , .CP ( HFSNET_1 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[31] ) ) ;
dfcrq1 \sensor_sel_reg[30] ( .D ( N80 ) , .CP ( HFSNET_1 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[30] ) ) ;
dfcrq1 \sensor_sel_reg[29] ( .D ( N79 ) , .CP ( HFSNET_1 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[29] ) ) ;
dfcrq1 \sensor_sel_reg[28] ( .D ( N78 ) , .CP ( HFSNET_1 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[28] ) ) ;
dfcrq1 \sensor_sel_reg[27] ( .D ( N77 ) , .CP ( HFSNET_1 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[27] ) ) ;
dfcrq1 \sensor_sel_reg[26] ( .D ( N76 ) , .CP ( HFSNET_1 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[26] ) ) ;
dfcrq1 \sensor_sel_reg[25] ( .D ( N75 ) , .CP ( HFSNET_1 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[25] ) ) ;
dfcrq1 \sensor_sel_reg[24] ( .D ( N74 ) , .CP ( HFSNET_1 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[24] ) ) ;
dfcrq1 \sensor_sel_reg[23] ( .D ( N73 ) , .CP ( HFSNET_1 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[23] ) ) ;
dfcrq1 \sensor_sel_reg[22] ( .D ( N72 ) , .CP ( HFSNET_1 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[22] ) ) ;
dfcrq1 \sensor_sel_reg[21] ( .D ( N71 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_4 ) , .Q ( sensor_sel[21] ) ) ;
dfcrq1 \sensor_sel_reg[20] ( .D ( N70 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[20] ) ) ;
dfcrq1 \sensor_sel_reg[19] ( .D ( N69 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_4 ) , .Q ( sensor_sel[19] ) ) ;
dfcrq1 \sensor_sel_reg[18] ( .D ( N68 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[18] ) ) ;
dfcrq1 \sensor_sel_reg[17] ( .D ( N67 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_4 ) , .Q ( sensor_sel[17] ) ) ;
dfcrq1 \sensor_sel_reg[16] ( .D ( N66 ) , .CP ( clk ) , .CDN ( HFSNET_6 ) , 
    .Q ( sensor_sel[16] ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N65 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_4 ) , .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N64 ) , .CP ( clk ) , .CDN ( HFSNET_6 ) , 
    .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N63 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_4 ) , .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N62 ) , .CP ( clk ) , .CDN ( HFSNET_6 ) , 
    .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N61 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_4 ) , .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N60 ) , .CP ( clk ) , .CDN ( HFSNET_6 ) , 
    .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N59 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_4 ) , .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N58 ) , .CP ( clk ) , .CDN ( HFSNET_6 ) , 
    .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N57 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_4 ) , .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N56 ) , .CP ( clk ) , .CDN ( HFSNET_6 ) , 
    .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N55 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_4 ) , .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N54 ) , .CP ( clk ) , .CDN ( HFSNET_6 ) , 
    .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N53 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_4 ) , .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N52 ) , .CP ( clk ) , .CDN ( HFSNET_6 ) , 
    .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N51 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_4 ) , .Q ( sensor_sel[1] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n37 ) , .CP ( HFSNET_1 ) , .CDN ( HFSNET_5 ) , 
    .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[4] ( .D ( n40 ) , .CP ( HFSNET_1 ) , .CDN ( HFSNET_5 ) , 
    .Q ( cnt[4] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n36 ) , .CP ( clk ) , .CDN ( HFSNET_5 ) , 
    .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n38 ) , .CP ( HFSNET_1 ) , .CDN ( HFSNET_4 ) , 
    .Q ( cnt[2] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n39 ) , .CP ( HFSNET_1 ) , .CDN ( HFSNET_4 ) , 
    .Q ( cnt[3] ) ) ;
aon211d1 ctmTdsLR_1_1183 ( .C1 ( cnt[4] ) , .C2 ( tmp_net119 ) , 
    .B ( tmp_net120 ) , .A ( HFSNET_3 ) , .ZN ( n47 ) ) ;
buffd1 HFSBUF_4230_125 ( .I ( HFSNET_2 ) , .Z ( HFSNET_3 ) ) ;
inv0d0 ctmTdsLR_2_1184 ( .I ( \add_313/carry[4] ) , .ZN ( tmp_net119 ) ) ;
nr02d0 ctmTdsLR_3_1185 ( .A1 ( tmp_net119 ) , .A2 ( cnt[4] ) , 
    .ZN ( tmp_net120 ) ) ;
inv0d0 gre_a_INV_14_inst_1643 ( .I ( cnt[4] ) , .ZN ( gre_a_INV_14_0 ) ) ;
buffd3 HFSBUF_142_3 ( .I ( HFSNET_0 ) , .Z ( HFSNET_1 ) ) ;
nd02d0 U59 ( .A1 ( N7 ) , .A2 ( HFSNET_3 ) , .ZN ( n44 ) ) ;
nd02d0 U60 ( .A1 ( N6 ) , .A2 ( HFSNET_3 ) , .ZN ( n43 ) ) ;
nr03d0 U63 ( .A1 ( n34 ) , .A2 ( n32 ) , .A3 ( n33 ) , .ZN ( n41 ) ) ;
nd02d0 U64 ( .A1 ( N8 ) , .A2 ( HFSNET_3 ) , .ZN ( n45 ) ) ;
inv0d0 U65 ( .I ( cnt[3] ) , .ZN ( n35 ) ) ;
nd12d0 U66 ( .A1 ( cnt[0] ) , .A2 ( HFSNET_3 ) , .ZN ( n42 ) ) ;
inv0d0 U67 ( .I ( cnt[2] ) , .ZN ( n34 ) ) ;
inv0d0 U68 ( .I ( cnt[0] ) , .ZN ( n32 ) ) ;
inv0d0 U69 ( .I ( cnt[1] ) , .ZN ( n33 ) ) ;
endmodule


module addr_counter_WIDTH5_MAX_COUNT31_3_DW01_ash_0_DW01_ash_8 ( A , DATA_TC , 
    SH , SH_TC , B ) ;
input  [31:0] A ;
input  DATA_TC ;
input  [4:0] SH ;
input  SH_TC ;
output [31:0] B ;

nr02d0 ctmTdsLR_1_1269 ( .A1 ( gre_a_INV_969_0 ) , .A2 ( n47 ) , 
    .ZN ( B[16] ) ) ;
nr02d0 ctmTdsLR_1_1271 ( .A1 ( gre_a_INV_1164_0 ) , .A2 ( n46 ) , 
    .ZN ( B[17] ) ) ;
inv0d0 gre_a_INV_1164_inst_1634 ( .I ( SH[4] ) , .ZN ( gre_a_INV_1164_0 ) ) ;
inv0d0 gre_a_INV_1059_inst_1635 ( .I ( SH[4] ) , .ZN ( gre_a_INV_1059_0 ) ) ;
inv0d0 gre_a_INV_969_inst_1636 ( .I ( SH[4] ) , .ZN ( gre_a_INV_969_0 ) ) ;
inv0d0 gre_a_INV_926_inst_1637 ( .I ( SH[4] ) , .ZN ( gre_a_INV_926_0 ) ) ;
inv0d0 gre_a_INV_1272_inst_1638 ( .I ( SH[4] ) , .ZN ( gre_a_INV_1272_0 ) ) ;
inv0d0 gre_a_INV_561_inst_1639 ( .I ( SH[4] ) , .ZN ( gre_a_INV_561_0 ) ) ;
inv0d0 gre_a_INV_430_inst_1640 ( .I ( SH[4] ) , .ZN ( gre_a_INV_430_0 ) ) ;
an02d0 U17 ( .A1 ( SH[4] ) , .A2 ( n19 ) , .Z ( B[24] ) ) ;
an02d0 U18 ( .A1 ( SH[4] ) , .A2 ( n20 ) , .Z ( B[25] ) ) ;
an02d0 U19 ( .A1 ( SH[4] ) , .A2 ( n21 ) , .Z ( B[26] ) ) ;
an02d0 U20 ( .A1 ( SH[4] ) , .A2 ( n22 ) , .Z ( B[27] ) ) ;
an02d0 U21 ( .A1 ( SH[4] ) , .A2 ( n23 ) , .Z ( B[28] ) ) ;
an02d0 U22 ( .A1 ( SH[4] ) , .A2 ( n24 ) , .Z ( B[29] ) ) ;
an02d0 U23 ( .A1 ( SH[4] ) , .A2 ( n25 ) , .Z ( B[30] ) ) ;
an02d0 U24 ( .A1 ( SH[4] ) , .A2 ( n26 ) , .Z ( B[31] ) ) ;
inv0d0 U25 ( .I ( SH[3] ) , .ZN ( n39 ) ) ;
inv0d0 U26 ( .I ( SH[2] ) , .ZN ( n38 ) ) ;
an02d0 U27 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][0] ) , .Z ( n17 ) ) ;
an02d0 U28 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][1] ) , .Z ( n18 ) ) ;
inv0d0 U29 ( .I ( SH[0] ) , .ZN ( n37 ) ) ;
an02d0 U30 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][0] ) , .Z ( n19 ) ) ;
an02d0 U31 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][1] ) , .Z ( n20 ) ) ;
an02d0 U32 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][2] ) , .Z ( n21 ) ) ;
an02d0 U33 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][3] ) , .Z ( n22 ) ) ;
an02d0 U34 ( .A1 ( SH[3] ) , .A2 ( n17 ) , .Z ( n23 ) ) ;
an02d0 U35 ( .A1 ( SH[3] ) , .A2 ( n18 ) , .Z ( n24 ) ) ;
an02d0 U36 ( .A1 ( SH[3] ) , .A2 ( n29 ) , .Z ( n25 ) ) ;
an02d0 U37 ( .A1 ( SH[3] ) , .A2 ( n30 ) , .Z ( n26 ) ) ;
an02d0 U38 ( .A1 ( SH[1] ) , .A2 ( SH[0] ) , .Z ( n27 ) ) ;
an02d0 U39 ( .A1 ( SH[1] ) , .A2 ( n37 ) , .Z ( n28 ) ) ;
an02d0 U40 ( .A1 ( SH[2] ) , .A2 ( n28 ) , .Z ( n29 ) ) ;
an02d0 U41 ( .A1 ( SH[2] ) , .A2 ( n27 ) , .Z ( n30 ) ) ;
an02d0 U42 ( .A1 ( n20 ) , .A2 ( gre_a_INV_430_0 ) , .Z ( B[9] ) ) ;
an02d0 U43 ( .A1 ( n19 ) , .A2 ( gre_a_INV_430_0 ) , .Z ( B[8] ) ) ;
nr02d0 U44 ( .A1 ( SH[4] ) , .A2 ( n40 ) , .ZN ( B[7] ) ) ;
nr02d0 U45 ( .A1 ( SH[4] ) , .A2 ( n41 ) , .ZN ( B[6] ) ) ;
nr02d0 U46 ( .A1 ( SH[4] ) , .A2 ( n42 ) , .ZN ( B[5] ) ) ;
nr02d0 U47 ( .A1 ( SH[4] ) , .A2 ( n43 ) , .ZN ( B[4] ) ) ;
nr02d0 U48 ( .A1 ( SH[4] ) , .A2 ( n44 ) , .ZN ( B[3] ) ) ;
nr02d0 U49 ( .A1 ( SH[4] ) , .A2 ( n45 ) , .ZN ( B[2] ) ) ;
nr02d0 U50 ( .A1 ( SH[4] ) , .A2 ( n46 ) , .ZN ( B[1] ) ) ;
an02d0 U51 ( .A1 ( n26 ) , .A2 ( gre_a_INV_430_0 ) , .Z ( B[15] ) ) ;
an02d0 U52 ( .A1 ( n25 ) , .A2 ( gre_a_INV_430_0 ) , .Z ( B[14] ) ) ;
an02d0 U53 ( .A1 ( n24 ) , .A2 ( gre_a_INV_430_0 ) , .Z ( B[13] ) ) ;
an02d0 U54 ( .A1 ( n23 ) , .A2 ( gre_a_INV_430_0 ) , .Z ( B[12] ) ) ;
an02d0 U55 ( .A1 ( n22 ) , .A2 ( gre_a_INV_430_0 ) , .Z ( B[11] ) ) ;
an02d0 U56 ( .A1 ( n21 ) , .A2 ( gre_a_INV_430_0 ) , .Z ( B[10] ) ) ;
nr02d0 U57 ( .A1 ( SH[4] ) , .A2 ( n47 ) , .ZN ( B[0] ) ) ;
nd02d0 U58 ( .A1 ( n30 ) , .A2 ( n39 ) , .ZN ( n40 ) ) ;
nd02d0 U59 ( .A1 ( n29 ) , .A2 ( n39 ) , .ZN ( n41 ) ) ;
nd02d0 U60 ( .A1 ( n18 ) , .A2 ( n39 ) , .ZN ( n42 ) ) ;
nd02d0 U61 ( .A1 ( n17 ) , .A2 ( n39 ) , .ZN ( n43 ) ) ;
nd02d0 U62 ( .A1 ( \ML_int[3][3] ) , .A2 ( n39 ) , .ZN ( n44 ) ) ;
nd02d0 U63 ( .A1 ( \ML_int[3][2] ) , .A2 ( n39 ) , .ZN ( n45 ) ) ;
nd02d0 U64 ( .A1 ( \ML_int[3][1] ) , .A2 ( n39 ) , .ZN ( n46 ) ) ;
nd02d0 U65 ( .A1 ( \ML_int[3][0] ) , .A2 ( n39 ) , .ZN ( n47 ) ) ;
an02d0 U66 ( .A1 ( n27 ) , .A2 ( n38 ) , .Z ( \ML_int[3][3] ) ) ;
an02d0 U67 ( .A1 ( n28 ) , .A2 ( n38 ) , .Z ( \ML_int[3][2] ) ) ;
an02d0 U68 ( .A1 ( \ML_int[2][1] ) , .A2 ( n38 ) , .Z ( \ML_int[3][1] ) ) ;
an02d0 U69 ( .A1 ( \ML_int[2][0] ) , .A2 ( n38 ) , .Z ( \ML_int[3][0] ) ) ;
nr02d0 U70 ( .A1 ( n37 ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][1] ) ) ;
nr02d0 U71 ( .A1 ( SH[0] ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][0] ) ) ;
nr02d0 ctmTdsLR_1_1273 ( .A1 ( gre_a_INV_1059_0 ) , .A2 ( n45 ) , 
    .ZN ( B[18] ) ) ;
nr02d0 ctmTdsLR_1_1275 ( .A1 ( gre_a_INV_1272_0 ) , .A2 ( n44 ) , 
    .ZN ( B[19] ) ) ;
nr02d0 ctmTdsLR_1_1277 ( .A1 ( gre_a_INV_926_0 ) , .A2 ( n43 ) , 
    .ZN ( B[20] ) ) ;
nr02d0 ctmTdsLR_1_1279 ( .A1 ( gre_a_INV_1272_0 ) , .A2 ( n42 ) , 
    .ZN ( B[21] ) ) ;
nr02d0 ctmTdsLR_1_1281 ( .A1 ( gre_a_INV_926_0 ) , .A2 ( n41 ) , 
    .ZN ( B[22] ) ) ;
nr02d0 ctmTdsLR_1_1283 ( .A1 ( gre_a_INV_561_0 ) , .A2 ( n40 ) , 
    .ZN ( B[23] ) ) ;
endmodule


module addr_counter_WIDTH5_MAX_COUNT31_3 ( clk , rst , en , sensor_sel , 
    HFSNET_0 , HFSNET_1 , HFSNET_2 , HFSNET_3 , HFSNET_4 , HFSNET_5 ) ;
input  clk ;
input  rst ;
input  en ;
output [31:0] sensor_sel ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;
input  HFSNET_3 ;
input  HFSNET_4 ;
input  HFSNET_5 ;

wire [4:0] cnt ;

oan211d1 U3 ( .C1 ( HFSNET_1 ) , .C2 ( gre_a_INV_1741_0 ) , .B ( n47 ) , 
    .A ( n46 ) , .ZN ( n40 ) ) ;
oan211d1 U7 ( .C1 ( HFSNET_1 ) , .C2 ( n35 ) , .B ( n45 ) , .A ( n46 ) , 
    .ZN ( n39 ) ) ;
oan211d1 U10 ( .C1 ( HFSNET_1 ) , .C2 ( n34 ) , .B ( n44 ) , .A ( n46 ) , 
    .ZN ( n38 ) ) ;
oan211d1 U12 ( .C1 ( HFSNET_1 ) , .C2 ( n33 ) , .B ( n43 ) , .A ( n46 ) , 
    .ZN ( n37 ) ) ;
oan211d1 U15 ( .C1 ( HFSNET_1 ) , .C2 ( n32 ) , .B ( n42 ) , .A ( n46 ) , 
    .ZN ( n36 ) ) ;
an04d0 U16 ( .A1 ( cnt[4] ) , .A2 ( cnt[3] ) , .A3 ( HFSNET_1 ) , 
    .A4 ( n41 ) , .Z ( n46 ) ) ;
an02d0 U22 ( .A1 ( N49 ) , .A2 ( HFSNET_1 ) , .Z ( N81 ) ) ;
an02d0 U23 ( .A1 ( N48 ) , .A2 ( HFSNET_1 ) , .Z ( N80 ) ) ;
an02d0 U24 ( .A1 ( N47 ) , .A2 ( HFSNET_1 ) , .Z ( N79 ) ) ;
an02d0 U25 ( .A1 ( N46 ) , .A2 ( HFSNET_2 ) , .Z ( N78 ) ) ;
an02d0 U26 ( .A1 ( N45 ) , .A2 ( HFSNET_1 ) , .Z ( N77 ) ) ;
an02d0 U27 ( .A1 ( N44 ) , .A2 ( HFSNET_2 ) , .Z ( N76 ) ) ;
an02d0 U28 ( .A1 ( N43 ) , .A2 ( HFSNET_1 ) , .Z ( N75 ) ) ;
an02d0 U29 ( .A1 ( N42 ) , .A2 ( HFSNET_2 ) , .Z ( N74 ) ) ;
an02d0 U30 ( .A1 ( N41 ) , .A2 ( HFSNET_1 ) , .Z ( N73 ) ) ;
an02d0 U31 ( .A1 ( N40 ) , .A2 ( HFSNET_2 ) , .Z ( N72 ) ) ;
an02d0 U32 ( .A1 ( N39 ) , .A2 ( en ) , .Z ( N71 ) ) ;
an02d0 U33 ( .A1 ( N38 ) , .A2 ( HFSNET_2 ) , .Z ( N70 ) ) ;
an02d0 U34 ( .A1 ( N37 ) , .A2 ( en ) , .Z ( N69 ) ) ;
an02d0 U35 ( .A1 ( N36 ) , .A2 ( en ) , .Z ( N68 ) ) ;
an02d0 U36 ( .A1 ( N35 ) , .A2 ( en ) , .Z ( N67 ) ) ;
an02d0 U37 ( .A1 ( N34 ) , .A2 ( HFSNET_2 ) , .Z ( N66 ) ) ;
an02d0 U38 ( .A1 ( N33 ) , .A2 ( en ) , .Z ( N65 ) ) ;
an02d0 U39 ( .A1 ( N32 ) , .A2 ( HFSNET_2 ) , .Z ( N64 ) ) ;
an02d0 U40 ( .A1 ( N31 ) , .A2 ( en ) , .Z ( N63 ) ) ;
an02d0 U41 ( .A1 ( N30 ) , .A2 ( HFSNET_2 ) , .Z ( N62 ) ) ;
an02d0 U42 ( .A1 ( N29 ) , .A2 ( en ) , .Z ( N61 ) ) ;
an02d0 U43 ( .A1 ( N28 ) , .A2 ( en ) , .Z ( N60 ) ) ;
an02d0 U44 ( .A1 ( N27 ) , .A2 ( en ) , .Z ( N59 ) ) ;
an02d0 U45 ( .A1 ( N26 ) , .A2 ( HFSNET_2 ) , .Z ( N58 ) ) ;
an02d0 U46 ( .A1 ( N25 ) , .A2 ( en ) , .Z ( N57 ) ) ;
an02d0 U47 ( .A1 ( N24 ) , .A2 ( HFSNET_2 ) , .Z ( N56 ) ) ;
an02d0 U48 ( .A1 ( N23 ) , .A2 ( en ) , .Z ( N55 ) ) ;
an02d0 U49 ( .A1 ( N22 ) , .A2 ( HFSNET_2 ) , .Z ( N54 ) ) ;
an02d0 U50 ( .A1 ( N21 ) , .A2 ( en ) , .Z ( N53 ) ) ;
an02d0 U51 ( .A1 ( N20 ) , .A2 ( HFSNET_2 ) , .Z ( N52 ) ) ;
an02d0 U52 ( .A1 ( N19 ) , .A2 ( en ) , .Z ( N51 ) ) ;
an02d0 U53 ( .A1 ( N18 ) , .A2 ( HFSNET_2 ) , .Z ( N50 ) ) ;
addr_counter_WIDTH5_MAX_COUNT31_3_DW01_ash_0_DW01_ash_8 sll_320 (
    .A ( { 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b1 } ) ,
    .DATA_TC ( 1'b0 ) , .SH ( cnt ) , .SH_TC ( 1'b0 ) ,
    .B ( { N49 , N48 , N47 , N46 , N45 , N44 , N43 , N42 , N41 , N40 , N39 , 
        N38 , N37 , N36 , N35 , N34 , N33 , N32 , N31 , N30 , N29 , N28 , 
        N27 , N26 , N25 , N24 , N23 , N22 , N21 , N20 , N19 , N18 } ) ) ;
ah01d1 \add_313/U1_1_1 ( .A ( cnt[1] ) , .B ( cnt[0] ) , 
    .CO ( \add_313/carry[2] ) , .S ( N6 ) ) ;
ah01d1 \add_313/U1_1_2 ( .A ( cnt[2] ) , .B ( \add_313/carry[2] ) , 
    .CO ( \add_313/carry[3] ) , .S ( N7 ) ) ;
ah01d1 \add_313/U1_1_3 ( .A ( cnt[3] ) , .B ( \add_313/carry[3] ) , 
    .CO ( \add_313/carry[4] ) , .S ( N8 ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N50 ) , .CP ( clk ) , .CDN ( HFSNET_4 ) , 
    .Q ( sensor_sel[0] ) ) ;
dfcrq1 \sensor_sel_reg[31] ( .D ( N81 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[31] ) ) ;
dfcrq1 \sensor_sel_reg[30] ( .D ( N80 ) , .CP ( clk ) , .CDN ( HFSNET_4 ) , 
    .Q ( sensor_sel[30] ) ) ;
dfcrq1 \sensor_sel_reg[29] ( .D ( N79 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[29] ) ) ;
dfcrq1 \sensor_sel_reg[28] ( .D ( N78 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_4 ) , .Q ( sensor_sel[28] ) ) ;
dfcrq1 \sensor_sel_reg[27] ( .D ( N77 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[27] ) ) ;
dfcrq1 \sensor_sel_reg[26] ( .D ( N76 ) , .CP ( clk ) , .CDN ( HFSNET_4 ) , 
    .Q ( sensor_sel[26] ) ) ;
dfcrq1 \sensor_sel_reg[25] ( .D ( N75 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[25] ) ) ;
dfcrq1 \sensor_sel_reg[24] ( .D ( N74 ) , .CP ( clk ) , .CDN ( HFSNET_4 ) , 
    .Q ( sensor_sel[24] ) ) ;
dfcrq1 \sensor_sel_reg[23] ( .D ( N73 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[23] ) ) ;
dfcrq1 \sensor_sel_reg[22] ( .D ( N72 ) , .CP ( clk ) , .CDN ( HFSNET_4 ) , 
    .Q ( sensor_sel[22] ) ) ;
dfcrq1 \sensor_sel_reg[21] ( .D ( N71 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[21] ) ) ;
dfcrq1 \sensor_sel_reg[20] ( .D ( N70 ) , .CP ( clk ) , .CDN ( HFSNET_4 ) , 
    .Q ( sensor_sel[20] ) ) ;
dfcrq1 \sensor_sel_reg[19] ( .D ( N69 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[19] ) ) ;
dfcrq1 \sensor_sel_reg[18] ( .D ( N68 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[18] ) ) ;
dfcrq1 \sensor_sel_reg[17] ( .D ( N67 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[17] ) ) ;
dfcrq1 \sensor_sel_reg[16] ( .D ( N66 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[16] ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N65 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N64 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N63 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N62 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N61 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N60 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N59 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N58 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N57 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N56 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N55 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N54 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N53 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N52 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N51 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[1] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n37 ) , .CP ( HFSNET_0 ) , .CDN ( HFSNET_3 ) , 
    .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[4] ( .D ( n40 ) , .CP ( HFSNET_0 ) , .CDN ( HFSNET_5 ) , 
    .Q ( cnt[4] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n36 ) , .CP ( HFSNET_0 ) , .CDN ( HFSNET_3 ) , 
    .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n38 ) , .CP ( HFSNET_0 ) , .CDN ( HFSNET_3 ) , 
    .Q ( cnt[2] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n39 ) , .CP ( HFSNET_0 ) , .CDN ( HFSNET_5 ) , 
    .Q ( cnt[3] ) ) ;
aon211d1 ctmTdsLR_1_1180 ( .C1 ( cnt[4] ) , .C2 ( tmp_net117 ) , 
    .B ( tmp_net118 ) , .A ( HFSNET_1 ) , .ZN ( n47 ) ) ;
inv0d0 ctmTdsLR_2_1181 ( .I ( \add_313/carry[4] ) , .ZN ( tmp_net117 ) ) ;
nr02d0 ctmTdsLR_3_1182 ( .A1 ( tmp_net117 ) , .A2 ( cnt[4] ) , 
    .ZN ( tmp_net118 ) ) ;
inv0d0 gre_a_INV_1741_inst_1641 ( .I ( cnt[4] ) , .ZN ( gre_a_INV_1741_0 ) ) ;
nd02d0 U59 ( .A1 ( N7 ) , .A2 ( HFSNET_1 ) , .ZN ( n44 ) ) ;
nd02d0 U60 ( .A1 ( N6 ) , .A2 ( HFSNET_1 ) , .ZN ( n43 ) ) ;
nr03d0 U63 ( .A1 ( n34 ) , .A2 ( n32 ) , .A3 ( n33 ) , .ZN ( n41 ) ) ;
nd02d0 U64 ( .A1 ( N8 ) , .A2 ( HFSNET_1 ) , .ZN ( n45 ) ) ;
inv0d0 U65 ( .I ( cnt[3] ) , .ZN ( n35 ) ) ;
nd12d0 U66 ( .A1 ( cnt[0] ) , .A2 ( HFSNET_1 ) , .ZN ( n42 ) ) ;
inv0d0 U67 ( .I ( cnt[2] ) , .ZN ( n34 ) ) ;
inv0d0 U68 ( .I ( cnt[0] ) , .ZN ( n32 ) ) ;
inv0d0 U69 ( .I ( cnt[1] ) , .ZN ( n33 ) ) ;
endmodule


module addr_counter_WIDTH5_MAX_COUNT31_4_DW01_ash_0_DW01_ash_9 ( A , DATA_TC , 
    SH , SH_TC , B ) ;
input  [31:0] A ;
input  DATA_TC ;
input  [4:0] SH ;
input  SH_TC ;
output [31:0] B ;

nr02d0 ctmTdsLR_1_1253 ( .A1 ( gre_a_INV_1503_0 ) , .A2 ( n47 ) , 
    .ZN ( B[16] ) ) ;
nr02d0 ctmTdsLR_1_1255 ( .A1 ( gre_a_INV_1503_0 ) , .A2 ( n46 ) , 
    .ZN ( B[17] ) ) ;
inv0d0 gre_a_INV_102_inst_1629 ( .I ( gre_a_INV_482_0 ) , 
    .ZN ( gre_a_INV_102_0 ) ) ;
inv0d0 gre_a_INV_482_inst_1630 ( .I ( gre_a_INV_1503_0 ) , 
    .ZN ( gre_a_INV_482_0 ) ) ;
inv0d0 gre_a_INV_609_inst_1631 ( .I ( gre_a_INV_1503_0 ) , 
    .ZN ( gre_a_INV_609_0 ) ) ;
inv0d0 gre_a_INV_534_inst_1632 ( .I ( gre_a_INV_1503_0 ) , 
    .ZN ( gre_a_INV_534_0 ) ) ;
inv0d0 gre_a_INV_1503_inst_1633 ( .I ( SH[4] ) , .ZN ( gre_a_INV_1503_0 ) ) ;
an02d0 U17 ( .A1 ( gre_a_INV_482_0 ) , .A2 ( n19 ) , .Z ( B[24] ) ) ;
an02d0 U18 ( .A1 ( gre_a_INV_482_0 ) , .A2 ( n20 ) , .Z ( B[25] ) ) ;
an02d0 U19 ( .A1 ( gre_a_INV_482_0 ) , .A2 ( n21 ) , .Z ( B[26] ) ) ;
an02d0 U20 ( .A1 ( gre_a_INV_482_0 ) , .A2 ( n22 ) , .Z ( B[27] ) ) ;
an02d0 U21 ( .A1 ( gre_a_INV_482_0 ) , .A2 ( n23 ) , .Z ( B[28] ) ) ;
an02d0 U22 ( .A1 ( gre_a_INV_482_0 ) , .A2 ( n24 ) , .Z ( B[29] ) ) ;
an02d0 U23 ( .A1 ( gre_a_INV_482_0 ) , .A2 ( n25 ) , .Z ( B[30] ) ) ;
an02d0 U24 ( .A1 ( gre_a_INV_482_0 ) , .A2 ( n26 ) , .Z ( B[31] ) ) ;
inv0d0 U25 ( .I ( SH[3] ) , .ZN ( n39 ) ) ;
inv0d0 U26 ( .I ( SH[2] ) , .ZN ( n38 ) ) ;
an02d0 U27 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][0] ) , .Z ( n17 ) ) ;
an02d0 U28 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][1] ) , .Z ( n18 ) ) ;
inv0d0 U29 ( .I ( SH[0] ) , .ZN ( n37 ) ) ;
an02d0 U30 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][0] ) , .Z ( n19 ) ) ;
an02d0 U31 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][1] ) , .Z ( n20 ) ) ;
an02d0 U32 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][2] ) , .Z ( n21 ) ) ;
an02d0 U33 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][3] ) , .Z ( n22 ) ) ;
an02d0 U34 ( .A1 ( SH[3] ) , .A2 ( n17 ) , .Z ( n23 ) ) ;
an02d0 U35 ( .A1 ( SH[3] ) , .A2 ( n18 ) , .Z ( n24 ) ) ;
an02d0 U36 ( .A1 ( SH[3] ) , .A2 ( n29 ) , .Z ( n25 ) ) ;
an02d0 U37 ( .A1 ( SH[3] ) , .A2 ( n30 ) , .Z ( n26 ) ) ;
an02d0 U38 ( .A1 ( SH[1] ) , .A2 ( SH[0] ) , .Z ( n27 ) ) ;
an02d0 U39 ( .A1 ( SH[1] ) , .A2 ( n37 ) , .Z ( n28 ) ) ;
an02d0 U40 ( .A1 ( SH[2] ) , .A2 ( n28 ) , .Z ( n29 ) ) ;
an02d0 U41 ( .A1 ( SH[2] ) , .A2 ( n27 ) , .Z ( n30 ) ) ;
an02d0 U42 ( .A1 ( n20 ) , .A2 ( gre_a_INV_1503_0 ) , .Z ( B[9] ) ) ;
an02d0 U43 ( .A1 ( n19 ) , .A2 ( gre_a_INV_1503_0 ) , .Z ( B[8] ) ) ;
nr02d0 U44 ( .A1 ( SH[4] ) , .A2 ( n40 ) , .ZN ( B[7] ) ) ;
nr02d0 U45 ( .A1 ( SH[4] ) , .A2 ( n41 ) , .ZN ( B[6] ) ) ;
nr02d0 U46 ( .A1 ( gre_a_INV_482_0 ) , .A2 ( n42 ) , .ZN ( B[5] ) ) ;
nr02d0 U47 ( .A1 ( gre_a_INV_609_0 ) , .A2 ( n43 ) , .ZN ( B[4] ) ) ;
nr02d0 U48 ( .A1 ( gre_a_INV_534_0 ) , .A2 ( n44 ) , .ZN ( B[3] ) ) ;
nr02d0 U49 ( .A1 ( gre_a_INV_609_0 ) , .A2 ( n45 ) , .ZN ( B[2] ) ) ;
nr02d0 U50 ( .A1 ( gre_a_INV_609_0 ) , .A2 ( n46 ) , .ZN ( B[1] ) ) ;
an02d0 U51 ( .A1 ( n26 ) , .A2 ( gre_a_INV_1503_0 ) , .Z ( B[15] ) ) ;
an02d0 U52 ( .A1 ( n25 ) , .A2 ( gre_a_INV_1503_0 ) , .Z ( B[14] ) ) ;
an02d0 U53 ( .A1 ( n24 ) , .A2 ( gre_a_INV_1503_0 ) , .Z ( B[13] ) ) ;
an02d0 U54 ( .A1 ( n23 ) , .A2 ( gre_a_INV_1503_0 ) , .Z ( B[12] ) ) ;
an02d0 U55 ( .A1 ( n22 ) , .A2 ( gre_a_INV_1503_0 ) , .Z ( B[11] ) ) ;
an02d0 U56 ( .A1 ( n21 ) , .A2 ( gre_a_INV_1503_0 ) , .Z ( B[10] ) ) ;
nr02d0 U57 ( .A1 ( gre_a_INV_482_0 ) , .A2 ( n47 ) , .ZN ( B[0] ) ) ;
nd02d0 U58 ( .A1 ( n30 ) , .A2 ( n39 ) , .ZN ( n40 ) ) ;
nd02d0 U59 ( .A1 ( n29 ) , .A2 ( n39 ) , .ZN ( n41 ) ) ;
nd02d0 U60 ( .A1 ( n18 ) , .A2 ( n39 ) , .ZN ( n42 ) ) ;
nd02d0 U61 ( .A1 ( n17 ) , .A2 ( n39 ) , .ZN ( n43 ) ) ;
nd02d0 U62 ( .A1 ( \ML_int[3][3] ) , .A2 ( n39 ) , .ZN ( n44 ) ) ;
nd02d0 U63 ( .A1 ( \ML_int[3][2] ) , .A2 ( n39 ) , .ZN ( n45 ) ) ;
nd02d0 U64 ( .A1 ( \ML_int[3][1] ) , .A2 ( n39 ) , .ZN ( n46 ) ) ;
nd02d0 U65 ( .A1 ( \ML_int[3][0] ) , .A2 ( n39 ) , .ZN ( n47 ) ) ;
an02d0 U66 ( .A1 ( n27 ) , .A2 ( n38 ) , .Z ( \ML_int[3][3] ) ) ;
an02d0 U67 ( .A1 ( n28 ) , .A2 ( n38 ) , .Z ( \ML_int[3][2] ) ) ;
an02d0 U68 ( .A1 ( \ML_int[2][1] ) , .A2 ( n38 ) , .Z ( \ML_int[3][1] ) ) ;
an02d0 U69 ( .A1 ( \ML_int[2][0] ) , .A2 ( n38 ) , .Z ( \ML_int[3][0] ) ) ;
nr02d0 U70 ( .A1 ( n37 ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][1] ) ) ;
nr02d0 U71 ( .A1 ( SH[0] ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][0] ) ) ;
nr02d0 ctmTdsLR_1_1257 ( .A1 ( gre_a_INV_1503_0 ) , .A2 ( n45 ) , 
    .ZN ( B[18] ) ) ;
nr02d0 ctmTdsLR_1_1259 ( .A1 ( gre_a_INV_1503_0 ) , .A2 ( n44 ) , 
    .ZN ( B[19] ) ) ;
nr02d0 ctmTdsLR_1_1261 ( .A1 ( gre_a_INV_1503_0 ) , .A2 ( n43 ) , 
    .ZN ( B[20] ) ) ;
nr02d0 ctmTdsLR_1_1263 ( .A1 ( gre_a_INV_1503_0 ) , .A2 ( n42 ) , 
    .ZN ( B[21] ) ) ;
nr02d0 ctmTdsLR_1_1265 ( .A1 ( gre_a_INV_1503_0 ) , .A2 ( n41 ) , 
    .ZN ( B[22] ) ) ;
nr02d0 ctmTdsLR_1_1267 ( .A1 ( gre_a_INV_102_0 ) , .A2 ( n40 ) , 
    .ZN ( B[23] ) ) ;
endmodule


module addr_counter_WIDTH5_MAX_COUNT31_4 ( clk , rst , en , sensor_sel , 
    HFSNET_0 , HFSNET_2 , HFSNET_3 ) ;
input  clk ;
input  rst ;
input  en ;
output [31:0] sensor_sel ;
input  HFSNET_0 ;
input  HFSNET_2 ;
input  HFSNET_3 ;

wire [4:0] cnt ;

oan211d1 U3 ( .C1 ( en ) , .C2 ( gre_a_INV_1770_0 ) , .B ( n47 ) , 
    .A ( n46 ) , .ZN ( n40 ) ) ;
oan211d1 U7 ( .C1 ( en ) , .C2 ( n35 ) , .B ( n45 ) , .A ( n46 ) , 
    .ZN ( n39 ) ) ;
oan211d1 U10 ( .C1 ( en ) , .C2 ( n34 ) , .B ( n44 ) , .A ( n46 ) , 
    .ZN ( n38 ) ) ;
oan211d1 U12 ( .C1 ( en ) , .C2 ( n33 ) , .B ( n43 ) , .A ( n46 ) , 
    .ZN ( n37 ) ) ;
oan211d1 U15 ( .C1 ( en ) , .C2 ( n32 ) , .B ( n42 ) , .A ( n46 ) , 
    .ZN ( n36 ) ) ;
an04d0 U16 ( .A1 ( cnt[4] ) , .A2 ( cnt[3] ) , .A3 ( en ) , .A4 ( n41 ) , 
    .Z ( n46 ) ) ;
an02d0 U22 ( .A1 ( N49 ) , .A2 ( en ) , .Z ( N81 ) ) ;
an02d0 U23 ( .A1 ( N48 ) , .A2 ( en ) , .Z ( N80 ) ) ;
an02d0 U24 ( .A1 ( N47 ) , .A2 ( en ) , .Z ( N79 ) ) ;
an02d0 U25 ( .A1 ( N46 ) , .A2 ( en ) , .Z ( N78 ) ) ;
an02d0 U26 ( .A1 ( N45 ) , .A2 ( en ) , .Z ( N77 ) ) ;
an02d0 U27 ( .A1 ( N44 ) , .A2 ( en ) , .Z ( N76 ) ) ;
an02d0 U28 ( .A1 ( N43 ) , .A2 ( en ) , .Z ( N75 ) ) ;
an02d0 U29 ( .A1 ( N42 ) , .A2 ( en ) , .Z ( N74 ) ) ;
an02d0 U30 ( .A1 ( N41 ) , .A2 ( en ) , .Z ( N73 ) ) ;
an02d0 U31 ( .A1 ( N40 ) , .A2 ( en ) , .Z ( N72 ) ) ;
an02d0 U32 ( .A1 ( N39 ) , .A2 ( HFSNET_1 ) , .Z ( N71 ) ) ;
an02d0 U33 ( .A1 ( N38 ) , .A2 ( HFSNET_1 ) , .Z ( N70 ) ) ;
an02d0 U34 ( .A1 ( N37 ) , .A2 ( HFSNET_1 ) , .Z ( N69 ) ) ;
an02d0 U35 ( .A1 ( N36 ) , .A2 ( HFSNET_1 ) , .Z ( N68 ) ) ;
an02d0 U36 ( .A1 ( N35 ) , .A2 ( HFSNET_1 ) , .Z ( N67 ) ) ;
an02d0 U37 ( .A1 ( N34 ) , .A2 ( HFSNET_1 ) , .Z ( N66 ) ) ;
an02d0 U38 ( .A1 ( N33 ) , .A2 ( HFSNET_1 ) , .Z ( N65 ) ) ;
an02d0 U39 ( .A1 ( N32 ) , .A2 ( en ) , .Z ( N64 ) ) ;
an02d0 U40 ( .A1 ( N31 ) , .A2 ( HFSNET_1 ) , .Z ( N63 ) ) ;
an02d0 U41 ( .A1 ( N30 ) , .A2 ( en ) , .Z ( N62 ) ) ;
an02d0 U42 ( .A1 ( N29 ) , .A2 ( HFSNET_1 ) , .Z ( N61 ) ) ;
an02d0 U43 ( .A1 ( N28 ) , .A2 ( HFSNET_1 ) , .Z ( N60 ) ) ;
an02d0 U44 ( .A1 ( N27 ) , .A2 ( HFSNET_1 ) , .Z ( N59 ) ) ;
an02d0 U45 ( .A1 ( N26 ) , .A2 ( HFSNET_1 ) , .Z ( N58 ) ) ;
an02d0 U46 ( .A1 ( N25 ) , .A2 ( HFSNET_1 ) , .Z ( N57 ) ) ;
an02d0 U47 ( .A1 ( N24 ) , .A2 ( HFSNET_1 ) , .Z ( N56 ) ) ;
an02d0 U48 ( .A1 ( N23 ) , .A2 ( HFSNET_1 ) , .Z ( N55 ) ) ;
an02d0 U49 ( .A1 ( N22 ) , .A2 ( HFSNET_1 ) , .Z ( N54 ) ) ;
an02d0 U50 ( .A1 ( N21 ) , .A2 ( en ) , .Z ( N53 ) ) ;
an02d0 U51 ( .A1 ( N20 ) , .A2 ( HFSNET_1 ) , .Z ( N52 ) ) ;
an02d0 U52 ( .A1 ( N19 ) , .A2 ( HFSNET_1 ) , .Z ( N51 ) ) ;
an02d0 U53 ( .A1 ( N18 ) , .A2 ( HFSNET_1 ) , .Z ( N50 ) ) ;
addr_counter_WIDTH5_MAX_COUNT31_4_DW01_ash_0_DW01_ash_9 sll_320 (
    .A ( { 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b1 } ) ,
    .DATA_TC ( 1'b0 ) , .SH ( cnt ) , .SH_TC ( 1'b0 ) ,
    .B ( { N49 , N48 , N47 , N46 , N45 , N44 , N43 , N42 , N41 , N40 , N39 , 
        N38 , N37 , N36 , N35 , N34 , N33 , N32 , N31 , N30 , N29 , N28 , 
        N27 , N26 , N25 , N24 , N23 , N22 , N21 , N20 , N19 , N18 } ) ) ;
ah01d1 \add_313/U1_1_1 ( .A ( cnt[1] ) , .B ( cnt[0] ) , 
    .CO ( \add_313/carry[2] ) , .S ( N6 ) ) ;
ah01d1 \add_313/U1_1_2 ( .A ( cnt[2] ) , .B ( \add_313/carry[2] ) , 
    .CO ( \add_313/carry[3] ) , .S ( N7 ) ) ;
ah01d1 \add_313/U1_1_3 ( .A ( cnt[3] ) , .B ( \add_313/carry[3] ) , 
    .CO ( \add_313/carry[4] ) , .S ( N8 ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N50 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[0] ) ) ;
dfcrq1 \sensor_sel_reg[31] ( .D ( N81 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[31] ) ) ;
dfcrq1 \sensor_sel_reg[30] ( .D ( N80 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[30] ) ) ;
dfcrq1 \sensor_sel_reg[29] ( .D ( N79 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[29] ) ) ;
dfcrq1 \sensor_sel_reg[28] ( .D ( N78 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[28] ) ) ;
dfcrq1 \sensor_sel_reg[27] ( .D ( N77 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[27] ) ) ;
dfcrq1 \sensor_sel_reg[26] ( .D ( N76 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[26] ) ) ;
dfcrq1 \sensor_sel_reg[25] ( .D ( N75 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[25] ) ) ;
dfcrq1 \sensor_sel_reg[24] ( .D ( N74 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[24] ) ) ;
dfcrq1 \sensor_sel_reg[23] ( .D ( N73 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[23] ) ) ;
dfcrq1 \sensor_sel_reg[22] ( .D ( N72 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[22] ) ) ;
dfcrq1 \sensor_sel_reg[21] ( .D ( N71 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[21] ) ) ;
dfcrq1 \sensor_sel_reg[20] ( .D ( N70 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[20] ) ) ;
dfcrq1 \sensor_sel_reg[19] ( .D ( N69 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[19] ) ) ;
dfcrq1 \sensor_sel_reg[18] ( .D ( N68 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_2 ) , .Q ( sensor_sel[18] ) ) ;
dfcrq1 \sensor_sel_reg[17] ( .D ( N67 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[17] ) ) ;
dfcrq1 \sensor_sel_reg[16] ( .D ( N66 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_2 ) , .Q ( sensor_sel[16] ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N65 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N64 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_2 ) , .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N63 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N62 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N61 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N60 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_2 ) , .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N59 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N58 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_2 ) , .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N57 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N56 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_2 ) , .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N55 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N54 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N53 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N52 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N51 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[1] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n37 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[4] ( .D ( n40 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[4] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n36 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n38 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[2] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n39 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[3] ) ) ;
aon211d1 ctmTdsLR_1_1177 ( .C1 ( cnt[4] ) , .C2 ( tmp_net115 ) , 
    .B ( tmp_net116 ) , .A ( en ) , .ZN ( n47 ) ) ;
buffd1 HFSBUF_4475_122 ( .I ( en ) , .Z ( HFSNET_1 ) ) ;
inv0d0 ctmTdsLR_2_1178 ( .I ( \add_313/carry[4] ) , .ZN ( tmp_net115 ) ) ;
nr02d0 ctmTdsLR_3_1179 ( .A1 ( tmp_net115 ) , .A2 ( cnt[4] ) , 
    .ZN ( tmp_net116 ) ) ;
inv0d0 gre_a_INV_1770_inst_1628 ( .I ( cnt[4] ) , .ZN ( gre_a_INV_1770_0 ) ) ;
nd02d0 U59 ( .A1 ( N7 ) , .A2 ( en ) , .ZN ( n44 ) ) ;
nd02d0 U60 ( .A1 ( N6 ) , .A2 ( en ) , .ZN ( n43 ) ) ;
nr03d0 U63 ( .A1 ( n34 ) , .A2 ( n32 ) , .A3 ( n33 ) , .ZN ( n41 ) ) ;
nd02d0 U64 ( .A1 ( N8 ) , .A2 ( en ) , .ZN ( n45 ) ) ;
inv0d0 U65 ( .I ( cnt[3] ) , .ZN ( n35 ) ) ;
nd12d0 U66 ( .A1 ( cnt[0] ) , .A2 ( en ) , .ZN ( n42 ) ) ;
inv0d0 U67 ( .I ( cnt[2] ) , .ZN ( n34 ) ) ;
inv0d0 U68 ( .I ( cnt[0] ) , .ZN ( n32 ) ) ;
inv0d0 U69 ( .I ( cnt[1] ) , .ZN ( n33 ) ) ;
endmodule


module addr_counter_WIDTH5_MAX_COUNT31_5_DW01_ash_0_DW01_ash_10 ( A , 
    DATA_TC , SH , SH_TC , B ) ;
input  [31:0] A ;
input  DATA_TC ;
input  [4:0] SH ;
input  SH_TC ;
output [31:0] B ;

nr02d0 ctmTdsLR_1_1237 ( .A1 ( gre_a_INV_1471_0 ) , .A2 ( n47 ) , 
    .ZN ( B[16] ) ) ;
nr02d0 ctmTdsLR_1_1239 ( .A1 ( gre_a_INV_1471_0 ) , .A2 ( n46 ) , 
    .ZN ( B[17] ) ) ;
inv0d0 gre_a_INV_479_inst_1622 ( .I ( gre_a_INV_1471_0 ) , 
    .ZN ( gre_a_INV_479_0 ) ) ;
inv0d0 gre_a_INV_387_inst_1623 ( .I ( gre_a_INV_1471_0 ) , 
    .ZN ( gre_a_INV_387_0 ) ) ;
inv0d0 gre_a_INV_219_inst_1624 ( .I ( gre_a_INV_1471_0 ) , 
    .ZN ( gre_a_INV_219_0 ) ) ;
inv0d0 gre_a_INV_846_inst_1625 ( .I ( gre_a_INV_1122_0 ) , 
    .ZN ( gre_a_INV_846_0 ) ) ;
inv0d0 gre_a_INV_1122_inst_1626 ( .I ( gre_a_INV_1471_0 ) , 
    .ZN ( gre_a_INV_1122_0 ) ) ;
inv0d0 gre_a_INV_1471_inst_1627 ( .I ( SH[4] ) , .ZN ( gre_a_INV_1471_0 ) ) ;
an02d0 U17 ( .A1 ( gre_a_INV_1122_0 ) , .A2 ( n19 ) , .Z ( B[24] ) ) ;
an02d0 U18 ( .A1 ( gre_a_INV_1122_0 ) , .A2 ( n20 ) , .Z ( B[25] ) ) ;
an02d0 U19 ( .A1 ( gre_a_INV_1122_0 ) , .A2 ( n21 ) , .Z ( B[26] ) ) ;
an02d0 U20 ( .A1 ( gre_a_INV_1122_0 ) , .A2 ( n22 ) , .Z ( B[27] ) ) ;
an02d0 U21 ( .A1 ( gre_a_INV_1122_0 ) , .A2 ( n23 ) , .Z ( B[28] ) ) ;
an02d0 U22 ( .A1 ( gre_a_INV_1122_0 ) , .A2 ( n24 ) , .Z ( B[29] ) ) ;
an02d0 U23 ( .A1 ( gre_a_INV_1122_0 ) , .A2 ( n25 ) , .Z ( B[30] ) ) ;
an02d0 U24 ( .A1 ( gre_a_INV_1122_0 ) , .A2 ( n26 ) , .Z ( B[31] ) ) ;
inv0d0 U25 ( .I ( SH[3] ) , .ZN ( n39 ) ) ;
inv0d0 U26 ( .I ( SH[2] ) , .ZN ( n38 ) ) ;
an02d0 U27 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][0] ) , .Z ( n17 ) ) ;
an02d0 U28 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][1] ) , .Z ( n18 ) ) ;
inv0d0 U29 ( .I ( SH[0] ) , .ZN ( n37 ) ) ;
an02d0 U30 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][0] ) , .Z ( n19 ) ) ;
an02d0 U31 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][1] ) , .Z ( n20 ) ) ;
an02d0 U32 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][2] ) , .Z ( n21 ) ) ;
an02d0 U33 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][3] ) , .Z ( n22 ) ) ;
an02d0 U34 ( .A1 ( SH[3] ) , .A2 ( n17 ) , .Z ( n23 ) ) ;
an02d0 U35 ( .A1 ( SH[3] ) , .A2 ( n18 ) , .Z ( n24 ) ) ;
an02d0 U36 ( .A1 ( SH[3] ) , .A2 ( n29 ) , .Z ( n25 ) ) ;
an02d0 U37 ( .A1 ( SH[3] ) , .A2 ( n30 ) , .Z ( n26 ) ) ;
an02d0 U38 ( .A1 ( SH[1] ) , .A2 ( SH[0] ) , .Z ( n27 ) ) ;
an02d0 U39 ( .A1 ( SH[1] ) , .A2 ( n37 ) , .Z ( n28 ) ) ;
an02d0 U40 ( .A1 ( SH[2] ) , .A2 ( n28 ) , .Z ( n29 ) ) ;
an02d0 U41 ( .A1 ( SH[2] ) , .A2 ( n27 ) , .Z ( n30 ) ) ;
an02d0 U42 ( .A1 ( n20 ) , .A2 ( gre_a_INV_1471_0 ) , .Z ( B[9] ) ) ;
an02d0 U43 ( .A1 ( n19 ) , .A2 ( gre_a_INV_1471_0 ) , .Z ( B[8] ) ) ;
nr02d0 U44 ( .A1 ( SH[4] ) , .A2 ( n40 ) , .ZN ( B[7] ) ) ;
nr02d0 U45 ( .A1 ( SH[4] ) , .A2 ( n41 ) , .ZN ( B[6] ) ) ;
nr02d0 U46 ( .A1 ( gre_a_INV_1122_0 ) , .A2 ( n42 ) , .ZN ( B[5] ) ) ;
nr02d0 U47 ( .A1 ( gre_a_INV_387_0 ) , .A2 ( n43 ) , .ZN ( B[4] ) ) ;
nr02d0 U48 ( .A1 ( gre_a_INV_219_0 ) , .A2 ( n44 ) , .ZN ( B[3] ) ) ;
nr02d0 U49 ( .A1 ( gre_a_INV_479_0 ) , .A2 ( n45 ) , .ZN ( B[2] ) ) ;
nr02d0 U50 ( .A1 ( gre_a_INV_219_0 ) , .A2 ( n46 ) , .ZN ( B[1] ) ) ;
an02d0 U51 ( .A1 ( n26 ) , .A2 ( gre_a_INV_1471_0 ) , .Z ( B[15] ) ) ;
an02d0 U52 ( .A1 ( n25 ) , .A2 ( gre_a_INV_1471_0 ) , .Z ( B[14] ) ) ;
an02d0 U53 ( .A1 ( n24 ) , .A2 ( gre_a_INV_1471_0 ) , .Z ( B[13] ) ) ;
an02d0 U54 ( .A1 ( n23 ) , .A2 ( gre_a_INV_1471_0 ) , .Z ( B[12] ) ) ;
an02d0 U55 ( .A1 ( n22 ) , .A2 ( gre_a_INV_1471_0 ) , .Z ( B[11] ) ) ;
an02d0 U56 ( .A1 ( n21 ) , .A2 ( gre_a_INV_1471_0 ) , .Z ( B[10] ) ) ;
nr02d0 U57 ( .A1 ( gre_a_INV_1122_0 ) , .A2 ( n47 ) , .ZN ( B[0] ) ) ;
nd02d0 U58 ( .A1 ( n30 ) , .A2 ( n39 ) , .ZN ( n40 ) ) ;
nd02d0 U59 ( .A1 ( n29 ) , .A2 ( n39 ) , .ZN ( n41 ) ) ;
nd02d0 U60 ( .A1 ( n18 ) , .A2 ( n39 ) , .ZN ( n42 ) ) ;
nd02d0 U61 ( .A1 ( n17 ) , .A2 ( n39 ) , .ZN ( n43 ) ) ;
nd02d0 U62 ( .A1 ( \ML_int[3][3] ) , .A2 ( n39 ) , .ZN ( n44 ) ) ;
nd02d0 U63 ( .A1 ( \ML_int[3][2] ) , .A2 ( n39 ) , .ZN ( n45 ) ) ;
nd02d0 U64 ( .A1 ( \ML_int[3][1] ) , .A2 ( n39 ) , .ZN ( n46 ) ) ;
nd02d0 U65 ( .A1 ( \ML_int[3][0] ) , .A2 ( n39 ) , .ZN ( n47 ) ) ;
an02d0 U66 ( .A1 ( n27 ) , .A2 ( n38 ) , .Z ( \ML_int[3][3] ) ) ;
an02d0 U67 ( .A1 ( n28 ) , .A2 ( n38 ) , .Z ( \ML_int[3][2] ) ) ;
an02d0 U68 ( .A1 ( \ML_int[2][1] ) , .A2 ( n38 ) , .Z ( \ML_int[3][1] ) ) ;
an02d0 U69 ( .A1 ( \ML_int[2][0] ) , .A2 ( n38 ) , .Z ( \ML_int[3][0] ) ) ;
nr02d0 U70 ( .A1 ( n37 ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][1] ) ) ;
nr02d0 U71 ( .A1 ( SH[0] ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][0] ) ) ;
nr02d0 ctmTdsLR_1_1241 ( .A1 ( gre_a_INV_1471_0 ) , .A2 ( n45 ) , 
    .ZN ( B[18] ) ) ;
nr02d0 ctmTdsLR_1_1243 ( .A1 ( gre_a_INV_1471_0 ) , .A2 ( n44 ) , 
    .ZN ( B[19] ) ) ;
nr02d0 ctmTdsLR_1_1245 ( .A1 ( gre_a_INV_1471_0 ) , .A2 ( n43 ) , 
    .ZN ( B[20] ) ) ;
nr02d0 ctmTdsLR_1_1247 ( .A1 ( gre_a_INV_1471_0 ) , .A2 ( n42 ) , 
    .ZN ( B[21] ) ) ;
nr02d0 ctmTdsLR_1_1249 ( .A1 ( gre_a_INV_1471_0 ) , .A2 ( n41 ) , 
    .ZN ( B[22] ) ) ;
nr02d0 ctmTdsLR_1_1251 ( .A1 ( gre_a_INV_846_0 ) , .A2 ( n40 ) , 
    .ZN ( B[23] ) ) ;
endmodule


module addr_counter_WIDTH5_MAX_COUNT31_5 ( clk , rst , en , sensor_sel , 
    HFSNET_1 , HFSNET_2 , HFSNET_3 , HFSNET_4 , HFSNET_5 , HFSNET_6 , 
    HFSNET_7 , HFSNET_8 ) ;
input  clk ;
input  rst ;
input  en ;
output [31:0] sensor_sel ;
input  HFSNET_1 ;
input  HFSNET_2 ;
input  HFSNET_3 ;
input  HFSNET_4 ;
input  HFSNET_5 ;
input  HFSNET_6 ;
input  HFSNET_7 ;
input  HFSNET_8 ;

wire [4:0] cnt ;

oan211d1 U3 ( .C1 ( HFSNET_4 ) , .C2 ( gre_a_INV_1748_0 ) , .B ( n47 ) , 
    .A ( n46 ) , .ZN ( n40 ) ) ;
oan211d1 U7 ( .C1 ( HFSNET_4 ) , .C2 ( n35 ) , .B ( n45 ) , .A ( n46 ) , 
    .ZN ( n39 ) ) ;
oan211d1 U10 ( .C1 ( HFSNET_4 ) , .C2 ( n34 ) , .B ( n44 ) , .A ( n46 ) , 
    .ZN ( n38 ) ) ;
oan211d1 U12 ( .C1 ( HFSNET_4 ) , .C2 ( n33 ) , .B ( n43 ) , .A ( n46 ) , 
    .ZN ( n37 ) ) ;
oan211d1 U15 ( .C1 ( HFSNET_4 ) , .C2 ( n32 ) , .B ( n42 ) , .A ( n46 ) , 
    .ZN ( n36 ) ) ;
an04d0 U16 ( .A1 ( cnt[4] ) , .A2 ( cnt[3] ) , .A3 ( HFSNET_4 ) , 
    .A4 ( n41 ) , .Z ( n46 ) ) ;
an02d0 U22 ( .A1 ( N49 ) , .A2 ( HFSNET_3 ) , .Z ( N81 ) ) ;
an02d0 U23 ( .A1 ( N48 ) , .A2 ( HFSNET_4 ) , .Z ( N80 ) ) ;
an02d0 U24 ( .A1 ( N47 ) , .A2 ( HFSNET_3 ) , .Z ( N79 ) ) ;
an02d0 U25 ( .A1 ( N46 ) , .A2 ( HFSNET_4 ) , .Z ( N78 ) ) ;
an02d0 U26 ( .A1 ( N45 ) , .A2 ( HFSNET_3 ) , .Z ( N77 ) ) ;
an02d0 U27 ( .A1 ( N44 ) , .A2 ( HFSNET_3 ) , .Z ( N76 ) ) ;
an02d0 U28 ( .A1 ( N43 ) , .A2 ( HFSNET_3 ) , .Z ( N75 ) ) ;
an02d0 U29 ( .A1 ( N42 ) , .A2 ( HFSNET_3 ) , .Z ( N74 ) ) ;
an02d0 U30 ( .A1 ( N41 ) , .A2 ( HFSNET_3 ) , .Z ( N73 ) ) ;
an02d0 U31 ( .A1 ( N40 ) , .A2 ( en ) , .Z ( N72 ) ) ;
an02d0 U32 ( .A1 ( N39 ) , .A2 ( HFSNET_3 ) , .Z ( N71 ) ) ;
an02d0 U33 ( .A1 ( N38 ) , .A2 ( en ) , .Z ( N70 ) ) ;
an02d0 U34 ( .A1 ( N37 ) , .A2 ( HFSNET_3 ) , .Z ( N69 ) ) ;
an02d0 U35 ( .A1 ( N36 ) , .A2 ( en ) , .Z ( N68 ) ) ;
an02d0 U36 ( .A1 ( N35 ) , .A2 ( HFSNET_3 ) , .Z ( N67 ) ) ;
an02d0 U37 ( .A1 ( N34 ) , .A2 ( en ) , .Z ( N66 ) ) ;
an02d0 U38 ( .A1 ( N33 ) , .A2 ( HFSNET_3 ) , .Z ( N65 ) ) ;
an02d0 U39 ( .A1 ( N32 ) , .A2 ( en ) , .Z ( N64 ) ) ;
an02d0 U40 ( .A1 ( N31 ) , .A2 ( HFSNET_3 ) , .Z ( N63 ) ) ;
an02d0 U41 ( .A1 ( N30 ) , .A2 ( en ) , .Z ( N62 ) ) ;
an02d0 U42 ( .A1 ( N29 ) , .A2 ( HFSNET_3 ) , .Z ( N61 ) ) ;
an02d0 U43 ( .A1 ( N28 ) , .A2 ( en ) , .Z ( N60 ) ) ;
an02d0 U44 ( .A1 ( N27 ) , .A2 ( HFSNET_4 ) , .Z ( N59 ) ) ;
an02d0 U45 ( .A1 ( N26 ) , .A2 ( en ) , .Z ( N58 ) ) ;
an02d0 U46 ( .A1 ( N25 ) , .A2 ( HFSNET_4 ) , .Z ( N57 ) ) ;
an02d0 U47 ( .A1 ( N24 ) , .A2 ( en ) , .Z ( N56 ) ) ;
an02d0 U48 ( .A1 ( N23 ) , .A2 ( HFSNET_4 ) , .Z ( N55 ) ) ;
an02d0 U49 ( .A1 ( N22 ) , .A2 ( en ) , .Z ( N54 ) ) ;
an02d0 U50 ( .A1 ( N21 ) , .A2 ( HFSNET_4 ) , .Z ( N53 ) ) ;
an02d0 U51 ( .A1 ( N20 ) , .A2 ( en ) , .Z ( N52 ) ) ;
an02d0 U52 ( .A1 ( N19 ) , .A2 ( HFSNET_4 ) , .Z ( N51 ) ) ;
an02d0 U53 ( .A1 ( N18 ) , .A2 ( en ) , .Z ( N50 ) ) ;
addr_counter_WIDTH5_MAX_COUNT31_5_DW01_ash_0_DW01_ash_10 sll_320 (
    .A ( { 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b1 } ) ,
    .DATA_TC ( 1'b0 ) , .SH ( cnt ) , .SH_TC ( 1'b0 ) ,
    .B ( { N49 , N48 , N47 , N46 , N45 , N44 , N43 , N42 , N41 , N40 , N39 , 
        N38 , N37 , N36 , N35 , N34 , N33 , N32 , N31 , N30 , N29 , N28 , 
        N27 , N26 , N25 , N24 , N23 , N22 , N21 , N20 , N19 , N18 } ) ) ;
ah01d1 \add_313/U1_1_1 ( .A ( cnt[1] ) , .B ( cnt[0] ) , 
    .CO ( \add_313/carry[2] ) , .S ( N6 ) ) ;
ah01d1 \add_313/U1_1_2 ( .A ( cnt[2] ) , .B ( \add_313/carry[2] ) , 
    .CO ( \add_313/carry[3] ) , .S ( N7 ) ) ;
ah01d1 \add_313/U1_1_3 ( .A ( cnt[3] ) , .B ( \add_313/carry[3] ) , 
    .CO ( \add_313/carry[4] ) , .S ( N8 ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N50 ) , .CP ( clk ) , .CDN ( HFSNET_6 ) , 
    .Q ( sensor_sel[0] ) ) ;
dfcrq1 \sensor_sel_reg[31] ( .D ( N81 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_7 ) , .Q ( sensor_sel[31] ) ) ;
dfcrq1 \sensor_sel_reg[30] ( .D ( N80 ) , .CP ( clk ) , .CDN ( HFSNET_6 ) , 
    .Q ( sensor_sel[30] ) ) ;
dfcrq1 \sensor_sel_reg[29] ( .D ( N79 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[29] ) ) ;
dfcrq1 \sensor_sel_reg[28] ( .D ( N78 ) , .CP ( clk ) , .CDN ( HFSNET_6 ) , 
    .Q ( sensor_sel[28] ) ) ;
dfcrq1 \sensor_sel_reg[27] ( .D ( N77 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[27] ) ) ;
dfcrq1 \sensor_sel_reg[26] ( .D ( N76 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_7 ) , .Q ( sensor_sel[26] ) ) ;
dfcrq1 \sensor_sel_reg[25] ( .D ( N75 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[25] ) ) ;
dfcrq1 \sensor_sel_reg[24] ( .D ( N74 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_7 ) , .Q ( sensor_sel[24] ) ) ;
dfcrq1 \sensor_sel_reg[23] ( .D ( N73 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[23] ) ) ;
dfcrq1 \sensor_sel_reg[22] ( .D ( N72 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_7 ) , .Q ( sensor_sel[22] ) ) ;
dfcrq1 \sensor_sel_reg[21] ( .D ( N71 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[21] ) ) ;
dfcrq1 \sensor_sel_reg[20] ( .D ( N70 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_7 ) , .Q ( sensor_sel[20] ) ) ;
dfcrq1 \sensor_sel_reg[19] ( .D ( N69 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[19] ) ) ;
dfcrq1 \sensor_sel_reg[18] ( .D ( N68 ) , .CP ( clk ) , .CDN ( HFSNET_8 ) , 
    .Q ( sensor_sel[18] ) ) ;
dfcrq1 \sensor_sel_reg[17] ( .D ( N67 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[17] ) ) ;
dfcrq1 \sensor_sel_reg[16] ( .D ( N66 ) , .CP ( clk ) , .CDN ( HFSNET_8 ) , 
    .Q ( sensor_sel[16] ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N65 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N64 ) , .CP ( clk ) , .CDN ( HFSNET_7 ) , 
    .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N63 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N62 ) , .CP ( clk ) , .CDN ( HFSNET_7 ) , 
    .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N61 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N60 ) , .CP ( clk ) , .CDN ( HFSNET_8 ) , 
    .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N59 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N58 ) , .CP ( clk ) , .CDN ( HFSNET_8 ) , 
    .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N57 ) , .CP ( HFSNET_2 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N56 ) , .CP ( clk ) , .CDN ( HFSNET_8 ) , 
    .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N55 ) , .CP ( HFSNET_2 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N54 ) , .CP ( clk ) , .CDN ( HFSNET_8 ) , 
    .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N53 ) , .CP ( HFSNET_2 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N52 ) , .CP ( clk ) , .CDN ( HFSNET_8 ) , 
    .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N51 ) , .CP ( HFSNET_2 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[1] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n37 ) , .CP ( HFSNET_2 ) , .CDN ( rst ) , 
    .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[4] ( .D ( n40 ) , .CP ( clk ) , .CDN ( HFSNET_6 ) , 
    .Q ( cnt[4] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n36 ) , .CP ( HFSNET_2 ) , .CDN ( rst ) , 
    .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n38 ) , .CP ( clk ) , .CDN ( HFSNET_6 ) , 
    .Q ( cnt[2] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n39 ) , .CP ( clk ) , .CDN ( HFSNET_6 ) , 
    .Q ( cnt[3] ) ) ;
aon211d1 ctmTdsLR_1_1174 ( .C1 ( cnt[4] ) , .C2 ( tmp_net113 ) , 
    .B ( tmp_net114 ) , .A ( HFSNET_4 ) , .ZN ( n47 ) ) ;
inv0d0 ctmTdsLR_2_1175 ( .I ( \add_313/carry[4] ) , .ZN ( tmp_net113 ) ) ;
nr02d0 ctmTdsLR_3_1176 ( .A1 ( tmp_net113 ) , .A2 ( cnt[4] ) , 
    .ZN ( tmp_net114 ) ) ;
inv0d0 gre_a_INV_1748_inst_1621 ( .I ( cnt[4] ) , .ZN ( gre_a_INV_1748_0 ) ) ;
nd02d0 U59 ( .A1 ( N7 ) , .A2 ( HFSNET_4 ) , .ZN ( n44 ) ) ;
nd02d0 U60 ( .A1 ( N6 ) , .A2 ( HFSNET_4 ) , .ZN ( n43 ) ) ;
nr03d0 U63 ( .A1 ( n34 ) , .A2 ( n32 ) , .A3 ( n33 ) , .ZN ( n41 ) ) ;
nd02d0 U64 ( .A1 ( N8 ) , .A2 ( HFSNET_4 ) , .ZN ( n45 ) ) ;
inv0d0 U65 ( .I ( cnt[3] ) , .ZN ( n35 ) ) ;
nd12d0 U66 ( .A1 ( cnt[0] ) , .A2 ( HFSNET_4 ) , .ZN ( n42 ) ) ;
inv0d0 U67 ( .I ( cnt[2] ) , .ZN ( n34 ) ) ;
inv0d0 U68 ( .I ( cnt[0] ) , .ZN ( n32 ) ) ;
inv0d0 U69 ( .I ( cnt[1] ) , .ZN ( n33 ) ) ;
endmodule


module addr_counter_WIDTH5_MAX_COUNT31_6_DW01_ash_0_DW01_ash_11 ( A , 
    DATA_TC , SH , SH_TC , B ) ;
input  [31:0] A ;
input  DATA_TC ;
input  [4:0] SH ;
input  SH_TC ;
output [31:0] B ;

nr02d0 ctmTdsLR_1_1221 ( .A1 ( gre_a_INV_1028_0 ) , .A2 ( n47 ) , 
    .ZN ( B[16] ) ) ;
nr02d0 ctmTdsLR_1_1223 ( .A1 ( gre_a_INV_1028_0 ) , .A2 ( n46 ) , 
    .ZN ( B[17] ) ) ;
inv0d0 gre_a_INV_457_inst_1614 ( .I ( gre_a_INV_1028_0 ) , 
    .ZN ( gre_a_INV_457_0 ) ) ;
inv0d0 gre_a_INV_351_inst_1615 ( .I ( gre_a_INV_1028_0 ) , 
    .ZN ( gre_a_INV_351_0 ) ) ;
inv0d0 gre_a_INV_630_inst_1616 ( .I ( gre_a_INV_1028_0 ) , 
    .ZN ( gre_a_INV_630_0 ) ) ;
inv0d0 gre_a_INV_596_inst_1617 ( .I ( gre_a_INV_1028_0 ) , 
    .ZN ( gre_a_INV_596_0 ) ) ;
inv0d0 gre_a_INV_1028_inst_1618 ( .I ( SH[4] ) , .ZN ( gre_a_INV_1028_0 ) ) ;
inv0d0 gre_a_INV_1097_inst_1619 ( .I ( SH[4] ) , .ZN ( gre_a_INV_1097_0 ) ) ;
an02d0 U17 ( .A1 ( SH[4] ) , .A2 ( n19 ) , .Z ( B[24] ) ) ;
an02d0 U18 ( .A1 ( SH[4] ) , .A2 ( n20 ) , .Z ( B[25] ) ) ;
an02d0 U19 ( .A1 ( SH[4] ) , .A2 ( n21 ) , .Z ( B[26] ) ) ;
an02d0 U20 ( .A1 ( SH[4] ) , .A2 ( n22 ) , .Z ( B[27] ) ) ;
an02d0 U21 ( .A1 ( SH[4] ) , .A2 ( n23 ) , .Z ( B[28] ) ) ;
an02d0 U22 ( .A1 ( SH[4] ) , .A2 ( n24 ) , .Z ( B[29] ) ) ;
an02d0 U23 ( .A1 ( SH[4] ) , .A2 ( n25 ) , .Z ( B[30] ) ) ;
an02d0 U24 ( .A1 ( SH[4] ) , .A2 ( n26 ) , .Z ( B[31] ) ) ;
inv0d0 U25 ( .I ( SH[3] ) , .ZN ( n39 ) ) ;
inv0d0 U26 ( .I ( SH[2] ) , .ZN ( n38 ) ) ;
an02d0 U27 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][0] ) , .Z ( n17 ) ) ;
an02d0 U28 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][1] ) , .Z ( n18 ) ) ;
inv0d0 U29 ( .I ( SH[0] ) , .ZN ( n37 ) ) ;
an02d0 U30 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][0] ) , .Z ( n19 ) ) ;
an02d0 U31 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][1] ) , .Z ( n20 ) ) ;
an02d0 U32 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][2] ) , .Z ( n21 ) ) ;
an02d0 U33 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][3] ) , .Z ( n22 ) ) ;
an02d0 U34 ( .A1 ( SH[3] ) , .A2 ( n17 ) , .Z ( n23 ) ) ;
an02d0 U35 ( .A1 ( SH[3] ) , .A2 ( n18 ) , .Z ( n24 ) ) ;
an02d0 U36 ( .A1 ( SH[3] ) , .A2 ( n29 ) , .Z ( n25 ) ) ;
an02d0 U37 ( .A1 ( SH[3] ) , .A2 ( n30 ) , .Z ( n26 ) ) ;
an02d0 U38 ( .A1 ( SH[1] ) , .A2 ( SH[0] ) , .Z ( n27 ) ) ;
an02d0 U39 ( .A1 ( SH[1] ) , .A2 ( n37 ) , .Z ( n28 ) ) ;
an02d0 U40 ( .A1 ( SH[2] ) , .A2 ( n28 ) , .Z ( n29 ) ) ;
an02d0 U41 ( .A1 ( SH[2] ) , .A2 ( n27 ) , .Z ( n30 ) ) ;
an02d0 U42 ( .A1 ( n20 ) , .A2 ( gre_a_INV_1028_0 ) , .Z ( B[9] ) ) ;
an02d0 U43 ( .A1 ( n19 ) , .A2 ( gre_a_INV_1028_0 ) , .Z ( B[8] ) ) ;
nr02d0 U44 ( .A1 ( SH[4] ) , .A2 ( n40 ) , .ZN ( B[7] ) ) ;
nr02d0 U45 ( .A1 ( SH[4] ) , .A2 ( n41 ) , .ZN ( B[6] ) ) ;
nr02d0 U46 ( .A1 ( SH[4] ) , .A2 ( n42 ) , .ZN ( B[5] ) ) ;
nr02d0 U47 ( .A1 ( gre_a_INV_457_0 ) , .A2 ( n43 ) , .ZN ( B[4] ) ) ;
nr02d0 U48 ( .A1 ( gre_a_INV_596_0 ) , .A2 ( n44 ) , .ZN ( B[3] ) ) ;
nr02d0 U49 ( .A1 ( gre_a_INV_351_0 ) , .A2 ( n45 ) , .ZN ( B[2] ) ) ;
nr02d0 U50 ( .A1 ( gre_a_INV_630_0 ) , .A2 ( n46 ) , .ZN ( B[1] ) ) ;
an02d0 U51 ( .A1 ( n26 ) , .A2 ( gre_a_INV_1028_0 ) , .Z ( B[15] ) ) ;
an02d0 U52 ( .A1 ( n25 ) , .A2 ( gre_a_INV_1028_0 ) , .Z ( B[14] ) ) ;
an02d0 U53 ( .A1 ( n24 ) , .A2 ( gre_a_INV_1028_0 ) , .Z ( B[13] ) ) ;
an02d0 U54 ( .A1 ( n23 ) , .A2 ( gre_a_INV_1028_0 ) , .Z ( B[12] ) ) ;
an02d0 U55 ( .A1 ( n22 ) , .A2 ( gre_a_INV_1028_0 ) , .Z ( B[11] ) ) ;
an02d0 U56 ( .A1 ( n21 ) , .A2 ( gre_a_INV_1028_0 ) , .Z ( B[10] ) ) ;
nr02d0 U57 ( .A1 ( SH[4] ) , .A2 ( n47 ) , .ZN ( B[0] ) ) ;
nd02d0 U58 ( .A1 ( n30 ) , .A2 ( n39 ) , .ZN ( n40 ) ) ;
nd02d0 U59 ( .A1 ( n29 ) , .A2 ( n39 ) , .ZN ( n41 ) ) ;
nd02d0 U60 ( .A1 ( n18 ) , .A2 ( n39 ) , .ZN ( n42 ) ) ;
nd02d0 U61 ( .A1 ( n17 ) , .A2 ( n39 ) , .ZN ( n43 ) ) ;
nd02d0 U62 ( .A1 ( \ML_int[3][3] ) , .A2 ( n39 ) , .ZN ( n44 ) ) ;
nd02d0 U63 ( .A1 ( \ML_int[3][2] ) , .A2 ( n39 ) , .ZN ( n45 ) ) ;
nd02d0 U64 ( .A1 ( \ML_int[3][1] ) , .A2 ( n39 ) , .ZN ( n46 ) ) ;
nd02d0 U65 ( .A1 ( \ML_int[3][0] ) , .A2 ( n39 ) , .ZN ( n47 ) ) ;
an02d0 U66 ( .A1 ( n27 ) , .A2 ( n38 ) , .Z ( \ML_int[3][3] ) ) ;
an02d0 U67 ( .A1 ( n28 ) , .A2 ( n38 ) , .Z ( \ML_int[3][2] ) ) ;
an02d0 U68 ( .A1 ( \ML_int[2][1] ) , .A2 ( n38 ) , .Z ( \ML_int[3][1] ) ) ;
an02d0 U69 ( .A1 ( \ML_int[2][0] ) , .A2 ( n38 ) , .Z ( \ML_int[3][0] ) ) ;
nr02d0 U70 ( .A1 ( n37 ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][1] ) ) ;
nr02d0 U71 ( .A1 ( SH[0] ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][0] ) ) ;
nr02d0 ctmTdsLR_1_1225 ( .A1 ( gre_a_INV_1028_0 ) , .A2 ( n45 ) , 
    .ZN ( B[18] ) ) ;
nr02d0 ctmTdsLR_1_1227 ( .A1 ( gre_a_INV_1028_0 ) , .A2 ( n44 ) , 
    .ZN ( B[19] ) ) ;
nr02d0 ctmTdsLR_1_1229 ( .A1 ( gre_a_INV_1028_0 ) , .A2 ( n43 ) , 
    .ZN ( B[20] ) ) ;
nr02d0 ctmTdsLR_1_1231 ( .A1 ( gre_a_INV_1028_0 ) , .A2 ( n42 ) , 
    .ZN ( B[21] ) ) ;
nr02d0 ctmTdsLR_1_1233 ( .A1 ( gre_a_INV_1028_0 ) , .A2 ( n41 ) , 
    .ZN ( B[22] ) ) ;
nr02d0 ctmTdsLR_1_1235 ( .A1 ( gre_a_INV_1097_0 ) , .A2 ( n40 ) , 
    .ZN ( B[23] ) ) ;
endmodule


module addr_counter_WIDTH5_MAX_COUNT31_6 ( clk , rst , en , sensor_sel , 
    HFSNET_1 , HFSNET_2 , HFSNET_3 , HFSNET_4 , HFSNET_5 ) ;
input  clk ;
input  rst ;
input  en ;
output [31:0] sensor_sel ;
input  HFSNET_1 ;
input  HFSNET_2 ;
input  HFSNET_3 ;
input  HFSNET_4 ;
input  HFSNET_5 ;

wire [4:0] cnt ;

oan211d1 U3 ( .C1 ( HFSNET_4 ) , .C2 ( gre_a_INV_14_0 ) , .B ( n47 ) , 
    .A ( n46 ) , .ZN ( n40 ) ) ;
oan211d1 U7 ( .C1 ( HFSNET_4 ) , .C2 ( n35 ) , .B ( n45 ) , .A ( n46 ) , 
    .ZN ( n39 ) ) ;
oan211d1 U10 ( .C1 ( HFSNET_4 ) , .C2 ( n34 ) , .B ( n44 ) , .A ( n46 ) , 
    .ZN ( n38 ) ) ;
oan211d1 U12 ( .C1 ( HFSNET_4 ) , .C2 ( n33 ) , .B ( n43 ) , .A ( n46 ) , 
    .ZN ( n37 ) ) ;
oan211d1 U15 ( .C1 ( HFSNET_4 ) , .C2 ( n32 ) , .B ( n42 ) , .A ( n46 ) , 
    .ZN ( n36 ) ) ;
an04d0 U16 ( .A1 ( cnt[4] ) , .A2 ( cnt[3] ) , .A3 ( HFSNET_4 ) , 
    .A4 ( n41 ) , .Z ( n46 ) ) ;
an02d0 U22 ( .A1 ( N49 ) , .A2 ( HFSNET_4 ) , .Z ( N81 ) ) ;
an02d0 U23 ( .A1 ( N48 ) , .A2 ( HFSNET_2 ) , .Z ( N80 ) ) ;
an02d0 U24 ( .A1 ( N47 ) , .A2 ( HFSNET_4 ) , .Z ( N79 ) ) ;
an02d0 U25 ( .A1 ( N46 ) , .A2 ( HFSNET_2 ) , .Z ( N78 ) ) ;
an02d0 U26 ( .A1 ( N45 ) , .A2 ( HFSNET_4 ) , .Z ( N77 ) ) ;
an02d0 U27 ( .A1 ( N44 ) , .A2 ( HFSNET_3 ) , .Z ( N76 ) ) ;
an02d0 U28 ( .A1 ( N43 ) , .A2 ( HFSNET_4 ) , .Z ( N75 ) ) ;
an02d0 U29 ( .A1 ( N42 ) , .A2 ( HFSNET_3 ) , .Z ( N74 ) ) ;
an02d0 U30 ( .A1 ( N41 ) , .A2 ( HFSNET_4 ) , .Z ( N73 ) ) ;
an02d0 U31 ( .A1 ( N40 ) , .A2 ( HFSNET_3 ) , .Z ( N72 ) ) ;
an02d0 U32 ( .A1 ( N39 ) , .A2 ( HFSNET_3 ) , .Z ( N71 ) ) ;
an02d0 U33 ( .A1 ( N38 ) , .A2 ( en ) , .Z ( N70 ) ) ;
an02d0 U34 ( .A1 ( N37 ) , .A2 ( HFSNET_3 ) , .Z ( N69 ) ) ;
an02d0 U35 ( .A1 ( N36 ) , .A2 ( en ) , .Z ( N68 ) ) ;
an02d0 U36 ( .A1 ( N35 ) , .A2 ( HFSNET_3 ) , .Z ( N67 ) ) ;
an02d0 U37 ( .A1 ( N34 ) , .A2 ( en ) , .Z ( N66 ) ) ;
an02d0 U38 ( .A1 ( N33 ) , .A2 ( HFSNET_3 ) , .Z ( N65 ) ) ;
an02d0 U39 ( .A1 ( N32 ) , .A2 ( HFSNET_2 ) , .Z ( N64 ) ) ;
an02d0 U40 ( .A1 ( N31 ) , .A2 ( HFSNET_3 ) , .Z ( N63 ) ) ;
an02d0 U41 ( .A1 ( N30 ) , .A2 ( en ) , .Z ( N62 ) ) ;
an02d0 U42 ( .A1 ( N29 ) , .A2 ( HFSNET_3 ) , .Z ( N61 ) ) ;
an02d0 U43 ( .A1 ( N28 ) , .A2 ( en ) , .Z ( N60 ) ) ;
an02d0 U44 ( .A1 ( N27 ) , .A2 ( HFSNET_3 ) , .Z ( N59 ) ) ;
an02d0 U45 ( .A1 ( N26 ) , .A2 ( en ) , .Z ( N58 ) ) ;
an02d0 U46 ( .A1 ( N25 ) , .A2 ( HFSNET_3 ) , .Z ( N57 ) ) ;
an02d0 U47 ( .A1 ( N24 ) , .A2 ( en ) , .Z ( N56 ) ) ;
an02d0 U48 ( .A1 ( N23 ) , .A2 ( HFSNET_3 ) , .Z ( N55 ) ) ;
an02d0 U49 ( .A1 ( N22 ) , .A2 ( en ) , .Z ( N54 ) ) ;
an02d0 U50 ( .A1 ( N21 ) , .A2 ( HFSNET_3 ) , .Z ( N53 ) ) ;
an02d0 U51 ( .A1 ( N20 ) , .A2 ( en ) , .Z ( N52 ) ) ;
an02d0 U52 ( .A1 ( N19 ) , .A2 ( HFSNET_3 ) , .Z ( N51 ) ) ;
an02d0 U53 ( .A1 ( N18 ) , .A2 ( HFSNET_3 ) , .Z ( N50 ) ) ;
addr_counter_WIDTH5_MAX_COUNT31_6_DW01_ash_0_DW01_ash_11 sll_320 (
    .A ( { 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b1 } ) ,
    .DATA_TC ( 1'b0 ) , .SH ( cnt ) , .SH_TC ( 1'b0 ) ,
    .B ( { N49 , N48 , N47 , N46 , N45 , N44 , N43 , N42 , N41 , N40 , N39 , 
        N38 , N37 , N36 , N35 , N34 , N33 , N32 , N31 , N30 , N29 , N28 , 
        N27 , N26 , N25 , N24 , N23 , N22 , N21 , N20 , N19 , N18 } ) ) ;
ah01d1 \add_313/U1_1_1 ( .A ( cnt[1] ) , .B ( cnt[0] ) , 
    .CO ( \add_313/carry[2] ) , .S ( N6 ) ) ;
ah01d1 \add_313/U1_1_2 ( .A ( cnt[2] ) , .B ( \add_313/carry[2] ) , 
    .CO ( \add_313/carry[3] ) , .S ( N7 ) ) ;
ah01d1 \add_313/U1_1_3 ( .A ( cnt[3] ) , .B ( \add_313/carry[3] ) , 
    .CO ( \add_313/carry[4] ) , .S ( N8 ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N50 ) , .CP ( clk ) , .CDN ( HFSNET_5 ) , 
    .Q ( sensor_sel[0] ) ) ;
dfcrq1 \sensor_sel_reg[31] ( .D ( N81 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[31] ) ) ;
dfcrq1 \sensor_sel_reg[30] ( .D ( N80 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[30] ) ) ;
dfcrq1 \sensor_sel_reg[29] ( .D ( N79 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[29] ) ) ;
dfcrq1 \sensor_sel_reg[28] ( .D ( N78 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[28] ) ) ;
dfcrq1 \sensor_sel_reg[27] ( .D ( N77 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[27] ) ) ;
dfcrq1 \sensor_sel_reg[26] ( .D ( N76 ) , .CP ( clk ) , .CDN ( HFSNET_5 ) , 
    .Q ( sensor_sel[26] ) ) ;
dfcrq1 \sensor_sel_reg[25] ( .D ( N75 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[25] ) ) ;
dfcrq1 \sensor_sel_reg[24] ( .D ( N74 ) , .CP ( clk ) , .CDN ( HFSNET_5 ) , 
    .Q ( sensor_sel[24] ) ) ;
dfcrq1 \sensor_sel_reg[23] ( .D ( N73 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[23] ) ) ;
dfcrq1 \sensor_sel_reg[22] ( .D ( N72 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[22] ) ) ;
dfcrq1 \sensor_sel_reg[21] ( .D ( N71 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[21] ) ) ;
dfcrq1 \sensor_sel_reg[20] ( .D ( N70 ) , .CP ( clk ) , .CDN ( HFSNET_5 ) , 
    .Q ( sensor_sel[20] ) ) ;
dfcrq1 \sensor_sel_reg[19] ( .D ( N69 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[19] ) ) ;
dfcrq1 \sensor_sel_reg[18] ( .D ( N68 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[18] ) ) ;
dfcrq1 \sensor_sel_reg[17] ( .D ( N67 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[17] ) ) ;
dfcrq1 \sensor_sel_reg[16] ( .D ( N66 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[16] ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N65 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N64 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N63 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N62 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N61 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N60 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N59 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N58 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N57 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N56 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N55 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N54 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N53 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N52 ) , .CP ( clk ) , .CDN ( HFSNET_5 ) , 
    .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N51 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[1] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n37 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[4] ( .D ( n40 ) , .CP ( HFSNET_0 ) , .CDN ( HFSNET_5 ) , 
    .Q ( cnt[4] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n36 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n38 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( cnt[2] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n39 ) , .CP ( HFSNET_0 ) , .CDN ( HFSNET_5 ) , 
    .Q ( cnt[3] ) ) ;
aon211d1 ctmTdsLR_1_1171 ( .C1 ( cnt[4] ) , .C2 ( tmp_net111 ) , 
    .B ( tmp_net112 ) , .A ( HFSNET_4 ) , .ZN ( n47 ) ) ;
inv0d0 ctmTdsLR_2_1172 ( .I ( \add_313/carry[4] ) , .ZN ( tmp_net111 ) ) ;
nr02d0 ctmTdsLR_3_1173 ( .A1 ( tmp_net111 ) , .A2 ( cnt[4] ) , 
    .ZN ( tmp_net112 ) ) ;
inv0d0 gre_a_INV_14_inst_1613 ( .I ( cnt[4] ) , .ZN ( gre_a_INV_14_0 ) ) ;
buffd3 HFSBUF_326_32 ( .I ( HFSNET_1 ) , .Z ( HFSNET_0 ) ) ;
nd02d0 U59 ( .A1 ( N7 ) , .A2 ( HFSNET_4 ) , .ZN ( n44 ) ) ;
nd02d0 U60 ( .A1 ( N6 ) , .A2 ( HFSNET_4 ) , .ZN ( n43 ) ) ;
nr03d0 U63 ( .A1 ( n34 ) , .A2 ( n32 ) , .A3 ( n33 ) , .ZN ( n41 ) ) ;
nd02d0 U64 ( .A1 ( N8 ) , .A2 ( HFSNET_4 ) , .ZN ( n45 ) ) ;
inv0d0 U65 ( .I ( cnt[3] ) , .ZN ( n35 ) ) ;
nd12d0 U66 ( .A1 ( cnt[0] ) , .A2 ( HFSNET_4 ) , .ZN ( n42 ) ) ;
inv0d0 U67 ( .I ( cnt[2] ) , .ZN ( n34 ) ) ;
inv0d0 U68 ( .I ( cnt[0] ) , .ZN ( n32 ) ) ;
inv0d0 U69 ( .I ( cnt[1] ) , .ZN ( n33 ) ) ;
endmodule


module addr_counter_WIDTH5_MAX_COUNT31_7_DW01_ash_0_DW01_ash_12 ( A , 
    DATA_TC , SH , SH_TC , B ) ;
input  [31:0] A ;
input  DATA_TC ;
input  [4:0] SH ;
input  SH_TC ;
output [31:0] B ;

nr02d0 ctmTdsLR_1_1205 ( .A1 ( gre_a_INV_1393_0 ) , .A2 ( n47 ) , 
    .ZN ( B[16] ) ) ;
nr02d0 ctmTdsLR_1_1207 ( .A1 ( gre_a_INV_1393_0 ) , .A2 ( n46 ) , 
    .ZN ( B[17] ) ) ;
inv0d0 gre_a_INV_916_inst_1606 ( .I ( gre_a_INV_1240_0 ) , 
    .ZN ( gre_a_INV_916_0 ) ) ;
inv0d0 gre_a_INV_1240_inst_1607 ( .I ( gre_a_INV_1393_0 ) , 
    .ZN ( gre_a_INV_1240_0 ) ) ;
inv0d0 gre_a_INV_330_inst_1608 ( .I ( gre_a_INV_1393_0 ) , 
    .ZN ( gre_a_INV_330_0 ) ) ;
inv0d0 gre_a_INV_274_inst_1609 ( .I ( gre_a_INV_1393_0 ) , 
    .ZN ( gre_a_INV_274_0 ) ) ;
inv0d0 gre_a_INV_53_inst_1610 ( .I ( gre_a_INV_1393_0 ) , 
    .ZN ( gre_a_INV_53_0 ) ) ;
inv0d0 gre_a_INV_6_inst_1611 ( .I ( gre_a_INV_1393_0 ) , 
    .ZN ( gre_a_INV_6_0 ) ) ;
inv0d0 gre_a_INV_1393_inst_1612 ( .I ( SH[4] ) , .ZN ( gre_a_INV_1393_0 ) ) ;
an02d0 U17 ( .A1 ( gre_a_INV_1240_0 ) , .A2 ( n19 ) , .Z ( B[24] ) ) ;
an02d0 U18 ( .A1 ( gre_a_INV_1240_0 ) , .A2 ( n20 ) , .Z ( B[25] ) ) ;
an02d0 U19 ( .A1 ( gre_a_INV_1240_0 ) , .A2 ( n21 ) , .Z ( B[26] ) ) ;
an02d0 U20 ( .A1 ( gre_a_INV_1240_0 ) , .A2 ( n22 ) , .Z ( B[27] ) ) ;
an02d0 U21 ( .A1 ( gre_a_INV_1240_0 ) , .A2 ( n23 ) , .Z ( B[28] ) ) ;
an02d0 U22 ( .A1 ( gre_a_INV_1240_0 ) , .A2 ( n24 ) , .Z ( B[29] ) ) ;
an02d0 U23 ( .A1 ( gre_a_INV_1240_0 ) , .A2 ( n25 ) , .Z ( B[30] ) ) ;
an02d0 U24 ( .A1 ( gre_a_INV_1240_0 ) , .A2 ( n26 ) , .Z ( B[31] ) ) ;
inv0d0 U25 ( .I ( SH[3] ) , .ZN ( n39 ) ) ;
inv0d0 U26 ( .I ( SH[2] ) , .ZN ( n38 ) ) ;
an02d0 U27 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][0] ) , .Z ( n17 ) ) ;
an02d0 U28 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][1] ) , .Z ( n18 ) ) ;
inv0d0 U29 ( .I ( SH[0] ) , .ZN ( n37 ) ) ;
an02d0 U30 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][0] ) , .Z ( n19 ) ) ;
an02d0 U31 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][1] ) , .Z ( n20 ) ) ;
an02d0 U32 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][2] ) , .Z ( n21 ) ) ;
an02d0 U33 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][3] ) , .Z ( n22 ) ) ;
an02d0 U34 ( .A1 ( SH[3] ) , .A2 ( n17 ) , .Z ( n23 ) ) ;
an02d0 U35 ( .A1 ( SH[3] ) , .A2 ( n18 ) , .Z ( n24 ) ) ;
an02d0 U36 ( .A1 ( SH[3] ) , .A2 ( n29 ) , .Z ( n25 ) ) ;
an02d0 U37 ( .A1 ( SH[3] ) , .A2 ( n30 ) , .Z ( n26 ) ) ;
an02d0 U38 ( .A1 ( SH[1] ) , .A2 ( SH[0] ) , .Z ( n27 ) ) ;
an02d0 U39 ( .A1 ( SH[1] ) , .A2 ( n37 ) , .Z ( n28 ) ) ;
an02d0 U40 ( .A1 ( SH[2] ) , .A2 ( n28 ) , .Z ( n29 ) ) ;
an02d0 U41 ( .A1 ( SH[2] ) , .A2 ( n27 ) , .Z ( n30 ) ) ;
an02d0 U42 ( .A1 ( n20 ) , .A2 ( gre_a_INV_1393_0 ) , .Z ( B[9] ) ) ;
an02d0 U43 ( .A1 ( n19 ) , .A2 ( gre_a_INV_1393_0 ) , .Z ( B[8] ) ) ;
nr02d0 U44 ( .A1 ( SH[4] ) , .A2 ( n40 ) , .ZN ( B[7] ) ) ;
nr02d0 U45 ( .A1 ( SH[4] ) , .A2 ( n41 ) , .ZN ( B[6] ) ) ;
nr02d0 U46 ( .A1 ( gre_a_INV_1240_0 ) , .A2 ( n42 ) , .ZN ( B[5] ) ) ;
nr02d0 U47 ( .A1 ( gre_a_INV_6_0 ) , .A2 ( n43 ) , .ZN ( B[4] ) ) ;
nr02d0 U48 ( .A1 ( gre_a_INV_274_0 ) , .A2 ( n44 ) , .ZN ( B[3] ) ) ;
nr02d0 U49 ( .A1 ( gre_a_INV_53_0 ) , .A2 ( n45 ) , .ZN ( B[2] ) ) ;
nr02d0 U50 ( .A1 ( gre_a_INV_330_0 ) , .A2 ( n46 ) , .ZN ( B[1] ) ) ;
an02d0 U51 ( .A1 ( n26 ) , .A2 ( gre_a_INV_1393_0 ) , .Z ( B[15] ) ) ;
an02d0 U52 ( .A1 ( n25 ) , .A2 ( gre_a_INV_1393_0 ) , .Z ( B[14] ) ) ;
an02d0 U53 ( .A1 ( n24 ) , .A2 ( gre_a_INV_1393_0 ) , .Z ( B[13] ) ) ;
an02d0 U54 ( .A1 ( n23 ) , .A2 ( gre_a_INV_1393_0 ) , .Z ( B[12] ) ) ;
an02d0 U55 ( .A1 ( n22 ) , .A2 ( gre_a_INV_1393_0 ) , .Z ( B[11] ) ) ;
an02d0 U56 ( .A1 ( n21 ) , .A2 ( gre_a_INV_1393_0 ) , .Z ( B[10] ) ) ;
nr02d0 U57 ( .A1 ( gre_a_INV_1240_0 ) , .A2 ( n47 ) , .ZN ( B[0] ) ) ;
nd02d0 U58 ( .A1 ( n30 ) , .A2 ( n39 ) , .ZN ( n40 ) ) ;
nd02d0 U59 ( .A1 ( n29 ) , .A2 ( n39 ) , .ZN ( n41 ) ) ;
nd02d0 U60 ( .A1 ( n18 ) , .A2 ( n39 ) , .ZN ( n42 ) ) ;
nd02d0 U61 ( .A1 ( n17 ) , .A2 ( n39 ) , .ZN ( n43 ) ) ;
nd02d0 U62 ( .A1 ( \ML_int[3][3] ) , .A2 ( n39 ) , .ZN ( n44 ) ) ;
nd02d0 U63 ( .A1 ( \ML_int[3][2] ) , .A2 ( n39 ) , .ZN ( n45 ) ) ;
nd02d0 U64 ( .A1 ( \ML_int[3][1] ) , .A2 ( n39 ) , .ZN ( n46 ) ) ;
nd02d0 U65 ( .A1 ( \ML_int[3][0] ) , .A2 ( n39 ) , .ZN ( n47 ) ) ;
an02d0 U66 ( .A1 ( n27 ) , .A2 ( n38 ) , .Z ( \ML_int[3][3] ) ) ;
an02d0 U67 ( .A1 ( n28 ) , .A2 ( n38 ) , .Z ( \ML_int[3][2] ) ) ;
an02d0 U68 ( .A1 ( \ML_int[2][1] ) , .A2 ( n38 ) , .Z ( \ML_int[3][1] ) ) ;
an02d0 U69 ( .A1 ( \ML_int[2][0] ) , .A2 ( n38 ) , .Z ( \ML_int[3][0] ) ) ;
nr02d0 U70 ( .A1 ( n37 ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][1] ) ) ;
nr02d0 U71 ( .A1 ( SH[0] ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][0] ) ) ;
nr02d0 ctmTdsLR_1_1209 ( .A1 ( gre_a_INV_1393_0 ) , .A2 ( n45 ) , 
    .ZN ( B[18] ) ) ;
nr02d0 ctmTdsLR_1_1211 ( .A1 ( gre_a_INV_1393_0 ) , .A2 ( n44 ) , 
    .ZN ( B[19] ) ) ;
nr02d0 ctmTdsLR_1_1213 ( .A1 ( gre_a_INV_1393_0 ) , .A2 ( n43 ) , 
    .ZN ( B[20] ) ) ;
nr02d0 ctmTdsLR_1_1215 ( .A1 ( gre_a_INV_1393_0 ) , .A2 ( n42 ) , 
    .ZN ( B[21] ) ) ;
nr02d0 ctmTdsLR_1_1217 ( .A1 ( gre_a_INV_1393_0 ) , .A2 ( n41 ) , 
    .ZN ( B[22] ) ) ;
nr02d0 ctmTdsLR_1_1219 ( .A1 ( gre_a_INV_916_0 ) , .A2 ( n40 ) , 
    .ZN ( B[23] ) ) ;
endmodule


module addr_counter_WIDTH5_MAX_COUNT31_7 ( clk , rst , en , sensor_sel , 
    HFSNET_1 , HFSNET_2 , HFSNET_3 , HFSNET_4 , HFSNET_5 , HFSNET_6 ) ;
input  clk ;
input  rst ;
input  en ;
output [31:0] sensor_sel ;
input  HFSNET_1 ;
input  HFSNET_2 ;
input  HFSNET_3 ;
input  HFSNET_4 ;
input  HFSNET_5 ;
input  HFSNET_6 ;

wire [4:0] cnt ;

oan211d1 U3 ( .C1 ( HFSNET_2 ) , .C2 ( gre_a_INV_1736_0 ) , .B ( n47 ) , 
    .A ( n46 ) , .ZN ( n40 ) ) ;
oan211d1 U7 ( .C1 ( HFSNET_2 ) , .C2 ( n35 ) , .B ( n45 ) , .A ( n46 ) , 
    .ZN ( n39 ) ) ;
oan211d1 U10 ( .C1 ( HFSNET_2 ) , .C2 ( n34 ) , .B ( n44 ) , .A ( n46 ) , 
    .ZN ( n38 ) ) ;
oan211d1 U12 ( .C1 ( HFSNET_2 ) , .C2 ( n33 ) , .B ( n43 ) , .A ( n46 ) , 
    .ZN ( n37 ) ) ;
oan211d1 U15 ( .C1 ( HFSNET_2 ) , .C2 ( n32 ) , .B ( n42 ) , .A ( n46 ) , 
    .ZN ( n36 ) ) ;
an04d0 U16 ( .A1 ( cnt[4] ) , .A2 ( cnt[3] ) , .A3 ( HFSNET_2 ) , 
    .A4 ( n41 ) , .Z ( n46 ) ) ;
an02d0 U22 ( .A1 ( N49 ) , .A2 ( HFSNET_2 ) , .Z ( N81 ) ) ;
an02d0 U23 ( .A1 ( N48 ) , .A2 ( HFSNET_2 ) , .Z ( N80 ) ) ;
an02d0 U24 ( .A1 ( N47 ) , .A2 ( en ) , .Z ( N79 ) ) ;
an02d0 U25 ( .A1 ( N46 ) , .A2 ( HFSNET_2 ) , .Z ( N78 ) ) ;
an02d0 U26 ( .A1 ( N45 ) , .A2 ( en ) , .Z ( N77 ) ) ;
an02d0 U27 ( .A1 ( N44 ) , .A2 ( HFSNET_2 ) , .Z ( N76 ) ) ;
an02d0 U28 ( .A1 ( N43 ) , .A2 ( en ) , .Z ( N75 ) ) ;
an02d0 U29 ( .A1 ( N42 ) , .A2 ( HFSNET_2 ) , .Z ( N74 ) ) ;
an02d0 U30 ( .A1 ( N41 ) , .A2 ( en ) , .Z ( N73 ) ) ;
an02d0 U31 ( .A1 ( N40 ) , .A2 ( HFSNET_2 ) , .Z ( N72 ) ) ;
an02d0 U32 ( .A1 ( N39 ) , .A2 ( en ) , .Z ( N71 ) ) ;
an02d0 U33 ( .A1 ( N38 ) , .A2 ( HFSNET_2 ) , .Z ( N70 ) ) ;
an02d0 U34 ( .A1 ( N37 ) , .A2 ( en ) , .Z ( N69 ) ) ;
an02d0 U35 ( .A1 ( N36 ) , .A2 ( HFSNET_2 ) , .Z ( N68 ) ) ;
an02d0 U36 ( .A1 ( N35 ) , .A2 ( en ) , .Z ( N67 ) ) ;
an02d0 U37 ( .A1 ( N34 ) , .A2 ( HFSNET_2 ) , .Z ( N66 ) ) ;
an02d0 U38 ( .A1 ( N33 ) , .A2 ( HFSNET_2 ) , .Z ( N65 ) ) ;
an02d0 U39 ( .A1 ( N32 ) , .A2 ( HFSNET_2 ) , .Z ( N64 ) ) ;
an02d0 U40 ( .A1 ( N31 ) , .A2 ( en ) , .Z ( N63 ) ) ;
an02d0 U41 ( .A1 ( N30 ) , .A2 ( HFSNET_2 ) , .Z ( N62 ) ) ;
an02d0 U42 ( .A1 ( N29 ) , .A2 ( en ) , .Z ( N61 ) ) ;
an02d0 U43 ( .A1 ( N28 ) , .A2 ( HFSNET_2 ) , .Z ( N60 ) ) ;
an02d0 U44 ( .A1 ( N27 ) , .A2 ( en ) , .Z ( N59 ) ) ;
an02d0 U45 ( .A1 ( N26 ) , .A2 ( HFSNET_2 ) , .Z ( N58 ) ) ;
an02d0 U46 ( .A1 ( N25 ) , .A2 ( en ) , .Z ( N57 ) ) ;
an02d0 U47 ( .A1 ( N24 ) , .A2 ( HFSNET_2 ) , .Z ( N56 ) ) ;
an02d0 U48 ( .A1 ( N23 ) , .A2 ( en ) , .Z ( N55 ) ) ;
an02d0 U49 ( .A1 ( N22 ) , .A2 ( HFSNET_2 ) , .Z ( N54 ) ) ;
an02d0 U50 ( .A1 ( N21 ) , .A2 ( en ) , .Z ( N53 ) ) ;
an02d0 U51 ( .A1 ( N20 ) , .A2 ( HFSNET_2 ) , .Z ( N52 ) ) ;
an02d0 U52 ( .A1 ( N19 ) , .A2 ( en ) , .Z ( N51 ) ) ;
an02d0 U53 ( .A1 ( N18 ) , .A2 ( HFSNET_2 ) , .Z ( N50 ) ) ;
addr_counter_WIDTH5_MAX_COUNT31_7_DW01_ash_0_DW01_ash_12 sll_320 (
    .A ( { 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b1 } ) ,
    .DATA_TC ( 1'b0 ) , .SH ( cnt ) , .SH_TC ( 1'b0 ) ,
    .B ( { N49 , N48 , N47 , N46 , N45 , N44 , N43 , N42 , N41 , N40 , N39 , 
        N38 , N37 , N36 , N35 , N34 , N33 , N32 , N31 , N30 , N29 , N28 , 
        N27 , N26 , N25 , N24 , N23 , N22 , N21 , N20 , N19 , N18 } ) ) ;
ah01d1 \add_313/U1_1_1 ( .A ( cnt[1] ) , .B ( cnt[0] ) , 
    .CO ( \add_313/carry[2] ) , .S ( N6 ) ) ;
ah01d1 \add_313/U1_1_2 ( .A ( cnt[2] ) , .B ( \add_313/carry[2] ) , 
    .CO ( \add_313/carry[3] ) , .S ( N7 ) ) ;
ah01d1 \add_313/U1_1_3 ( .A ( cnt[3] ) , .B ( \add_313/carry[3] ) , 
    .CO ( \add_313/carry[4] ) , .S ( N8 ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N50 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_6 ) , .Q ( sensor_sel[0] ) ) ;
dfcrq1 \sensor_sel_reg[31] ( .D ( N81 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[31] ) ) ;
dfcrq1 \sensor_sel_reg[30] ( .D ( N80 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_6 ) , .Q ( sensor_sel[30] ) ) ;
dfcrq1 \sensor_sel_reg[29] ( .D ( N79 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[29] ) ) ;
dfcrq1 \sensor_sel_reg[28] ( .D ( N78 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_6 ) , .Q ( sensor_sel[28] ) ) ;
dfcrq1 \sensor_sel_reg[27] ( .D ( N77 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[27] ) ) ;
dfcrq1 \sensor_sel_reg[26] ( .D ( N76 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[26] ) ) ;
dfcrq1 \sensor_sel_reg[25] ( .D ( N75 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[25] ) ) ;
dfcrq1 \sensor_sel_reg[24] ( .D ( N74 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[24] ) ) ;
dfcrq1 \sensor_sel_reg[23] ( .D ( N73 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[23] ) ) ;
dfcrq1 \sensor_sel_reg[22] ( .D ( N72 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[22] ) ) ;
dfcrq1 \sensor_sel_reg[21] ( .D ( N71 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[21] ) ) ;
dfcrq1 \sensor_sel_reg[20] ( .D ( N70 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[20] ) ) ;
dfcrq1 \sensor_sel_reg[19] ( .D ( N69 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[19] ) ) ;
dfcrq1 \sensor_sel_reg[18] ( .D ( N68 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[18] ) ) ;
dfcrq1 \sensor_sel_reg[17] ( .D ( N67 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[17] ) ) ;
dfcrq1 \sensor_sel_reg[16] ( .D ( N66 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_6 ) , .Q ( sensor_sel[16] ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N65 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N64 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_6 ) , .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N63 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N62 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_6 ) , .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N61 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N60 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_6 ) , .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N59 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N58 ) , .CP ( clk ) , .CDN ( HFSNET_4 ) , 
    .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N57 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N56 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_4 ) , .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N55 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N54 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_4 ) , .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N53 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N52 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_6 ) , .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N51 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[1] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n37 ) , .CP ( HFSNET_0 ) , .CDN ( HFSNET_5 ) , 
    .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[4] ( .D ( n40 ) , .CP ( HFSNET_1 ) , .CDN ( HFSNET_6 ) , 
    .Q ( cnt[4] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n36 ) , .CP ( HFSNET_0 ) , .CDN ( HFSNET_6 ) , 
    .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n38 ) , .CP ( HFSNET_0 ) , .CDN ( HFSNET_5 ) , 
    .Q ( cnt[2] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n39 ) , .CP ( HFSNET_1 ) , .CDN ( HFSNET_6 ) , 
    .Q ( cnt[3] ) ) ;
aon211d1 ctmTdsLR_1_1168 ( .C1 ( cnt[4] ) , .C2 ( tmp_net109 ) , 
    .B ( tmp_net110 ) , .A ( HFSNET_2 ) , .ZN ( n47 ) ) ;
inv0d0 ctmTdsLR_2_1169 ( .I ( \add_313/carry[4] ) , .ZN ( tmp_net109 ) ) ;
nr02d0 ctmTdsLR_3_1170 ( .A1 ( tmp_net109 ) , .A2 ( cnt[4] ) , 
    .ZN ( tmp_net110 ) ) ;
inv0d0 gre_a_INV_1736_inst_1605 ( .I ( cnt[4] ) , .ZN ( gre_a_INV_1736_0 ) ) ;
buffd3 HFSBUF_415_48 ( .I ( HFSNET_1 ) , .Z ( HFSNET_0 ) ) ;
nd02d0 U59 ( .A1 ( N7 ) , .A2 ( HFSNET_2 ) , .ZN ( n44 ) ) ;
nd02d0 U60 ( .A1 ( N6 ) , .A2 ( HFSNET_2 ) , .ZN ( n43 ) ) ;
nr03d0 U63 ( .A1 ( n34 ) , .A2 ( n32 ) , .A3 ( n33 ) , .ZN ( n41 ) ) ;
nd02d0 U64 ( .A1 ( N8 ) , .A2 ( HFSNET_2 ) , .ZN ( n45 ) ) ;
inv0d0 U65 ( .I ( cnt[3] ) , .ZN ( n35 ) ) ;
nd12d0 U66 ( .A1 ( cnt[0] ) , .A2 ( HFSNET_2 ) , .ZN ( n42 ) ) ;
inv0d0 U67 ( .I ( cnt[2] ) , .ZN ( n34 ) ) ;
inv0d0 U68 ( .I ( cnt[0] ) , .ZN ( n32 ) ) ;
inv0d0 U69 ( .I ( cnt[1] ) , .ZN ( n33 ) ) ;
endmodule


module addr_counter_WIDTH5_MAX_COUNT31_0_DW01_ash_0_DW01_ash_13 ( A , 
    DATA_TC , SH , SH_TC , B ) ;
input  [31:0] A ;
input  DATA_TC ;
input  [4:0] SH ;
input  SH_TC ;
output [31:0] B ;

nr02d0 ctmTdsLR_1_1189 ( .A1 ( gre_a_INV_1366_0 ) , .A2 ( n47 ) , 
    .ZN ( B[16] ) ) ;
nr02d0 ctmTdsLR_1_1191 ( .A1 ( gre_a_INV_1366_0 ) , .A2 ( n46 ) , 
    .ZN ( B[17] ) ) ;
inv0d0 gre_a_INV_1089_inst_1598 ( .I ( gre_a_INV_1269_0 ) , 
    .ZN ( gre_a_INV_1089_0 ) ) ;
inv0d0 gre_a_INV_1269_inst_1599 ( .I ( gre_a_INV_1366_0 ) , 
    .ZN ( gre_a_INV_1269_0 ) ) ;
inv0d0 gre_a_INV_562_inst_1600 ( .I ( gre_a_INV_1366_0 ) , 
    .ZN ( gre_a_INV_562_0 ) ) ;
inv0d0 gre_a_INV_429_inst_1601 ( .I ( gre_a_INV_1366_0 ) , 
    .ZN ( gre_a_INV_429_0 ) ) ;
inv0d0 gre_a_INV_214_inst_1602 ( .I ( gre_a_INV_1366_0 ) , 
    .ZN ( gre_a_INV_214_0 ) ) ;
inv0d0 gre_a_INV_358_inst_1603 ( .I ( gre_a_INV_1366_0 ) , 
    .ZN ( gre_a_INV_358_0 ) ) ;
inv0d0 gre_a_INV_1366_inst_1604 ( .I ( SH[4] ) , .ZN ( gre_a_INV_1366_0 ) ) ;
an02d0 U17 ( .A1 ( gre_a_INV_1269_0 ) , .A2 ( n19 ) , .Z ( B[24] ) ) ;
an02d0 U18 ( .A1 ( gre_a_INV_1269_0 ) , .A2 ( n20 ) , .Z ( B[25] ) ) ;
an02d0 U19 ( .A1 ( gre_a_INV_1269_0 ) , .A2 ( n21 ) , .Z ( B[26] ) ) ;
an02d0 U20 ( .A1 ( gre_a_INV_1269_0 ) , .A2 ( n22 ) , .Z ( B[27] ) ) ;
an02d0 U21 ( .A1 ( gre_a_INV_1269_0 ) , .A2 ( n23 ) , .Z ( B[28] ) ) ;
an02d0 U22 ( .A1 ( gre_a_INV_1269_0 ) , .A2 ( n24 ) , .Z ( B[29] ) ) ;
an02d0 U23 ( .A1 ( gre_a_INV_1269_0 ) , .A2 ( n25 ) , .Z ( B[30] ) ) ;
an02d0 U24 ( .A1 ( gre_a_INV_1269_0 ) , .A2 ( n26 ) , .Z ( B[31] ) ) ;
inv0d0 U25 ( .I ( SH[3] ) , .ZN ( n39 ) ) ;
inv0d0 U26 ( .I ( SH[2] ) , .ZN ( n38 ) ) ;
an02d0 U27 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][0] ) , .Z ( n17 ) ) ;
an02d0 U28 ( .A1 ( SH[2] ) , .A2 ( \ML_int[2][1] ) , .Z ( n18 ) ) ;
inv0d0 U29 ( .I ( SH[0] ) , .ZN ( n37 ) ) ;
an02d0 U30 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][0] ) , .Z ( n19 ) ) ;
an02d0 U31 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][1] ) , .Z ( n20 ) ) ;
an02d0 U32 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][2] ) , .Z ( n21 ) ) ;
an02d0 U33 ( .A1 ( SH[3] ) , .A2 ( \ML_int[3][3] ) , .Z ( n22 ) ) ;
an02d0 U34 ( .A1 ( SH[3] ) , .A2 ( n17 ) , .Z ( n23 ) ) ;
an02d0 U35 ( .A1 ( SH[3] ) , .A2 ( n18 ) , .Z ( n24 ) ) ;
an02d0 U36 ( .A1 ( SH[3] ) , .A2 ( n29 ) , .Z ( n25 ) ) ;
an02d0 U37 ( .A1 ( SH[3] ) , .A2 ( n30 ) , .Z ( n26 ) ) ;
an02d0 U38 ( .A1 ( SH[1] ) , .A2 ( SH[0] ) , .Z ( n27 ) ) ;
an02d0 U39 ( .A1 ( SH[1] ) , .A2 ( n37 ) , .Z ( n28 ) ) ;
an02d0 U40 ( .A1 ( SH[2] ) , .A2 ( n28 ) , .Z ( n29 ) ) ;
an02d0 U41 ( .A1 ( SH[2] ) , .A2 ( n27 ) , .Z ( n30 ) ) ;
an02d0 U42 ( .A1 ( n20 ) , .A2 ( gre_a_INV_1366_0 ) , .Z ( B[9] ) ) ;
an02d0 U43 ( .A1 ( n19 ) , .A2 ( gre_a_INV_1366_0 ) , .Z ( B[8] ) ) ;
nr02d0 U44 ( .A1 ( SH[4] ) , .A2 ( n40 ) , .ZN ( B[7] ) ) ;
nr02d0 U45 ( .A1 ( SH[4] ) , .A2 ( n41 ) , .ZN ( B[6] ) ) ;
nr02d0 U46 ( .A1 ( gre_a_INV_1269_0 ) , .A2 ( n42 ) , .ZN ( B[5] ) ) ;
nr02d0 U47 ( .A1 ( gre_a_INV_429_0 ) , .A2 ( n43 ) , .ZN ( B[4] ) ) ;
nr02d0 U48 ( .A1 ( gre_a_INV_214_0 ) , .A2 ( n44 ) , .ZN ( B[3] ) ) ;
nr02d0 U49 ( .A1 ( gre_a_INV_562_0 ) , .A2 ( n45 ) , .ZN ( B[2] ) ) ;
nr02d0 U50 ( .A1 ( gre_a_INV_358_0 ) , .A2 ( n46 ) , .ZN ( B[1] ) ) ;
an02d0 U51 ( .A1 ( n26 ) , .A2 ( gre_a_INV_1366_0 ) , .Z ( B[15] ) ) ;
an02d0 U52 ( .A1 ( n25 ) , .A2 ( gre_a_INV_1366_0 ) , .Z ( B[14] ) ) ;
an02d0 U53 ( .A1 ( n24 ) , .A2 ( gre_a_INV_1366_0 ) , .Z ( B[13] ) ) ;
an02d0 U54 ( .A1 ( n23 ) , .A2 ( gre_a_INV_1366_0 ) , .Z ( B[12] ) ) ;
an02d0 U55 ( .A1 ( n22 ) , .A2 ( gre_a_INV_1366_0 ) , .Z ( B[11] ) ) ;
an02d0 U56 ( .A1 ( n21 ) , .A2 ( gre_a_INV_1366_0 ) , .Z ( B[10] ) ) ;
nr02d0 U57 ( .A1 ( gre_a_INV_1269_0 ) , .A2 ( n47 ) , .ZN ( B[0] ) ) ;
nd02d0 U58 ( .A1 ( n30 ) , .A2 ( n39 ) , .ZN ( n40 ) ) ;
nd02d0 U59 ( .A1 ( n29 ) , .A2 ( n39 ) , .ZN ( n41 ) ) ;
nd02d0 U60 ( .A1 ( n18 ) , .A2 ( n39 ) , .ZN ( n42 ) ) ;
nd02d0 U61 ( .A1 ( n17 ) , .A2 ( n39 ) , .ZN ( n43 ) ) ;
nd02d0 U62 ( .A1 ( \ML_int[3][3] ) , .A2 ( n39 ) , .ZN ( n44 ) ) ;
nd02d0 U63 ( .A1 ( \ML_int[3][2] ) , .A2 ( n39 ) , .ZN ( n45 ) ) ;
nd02d0 U64 ( .A1 ( \ML_int[3][1] ) , .A2 ( n39 ) , .ZN ( n46 ) ) ;
nd02d0 U65 ( .A1 ( \ML_int[3][0] ) , .A2 ( n39 ) , .ZN ( n47 ) ) ;
an02d0 U66 ( .A1 ( n27 ) , .A2 ( n38 ) , .Z ( \ML_int[3][3] ) ) ;
an02d0 U67 ( .A1 ( n28 ) , .A2 ( n38 ) , .Z ( \ML_int[3][2] ) ) ;
an02d0 U68 ( .A1 ( \ML_int[2][1] ) , .A2 ( n38 ) , .Z ( \ML_int[3][1] ) ) ;
an02d0 U69 ( .A1 ( \ML_int[2][0] ) , .A2 ( n38 ) , .Z ( \ML_int[3][0] ) ) ;
nr02d0 U70 ( .A1 ( n37 ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][1] ) ) ;
nr02d0 U71 ( .A1 ( SH[0] ) , .A2 ( SH[1] ) , .ZN ( \ML_int[2][0] ) ) ;
nr02d0 ctmTdsLR_1_1193 ( .A1 ( gre_a_INV_1366_0 ) , .A2 ( n45 ) , 
    .ZN ( B[18] ) ) ;
nr02d0 ctmTdsLR_1_1195 ( .A1 ( gre_a_INV_1366_0 ) , .A2 ( n44 ) , 
    .ZN ( B[19] ) ) ;
nr02d0 ctmTdsLR_1_1197 ( .A1 ( gre_a_INV_1366_0 ) , .A2 ( n43 ) , 
    .ZN ( B[20] ) ) ;
nr02d0 ctmTdsLR_1_1199 ( .A1 ( gre_a_INV_1366_0 ) , .A2 ( n42 ) , 
    .ZN ( B[21] ) ) ;
nr02d0 ctmTdsLR_1_1201 ( .A1 ( gre_a_INV_1366_0 ) , .A2 ( n41 ) , 
    .ZN ( B[22] ) ) ;
nr02d0 ctmTdsLR_1_1203 ( .A1 ( gre_a_INV_1089_0 ) , .A2 ( n40 ) , 
    .ZN ( B[23] ) ) ;
endmodule


module addr_counter_WIDTH5_MAX_COUNT31_0 ( clk , rst , en , sensor_sel , 
    HFSNET_0 , HFSNET_1 , HFSNET_2 , HFSNET_3 , HFSNET_4 ) ;
input  clk ;
input  rst ;
input  en ;
output [31:0] sensor_sel ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;
input  HFSNET_3 ;
input  HFSNET_4 ;

wire [4:0] cnt ;

oan211d1 U3 ( .C1 ( HFSNET_1 ) , .C2 ( gre_a_INV_14_0 ) , .B ( n4 ) , 
    .A ( n5 ) , .ZN ( n15 ) ) ;
oan211d1 U7 ( .C1 ( HFSNET_1 ) , .C2 ( n35 ) , .B ( n7 ) , .A ( n5 ) , 
    .ZN ( n16 ) ) ;
oan211d1 U10 ( .C1 ( HFSNET_1 ) , .C2 ( n34 ) , .B ( n9 ) , .A ( n5 ) , 
    .ZN ( n17 ) ) ;
oan211d1 U12 ( .C1 ( HFSNET_1 ) , .C2 ( n33 ) , .B ( n11 ) , .A ( n5 ) , 
    .ZN ( n18 ) ) ;
oan211d1 U15 ( .C1 ( HFSNET_1 ) , .C2 ( n32 ) , .B ( n13 ) , .A ( n5 ) , 
    .ZN ( n20 ) ) ;
an04d0 U16 ( .A1 ( cnt[4] ) , .A2 ( cnt[3] ) , .A3 ( HFSNET_1 ) , 
    .A4 ( n14 ) , .Z ( n5 ) ) ;
an02d0 U22 ( .A1 ( N49 ) , .A2 ( HFSNET_1 ) , .Z ( N81 ) ) ;
an02d0 U23 ( .A1 ( N48 ) , .A2 ( HFSNET_1 ) , .Z ( N80 ) ) ;
an02d0 U24 ( .A1 ( N47 ) , .A2 ( en ) , .Z ( N79 ) ) ;
an02d0 U25 ( .A1 ( N46 ) , .A2 ( HFSNET_1 ) , .Z ( N78 ) ) ;
an02d0 U26 ( .A1 ( N45 ) , .A2 ( en ) , .Z ( N77 ) ) ;
an02d0 U27 ( .A1 ( N44 ) , .A2 ( en ) , .Z ( N76 ) ) ;
an02d0 U28 ( .A1 ( N43 ) , .A2 ( en ) , .Z ( N75 ) ) ;
an02d0 U29 ( .A1 ( N42 ) , .A2 ( HFSNET_1 ) , .Z ( N74 ) ) ;
an02d0 U30 ( .A1 ( N41 ) , .A2 ( en ) , .Z ( N73 ) ) ;
an02d0 U31 ( .A1 ( N40 ) , .A2 ( HFSNET_1 ) , .Z ( N72 ) ) ;
an02d0 U32 ( .A1 ( N39 ) , .A2 ( en ) , .Z ( N71 ) ) ;
an02d0 U33 ( .A1 ( N38 ) , .A2 ( HFSNET_1 ) , .Z ( N70 ) ) ;
an02d0 U34 ( .A1 ( N37 ) , .A2 ( en ) , .Z ( N69 ) ) ;
an02d0 U35 ( .A1 ( N36 ) , .A2 ( en ) , .Z ( N68 ) ) ;
an02d0 U36 ( .A1 ( N35 ) , .A2 ( en ) , .Z ( N67 ) ) ;
an02d0 U37 ( .A1 ( N34 ) , .A2 ( HFSNET_1 ) , .Z ( N66 ) ) ;
an02d0 U38 ( .A1 ( N33 ) , .A2 ( en ) , .Z ( N65 ) ) ;
an02d0 U39 ( .A1 ( N32 ) , .A2 ( en ) , .Z ( N64 ) ) ;
an02d0 U40 ( .A1 ( N31 ) , .A2 ( en ) , .Z ( N63 ) ) ;
an02d0 U41 ( .A1 ( N30 ) , .A2 ( en ) , .Z ( N62 ) ) ;
an02d0 U42 ( .A1 ( N29 ) , .A2 ( en ) , .Z ( N61 ) ) ;
an02d0 U43 ( .A1 ( N28 ) , .A2 ( en ) , .Z ( N60 ) ) ;
an02d0 U44 ( .A1 ( N27 ) , .A2 ( en ) , .Z ( N59 ) ) ;
an02d0 U45 ( .A1 ( N26 ) , .A2 ( HFSNET_1 ) , .Z ( N58 ) ) ;
an02d0 U46 ( .A1 ( N25 ) , .A2 ( en ) , .Z ( N57 ) ) ;
an02d0 U47 ( .A1 ( N24 ) , .A2 ( HFSNET_1 ) , .Z ( N56 ) ) ;
an02d0 U48 ( .A1 ( N23 ) , .A2 ( en ) , .Z ( N55 ) ) ;
an02d0 U49 ( .A1 ( N22 ) , .A2 ( HFSNET_1 ) , .Z ( N54 ) ) ;
an02d0 U50 ( .A1 ( N21 ) , .A2 ( en ) , .Z ( N53 ) ) ;
an02d0 U51 ( .A1 ( N20 ) , .A2 ( HFSNET_1 ) , .Z ( N52 ) ) ;
an02d0 U52 ( .A1 ( N19 ) , .A2 ( en ) , .Z ( N51 ) ) ;
an02d0 U53 ( .A1 ( N18 ) , .A2 ( HFSNET_1 ) , .Z ( N50 ) ) ;
addr_counter_WIDTH5_MAX_COUNT31_0_DW01_ash_0_DW01_ash_13 sll_320 (
    .A ( { 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 1'b0 , 
        1'b0 , 1'b0 , 1'b1 } ) ,
    .DATA_TC ( 1'b0 ) , .SH ( cnt ) , .SH_TC ( 1'b0 ) ,
    .B ( { N49 , N48 , N47 , N46 , N45 , N44 , N43 , N42 , N41 , N40 , N39 , 
        N38 , N37 , N36 , N35 , N34 , N33 , N32 , N31 , N30 , N29 , N28 , 
        N27 , N26 , N25 , N24 , N23 , N22 , N21 , N20 , N19 , N18 } ) ) ;
ah01d1 \add_313/U1_1_1 ( .A ( cnt[1] ) , .B ( cnt[0] ) , 
    .CO ( \add_313/carry[2] ) , .S ( N6 ) ) ;
ah01d1 \add_313/U1_1_2 ( .A ( cnt[2] ) , .B ( \add_313/carry[2] ) , 
    .CO ( \add_313/carry[3] ) , .S ( N7 ) ) ;
ah01d1 \add_313/U1_1_3 ( .A ( cnt[3] ) , .B ( \add_313/carry[3] ) , 
    .CO ( \add_313/carry[4] ) , .S ( N8 ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N50 ) , .CP ( clk ) , .CDN ( HFSNET_4 ) , 
    .Q ( sensor_sel[0] ) ) ;
dfcrq1 \sensor_sel_reg[31] ( .D ( N81 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[31] ) ) ;
dfcrq1 \sensor_sel_reg[30] ( .D ( N80 ) , .CP ( clk ) , .CDN ( HFSNET_4 ) , 
    .Q ( sensor_sel[30] ) ) ;
dfcrq1 \sensor_sel_reg[29] ( .D ( N79 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[29] ) ) ;
dfcrq1 \sensor_sel_reg[28] ( .D ( N78 ) , .CP ( clk ) , .CDN ( HFSNET_4 ) , 
    .Q ( sensor_sel[28] ) ) ;
dfcrq1 \sensor_sel_reg[27] ( .D ( N77 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[27] ) ) ;
dfcrq1 \sensor_sel_reg[26] ( .D ( N76 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[26] ) ) ;
dfcrq1 \sensor_sel_reg[25] ( .D ( N75 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[25] ) ) ;
dfcrq1 \sensor_sel_reg[24] ( .D ( N74 ) , .CP ( clk ) , .CDN ( HFSNET_4 ) , 
    .Q ( sensor_sel[24] ) ) ;
dfcrq1 \sensor_sel_reg[23] ( .D ( N73 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[23] ) ) ;
dfcrq1 \sensor_sel_reg[22] ( .D ( N72 ) , .CP ( clk ) , .CDN ( HFSNET_4 ) , 
    .Q ( sensor_sel[22] ) ) ;
dfcrq1 \sensor_sel_reg[21] ( .D ( N71 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[21] ) ) ;
dfcrq1 \sensor_sel_reg[20] ( .D ( N70 ) , .CP ( clk ) , .CDN ( HFSNET_4 ) , 
    .Q ( sensor_sel[20] ) ) ;
dfcrq1 \sensor_sel_reg[19] ( .D ( N69 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[19] ) ) ;
dfcrq1 \sensor_sel_reg[18] ( .D ( N68 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[18] ) ) ;
dfcrq1 \sensor_sel_reg[17] ( .D ( N67 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_2 ) , .Q ( sensor_sel[17] ) ) ;
dfcrq1 \sensor_sel_reg[16] ( .D ( N66 ) , .CP ( clk ) , .CDN ( HFSNET_4 ) , 
    .Q ( sensor_sel[16] ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N65 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N64 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N63 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_2 ) , .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N62 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N61 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N60 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N59 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N58 ) , .CP ( clk ) , .CDN ( HFSNET_4 ) , 
    .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N57 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N56 ) , .CP ( clk ) , .CDN ( HFSNET_4 ) , 
    .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N55 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N54 ) , .CP ( clk ) , .CDN ( HFSNET_4 ) , 
    .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N53 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N52 ) , .CP ( clk ) , .CDN ( HFSNET_4 ) , 
    .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N51 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[1] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n18 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[4] ( .D ( n15 ) , .CP ( clk ) , .CDN ( HFSNET_4 ) , 
    .Q ( cnt[4] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n20 ) , .CP ( clk ) , .CDN ( HFSNET_4 ) , 
    .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n17 ) , .CP ( clk ) , .CDN ( HFSNET_4 ) , 
    .Q ( cnt[2] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n16 ) , .CP ( clk ) , .CDN ( HFSNET_4 ) , 
    .Q ( cnt[3] ) ) ;
aon211d1 ctmTdsLR_1_1165 ( .C1 ( cnt[4] ) , .C2 ( tmp_net107 ) , 
    .B ( tmp_net108 ) , .A ( HFSNET_1 ) , .ZN ( n4 ) ) ;
inv0d0 ctmTdsLR_2_1166 ( .I ( \add_313/carry[4] ) , .ZN ( tmp_net107 ) ) ;
nr02d0 ctmTdsLR_3_1167 ( .A1 ( tmp_net107 ) , .A2 ( cnt[4] ) , 
    .ZN ( tmp_net108 ) ) ;
inv0d0 gre_a_INV_14_inst_1597 ( .I ( cnt[4] ) , .ZN ( gre_a_INV_14_0 ) ) ;
nd02d0 U59 ( .A1 ( N7 ) , .A2 ( HFSNET_1 ) , .ZN ( n9 ) ) ;
nd02d0 U60 ( .A1 ( N6 ) , .A2 ( HFSNET_1 ) , .ZN ( n11 ) ) ;
nr03d0 U63 ( .A1 ( n34 ) , .A2 ( n32 ) , .A3 ( n33 ) , .ZN ( n14 ) ) ;
nd02d0 U64 ( .A1 ( N8 ) , .A2 ( HFSNET_1 ) , .ZN ( n7 ) ) ;
inv0d0 U65 ( .I ( cnt[3] ) , .ZN ( n35 ) ) ;
nd12d0 U66 ( .A1 ( cnt[0] ) , .A2 ( HFSNET_1 ) , .ZN ( n13 ) ) ;
inv0d0 U67 ( .I ( cnt[2] ) , .ZN ( n34 ) ) ;
inv0d0 U68 ( .I ( cnt[0] ) , .ZN ( n32 ) ) ;
inv0d0 U69 ( .I ( cnt[1] ) , .ZN ( n33 ) ) ;
endmodule


module addr_counter_WIDTH4_MAX_COUNT15_1 ( clk , rst , en , sensor_sel , 
    HFSNET_0 ) ;
input  clk ;
input  rst ;
input  en ;
output [15:0] sensor_sel ;
input  HFSNET_0 ;

wire [3:0] cnt ;

xr02d1 U3 ( .A1 ( cnt[3] ) , .A2 ( n42 ) , .Z ( n39 ) ) ;
xr02d1 U5 ( .A1 ( cnt[2] ) , .A2 ( n41 ) , .Z ( n38 ) ) ;
xr02d1 U8 ( .A1 ( n29 ) , .A2 ( n40 ) , .Z ( n37 ) ) ;
xr02d1 U12 ( .A1 ( en ) , .A2 ( cnt[0] ) , .Z ( n36 ) ) ;
an02d0 U4 ( .A1 ( n41 ) , .A2 ( cnt[2] ) , .Z ( n42 ) ) ;
an03d0 ctmTdsLR_1_1029 ( .A1 ( tmp_net77 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N41 ) ) ;
inv0d0 ctmTdsLR_2_1030 ( .I ( n33 ) , .ZN ( tmp_net77 ) ) ;
an03d0 ctmTdsLR_1_1031 ( .A1 ( tmp_net78 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N42 ) ) ;
inv0d0 ctmTdsLR_2_1032 ( .I ( n34 ) , .ZN ( tmp_net78 ) ) ;
an03d0 ctmTdsLR_1_1033 ( .A1 ( cnt[3] ) , .A2 ( n19 ) , .A3 ( en ) , 
    .Z ( N45 ) ) ;
an03d0 ctmTdsLR_1_1034 ( .A1 ( cnt[3] ) , .A2 ( n20 ) , .A3 ( en ) , 
    .Z ( N46 ) ) ;
an02d0 U25 ( .A1 ( \sll_320/ML_int[4][3] ) , .A2 ( en ) , .Z ( N35 ) ) ;
an02d0 U26 ( .A1 ( \sll_320/ML_int[4][2] ) , .A2 ( en ) , .Z ( N34 ) ) ;
an02d0 U27 ( .A1 ( \sll_320/ML_int[4][1] ) , .A2 ( en ) , .Z ( N33 ) ) ;
an02d0 U28 ( .A1 ( \sll_320/ML_int[4][0] ) , .A2 ( en ) , .Z ( N32 ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N47 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N46 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N45 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N44 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N43 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N42 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N41 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N40 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N39 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N38 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N37 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N36 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N35 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N34 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N33 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N32 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[0] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n36 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n37 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n38 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( cnt[2] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n39 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( cnt[3] ) ) ;
an03d0 ctmTdsLR_1_906 ( .A1 ( cnt[3] ) , .A2 ( n21 ) , .A3 ( en ) , 
    .Z ( N47 ) ) ;
inv0d0 U7 ( .I ( cnt[2] ) , .ZN ( n30 ) ) ;
an03d0 ctmTdsLR_1_907 ( .A1 ( tmp_net41 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N40 ) ) ;
inv0d0 ctmTdsLR_2_908 ( .I ( n32 ) , .ZN ( tmp_net41 ) ) ;
an03d0 ctmTdsLR_1_909 ( .A1 ( tmp_net42 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N43 ) ) ;
inv0d0 ctmTdsLR_2_910 ( .I ( n35 ) , .ZN ( tmp_net42 ) ) ;
an03d0 ctmTdsLR_1_911 ( .A1 ( cnt[3] ) , .A2 ( n18 ) , .A3 ( en ) , 
    .Z ( N44 ) ) ;
nr02d0 U31 ( .A1 ( n29 ) , .A2 ( n40 ) , .ZN ( n41 ) ) ;
nd02d0 U32 ( .A1 ( \sll_320/ML_int[2][0] ) , .A2 ( n30 ) , .ZN ( n32 ) ) ;
nd02d0 U33 ( .A1 ( \sll_320/ML_int[2][1] ) , .A2 ( n30 ) , .ZN ( n33 ) ) ;
nd02d0 U34 ( .A1 ( n16 ) , .A2 ( n30 ) , .ZN ( n34 ) ) ;
nd02d0 U35 ( .A1 ( n17 ) , .A2 ( n30 ) , .ZN ( n35 ) ) ;
nr02d0 U36 ( .A1 ( cnt[0] ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][0] ) ) ;
nr02d0 U37 ( .A1 ( n28 ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][1] ) ) ;
inv0d0 U38 ( .I ( cnt[3] ) , .ZN ( n31 ) ) ;
nd02d0 U39 ( .A1 ( en ) , .A2 ( cnt[0] ) , .ZN ( n40 ) ) ;
nr02d0 U40 ( .A1 ( cnt[3] ) , .A2 ( n32 ) , .ZN ( \sll_320/ML_int[4][0] ) ) ;
nr02d0 U41 ( .A1 ( cnt[3] ) , .A2 ( n33 ) , .ZN ( \sll_320/ML_int[4][1] ) ) ;
nr02d0 U42 ( .A1 ( cnt[3] ) , .A2 ( n34 ) , .ZN ( \sll_320/ML_int[4][2] ) ) ;
nr02d0 U43 ( .A1 ( cnt[3] ) , .A2 ( n35 ) , .ZN ( \sll_320/ML_int[4][3] ) ) ;
an03d0 ctmTdsLR_1_1035 ( .A1 ( n19 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N37 ) ) ;
an03d0 ctmTdsLR_1_1036 ( .A1 ( n20 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N38 ) ) ;
inv0d0 U52 ( .I ( cnt[0] ) , .ZN ( n28 ) ) ;
inv0d0 U53 ( .I ( cnt[1] ) , .ZN ( n29 ) ) ;
an02d0 U54 ( .A1 ( cnt[1] ) , .A2 ( n28 ) , .Z ( n16 ) ) ;
an02d0 U55 ( .A1 ( cnt[1] ) , .A2 ( cnt[0] ) , .Z ( n17 ) ) ;
an02d0 U56 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][0] ) , .Z ( n18 ) ) ;
an02d0 U57 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][1] ) , .Z ( n19 ) ) ;
an02d0 U58 ( .A1 ( cnt[2] ) , .A2 ( n16 ) , .Z ( n20 ) ) ;
an02d0 U59 ( .A1 ( cnt[2] ) , .A2 ( n17 ) , .Z ( n21 ) ) ;
an03d0 ctmTdsLR_1_912 ( .A1 ( n18 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N36 ) ) ;
an03d0 ctmTdsLR_1_913 ( .A1 ( n21 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N39 ) ) ;
endmodule


module addr_counter_WIDTH4_MAX_COUNT15_2 ( clk , rst , en , sensor_sel , 
    HFSNET_0 , HFSNET_1 , HFSNET_2 , HFSNET_3 ) ;
input  clk ;
input  rst ;
input  en ;
output [15:0] sensor_sel ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;
input  HFSNET_3 ;

wire [3:0] cnt ;

xr02d1 U3 ( .A1 ( cnt[3] ) , .A2 ( n42 ) , .Z ( n39 ) ) ;
xr02d1 U5 ( .A1 ( cnt[2] ) , .A2 ( n41 ) , .Z ( n38 ) ) ;
xr02d1 U8 ( .A1 ( n29 ) , .A2 ( n40 ) , .Z ( n37 ) ) ;
xr02d1 U12 ( .A1 ( en ) , .A2 ( cnt[0] ) , .Z ( n36 ) ) ;
an02d0 U4 ( .A1 ( n41 ) , .A2 ( cnt[2] ) , .Z ( n42 ) ) ;
an03d0 ctmTdsLR_1_1157 ( .A1 ( tmp_net105 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N41 ) ) ;
inv0d0 ctmTdsLR_2_1158 ( .I ( n33 ) , .ZN ( tmp_net105 ) ) ;
an03d0 ctmTdsLR_1_1159 ( .A1 ( tmp_net106 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N42 ) ) ;
inv0d0 ctmTdsLR_2_1160 ( .I ( n34 ) , .ZN ( tmp_net106 ) ) ;
an03d0 ctmTdsLR_1_1161 ( .A1 ( cnt[3] ) , .A2 ( n19 ) , .A3 ( en ) , 
    .Z ( N45 ) ) ;
an03d0 ctmTdsLR_1_1162 ( .A1 ( cnt[3] ) , .A2 ( n20 ) , .A3 ( en ) , 
    .Z ( N46 ) ) ;
an02d0 U25 ( .A1 ( \sll_320/ML_int[4][3] ) , .A2 ( en ) , .Z ( N35 ) ) ;
an02d0 U26 ( .A1 ( \sll_320/ML_int[4][2] ) , .A2 ( en ) , .Z ( N34 ) ) ;
an02d0 U27 ( .A1 ( \sll_320/ML_int[4][1] ) , .A2 ( en ) , .Z ( N33 ) ) ;
an02d0 U28 ( .A1 ( \sll_320/ML_int[4][0] ) , .A2 ( en ) , .Z ( N32 ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N47 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N46 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N45 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N44 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N43 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N42 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N41 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N40 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N39 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N38 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N37 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N36 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N35 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N34 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N33 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N32 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[0] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n36 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n37 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n38 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( cnt[2] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n39 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( cnt[3] ) ) ;
an03d0 ctmTdsLR_1_1021 ( .A1 ( cnt[3] ) , .A2 ( n21 ) , .A3 ( en ) , 
    .Z ( N47 ) ) ;
inv0d0 U7 ( .I ( cnt[2] ) , .ZN ( n30 ) ) ;
an03d0 ctmTdsLR_1_1022 ( .A1 ( tmp_net75 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N40 ) ) ;
inv0d0 ctmTdsLR_2_1023 ( .I ( n32 ) , .ZN ( tmp_net75 ) ) ;
an03d0 ctmTdsLR_1_1024 ( .A1 ( tmp_net76 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N43 ) ) ;
inv0d0 ctmTdsLR_2_1025 ( .I ( n35 ) , .ZN ( tmp_net76 ) ) ;
an03d0 ctmTdsLR_1_1026 ( .A1 ( cnt[3] ) , .A2 ( n18 ) , .A3 ( en ) , 
    .Z ( N44 ) ) ;
nr02d0 U31 ( .A1 ( n29 ) , .A2 ( n40 ) , .ZN ( n41 ) ) ;
nd02d0 U32 ( .A1 ( \sll_320/ML_int[2][0] ) , .A2 ( n30 ) , .ZN ( n32 ) ) ;
nd02d0 U33 ( .A1 ( \sll_320/ML_int[2][1] ) , .A2 ( n30 ) , .ZN ( n33 ) ) ;
nd02d0 U34 ( .A1 ( n16 ) , .A2 ( n30 ) , .ZN ( n34 ) ) ;
nd02d0 U35 ( .A1 ( n17 ) , .A2 ( n30 ) , .ZN ( n35 ) ) ;
nr02d0 U36 ( .A1 ( cnt[0] ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][0] ) ) ;
nr02d0 U37 ( .A1 ( n28 ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][1] ) ) ;
inv0d0 U38 ( .I ( cnt[3] ) , .ZN ( n31 ) ) ;
nd02d0 U39 ( .A1 ( en ) , .A2 ( cnt[0] ) , .ZN ( n40 ) ) ;
nr02d0 U40 ( .A1 ( cnt[3] ) , .A2 ( n32 ) , .ZN ( \sll_320/ML_int[4][0] ) ) ;
nr02d0 U41 ( .A1 ( cnt[3] ) , .A2 ( n33 ) , .ZN ( \sll_320/ML_int[4][1] ) ) ;
nr02d0 U42 ( .A1 ( cnt[3] ) , .A2 ( n34 ) , .ZN ( \sll_320/ML_int[4][2] ) ) ;
nr02d0 U43 ( .A1 ( cnt[3] ) , .A2 ( n35 ) , .ZN ( \sll_320/ML_int[4][3] ) ) ;
an03d0 ctmTdsLR_1_1163 ( .A1 ( n19 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N37 ) ) ;
an03d0 ctmTdsLR_1_1164 ( .A1 ( n20 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N38 ) ) ;
inv0d0 U52 ( .I ( cnt[0] ) , .ZN ( n28 ) ) ;
inv0d0 U53 ( .I ( cnt[1] ) , .ZN ( n29 ) ) ;
an02d0 U54 ( .A1 ( cnt[1] ) , .A2 ( n28 ) , .Z ( n16 ) ) ;
an02d0 U55 ( .A1 ( cnt[1] ) , .A2 ( cnt[0] ) , .Z ( n17 ) ) ;
an02d0 U56 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][0] ) , .Z ( n18 ) ) ;
an02d0 U57 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][1] ) , .Z ( n19 ) ) ;
an02d0 U58 ( .A1 ( cnt[2] ) , .A2 ( n16 ) , .Z ( n20 ) ) ;
an02d0 U59 ( .A1 ( cnt[2] ) , .A2 ( n17 ) , .Z ( n21 ) ) ;
an03d0 ctmTdsLR_1_1027 ( .A1 ( n18 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N36 ) ) ;
an03d0 ctmTdsLR_1_1028 ( .A1 ( n21 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N39 ) ) ;
endmodule


module addr_counter_WIDTH4_MAX_COUNT15_3 ( clk , rst , en , sensor_sel , 
    HFSNET_0 , HFSNET_1 ) ;
input  clk ;
input  rst ;
input  en ;
output [15:0] sensor_sel ;
input  HFSNET_0 ;
input  HFSNET_1 ;

wire [3:0] cnt ;

an03d0 ctmTdsLR_1_1005 ( .A1 ( cnt[3] ) , .A2 ( n21 ) , .A3 ( en ) , 
    .Z ( N47 ) ) ;
xr02d1 U5 ( .A1 ( cnt[2] ) , .A2 ( n41 ) , .Z ( n38 ) ) ;
xr02d1 U8 ( .A1 ( n29 ) , .A2 ( n40 ) , .Z ( n37 ) ) ;
xr02d1 U12 ( .A1 ( en ) , .A2 ( cnt[0] ) , .Z ( n36 ) ) ;
an03d0 ctmTdsLR_1_1006 ( .A1 ( tmp_net71 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N40 ) ) ;
an02d0 U25 ( .A1 ( \sll_320/ML_int[4][3] ) , .A2 ( en ) , .Z ( N35 ) ) ;
an02d0 U26 ( .A1 ( \sll_320/ML_int[4][2] ) , .A2 ( en ) , .Z ( N34 ) ) ;
an02d0 U27 ( .A1 ( \sll_320/ML_int[4][1] ) , .A2 ( en ) , .Z ( N33 ) ) ;
an02d0 U28 ( .A1 ( \sll_320/ML_int[4][0] ) , .A2 ( en ) , .Z ( N32 ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N47 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N46 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N45 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N44 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N43 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N42 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N41 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N40 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N39 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N38 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N37 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N36 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N35 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N34 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N33 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N32 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[0] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n36 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n37 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n38 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( cnt[2] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n39 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( cnt[3] ) ) ;
oai21d1 ctmTdsLR_1_914 ( .B1 ( tmp_net43 ) , .B2 ( cnt[3] ) , 
    .A ( tmp_net44 ) , .ZN ( n39 ) ) ;
inv0d0 U7 ( .I ( cnt[2] ) , .ZN ( n30 ) ) ;
nd02d1 ctmTdsLR_2_915 ( .A1 ( n41 ) , .A2 ( cnt[2] ) , .ZN ( tmp_net43 ) ) ;
nd02d1 ctmTdsLR_3_916 ( .A1 ( cnt[3] ) , .A2 ( tmp_net43 ) , 
    .ZN ( tmp_net44 ) ) ;
inv0d0 ctmTdsLR_2_1007 ( .I ( n32 ) , .ZN ( tmp_net71 ) ) ;
an03d0 ctmTdsLR_1_1008 ( .A1 ( tmp_net72 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N41 ) ) ;
inv0d0 ctmTdsLR_2_1009 ( .I ( n33 ) , .ZN ( tmp_net72 ) ) ;
nr02d0 U31 ( .A1 ( n29 ) , .A2 ( n40 ) , .ZN ( n41 ) ) ;
nd02d0 U32 ( .A1 ( \sll_320/ML_int[2][0] ) , .A2 ( n30 ) , .ZN ( n32 ) ) ;
nd02d0 U33 ( .A1 ( \sll_320/ML_int[2][1] ) , .A2 ( n30 ) , .ZN ( n33 ) ) ;
nd02d0 U34 ( .A1 ( n16 ) , .A2 ( n30 ) , .ZN ( n34 ) ) ;
nd02d0 U35 ( .A1 ( n17 ) , .A2 ( n30 ) , .ZN ( n35 ) ) ;
nr02d0 U36 ( .A1 ( cnt[0] ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][0] ) ) ;
nr02d0 U37 ( .A1 ( n28 ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][1] ) ) ;
inv0d0 U38 ( .I ( cnt[3] ) , .ZN ( n31 ) ) ;
nd02d0 U39 ( .A1 ( en ) , .A2 ( cnt[0] ) , .ZN ( n40 ) ) ;
nr02d0 U40 ( .A1 ( cnt[3] ) , .A2 ( n32 ) , .ZN ( \sll_320/ML_int[4][0] ) ) ;
nr02d0 U41 ( .A1 ( cnt[3] ) , .A2 ( n33 ) , .ZN ( \sll_320/ML_int[4][1] ) ) ;
nr02d0 U42 ( .A1 ( cnt[3] ) , .A2 ( n34 ) , .ZN ( \sll_320/ML_int[4][2] ) ) ;
nr02d0 U43 ( .A1 ( cnt[3] ) , .A2 ( n35 ) , .ZN ( \sll_320/ML_int[4][3] ) ) ;
inv0d0 U52 ( .I ( cnt[0] ) , .ZN ( n28 ) ) ;
inv0d0 U53 ( .I ( cnt[1] ) , .ZN ( n29 ) ) ;
an02d0 U54 ( .A1 ( cnt[1] ) , .A2 ( n28 ) , .Z ( n16 ) ) ;
an02d0 U55 ( .A1 ( cnt[1] ) , .A2 ( cnt[0] ) , .Z ( n17 ) ) ;
an02d0 U56 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][0] ) , .Z ( n18 ) ) ;
an02d0 U57 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][1] ) , .Z ( n19 ) ) ;
an02d0 U58 ( .A1 ( cnt[2] ) , .A2 ( n16 ) , .Z ( n20 ) ) ;
an02d0 U59 ( .A1 ( cnt[2] ) , .A2 ( n17 ) , .Z ( n21 ) ) ;
an03d0 ctmTdsLR_1_1010 ( .A1 ( tmp_net73 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N42 ) ) ;
inv0d0 ctmTdsLR_2_1011 ( .I ( n34 ) , .ZN ( tmp_net73 ) ) ;
an03d0 ctmTdsLR_1_1012 ( .A1 ( tmp_net74 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N43 ) ) ;
inv0d0 ctmTdsLR_2_1013 ( .I ( n35 ) , .ZN ( tmp_net74 ) ) ;
an03d0 ctmTdsLR_1_1014 ( .A1 ( cnt[3] ) , .A2 ( n18 ) , .A3 ( en ) , 
    .Z ( N44 ) ) ;
an03d0 ctmTdsLR_1_1015 ( .A1 ( cnt[3] ) , .A2 ( n19 ) , .A3 ( en ) , 
    .Z ( N45 ) ) ;
an03d0 ctmTdsLR_1_1016 ( .A1 ( cnt[3] ) , .A2 ( n20 ) , .A3 ( en ) , 
    .Z ( N46 ) ) ;
an03d0 ctmTdsLR_1_1017 ( .A1 ( n18 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N36 ) ) ;
an03d0 ctmTdsLR_1_1018 ( .A1 ( n19 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N37 ) ) ;
an03d0 ctmTdsLR_1_1019 ( .A1 ( n20 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N38 ) ) ;
an03d0 ctmTdsLR_1_1020 ( .A1 ( n21 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N39 ) ) ;
endmodule


module addr_counter_WIDTH4_MAX_COUNT15_4 ( clk , rst , en , sensor_sel , 
    HFSNET_0 , HFSNET_1 , HFSNET_2 , HFSNET_3 ) ;
input  clk ;
input  rst ;
input  en ;
output [15:0] sensor_sel ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;
input  HFSNET_3 ;

wire [3:0] cnt ;

xr02d1 U3 ( .A1 ( cnt[3] ) , .A2 ( n42 ) , .Z ( n39 ) ) ;
xr02d1 U5 ( .A1 ( cnt[2] ) , .A2 ( n41 ) , .Z ( n38 ) ) ;
xr02d1 U8 ( .A1 ( n29 ) , .A2 ( n40 ) , .Z ( n37 ) ) ;
xr02d1 U12 ( .A1 ( en ) , .A2 ( cnt[0] ) , .Z ( n36 ) ) ;
an02d0 U4 ( .A1 ( n41 ) , .A2 ( cnt[2] ) , .Z ( n42 ) ) ;
an03d0 ctmTdsLR_1_1149 ( .A1 ( tmp_net103 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N41 ) ) ;
inv0d0 ctmTdsLR_2_1150 ( .I ( n33 ) , .ZN ( tmp_net103 ) ) ;
an03d0 ctmTdsLR_1_1151 ( .A1 ( tmp_net104 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N42 ) ) ;
inv0d0 ctmTdsLR_2_1152 ( .I ( n34 ) , .ZN ( tmp_net104 ) ) ;
an03d0 ctmTdsLR_1_1153 ( .A1 ( cnt[3] ) , .A2 ( n19 ) , .A3 ( en ) , 
    .Z ( N45 ) ) ;
an03d0 ctmTdsLR_1_1154 ( .A1 ( cnt[3] ) , .A2 ( n20 ) , .A3 ( en ) , 
    .Z ( N46 ) ) ;
an02d0 U25 ( .A1 ( \sll_320/ML_int[4][3] ) , .A2 ( en ) , .Z ( N35 ) ) ;
an02d0 U26 ( .A1 ( \sll_320/ML_int[4][2] ) , .A2 ( en ) , .Z ( N34 ) ) ;
an02d0 U27 ( .A1 ( \sll_320/ML_int[4][1] ) , .A2 ( en ) , .Z ( N33 ) ) ;
an02d0 U28 ( .A1 ( \sll_320/ML_int[4][0] ) , .A2 ( en ) , .Z ( N32 ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N47 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N46 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N45 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N44 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N43 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N42 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N41 ) , .CP ( clk ) , .CDN ( HFSNET_3 ) , 
    .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N40 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N39 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N38 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N37 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N36 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N35 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N34 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N33 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N32 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[0] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n36 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n37 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n38 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( cnt[2] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n39 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( cnt[3] ) ) ;
an03d0 ctmTdsLR_1_997 ( .A1 ( cnt[3] ) , .A2 ( n21 ) , .A3 ( en ) , 
    .Z ( N47 ) ) ;
inv0d0 U7 ( .I ( cnt[2] ) , .ZN ( n30 ) ) ;
an03d0 ctmTdsLR_1_998 ( .A1 ( tmp_net69 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N40 ) ) ;
inv0d0 ctmTdsLR_2_999 ( .I ( n32 ) , .ZN ( tmp_net69 ) ) ;
an03d0 ctmTdsLR_1_1000 ( .A1 ( tmp_net70 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N43 ) ) ;
inv0d0 ctmTdsLR_2_1001 ( .I ( n35 ) , .ZN ( tmp_net70 ) ) ;
an03d0 ctmTdsLR_1_1002 ( .A1 ( cnt[3] ) , .A2 ( n18 ) , .A3 ( en ) , 
    .Z ( N44 ) ) ;
nr02d0 U31 ( .A1 ( n29 ) , .A2 ( n40 ) , .ZN ( n41 ) ) ;
nd02d0 U32 ( .A1 ( \sll_320/ML_int[2][0] ) , .A2 ( n30 ) , .ZN ( n32 ) ) ;
nd02d0 U33 ( .A1 ( \sll_320/ML_int[2][1] ) , .A2 ( n30 ) , .ZN ( n33 ) ) ;
nd02d0 U34 ( .A1 ( n16 ) , .A2 ( n30 ) , .ZN ( n34 ) ) ;
nd02d0 U35 ( .A1 ( n17 ) , .A2 ( n30 ) , .ZN ( n35 ) ) ;
nr02d0 U36 ( .A1 ( cnt[0] ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][0] ) ) ;
nr02d0 U37 ( .A1 ( n28 ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][1] ) ) ;
inv0d0 U38 ( .I ( cnt[3] ) , .ZN ( n31 ) ) ;
nd02d0 U39 ( .A1 ( en ) , .A2 ( cnt[0] ) , .ZN ( n40 ) ) ;
nr02d0 U40 ( .A1 ( cnt[3] ) , .A2 ( n32 ) , .ZN ( \sll_320/ML_int[4][0] ) ) ;
nr02d0 U41 ( .A1 ( cnt[3] ) , .A2 ( n33 ) , .ZN ( \sll_320/ML_int[4][1] ) ) ;
nr02d0 U42 ( .A1 ( cnt[3] ) , .A2 ( n34 ) , .ZN ( \sll_320/ML_int[4][2] ) ) ;
nr02d0 U43 ( .A1 ( cnt[3] ) , .A2 ( n35 ) , .ZN ( \sll_320/ML_int[4][3] ) ) ;
an03d0 ctmTdsLR_1_1155 ( .A1 ( n19 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N37 ) ) ;
an03d0 ctmTdsLR_1_1156 ( .A1 ( n20 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N38 ) ) ;
inv0d0 U52 ( .I ( cnt[0] ) , .ZN ( n28 ) ) ;
inv0d0 U53 ( .I ( cnt[1] ) , .ZN ( n29 ) ) ;
an02d0 U54 ( .A1 ( cnt[1] ) , .A2 ( n28 ) , .Z ( n16 ) ) ;
an02d0 U55 ( .A1 ( cnt[1] ) , .A2 ( cnt[0] ) , .Z ( n17 ) ) ;
an02d0 U56 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][0] ) , .Z ( n18 ) ) ;
an02d0 U57 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][1] ) , .Z ( n19 ) ) ;
an02d0 U58 ( .A1 ( cnt[2] ) , .A2 ( n16 ) , .Z ( n20 ) ) ;
an02d0 U59 ( .A1 ( cnt[2] ) , .A2 ( n17 ) , .Z ( n21 ) ) ;
an03d0 ctmTdsLR_1_1003 ( .A1 ( n18 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N36 ) ) ;
an03d0 ctmTdsLR_1_1004 ( .A1 ( n21 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N39 ) ) ;
endmodule


module addr_counter_WIDTH4_MAX_COUNT15_5 ( clk , rst , en , sensor_sel , 
    HFSNET_0 ) ;
input  clk ;
input  rst ;
input  en ;
output [15:0] sensor_sel ;
input  HFSNET_0 ;

wire [3:0] cnt ;

an03d0 ctmTdsLR_1_989 ( .A1 ( cnt[3] ) , .A2 ( n21 ) , .A3 ( en ) , 
    .Z ( N47 ) ) ;
xr02d1 U5 ( .A1 ( cnt[2] ) , .A2 ( n41 ) , .Z ( n38 ) ) ;
xr02d1 U8 ( .A1 ( n29 ) , .A2 ( n40 ) , .Z ( n37 ) ) ;
xr02d1 U12 ( .A1 ( en ) , .A2 ( cnt[0] ) , .Z ( n36 ) ) ;
an03d0 ctmTdsLR_1_990 ( .A1 ( tmp_net67 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N40 ) ) ;
an03d0 ctmTdsLR_1_1141 ( .A1 ( tmp_net101 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N41 ) ) ;
inv0d0 ctmTdsLR_2_1142 ( .I ( n33 ) , .ZN ( tmp_net101 ) ) ;
an03d0 ctmTdsLR_1_1143 ( .A1 ( tmp_net102 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N42 ) ) ;
inv0d0 ctmTdsLR_2_1144 ( .I ( n34 ) , .ZN ( tmp_net102 ) ) ;
an03d0 ctmTdsLR_1_1145 ( .A1 ( cnt[3] ) , .A2 ( n19 ) , .A3 ( en ) , 
    .Z ( N45 ) ) ;
an03d0 ctmTdsLR_1_1146 ( .A1 ( cnt[3] ) , .A2 ( n20 ) , .A3 ( en ) , 
    .Z ( N46 ) ) ;
an02d0 U25 ( .A1 ( \sll_320/ML_int[4][3] ) , .A2 ( en ) , .Z ( N35 ) ) ;
an02d0 U26 ( .A1 ( \sll_320/ML_int[4][2] ) , .A2 ( en ) , .Z ( N34 ) ) ;
an02d0 U27 ( .A1 ( \sll_320/ML_int[4][1] ) , .A2 ( en ) , .Z ( N33 ) ) ;
an02d0 U28 ( .A1 ( \sll_320/ML_int[4][0] ) , .A2 ( en ) , .Z ( N32 ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N47 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N46 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N45 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N44 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N43 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N42 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N41 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N40 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N39 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N38 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N37 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N36 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N35 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N34 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N33 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N32 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[0] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n36 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n37 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n38 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[2] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n39 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[3] ) ) ;
oai21d1 ctmTdsLR_1_903 ( .B1 ( tmp_net39 ) , .B2 ( cnt[3] ) , 
    .A ( tmp_net40 ) , .ZN ( n39 ) ) ;
inv0d0 U7 ( .I ( cnt[2] ) , .ZN ( n30 ) ) ;
nd02d1 ctmTdsLR_2_904 ( .A1 ( n41 ) , .A2 ( cnt[2] ) , .ZN ( tmp_net39 ) ) ;
nd02d1 ctmTdsLR_3_905 ( .A1 ( cnt[3] ) , .A2 ( tmp_net39 ) , 
    .ZN ( tmp_net40 ) ) ;
inv0d0 ctmTdsLR_2_991 ( .I ( n32 ) , .ZN ( tmp_net67 ) ) ;
an03d0 ctmTdsLR_1_992 ( .A1 ( tmp_net68 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N43 ) ) ;
inv0d0 ctmTdsLR_2_993 ( .I ( n35 ) , .ZN ( tmp_net68 ) ) ;
nr02d0 U31 ( .A1 ( n29 ) , .A2 ( n40 ) , .ZN ( n41 ) ) ;
nd02d0 U32 ( .A1 ( \sll_320/ML_int[2][0] ) , .A2 ( n30 ) , .ZN ( n32 ) ) ;
nd02d0 U33 ( .A1 ( \sll_320/ML_int[2][1] ) , .A2 ( n30 ) , .ZN ( n33 ) ) ;
nd02d0 U34 ( .A1 ( n16 ) , .A2 ( n30 ) , .ZN ( n34 ) ) ;
nd02d0 U35 ( .A1 ( n17 ) , .A2 ( n30 ) , .ZN ( n35 ) ) ;
nr02d0 U36 ( .A1 ( cnt[0] ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][0] ) ) ;
nr02d0 U37 ( .A1 ( n28 ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][1] ) ) ;
inv0d0 U38 ( .I ( cnt[3] ) , .ZN ( n31 ) ) ;
nd02d0 U39 ( .A1 ( en ) , .A2 ( cnt[0] ) , .ZN ( n40 ) ) ;
nr02d0 U40 ( .A1 ( cnt[3] ) , .A2 ( n32 ) , .ZN ( \sll_320/ML_int[4][0] ) ) ;
nr02d0 U41 ( .A1 ( cnt[3] ) , .A2 ( n33 ) , .ZN ( \sll_320/ML_int[4][1] ) ) ;
nr02d0 U42 ( .A1 ( cnt[3] ) , .A2 ( n34 ) , .ZN ( \sll_320/ML_int[4][2] ) ) ;
nr02d0 U43 ( .A1 ( cnt[3] ) , .A2 ( n35 ) , .ZN ( \sll_320/ML_int[4][3] ) ) ;
an03d0 ctmTdsLR_1_1147 ( .A1 ( n19 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N37 ) ) ;
an03d0 ctmTdsLR_1_1148 ( .A1 ( n20 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N38 ) ) ;
inv0d0 U52 ( .I ( cnt[0] ) , .ZN ( n28 ) ) ;
inv0d0 U53 ( .I ( cnt[1] ) , .ZN ( n29 ) ) ;
an02d0 U54 ( .A1 ( cnt[1] ) , .A2 ( n28 ) , .Z ( n16 ) ) ;
an02d0 U55 ( .A1 ( cnt[1] ) , .A2 ( cnt[0] ) , .Z ( n17 ) ) ;
an02d0 U56 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][0] ) , .Z ( n18 ) ) ;
an02d0 U57 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][1] ) , .Z ( n19 ) ) ;
an02d0 U58 ( .A1 ( cnt[2] ) , .A2 ( n16 ) , .Z ( n20 ) ) ;
an02d0 U59 ( .A1 ( cnt[2] ) , .A2 ( n17 ) , .Z ( n21 ) ) ;
an03d0 ctmTdsLR_1_994 ( .A1 ( cnt[3] ) , .A2 ( n18 ) , .A3 ( en ) , 
    .Z ( N44 ) ) ;
an03d0 ctmTdsLR_1_995 ( .A1 ( n18 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N36 ) ) ;
an03d0 ctmTdsLR_1_996 ( .A1 ( n21 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N39 ) ) ;
endmodule


module addr_counter_WIDTH4_MAX_COUNT15_6 ( clk , rst , en , sensor_sel , 
    HFSNET_0 ) ;
input  clk ;
input  rst ;
input  en ;
output [15:0] sensor_sel ;
input  HFSNET_0 ;

wire [3:0] cnt ;

xr02d1 U3 ( .A1 ( cnt[3] ) , .A2 ( n42 ) , .Z ( n39 ) ) ;
xr02d1 U5 ( .A1 ( cnt[2] ) , .A2 ( n41 ) , .Z ( n38 ) ) ;
xr02d1 U8 ( .A1 ( n29 ) , .A2 ( n40 ) , .Z ( n37 ) ) ;
xr02d1 U12 ( .A1 ( en ) , .A2 ( cnt[0] ) , .Z ( n36 ) ) ;
an02d0 U4 ( .A1 ( n41 ) , .A2 ( cnt[2] ) , .Z ( n42 ) ) ;
an03d0 ctmTdsLR_1_1133 ( .A1 ( tmp_net99 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N41 ) ) ;
inv0d0 ctmTdsLR_2_1134 ( .I ( n33 ) , .ZN ( tmp_net99 ) ) ;
an03d0 ctmTdsLR_1_1135 ( .A1 ( tmp_net100 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N42 ) ) ;
inv0d0 ctmTdsLR_2_1136 ( .I ( n34 ) , .ZN ( tmp_net100 ) ) ;
an03d0 ctmTdsLR_1_1137 ( .A1 ( cnt[3] ) , .A2 ( n19 ) , .A3 ( en ) , 
    .Z ( N45 ) ) ;
an03d0 ctmTdsLR_1_1138 ( .A1 ( cnt[3] ) , .A2 ( n20 ) , .A3 ( en ) , 
    .Z ( N46 ) ) ;
an02d0 U25 ( .A1 ( \sll_320/ML_int[4][3] ) , .A2 ( en ) , .Z ( N35 ) ) ;
an02d0 U26 ( .A1 ( \sll_320/ML_int[4][2] ) , .A2 ( en ) , .Z ( N34 ) ) ;
an02d0 U27 ( .A1 ( \sll_320/ML_int[4][1] ) , .A2 ( en ) , .Z ( N33 ) ) ;
an02d0 U28 ( .A1 ( \sll_320/ML_int[4][0] ) , .A2 ( en ) , .Z ( N32 ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N47 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N46 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N45 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N44 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N43 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N42 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N41 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N40 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N39 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N38 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N37 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N36 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N35 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N34 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N33 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N32 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[0] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n36 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n37 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n38 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[2] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n39 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[3] ) ) ;
an03d0 ctmTdsLR_1_981 ( .A1 ( cnt[3] ) , .A2 ( n21 ) , .A3 ( en ) , 
    .Z ( N47 ) ) ;
inv0d0 U7 ( .I ( cnt[2] ) , .ZN ( n30 ) ) ;
an03d0 ctmTdsLR_1_982 ( .A1 ( tmp_net65 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N40 ) ) ;
inv0d0 ctmTdsLR_2_983 ( .I ( n32 ) , .ZN ( tmp_net65 ) ) ;
an03d0 ctmTdsLR_1_984 ( .A1 ( tmp_net66 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N43 ) ) ;
inv0d0 ctmTdsLR_2_985 ( .I ( n35 ) , .ZN ( tmp_net66 ) ) ;
an03d0 ctmTdsLR_1_986 ( .A1 ( cnt[3] ) , .A2 ( n18 ) , .A3 ( en ) , 
    .Z ( N44 ) ) ;
nr02d0 U31 ( .A1 ( n29 ) , .A2 ( n40 ) , .ZN ( n41 ) ) ;
nd02d0 U32 ( .A1 ( \sll_320/ML_int[2][0] ) , .A2 ( n30 ) , .ZN ( n32 ) ) ;
nd02d0 U33 ( .A1 ( \sll_320/ML_int[2][1] ) , .A2 ( n30 ) , .ZN ( n33 ) ) ;
nd02d0 U34 ( .A1 ( n16 ) , .A2 ( n30 ) , .ZN ( n34 ) ) ;
nd02d0 U35 ( .A1 ( n17 ) , .A2 ( n30 ) , .ZN ( n35 ) ) ;
nr02d0 U36 ( .A1 ( cnt[0] ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][0] ) ) ;
nr02d0 U37 ( .A1 ( n28 ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][1] ) ) ;
inv0d0 U38 ( .I ( cnt[3] ) , .ZN ( n31 ) ) ;
nd02d0 U39 ( .A1 ( en ) , .A2 ( cnt[0] ) , .ZN ( n40 ) ) ;
nr02d0 U40 ( .A1 ( cnt[3] ) , .A2 ( n32 ) , .ZN ( \sll_320/ML_int[4][0] ) ) ;
nr02d0 U41 ( .A1 ( cnt[3] ) , .A2 ( n33 ) , .ZN ( \sll_320/ML_int[4][1] ) ) ;
nr02d0 U42 ( .A1 ( cnt[3] ) , .A2 ( n34 ) , .ZN ( \sll_320/ML_int[4][2] ) ) ;
nr02d0 U43 ( .A1 ( cnt[3] ) , .A2 ( n35 ) , .ZN ( \sll_320/ML_int[4][3] ) ) ;
an03d0 ctmTdsLR_1_1139 ( .A1 ( n19 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N37 ) ) ;
an03d0 ctmTdsLR_1_1140 ( .A1 ( n20 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N38 ) ) ;
inv0d0 U52 ( .I ( cnt[0] ) , .ZN ( n28 ) ) ;
inv0d0 U53 ( .I ( cnt[1] ) , .ZN ( n29 ) ) ;
an02d0 U54 ( .A1 ( cnt[1] ) , .A2 ( n28 ) , .Z ( n16 ) ) ;
an02d0 U55 ( .A1 ( cnt[1] ) , .A2 ( cnt[0] ) , .Z ( n17 ) ) ;
an02d0 U56 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][0] ) , .Z ( n18 ) ) ;
an02d0 U57 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][1] ) , .Z ( n19 ) ) ;
an02d0 U58 ( .A1 ( cnt[2] ) , .A2 ( n16 ) , .Z ( n20 ) ) ;
an02d0 U59 ( .A1 ( cnt[2] ) , .A2 ( n17 ) , .Z ( n21 ) ) ;
an03d0 ctmTdsLR_1_987 ( .A1 ( n18 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N36 ) ) ;
an03d0 ctmTdsLR_1_988 ( .A1 ( n21 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N39 ) ) ;
endmodule


module addr_counter_WIDTH4_MAX_COUNT15_7 ( clk , rst , en , sensor_sel , 
    HFSNET_0 , HFSNET_1 , HFSNET_2 ) ;
input  clk ;
input  rst ;
input  en ;
output [15:0] sensor_sel ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;

wire [3:0] cnt ;

an03d0 ctmTdsLR_1_973 ( .A1 ( cnt[3] ) , .A2 ( n21 ) , .A3 ( HFSNET_0 ) , 
    .Z ( N47 ) ) ;
xr02d1 U5 ( .A1 ( cnt[2] ) , .A2 ( n41 ) , .Z ( n38 ) ) ;
xr02d1 U8 ( .A1 ( n29 ) , .A2 ( n40 ) , .Z ( n37 ) ) ;
xr02d1 U12 ( .A1 ( HFSNET_0 ) , .A2 ( cnt[0] ) , .Z ( n36 ) ) ;
an03d0 ctmTdsLR_1_974 ( .A1 ( tmp_net63 ) , .A2 ( cnt[3] ) , 
    .A3 ( HFSNET_0 ) , .Z ( N40 ) ) ;
an03d0 ctmTdsLR_1_1125 ( .A1 ( tmp_net97 ) , .A2 ( cnt[3] ) , 
    .A3 ( HFSNET_0 ) , .Z ( N41 ) ) ;
inv0d0 ctmTdsLR_2_1126 ( .I ( n33 ) , .ZN ( tmp_net97 ) ) ;
an03d0 ctmTdsLR_1_1127 ( .A1 ( tmp_net98 ) , .A2 ( cnt[3] ) , 
    .A3 ( HFSNET_0 ) , .Z ( N42 ) ) ;
inv0d0 ctmTdsLR_2_1128 ( .I ( n34 ) , .ZN ( tmp_net98 ) ) ;
an03d0 ctmTdsLR_1_1129 ( .A1 ( cnt[3] ) , .A2 ( n19 ) , .A3 ( HFSNET_0 ) , 
    .Z ( N45 ) ) ;
an03d0 ctmTdsLR_1_1130 ( .A1 ( cnt[3] ) , .A2 ( n20 ) , .A3 ( HFSNET_0 ) , 
    .Z ( N46 ) ) ;
an02d0 U25 ( .A1 ( \sll_320/ML_int[4][3] ) , .A2 ( HFSNET_0 ) , .Z ( N35 ) ) ;
an02d0 U26 ( .A1 ( \sll_320/ML_int[4][2] ) , .A2 ( HFSNET_0 ) , .Z ( N34 ) ) ;
an02d0 U27 ( .A1 ( \sll_320/ML_int[4][1] ) , .A2 ( HFSNET_0 ) , .Z ( N33 ) ) ;
an02d0 U28 ( .A1 ( \sll_320/ML_int[4][0] ) , .A2 ( HFSNET_0 ) , .Z ( N32 ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N47 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N46 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N45 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N44 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N43 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N42 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N41 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N40 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N39 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N38 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N37 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N36 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N35 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N34 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N33 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N32 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[0] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n36 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n37 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n38 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( cnt[2] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n39 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[3] ) ) ;
oai21d1 ctmTdsLR_1_900 ( .B1 ( tmp_net37 ) , .B2 ( cnt[3] ) , 
    .A ( tmp_net38 ) , .ZN ( n39 ) ) ;
inv0d0 U7 ( .I ( cnt[2] ) , .ZN ( n30 ) ) ;
nd02d1 ctmTdsLR_2_901 ( .A1 ( n41 ) , .A2 ( cnt[2] ) , .ZN ( tmp_net37 ) ) ;
nd02d1 ctmTdsLR_3_902 ( .A1 ( cnt[3] ) , .A2 ( tmp_net37 ) , 
    .ZN ( tmp_net38 ) ) ;
inv0d0 ctmTdsLR_2_975 ( .I ( n32 ) , .ZN ( tmp_net63 ) ) ;
an03d0 ctmTdsLR_1_976 ( .A1 ( tmp_net64 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N43 ) ) ;
inv0d0 ctmTdsLR_2_977 ( .I ( n35 ) , .ZN ( tmp_net64 ) ) ;
nr02d0 U31 ( .A1 ( n29 ) , .A2 ( n40 ) , .ZN ( n41 ) ) ;
nd02d0 U32 ( .A1 ( \sll_320/ML_int[2][0] ) , .A2 ( n30 ) , .ZN ( n32 ) ) ;
nd02d0 U33 ( .A1 ( \sll_320/ML_int[2][1] ) , .A2 ( n30 ) , .ZN ( n33 ) ) ;
nd02d0 U34 ( .A1 ( n16 ) , .A2 ( n30 ) , .ZN ( n34 ) ) ;
nd02d0 U35 ( .A1 ( n17 ) , .A2 ( n30 ) , .ZN ( n35 ) ) ;
nr02d0 U36 ( .A1 ( cnt[0] ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][0] ) ) ;
nr02d0 U37 ( .A1 ( n28 ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][1] ) ) ;
inv0d0 U38 ( .I ( cnt[3] ) , .ZN ( n31 ) ) ;
nd02d0 U39 ( .A1 ( HFSNET_0 ) , .A2 ( cnt[0] ) , .ZN ( n40 ) ) ;
nr02d0 U40 ( .A1 ( cnt[3] ) , .A2 ( n32 ) , .ZN ( \sll_320/ML_int[4][0] ) ) ;
nr02d0 U41 ( .A1 ( cnt[3] ) , .A2 ( n33 ) , .ZN ( \sll_320/ML_int[4][1] ) ) ;
nr02d0 U42 ( .A1 ( cnt[3] ) , .A2 ( n34 ) , .ZN ( \sll_320/ML_int[4][2] ) ) ;
nr02d0 U43 ( .A1 ( cnt[3] ) , .A2 ( n35 ) , .ZN ( \sll_320/ML_int[4][3] ) ) ;
an03d0 ctmTdsLR_1_1131 ( .A1 ( n19 ) , .A2 ( n31 ) , .A3 ( HFSNET_0 ) , 
    .Z ( N37 ) ) ;
an03d0 ctmTdsLR_1_1132 ( .A1 ( n20 ) , .A2 ( n31 ) , .A3 ( HFSNET_0 ) , 
    .Z ( N38 ) ) ;
inv0d0 U52 ( .I ( cnt[0] ) , .ZN ( n28 ) ) ;
inv0d0 U53 ( .I ( cnt[1] ) , .ZN ( n29 ) ) ;
an02d0 U54 ( .A1 ( cnt[1] ) , .A2 ( n28 ) , .Z ( n16 ) ) ;
an02d0 U55 ( .A1 ( cnt[1] ) , .A2 ( cnt[0] ) , .Z ( n17 ) ) ;
an02d0 U56 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][0] ) , .Z ( n18 ) ) ;
an02d0 U57 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][1] ) , .Z ( n19 ) ) ;
an02d0 U58 ( .A1 ( cnt[2] ) , .A2 ( n16 ) , .Z ( n20 ) ) ;
an02d0 U59 ( .A1 ( cnt[2] ) , .A2 ( n17 ) , .Z ( n21 ) ) ;
an03d0 ctmTdsLR_1_978 ( .A1 ( cnt[3] ) , .A2 ( n18 ) , .A3 ( HFSNET_0 ) , 
    .Z ( N44 ) ) ;
an03d0 ctmTdsLR_1_979 ( .A1 ( n18 ) , .A2 ( n31 ) , .A3 ( HFSNET_0 ) , 
    .Z ( N36 ) ) ;
an03d0 ctmTdsLR_1_980 ( .A1 ( n21 ) , .A2 ( n31 ) , .A3 ( HFSNET_0 ) , 
    .Z ( N39 ) ) ;
endmodule


module addr_counter_WIDTH4_MAX_COUNT15_8 ( clk , rst , en , sensor_sel , 
    HFSNET_0 , HFSNET_1 ) ;
input  clk ;
input  rst ;
input  en ;
output [15:0] sensor_sel ;
input  HFSNET_0 ;
input  HFSNET_1 ;

wire [3:0] cnt ;

an03d0 ctmTdsLR_1_965 ( .A1 ( cnt[3] ) , .A2 ( n21 ) , .A3 ( en ) , 
    .Z ( N47 ) ) ;
xr02d1 U5 ( .A1 ( cnt[2] ) , .A2 ( n41 ) , .Z ( n38 ) ) ;
xr02d1 U8 ( .A1 ( n29 ) , .A2 ( n40 ) , .Z ( n37 ) ) ;
xr02d1 U12 ( .A1 ( en ) , .A2 ( cnt[0] ) , .Z ( n36 ) ) ;
an03d0 ctmTdsLR_1_966 ( .A1 ( tmp_net61 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N40 ) ) ;
an03d0 ctmTdsLR_1_1117 ( .A1 ( tmp_net95 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N41 ) ) ;
inv0d0 ctmTdsLR_2_1118 ( .I ( n33 ) , .ZN ( tmp_net95 ) ) ;
an03d0 ctmTdsLR_1_1119 ( .A1 ( tmp_net96 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N42 ) ) ;
inv0d0 ctmTdsLR_2_1120 ( .I ( n34 ) , .ZN ( tmp_net96 ) ) ;
an03d0 ctmTdsLR_1_1121 ( .A1 ( cnt[3] ) , .A2 ( n19 ) , .A3 ( en ) , 
    .Z ( N45 ) ) ;
an03d0 ctmTdsLR_1_1122 ( .A1 ( cnt[3] ) , .A2 ( n20 ) , .A3 ( en ) , 
    .Z ( N46 ) ) ;
an02d0 U25 ( .A1 ( \sll_320/ML_int[4][3] ) , .A2 ( en ) , .Z ( N35 ) ) ;
an02d0 U26 ( .A1 ( \sll_320/ML_int[4][2] ) , .A2 ( en ) , .Z ( N34 ) ) ;
an02d0 U27 ( .A1 ( \sll_320/ML_int[4][1] ) , .A2 ( en ) , .Z ( N33 ) ) ;
an02d0 U28 ( .A1 ( \sll_320/ML_int[4][0] ) , .A2 ( en ) , .Z ( N32 ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N47 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N46 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N45 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N44 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N43 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N42 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N41 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N40 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N39 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N38 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N37 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N36 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N35 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N34 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N33 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N32 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[0] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n36 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n37 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n38 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( cnt[2] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n39 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( cnt[3] ) ) ;
oai21d1 ctmTdsLR_1_897 ( .B1 ( tmp_net35 ) , .B2 ( cnt[3] ) , 
    .A ( tmp_net36 ) , .ZN ( n39 ) ) ;
inv0d0 U7 ( .I ( cnt[2] ) , .ZN ( n30 ) ) ;
nd02d1 ctmTdsLR_2_898 ( .A1 ( n41 ) , .A2 ( cnt[2] ) , .ZN ( tmp_net35 ) ) ;
nd02d1 ctmTdsLR_3_899 ( .A1 ( cnt[3] ) , .A2 ( tmp_net35 ) , 
    .ZN ( tmp_net36 ) ) ;
inv0d0 ctmTdsLR_2_967 ( .I ( n32 ) , .ZN ( tmp_net61 ) ) ;
an03d0 ctmTdsLR_1_968 ( .A1 ( tmp_net62 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N43 ) ) ;
inv0d0 ctmTdsLR_2_969 ( .I ( n35 ) , .ZN ( tmp_net62 ) ) ;
nr02d0 U31 ( .A1 ( n29 ) , .A2 ( n40 ) , .ZN ( n41 ) ) ;
nd02d0 U32 ( .A1 ( \sll_320/ML_int[2][0] ) , .A2 ( n30 ) , .ZN ( n32 ) ) ;
nd02d0 U33 ( .A1 ( \sll_320/ML_int[2][1] ) , .A2 ( n30 ) , .ZN ( n33 ) ) ;
nd02d0 U34 ( .A1 ( n16 ) , .A2 ( n30 ) , .ZN ( n34 ) ) ;
nd02d0 U35 ( .A1 ( n17 ) , .A2 ( n30 ) , .ZN ( n35 ) ) ;
nr02d0 U36 ( .A1 ( cnt[0] ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][0] ) ) ;
nr02d0 U37 ( .A1 ( n28 ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][1] ) ) ;
inv0d0 U38 ( .I ( cnt[3] ) , .ZN ( n31 ) ) ;
nd02d0 U39 ( .A1 ( en ) , .A2 ( cnt[0] ) , .ZN ( n40 ) ) ;
nr02d0 U40 ( .A1 ( cnt[3] ) , .A2 ( n32 ) , .ZN ( \sll_320/ML_int[4][0] ) ) ;
nr02d0 U41 ( .A1 ( cnt[3] ) , .A2 ( n33 ) , .ZN ( \sll_320/ML_int[4][1] ) ) ;
nr02d0 U42 ( .A1 ( cnt[3] ) , .A2 ( n34 ) , .ZN ( \sll_320/ML_int[4][2] ) ) ;
nr02d0 U43 ( .A1 ( cnt[3] ) , .A2 ( n35 ) , .ZN ( \sll_320/ML_int[4][3] ) ) ;
an03d0 ctmTdsLR_1_1123 ( .A1 ( n19 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N37 ) ) ;
an03d0 ctmTdsLR_1_1124 ( .A1 ( n20 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N38 ) ) ;
inv0d0 U52 ( .I ( cnt[0] ) , .ZN ( n28 ) ) ;
inv0d0 U53 ( .I ( cnt[1] ) , .ZN ( n29 ) ) ;
an02d0 U54 ( .A1 ( cnt[1] ) , .A2 ( n28 ) , .Z ( n16 ) ) ;
an02d0 U55 ( .A1 ( cnt[1] ) , .A2 ( cnt[0] ) , .Z ( n17 ) ) ;
an02d0 U56 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][0] ) , .Z ( n18 ) ) ;
an02d0 U57 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][1] ) , .Z ( n19 ) ) ;
an02d0 U58 ( .A1 ( cnt[2] ) , .A2 ( n16 ) , .Z ( n20 ) ) ;
an02d0 U59 ( .A1 ( cnt[2] ) , .A2 ( n17 ) , .Z ( n21 ) ) ;
an03d0 ctmTdsLR_1_970 ( .A1 ( cnt[3] ) , .A2 ( n18 ) , .A3 ( en ) , 
    .Z ( N44 ) ) ;
an03d0 ctmTdsLR_1_971 ( .A1 ( n18 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N36 ) ) ;
an03d0 ctmTdsLR_1_972 ( .A1 ( n21 ) , .A2 ( n31 ) , .A3 ( en ) , .Z ( N39 ) ) ;
endmodule


module addr_counter_WIDTH4_MAX_COUNT15_9 ( clk , rst , en , sensor_sel , 
    HFSNET_0 , HFSNET_1 ) ;
input  clk ;
input  rst ;
input  en ;
output [15:0] sensor_sel ;
input  HFSNET_0 ;
input  HFSNET_1 ;

wire [3:0] cnt ;

xr02d1 U5 ( .A1 ( cnt[2] ) , .A2 ( n46 ) , .Z ( n43 ) ) ;
xr02d1 U8 ( .A1 ( n34 ) , .A2 ( n45 ) , .Z ( n42 ) ) ;
xr02d1 U12 ( .A1 ( HFSNET_0 ) , .A2 ( cnt[0] ) , .Z ( n41 ) ) ;
an03d0 ctmTdsLR_1_1107 ( .A1 ( tmp_net93 ) , .A2 ( cnt[3] ) , 
    .A3 ( HFSNET_0 ) , .Z ( N41 ) ) ;
inv0d0 gre_a_INV_14_inst_1595 ( .I ( cnt[3] ) , .ZN ( gre_a_INV_14_0 ) ) ;
inv0d0 gre_a_INV_186_inst_1596 ( .I ( cnt[3] ) , .ZN ( gre_a_INV_186_0 ) ) ;
inv0d0 ctmTdsLR_2_1108 ( .I ( n38 ) , .ZN ( tmp_net93 ) ) ;
an03d0 ctmTdsLR_1_1109 ( .A1 ( tmp_net94 ) , .A2 ( cnt[3] ) , 
    .A3 ( HFSNET_0 ) , .Z ( N42 ) ) ;
inv0d0 ctmTdsLR_2_1110 ( .I ( n39 ) , .ZN ( tmp_net94 ) ) ;
an02d0 U25 ( .A1 ( \sll_320/ML_int[4][3] ) , .A2 ( HFSNET_0 ) , .Z ( N35 ) ) ;
an02d0 U26 ( .A1 ( \sll_320/ML_int[4][2] ) , .A2 ( HFSNET_0 ) , .Z ( N34 ) ) ;
an02d0 U27 ( .A1 ( \sll_320/ML_int[4][1] ) , .A2 ( HFSNET_0 ) , .Z ( N33 ) ) ;
an02d0 U28 ( .A1 ( \sll_320/ML_int[4][0] ) , .A2 ( HFSNET_0 ) , .Z ( N32 ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N33 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N32 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[0] ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N47 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N46 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N45 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N44 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N43 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N42 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N41 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N40 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N39 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N38 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N37 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N36 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N35 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N34 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[2] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n41 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n42 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n44 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( cnt[3] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n43 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( cnt[2] ) ) ;
an03d0 ctmTdsLR_1_959 ( .A1 ( tmp_net59 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N40 ) ) ;
inv0d0 U6 ( .I ( cnt[2] ) , .ZN ( n35 ) ) ;
inv0d0 ctmTdsLR_2_960 ( .I ( n37 ) , .ZN ( tmp_net59 ) ) ;
an03d0 ctmTdsLR_1_961 ( .A1 ( tmp_net60 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N43 ) ) ;
inv0d0 ctmTdsLR_2_962 ( .I ( n40 ) , .ZN ( tmp_net60 ) ) ;
an03d0 ctmTdsLR_1_963 ( .A1 ( cnt[3] ) , .A2 ( n21 ) , .A3 ( en ) , 
    .Z ( N47 ) ) ;
an03d0 ctmTdsLR_1_964 ( .A1 ( cnt[3] ) , .A2 ( n18 ) , .A3 ( en ) , 
    .Z ( N44 ) ) ;
nr02d0 U32 ( .A1 ( cnt[3] ) , .A2 ( n37 ) , .ZN ( \sll_320/ML_int[4][0] ) ) ;
nr02d0 U33 ( .A1 ( cnt[3] ) , .A2 ( n38 ) , .ZN ( \sll_320/ML_int[4][1] ) ) ;
nr02d0 U34 ( .A1 ( cnt[3] ) , .A2 ( n39 ) , .ZN ( \sll_320/ML_int[4][2] ) ) ;
nr02d0 U35 ( .A1 ( cnt[3] ) , .A2 ( n40 ) , .ZN ( \sll_320/ML_int[4][3] ) ) ;
an03d0 ctmTdsLR_1_1111 ( .A1 ( cnt[3] ) , .A2 ( n19 ) , .A3 ( en ) , 
    .Z ( N45 ) ) ;
an03d0 ctmTdsLR_1_1112 ( .A1 ( cnt[3] ) , .A2 ( n20 ) , .A3 ( en ) , 
    .Z ( N46 ) ) ;
nr02d0 U40 ( .A1 ( n34 ) , .A2 ( n45 ) , .ZN ( n46 ) ) ;
nd02d0 U41 ( .A1 ( \sll_320/ML_int[2][0] ) , .A2 ( n35 ) , .ZN ( n37 ) ) ;
nd02d0 U42 ( .A1 ( \sll_320/ML_int[2][1] ) , .A2 ( n35 ) , .ZN ( n38 ) ) ;
nd02d0 U43 ( .A1 ( n16 ) , .A2 ( n35 ) , .ZN ( n39 ) ) ;
nd02d0 U44 ( .A1 ( n17 ) , .A2 ( n35 ) , .ZN ( n40 ) ) ;
an03d0 ctmTdsLR_1_1113 ( .A1 ( n18 ) , .A2 ( gre_a_INV_186_0 ) , 
    .A3 ( HFSNET_0 ) , .Z ( N36 ) ) ;
an03d0 ctmTdsLR_1_1114 ( .A1 ( n19 ) , .A2 ( gre_a_INV_186_0 ) , .A3 ( en ) , 
    .Z ( N37 ) ) ;
an03d0 ctmTdsLR_1_1115 ( .A1 ( n20 ) , .A2 ( gre_a_INV_186_0 ) , .A3 ( en ) , 
    .Z ( N38 ) ) ;
an03d0 ctmTdsLR_1_1116 ( .A1 ( n21 ) , .A2 ( gre_a_INV_186_0 ) , .A3 ( en ) , 
    .Z ( N39 ) ) ;
nr02d0 U52 ( .A1 ( cnt[0] ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][0] ) ) ;
nr02d0 U53 ( .A1 ( n33 ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][1] ) ) ;
nd02d0 U54 ( .A1 ( HFSNET_0 ) , .A2 ( cnt[0] ) , .ZN ( n45 ) ) ;
xr02d1 U55 ( .A1 ( gre_a_INV_14_0 ) , .A2 ( n15 ) , .Z ( n44 ) ) ;
nd02d0 U56 ( .A1 ( n46 ) , .A2 ( cnt[2] ) , .ZN ( n15 ) ) ;
inv0d0 U57 ( .I ( cnt[0] ) , .ZN ( n33 ) ) ;
inv0d0 U58 ( .I ( cnt[1] ) , .ZN ( n34 ) ) ;
an02d0 U59 ( .A1 ( cnt[1] ) , .A2 ( n33 ) , .Z ( n16 ) ) ;
an02d0 U60 ( .A1 ( cnt[1] ) , .A2 ( cnt[0] ) , .Z ( n17 ) ) ;
an02d0 U61 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][0] ) , .Z ( n18 ) ) ;
an02d0 U62 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][1] ) , .Z ( n19 ) ) ;
an02d0 U63 ( .A1 ( cnt[2] ) , .A2 ( n16 ) , .Z ( n20 ) ) ;
an02d0 U64 ( .A1 ( cnt[2] ) , .A2 ( n17 ) , .Z ( n21 ) ) ;
endmodule


module addr_counter_WIDTH4_MAX_COUNT15_10 ( clk , rst , en , sensor_sel , 
    HFSNET_0 , HFSNET_1 , HFSNET_2 ) ;
input  clk ;
input  rst ;
input  en ;
output [15:0] sensor_sel ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;

wire [3:0] cnt ;

xr02d1 U5 ( .A1 ( cnt[2] ) , .A2 ( n46 ) , .Z ( n43 ) ) ;
xr02d1 U8 ( .A1 ( n34 ) , .A2 ( n45 ) , .Z ( n42 ) ) ;
xr02d1 U12 ( .A1 ( HFSNET_0 ) , .A2 ( cnt[0] ) , .Z ( n41 ) ) ;
an03d0 ctmTdsLR_1_1097 ( .A1 ( tmp_net91 ) , .A2 ( n23 ) , .A3 ( en ) , 
    .Z ( N41 ) ) ;
inv0d0 ctmTdsLR_2_1098 ( .I ( n38 ) , .ZN ( tmp_net91 ) ) ;
an03d0 ctmTdsLR_1_1099 ( .A1 ( tmp_net92 ) , .A2 ( n23 ) , .A3 ( en ) , 
    .Z ( N42 ) ) ;
inv0d0 ctmTdsLR_2_1100 ( .I ( n39 ) , .ZN ( tmp_net92 ) ) ;
an02d0 U25 ( .A1 ( \sll_320/ML_int[4][3] ) , .A2 ( en ) , .Z ( N35 ) ) ;
an02d0 U26 ( .A1 ( \sll_320/ML_int[4][2] ) , .A2 ( en ) , .Z ( N34 ) ) ;
an02d0 U27 ( .A1 ( \sll_320/ML_int[4][1] ) , .A2 ( en ) , .Z ( N33 ) ) ;
an02d0 U28 ( .A1 ( \sll_320/ML_int[4][0] ) , .A2 ( HFSNET_0 ) , .Z ( N32 ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N33 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N32 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[0] ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N47 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N46 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N45 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N44 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N43 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N42 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N41 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N40 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N39 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N38 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N37 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N36 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N35 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N34 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[2] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n41 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n42 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n44 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( cnt[3] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n43 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( cnt[2] ) ) ;
aoi21d1 ctmTdsLR_1_895 ( .B1 ( n15 ) , .B2 ( n22 ) , .A ( tmp_net34 ) , 
    .ZN ( n44 ) ) ;
inv0d0 U4 ( .I ( n22 ) , .ZN ( n23 ) ) ;
inv0d0 U6 ( .I ( cnt[2] ) , .ZN ( n35 ) ) ;
inv0d0 U7 ( .I ( cnt[3] ) , .ZN ( n22 ) ) ;
nr02d0 ctmTdsLR_2_896 ( .A1 ( n15 ) , .A2 ( n22 ) , .ZN ( tmp_net34 ) ) ;
an03d0 ctmTdsLR_1_953 ( .A1 ( tmp_net57 ) , .A2 ( n23 ) , .A3 ( en ) , 
    .Z ( N40 ) ) ;
inv0d0 ctmTdsLR_2_954 ( .I ( n37 ) , .ZN ( tmp_net57 ) ) ;
an03d0 ctmTdsLR_1_955 ( .A1 ( tmp_net58 ) , .A2 ( n23 ) , .A3 ( en ) , 
    .Z ( N43 ) ) ;
inv0d0 ctmTdsLR_2_956 ( .I ( n40 ) , .ZN ( tmp_net58 ) ) ;
inv0d0 U31 ( .I ( n23 ) , .ZN ( n36 ) ) ;
nr02d0 U32 ( .A1 ( n23 ) , .A2 ( n37 ) , .ZN ( \sll_320/ML_int[4][0] ) ) ;
nr02d0 U33 ( .A1 ( n23 ) , .A2 ( n38 ) , .ZN ( \sll_320/ML_int[4][1] ) ) ;
nr02d0 U34 ( .A1 ( n23 ) , .A2 ( n39 ) , .ZN ( \sll_320/ML_int[4][2] ) ) ;
nr02d0 U35 ( .A1 ( n23 ) , .A2 ( n40 ) , .ZN ( \sll_320/ML_int[4][3] ) ) ;
an03d0 ctmTdsLR_1_1101 ( .A1 ( n23 ) , .A2 ( n19 ) , .A3 ( en ) , .Z ( N45 ) ) ;
an03d0 ctmTdsLR_1_1102 ( .A1 ( n23 ) , .A2 ( n20 ) , .A3 ( en ) , .Z ( N46 ) ) ;
nr02d0 U40 ( .A1 ( n34 ) , .A2 ( n45 ) , .ZN ( n46 ) ) ;
nd02d0 U41 ( .A1 ( \sll_320/ML_int[2][0] ) , .A2 ( n35 ) , .ZN ( n37 ) ) ;
nd02d0 U42 ( .A1 ( \sll_320/ML_int[2][1] ) , .A2 ( n35 ) , .ZN ( n38 ) ) ;
nd02d0 U43 ( .A1 ( n16 ) , .A2 ( n35 ) , .ZN ( n39 ) ) ;
nd02d0 U44 ( .A1 ( n17 ) , .A2 ( n35 ) , .ZN ( n40 ) ) ;
an03d0 ctmTdsLR_1_1103 ( .A1 ( n18 ) , .A2 ( n36 ) , .A3 ( en ) , .Z ( N36 ) ) ;
an03d0 ctmTdsLR_1_1104 ( .A1 ( n19 ) , .A2 ( n36 ) , .A3 ( en ) , .Z ( N37 ) ) ;
an03d0 ctmTdsLR_1_957 ( .A1 ( n23 ) , .A2 ( n21 ) , .A3 ( en ) , .Z ( N47 ) ) ;
an03d0 ctmTdsLR_1_958 ( .A1 ( n23 ) , .A2 ( n18 ) , .A3 ( en ) , .Z ( N44 ) ) ;
an03d0 ctmTdsLR_1_1105 ( .A1 ( n20 ) , .A2 ( n36 ) , .A3 ( en ) , .Z ( N38 ) ) ;
nr02d0 U52 ( .A1 ( cnt[0] ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][0] ) ) ;
nr02d0 U53 ( .A1 ( n33 ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][1] ) ) ;
nd02d0 U54 ( .A1 ( en ) , .A2 ( cnt[0] ) , .ZN ( n45 ) ) ;
an03d0 ctmTdsLR_1_1106 ( .A1 ( n21 ) , .A2 ( n36 ) , .A3 ( en ) , .Z ( N39 ) ) ;
nd02d0 U56 ( .A1 ( n46 ) , .A2 ( cnt[2] ) , .ZN ( n15 ) ) ;
inv0d0 U57 ( .I ( cnt[0] ) , .ZN ( n33 ) ) ;
inv0d0 U58 ( .I ( cnt[1] ) , .ZN ( n34 ) ) ;
an02d0 U59 ( .A1 ( cnt[1] ) , .A2 ( n33 ) , .Z ( n16 ) ) ;
an02d0 U60 ( .A1 ( cnt[1] ) , .A2 ( cnt[0] ) , .Z ( n17 ) ) ;
an02d0 U61 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][0] ) , .Z ( n18 ) ) ;
an02d0 U62 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][1] ) , .Z ( n19 ) ) ;
an02d0 U63 ( .A1 ( cnt[2] ) , .A2 ( n16 ) , .Z ( n20 ) ) ;
an02d0 U64 ( .A1 ( cnt[2] ) , .A2 ( n17 ) , .Z ( n21 ) ) ;
endmodule


module addr_counter_WIDTH4_MAX_COUNT15_11 ( clk , rst , en , sensor_sel , 
    HFSNET_0 , HFSNET_1 , HFSNET_2 ) ;
input  clk ;
input  rst ;
input  en ;
output [15:0] sensor_sel ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;

wire [3:0] cnt ;

xr02d1 U5 ( .A1 ( cnt[2] ) , .A2 ( n46 ) , .Z ( n43 ) ) ;
xr02d1 U8 ( .A1 ( n34 ) , .A2 ( n45 ) , .Z ( n42 ) ) ;
xr02d1 U12 ( .A1 ( en ) , .A2 ( cnt[0] ) , .Z ( n41 ) ) ;
an03d0 ctmTdsLR_1_1087 ( .A1 ( tmp_net89 ) , .A2 ( n23 ) , .A3 ( HFSNET_0 ) , 
    .Z ( N41 ) ) ;
inv0d0 ctmTdsLR_2_1088 ( .I ( n38 ) , .ZN ( tmp_net89 ) ) ;
an03d0 ctmTdsLR_1_1089 ( .A1 ( tmp_net90 ) , .A2 ( n23 ) , .A3 ( HFSNET_0 ) , 
    .Z ( N42 ) ) ;
inv0d0 ctmTdsLR_2_1090 ( .I ( n39 ) , .ZN ( tmp_net90 ) ) ;
an02d0 U25 ( .A1 ( \sll_320/ML_int[4][3] ) , .A2 ( HFSNET_0 ) , .Z ( N35 ) ) ;
an02d0 U26 ( .A1 ( \sll_320/ML_int[4][2] ) , .A2 ( HFSNET_0 ) , .Z ( N34 ) ) ;
an02d0 U27 ( .A1 ( \sll_320/ML_int[4][1] ) , .A2 ( HFSNET_0 ) , .Z ( N33 ) ) ;
an02d0 U28 ( .A1 ( \sll_320/ML_int[4][0] ) , .A2 ( HFSNET_0 ) , .Z ( N32 ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N33 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N32 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[0] ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N47 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N46 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N45 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N44 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N43 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N42 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N41 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N40 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N39 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N38 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N37 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N36 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N35 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N34 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[2] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n41 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n42 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n44 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( cnt[3] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n43 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( cnt[2] ) ) ;
aoi21d1 ctmTdsLR_1_893 ( .B1 ( n15 ) , .B2 ( n22 ) , .A ( tmp_net33 ) , 
    .ZN ( n44 ) ) ;
inv0d0 U4 ( .I ( n22 ) , .ZN ( n23 ) ) ;
inv0d0 U6 ( .I ( cnt[2] ) , .ZN ( n35 ) ) ;
inv0d0 U7 ( .I ( cnt[3] ) , .ZN ( n22 ) ) ;
nr02d0 ctmTdsLR_2_894 ( .A1 ( n15 ) , .A2 ( n22 ) , .ZN ( tmp_net33 ) ) ;
an03d0 ctmTdsLR_1_947 ( .A1 ( tmp_net55 ) , .A2 ( n23 ) , .A3 ( HFSNET_0 ) , 
    .Z ( N40 ) ) ;
inv0d0 ctmTdsLR_2_948 ( .I ( n37 ) , .ZN ( tmp_net55 ) ) ;
an03d0 ctmTdsLR_1_949 ( .A1 ( tmp_net56 ) , .A2 ( n23 ) , .A3 ( en ) , 
    .Z ( N43 ) ) ;
inv0d0 ctmTdsLR_2_950 ( .I ( n40 ) , .ZN ( tmp_net56 ) ) ;
inv0d0 U31 ( .I ( n23 ) , .ZN ( n36 ) ) ;
nr02d0 U32 ( .A1 ( n23 ) , .A2 ( n37 ) , .ZN ( \sll_320/ML_int[4][0] ) ) ;
nr02d0 U33 ( .A1 ( n23 ) , .A2 ( n38 ) , .ZN ( \sll_320/ML_int[4][1] ) ) ;
nr02d0 U34 ( .A1 ( n23 ) , .A2 ( n39 ) , .ZN ( \sll_320/ML_int[4][2] ) ) ;
nr02d0 U35 ( .A1 ( n23 ) , .A2 ( n40 ) , .ZN ( \sll_320/ML_int[4][3] ) ) ;
an03d0 ctmTdsLR_1_1091 ( .A1 ( n23 ) , .A2 ( n19 ) , .A3 ( HFSNET_0 ) , 
    .Z ( N45 ) ) ;
an03d0 ctmTdsLR_1_1092 ( .A1 ( n23 ) , .A2 ( n20 ) , .A3 ( HFSNET_0 ) , 
    .Z ( N46 ) ) ;
nr02d0 U40 ( .A1 ( n34 ) , .A2 ( n45 ) , .ZN ( n46 ) ) ;
nd02d0 U41 ( .A1 ( \sll_320/ML_int[2][0] ) , .A2 ( n35 ) , .ZN ( n37 ) ) ;
nd02d0 U42 ( .A1 ( \sll_320/ML_int[2][1] ) , .A2 ( n35 ) , .ZN ( n38 ) ) ;
nd02d0 U43 ( .A1 ( n16 ) , .A2 ( n35 ) , .ZN ( n39 ) ) ;
nd02d0 U44 ( .A1 ( n17 ) , .A2 ( n35 ) , .ZN ( n40 ) ) ;
an03d0 ctmTdsLR_1_1093 ( .A1 ( n18 ) , .A2 ( n36 ) , .A3 ( HFSNET_0 ) , 
    .Z ( N36 ) ) ;
an03d0 ctmTdsLR_1_1094 ( .A1 ( n19 ) , .A2 ( n36 ) , .A3 ( HFSNET_0 ) , 
    .Z ( N37 ) ) ;
an03d0 ctmTdsLR_1_951 ( .A1 ( n23 ) , .A2 ( n21 ) , .A3 ( en ) , .Z ( N47 ) ) ;
an03d0 ctmTdsLR_1_952 ( .A1 ( n23 ) , .A2 ( n18 ) , .A3 ( en ) , .Z ( N44 ) ) ;
an03d0 ctmTdsLR_1_1095 ( .A1 ( n20 ) , .A2 ( n36 ) , .A3 ( HFSNET_0 ) , 
    .Z ( N38 ) ) ;
nr02d0 U52 ( .A1 ( cnt[0] ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][0] ) ) ;
nr02d0 U53 ( .A1 ( n33 ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][1] ) ) ;
nd02d0 U54 ( .A1 ( en ) , .A2 ( cnt[0] ) , .ZN ( n45 ) ) ;
an03d0 ctmTdsLR_1_1096 ( .A1 ( n21 ) , .A2 ( n36 ) , .A3 ( HFSNET_0 ) , 
    .Z ( N39 ) ) ;
nd02d0 U56 ( .A1 ( n46 ) , .A2 ( cnt[2] ) , .ZN ( n15 ) ) ;
inv0d0 U57 ( .I ( cnt[0] ) , .ZN ( n33 ) ) ;
inv0d0 U58 ( .I ( cnt[1] ) , .ZN ( n34 ) ) ;
an02d0 U59 ( .A1 ( cnt[1] ) , .A2 ( n33 ) , .Z ( n16 ) ) ;
an02d0 U60 ( .A1 ( cnt[1] ) , .A2 ( cnt[0] ) , .Z ( n17 ) ) ;
an02d0 U61 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][0] ) , .Z ( n18 ) ) ;
an02d0 U62 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][1] ) , .Z ( n19 ) ) ;
an02d0 U63 ( .A1 ( cnt[2] ) , .A2 ( n16 ) , .Z ( n20 ) ) ;
an02d0 U64 ( .A1 ( cnt[2] ) , .A2 ( n17 ) , .Z ( n21 ) ) ;
endmodule


module addr_counter_WIDTH4_MAX_COUNT15_12 ( clk , rst , en , sensor_sel , 
    HFSNET_0 , HFSNET_1 , HFSNET_2 ) ;
input  clk ;
input  rst ;
input  en ;
output [15:0] sensor_sel ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;

wire [3:0] cnt ;

xr02d1 U5 ( .A1 ( cnt[2] ) , .A2 ( n46 ) , .Z ( n43 ) ) ;
xr02d1 U8 ( .A1 ( n34 ) , .A2 ( n45 ) , .Z ( n42 ) ) ;
xr02d1 U12 ( .A1 ( en ) , .A2 ( cnt[0] ) , .Z ( n41 ) ) ;
an03d0 ctmTdsLR_1_1077 ( .A1 ( tmp_net87 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N41 ) ) ;
inv0d0 gre_a_INV_14_inst_1593 ( .I ( cnt[3] ) , .ZN ( gre_a_INV_14_0 ) ) ;
inv0d0 gre_a_INV_179_inst_1594 ( .I ( cnt[3] ) , .ZN ( gre_a_INV_179_0 ) ) ;
inv0d0 ctmTdsLR_2_1078 ( .I ( n38 ) , .ZN ( tmp_net87 ) ) ;
an03d0 ctmTdsLR_1_1079 ( .A1 ( tmp_net88 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N42 ) ) ;
inv0d0 ctmTdsLR_2_1080 ( .I ( n39 ) , .ZN ( tmp_net88 ) ) ;
an02d0 U25 ( .A1 ( \sll_320/ML_int[4][3] ) , .A2 ( en ) , .Z ( N35 ) ) ;
an02d0 U26 ( .A1 ( \sll_320/ML_int[4][2] ) , .A2 ( en ) , .Z ( N34 ) ) ;
an02d0 U27 ( .A1 ( \sll_320/ML_int[4][1] ) , .A2 ( en ) , .Z ( N33 ) ) ;
an02d0 U28 ( .A1 ( \sll_320/ML_int[4][0] ) , .A2 ( en ) , .Z ( N32 ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N33 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_1 ) , .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N32 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_2 ) , .Q ( sensor_sel[0] ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N47 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_1 ) , .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N46 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N45 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N44 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N43 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N42 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N41 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N40 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N39 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N38 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N37 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N36 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N35 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_1 ) , .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N34 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_1 ) , .Q ( sensor_sel[2] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n41 ) , .CP ( HFSNET_0 ) , .CDN ( HFSNET_1 ) , 
    .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n42 ) , .CP ( HFSNET_0 ) , .CDN ( HFSNET_1 ) , 
    .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n44 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( cnt[3] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n43 ) , .CP ( HFSNET_0 ) , .CDN ( HFSNET_1 ) , 
    .Q ( cnt[2] ) ) ;
an03d0 ctmTdsLR_1_941 ( .A1 ( tmp_net53 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N40 ) ) ;
inv0d0 U6 ( .I ( cnt[2] ) , .ZN ( n35 ) ) ;
inv0d0 ctmTdsLR_2_942 ( .I ( n37 ) , .ZN ( tmp_net53 ) ) ;
an03d0 ctmTdsLR_1_943 ( .A1 ( tmp_net54 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N43 ) ) ;
inv0d0 ctmTdsLR_2_944 ( .I ( n40 ) , .ZN ( tmp_net54 ) ) ;
an03d0 ctmTdsLR_1_945 ( .A1 ( cnt[3] ) , .A2 ( n21 ) , .A3 ( en ) , 
    .Z ( N47 ) ) ;
an03d0 ctmTdsLR_1_946 ( .A1 ( cnt[3] ) , .A2 ( n18 ) , .A3 ( en ) , 
    .Z ( N44 ) ) ;
nr02d0 U32 ( .A1 ( cnt[3] ) , .A2 ( n37 ) , .ZN ( \sll_320/ML_int[4][0] ) ) ;
nr02d0 U33 ( .A1 ( cnt[3] ) , .A2 ( n38 ) , .ZN ( \sll_320/ML_int[4][1] ) ) ;
nr02d0 U34 ( .A1 ( cnt[3] ) , .A2 ( n39 ) , .ZN ( \sll_320/ML_int[4][2] ) ) ;
nr02d0 U35 ( .A1 ( cnt[3] ) , .A2 ( n40 ) , .ZN ( \sll_320/ML_int[4][3] ) ) ;
an03d0 ctmTdsLR_1_1081 ( .A1 ( cnt[3] ) , .A2 ( n19 ) , .A3 ( en ) , 
    .Z ( N45 ) ) ;
an03d0 ctmTdsLR_1_1082 ( .A1 ( cnt[3] ) , .A2 ( n20 ) , .A3 ( en ) , 
    .Z ( N46 ) ) ;
nr02d0 U40 ( .A1 ( n34 ) , .A2 ( n45 ) , .ZN ( n46 ) ) ;
nd02d0 U41 ( .A1 ( \sll_320/ML_int[2][0] ) , .A2 ( n35 ) , .ZN ( n37 ) ) ;
nd02d0 U42 ( .A1 ( \sll_320/ML_int[2][1] ) , .A2 ( n35 ) , .ZN ( n38 ) ) ;
nd02d0 U43 ( .A1 ( n16 ) , .A2 ( n35 ) , .ZN ( n39 ) ) ;
nd02d0 U44 ( .A1 ( n17 ) , .A2 ( n35 ) , .ZN ( n40 ) ) ;
an03d0 ctmTdsLR_1_1083 ( .A1 ( n18 ) , .A2 ( gre_a_INV_179_0 ) , .A3 ( en ) , 
    .Z ( N36 ) ) ;
an03d0 ctmTdsLR_1_1084 ( .A1 ( n19 ) , .A2 ( gre_a_INV_179_0 ) , .A3 ( en ) , 
    .Z ( N37 ) ) ;
an03d0 ctmTdsLR_1_1085 ( .A1 ( n20 ) , .A2 ( gre_a_INV_179_0 ) , .A3 ( en ) , 
    .Z ( N38 ) ) ;
an03d0 ctmTdsLR_1_1086 ( .A1 ( n21 ) , .A2 ( gre_a_INV_179_0 ) , .A3 ( en ) , 
    .Z ( N39 ) ) ;
nr02d0 U52 ( .A1 ( cnt[0] ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][0] ) ) ;
nr02d0 U53 ( .A1 ( n33 ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][1] ) ) ;
nd02d0 U54 ( .A1 ( en ) , .A2 ( cnt[0] ) , .ZN ( n45 ) ) ;
xr02d1 U55 ( .A1 ( gre_a_INV_14_0 ) , .A2 ( n15 ) , .Z ( n44 ) ) ;
nd02d0 U56 ( .A1 ( n46 ) , .A2 ( cnt[2] ) , .ZN ( n15 ) ) ;
inv0d0 U57 ( .I ( cnt[0] ) , .ZN ( n33 ) ) ;
inv0d0 U58 ( .I ( cnt[1] ) , .ZN ( n34 ) ) ;
an02d0 U59 ( .A1 ( cnt[1] ) , .A2 ( n33 ) , .Z ( n16 ) ) ;
an02d0 U60 ( .A1 ( cnt[1] ) , .A2 ( cnt[0] ) , .Z ( n17 ) ) ;
an02d0 U61 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][0] ) , .Z ( n18 ) ) ;
an02d0 U62 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][1] ) , .Z ( n19 ) ) ;
an02d0 U63 ( .A1 ( cnt[2] ) , .A2 ( n16 ) , .Z ( n20 ) ) ;
an02d0 U64 ( .A1 ( cnt[2] ) , .A2 ( n17 ) , .Z ( n21 ) ) ;
endmodule


module addr_counter_WIDTH4_MAX_COUNT15_13 ( clk , rst , en , sensor_sel , 
    HFSNET_0 , HFSNET_1 ) ;
input  clk ;
input  rst ;
input  en ;
output [15:0] sensor_sel ;
input  HFSNET_0 ;
input  HFSNET_1 ;

wire [3:0] cnt ;

xr02d1 U5 ( .A1 ( cnt[2] ) , .A2 ( n46 ) , .Z ( n43 ) ) ;
xr02d1 U8 ( .A1 ( n34 ) , .A2 ( n45 ) , .Z ( n42 ) ) ;
xr02d1 U12 ( .A1 ( en ) , .A2 ( cnt[0] ) , .Z ( n41 ) ) ;
an03d0 ctmTdsLR_1_1067 ( .A1 ( tmp_net85 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N41 ) ) ;
inv0d0 gre_a_INV_679_inst_1591 ( .I ( cnt[3] ) , .ZN ( gre_a_INV_679_0 ) ) ;
inv0d0 gre_a_INV_166_inst_1592 ( .I ( cnt[3] ) , .ZN ( gre_a_INV_166_0 ) ) ;
inv0d0 ctmTdsLR_2_1068 ( .I ( n38 ) , .ZN ( tmp_net85 ) ) ;
an03d0 ctmTdsLR_1_1069 ( .A1 ( tmp_net86 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N42 ) ) ;
inv0d0 ctmTdsLR_2_1070 ( .I ( n39 ) , .ZN ( tmp_net86 ) ) ;
an02d0 U25 ( .A1 ( \sll_320/ML_int[4][3] ) , .A2 ( en ) , .Z ( N35 ) ) ;
an02d0 U26 ( .A1 ( \sll_320/ML_int[4][2] ) , .A2 ( en ) , .Z ( N34 ) ) ;
an02d0 U27 ( .A1 ( \sll_320/ML_int[4][1] ) , .A2 ( en ) , .Z ( N33 ) ) ;
an02d0 U28 ( .A1 ( \sll_320/ML_int[4][0] ) , .A2 ( en ) , .Z ( N32 ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N33 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N32 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( sensor_sel[0] ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N47 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N46 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N45 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N44 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N43 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N42 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N41 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N40 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N39 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N38 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N37 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N36 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N35 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N34 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( sensor_sel[2] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n41 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n42 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n44 ) , .CP ( clk ) , .CDN ( HFSNET_0 ) , 
    .Q ( cnt[3] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n43 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[2] ) ) ;
aoi21d1 ctmTdsLR_1_891 ( .B1 ( n15 ) , .B2 ( gre_a_INV_679_0 ) , 
    .A ( tmp_net32 ) , .ZN ( n44 ) ) ;
inv0d0 U6 ( .I ( cnt[2] ) , .ZN ( n35 ) ) ;
nr02d0 ctmTdsLR_2_892 ( .A1 ( n15 ) , .A2 ( gre_a_INV_679_0 ) , 
    .ZN ( tmp_net32 ) ) ;
an03d0 ctmTdsLR_1_935 ( .A1 ( tmp_net51 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N40 ) ) ;
inv0d0 ctmTdsLR_2_936 ( .I ( n37 ) , .ZN ( tmp_net51 ) ) ;
an03d0 ctmTdsLR_1_937 ( .A1 ( tmp_net52 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N43 ) ) ;
inv0d0 ctmTdsLR_2_938 ( .I ( n40 ) , .ZN ( tmp_net52 ) ) ;
nr02d0 U32 ( .A1 ( cnt[3] ) , .A2 ( n37 ) , .ZN ( \sll_320/ML_int[4][0] ) ) ;
nr02d0 U33 ( .A1 ( cnt[3] ) , .A2 ( n38 ) , .ZN ( \sll_320/ML_int[4][1] ) ) ;
nr02d0 U34 ( .A1 ( cnt[3] ) , .A2 ( n39 ) , .ZN ( \sll_320/ML_int[4][2] ) ) ;
nr02d0 U35 ( .A1 ( cnt[3] ) , .A2 ( n40 ) , .ZN ( \sll_320/ML_int[4][3] ) ) ;
an03d0 ctmTdsLR_1_1071 ( .A1 ( cnt[3] ) , .A2 ( n19 ) , .A3 ( en ) , 
    .Z ( N45 ) ) ;
an03d0 ctmTdsLR_1_1072 ( .A1 ( cnt[3] ) , .A2 ( n20 ) , .A3 ( en ) , 
    .Z ( N46 ) ) ;
nr02d0 U40 ( .A1 ( n34 ) , .A2 ( n45 ) , .ZN ( n46 ) ) ;
nd02d0 U41 ( .A1 ( \sll_320/ML_int[2][0] ) , .A2 ( n35 ) , .ZN ( n37 ) ) ;
nd02d0 U42 ( .A1 ( \sll_320/ML_int[2][1] ) , .A2 ( n35 ) , .ZN ( n38 ) ) ;
nd02d0 U43 ( .A1 ( n16 ) , .A2 ( n35 ) , .ZN ( n39 ) ) ;
nd02d0 U44 ( .A1 ( n17 ) , .A2 ( n35 ) , .ZN ( n40 ) ) ;
an03d0 ctmTdsLR_1_1073 ( .A1 ( n18 ) , .A2 ( gre_a_INV_166_0 ) , .A3 ( en ) , 
    .Z ( N36 ) ) ;
an03d0 ctmTdsLR_1_1074 ( .A1 ( n19 ) , .A2 ( gre_a_INV_166_0 ) , .A3 ( en ) , 
    .Z ( N37 ) ) ;
an03d0 ctmTdsLR_1_939 ( .A1 ( cnt[3] ) , .A2 ( n21 ) , .A3 ( en ) , 
    .Z ( N47 ) ) ;
an03d0 ctmTdsLR_1_940 ( .A1 ( cnt[3] ) , .A2 ( n18 ) , .A3 ( en ) , 
    .Z ( N44 ) ) ;
an03d0 ctmTdsLR_1_1075 ( .A1 ( n20 ) , .A2 ( gre_a_INV_166_0 ) , .A3 ( en ) , 
    .Z ( N38 ) ) ;
nr02d0 U52 ( .A1 ( cnt[0] ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][0] ) ) ;
nr02d0 U53 ( .A1 ( n33 ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][1] ) ) ;
nd02d0 U54 ( .A1 ( en ) , .A2 ( cnt[0] ) , .ZN ( n45 ) ) ;
an03d0 ctmTdsLR_1_1076 ( .A1 ( n21 ) , .A2 ( gre_a_INV_166_0 ) , .A3 ( en ) , 
    .Z ( N39 ) ) ;
nd02d0 U56 ( .A1 ( n46 ) , .A2 ( cnt[2] ) , .ZN ( n15 ) ) ;
inv0d0 U57 ( .I ( cnt[0] ) , .ZN ( n33 ) ) ;
inv0d0 U58 ( .I ( cnt[1] ) , .ZN ( n34 ) ) ;
an02d0 U59 ( .A1 ( cnt[1] ) , .A2 ( n33 ) , .Z ( n16 ) ) ;
an02d0 U60 ( .A1 ( cnt[1] ) , .A2 ( cnt[0] ) , .Z ( n17 ) ) ;
an02d0 U61 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][0] ) , .Z ( n18 ) ) ;
an02d0 U62 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][1] ) , .Z ( n19 ) ) ;
an02d0 U63 ( .A1 ( cnt[2] ) , .A2 ( n16 ) , .Z ( n20 ) ) ;
an02d0 U64 ( .A1 ( cnt[2] ) , .A2 ( n17 ) , .Z ( n21 ) ) ;
endmodule


module addr_counter_WIDTH4_MAX_COUNT15_14 ( clk , rst , en , sensor_sel , 
    HFSNET_0 , HFSNET_1 , HFSNET_2 , HFSNET_3 ) ;
input  clk ;
input  rst ;
input  en ;
output [15:0] sensor_sel ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;
input  HFSNET_3 ;

wire [3:0] cnt ;

xr02d1 U5 ( .A1 ( cnt[2] ) , .A2 ( n46 ) , .Z ( n43 ) ) ;
xr02d1 U8 ( .A1 ( n34 ) , .A2 ( n45 ) , .Z ( n42 ) ) ;
xr02d1 U12 ( .A1 ( en ) , .A2 ( cnt[0] ) , .Z ( n41 ) ) ;
an03d0 ctmTdsLR_1_1057 ( .A1 ( tmp_net83 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N41 ) ) ;
inv0d0 gre_a_INV_664_inst_1589 ( .I ( cnt[3] ) , .ZN ( gre_a_INV_664_0 ) ) ;
inv0d0 gre_a_INV_220_inst_1590 ( .I ( cnt[3] ) , .ZN ( gre_a_INV_220_0 ) ) ;
inv0d0 ctmTdsLR_2_1058 ( .I ( n38 ) , .ZN ( tmp_net83 ) ) ;
an03d0 ctmTdsLR_1_1059 ( .A1 ( tmp_net84 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N42 ) ) ;
inv0d0 ctmTdsLR_2_1060 ( .I ( n39 ) , .ZN ( tmp_net84 ) ) ;
an02d0 U25 ( .A1 ( \sll_320/ML_int[4][3] ) , .A2 ( en ) , .Z ( N35 ) ) ;
an02d0 U26 ( .A1 ( \sll_320/ML_int[4][2] ) , .A2 ( en ) , .Z ( N34 ) ) ;
an02d0 U27 ( .A1 ( \sll_320/ML_int[4][1] ) , .A2 ( en ) , .Z ( N33 ) ) ;
an02d0 U28 ( .A1 ( \sll_320/ML_int[4][0] ) , .A2 ( en ) , .Z ( N32 ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N33 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N32 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[0] ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N47 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N46 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N45 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N44 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N43 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N42 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N41 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N40 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N39 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_1 ) , .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N38 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N37 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N36 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N35 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N34 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[2] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n41 ) , .CP ( HFSNET_0 ) , .CDN ( HFSNET_2 ) , 
    .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n42 ) , .CP ( HFSNET_0 ) , .CDN ( HFSNET_2 ) , 
    .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n44 ) , .CP ( HFSNET_0 ) , .CDN ( HFSNET_3 ) , 
    .Q ( cnt[3] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n43 ) , .CP ( HFSNET_0 ) , .CDN ( HFSNET_3 ) , 
    .Q ( cnt[2] ) ) ;
an03d0 ctmTdsLR_1_929 ( .A1 ( tmp_net49 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N40 ) ) ;
inv0d0 U6 ( .I ( cnt[2] ) , .ZN ( n35 ) ) ;
inv0d0 ctmTdsLR_2_930 ( .I ( n37 ) , .ZN ( tmp_net49 ) ) ;
an03d0 ctmTdsLR_1_931 ( .A1 ( tmp_net50 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N43 ) ) ;
inv0d0 ctmTdsLR_2_932 ( .I ( n40 ) , .ZN ( tmp_net50 ) ) ;
an03d0 ctmTdsLR_1_933 ( .A1 ( cnt[3] ) , .A2 ( n21 ) , .A3 ( en ) , 
    .Z ( N47 ) ) ;
an03d0 ctmTdsLR_1_934 ( .A1 ( cnt[3] ) , .A2 ( n18 ) , .A3 ( en ) , 
    .Z ( N44 ) ) ;
nr02d0 U32 ( .A1 ( cnt[3] ) , .A2 ( n37 ) , .ZN ( \sll_320/ML_int[4][0] ) ) ;
nr02d0 U33 ( .A1 ( cnt[3] ) , .A2 ( n38 ) , .ZN ( \sll_320/ML_int[4][1] ) ) ;
nr02d0 U34 ( .A1 ( cnt[3] ) , .A2 ( n39 ) , .ZN ( \sll_320/ML_int[4][2] ) ) ;
nr02d0 U35 ( .A1 ( cnt[3] ) , .A2 ( n40 ) , .ZN ( \sll_320/ML_int[4][3] ) ) ;
an03d0 ctmTdsLR_1_1061 ( .A1 ( cnt[3] ) , .A2 ( n19 ) , .A3 ( en ) , 
    .Z ( N45 ) ) ;
an03d0 ctmTdsLR_1_1062 ( .A1 ( cnt[3] ) , .A2 ( n20 ) , .A3 ( en ) , 
    .Z ( N46 ) ) ;
nr02d0 U40 ( .A1 ( n34 ) , .A2 ( n45 ) , .ZN ( n46 ) ) ;
nd02d0 U41 ( .A1 ( \sll_320/ML_int[2][0] ) , .A2 ( n35 ) , .ZN ( n37 ) ) ;
nd02d0 U42 ( .A1 ( \sll_320/ML_int[2][1] ) , .A2 ( n35 ) , .ZN ( n38 ) ) ;
nd02d0 U43 ( .A1 ( n16 ) , .A2 ( n35 ) , .ZN ( n39 ) ) ;
nd02d0 U44 ( .A1 ( n17 ) , .A2 ( n35 ) , .ZN ( n40 ) ) ;
an03d0 ctmTdsLR_1_1063 ( .A1 ( n18 ) , .A2 ( gre_a_INV_220_0 ) , .A3 ( en ) , 
    .Z ( N36 ) ) ;
an03d0 ctmTdsLR_1_1064 ( .A1 ( n19 ) , .A2 ( gre_a_INV_220_0 ) , .A3 ( en ) , 
    .Z ( N37 ) ) ;
an03d0 ctmTdsLR_1_1065 ( .A1 ( n20 ) , .A2 ( gre_a_INV_220_0 ) , .A3 ( en ) , 
    .Z ( N38 ) ) ;
an03d0 ctmTdsLR_1_1066 ( .A1 ( n21 ) , .A2 ( gre_a_INV_220_0 ) , .A3 ( en ) , 
    .Z ( N39 ) ) ;
nr02d0 U52 ( .A1 ( cnt[0] ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][0] ) ) ;
nr02d0 U53 ( .A1 ( n33 ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][1] ) ) ;
nd02d0 U54 ( .A1 ( en ) , .A2 ( cnt[0] ) , .ZN ( n45 ) ) ;
xr02d1 U55 ( .A1 ( gre_a_INV_664_0 ) , .A2 ( n15 ) , .Z ( n44 ) ) ;
nd02d0 U56 ( .A1 ( n46 ) , .A2 ( cnt[2] ) , .ZN ( n15 ) ) ;
inv0d0 U57 ( .I ( cnt[0] ) , .ZN ( n33 ) ) ;
inv0d0 U58 ( .I ( cnt[1] ) , .ZN ( n34 ) ) ;
an02d0 U59 ( .A1 ( cnt[1] ) , .A2 ( n33 ) , .Z ( n16 ) ) ;
an02d0 U60 ( .A1 ( cnt[1] ) , .A2 ( cnt[0] ) , .Z ( n17 ) ) ;
an02d0 U61 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][0] ) , .Z ( n18 ) ) ;
an02d0 U62 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][1] ) , .Z ( n19 ) ) ;
an02d0 U63 ( .A1 ( cnt[2] ) , .A2 ( n16 ) , .Z ( n20 ) ) ;
an02d0 U64 ( .A1 ( cnt[2] ) , .A2 ( n17 ) , .Z ( n21 ) ) ;
endmodule


module addr_counter_WIDTH4_MAX_COUNT15_15 ( clk , rst , en , sensor_sel , 
    HFSNET_0 , HFSNET_1 , HFSNET_2 ) ;
input  clk ;
input  rst ;
input  en ;
output [15:0] sensor_sel ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;

wire [3:0] cnt ;

xr02d1 U5 ( .A1 ( cnt[2] ) , .A2 ( n46 ) , .Z ( n43 ) ) ;
xr02d1 U8 ( .A1 ( n34 ) , .A2 ( n45 ) , .Z ( n42 ) ) ;
xr02d1 U12 ( .A1 ( en ) , .A2 ( cnt[0] ) , .Z ( n41 ) ) ;
an03d0 ctmTdsLR_1_1047 ( .A1 ( tmp_net81 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N41 ) ) ;
inv0d0 gre_a_INV_14_inst_1587 ( .I ( cnt[3] ) , .ZN ( gre_a_INV_14_0 ) ) ;
inv0d0 gre_a_INV_243_inst_1588 ( .I ( cnt[3] ) , .ZN ( gre_a_INV_243_0 ) ) ;
inv0d0 ctmTdsLR_2_1048 ( .I ( n38 ) , .ZN ( tmp_net81 ) ) ;
an03d0 ctmTdsLR_1_1049 ( .A1 ( tmp_net82 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N42 ) ) ;
inv0d0 ctmTdsLR_2_1050 ( .I ( n39 ) , .ZN ( tmp_net82 ) ) ;
an02d0 U25 ( .A1 ( \sll_320/ML_int[4][3] ) , .A2 ( en ) , .Z ( N35 ) ) ;
an02d0 U26 ( .A1 ( \sll_320/ML_int[4][2] ) , .A2 ( en ) , .Z ( N34 ) ) ;
an02d0 U27 ( .A1 ( \sll_320/ML_int[4][1] ) , .A2 ( en ) , .Z ( N33 ) ) ;
an02d0 U28 ( .A1 ( \sll_320/ML_int[4][0] ) , .A2 ( en ) , .Z ( N32 ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N33 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_1 ) , .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N32 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_1 ) , .Q ( sensor_sel[0] ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N47 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_1 ) , .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N46 ) , .CP ( HFSNET_0 ) , 
    .CDN ( HFSNET_1 ) , .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N45 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N44 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N43 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N42 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N41 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N40 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N39 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N38 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N37 ) , .CP ( clk ) , .CDN ( HFSNET_2 ) , 
    .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N36 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N35 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N34 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[2] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n41 ) , .CP ( HFSNET_0 ) , .CDN ( HFSNET_2 ) , 
    .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n42 ) , .CP ( HFSNET_0 ) , .CDN ( HFSNET_2 ) , 
    .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n44 ) , .CP ( HFSNET_0 ) , .CDN ( HFSNET_1 ) , 
    .Q ( cnt[3] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n43 ) , .CP ( HFSNET_0 ) , .CDN ( HFSNET_1 ) , 
    .Q ( cnt[2] ) ) ;
an03d0 ctmTdsLR_1_923 ( .A1 ( tmp_net47 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N40 ) ) ;
inv0d0 U6 ( .I ( cnt[2] ) , .ZN ( n35 ) ) ;
inv0d0 ctmTdsLR_2_924 ( .I ( n37 ) , .ZN ( tmp_net47 ) ) ;
an03d0 ctmTdsLR_1_925 ( .A1 ( tmp_net48 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N43 ) ) ;
inv0d0 ctmTdsLR_2_926 ( .I ( n40 ) , .ZN ( tmp_net48 ) ) ;
an03d0 ctmTdsLR_1_927 ( .A1 ( cnt[3] ) , .A2 ( n21 ) , .A3 ( en ) , 
    .Z ( N47 ) ) ;
an03d0 ctmTdsLR_1_928 ( .A1 ( cnt[3] ) , .A2 ( n18 ) , .A3 ( en ) , 
    .Z ( N44 ) ) ;
nr02d0 U32 ( .A1 ( cnt[3] ) , .A2 ( n37 ) , .ZN ( \sll_320/ML_int[4][0] ) ) ;
nr02d0 U33 ( .A1 ( cnt[3] ) , .A2 ( n38 ) , .ZN ( \sll_320/ML_int[4][1] ) ) ;
nr02d0 U34 ( .A1 ( cnt[3] ) , .A2 ( n39 ) , .ZN ( \sll_320/ML_int[4][2] ) ) ;
nr02d0 U35 ( .A1 ( cnt[3] ) , .A2 ( n40 ) , .ZN ( \sll_320/ML_int[4][3] ) ) ;
an03d0 ctmTdsLR_1_1051 ( .A1 ( cnt[3] ) , .A2 ( n19 ) , .A3 ( en ) , 
    .Z ( N45 ) ) ;
an03d0 ctmTdsLR_1_1052 ( .A1 ( cnt[3] ) , .A2 ( n20 ) , .A3 ( en ) , 
    .Z ( N46 ) ) ;
nr02d0 U40 ( .A1 ( n34 ) , .A2 ( n45 ) , .ZN ( n46 ) ) ;
nd02d0 U41 ( .A1 ( \sll_320/ML_int[2][0] ) , .A2 ( n35 ) , .ZN ( n37 ) ) ;
nd02d0 U42 ( .A1 ( \sll_320/ML_int[2][1] ) , .A2 ( n35 ) , .ZN ( n38 ) ) ;
nd02d0 U43 ( .A1 ( n16 ) , .A2 ( n35 ) , .ZN ( n39 ) ) ;
nd02d0 U44 ( .A1 ( n17 ) , .A2 ( n35 ) , .ZN ( n40 ) ) ;
an03d0 ctmTdsLR_1_1053 ( .A1 ( n18 ) , .A2 ( gre_a_INV_243_0 ) , .A3 ( en ) , 
    .Z ( N36 ) ) ;
an03d0 ctmTdsLR_1_1054 ( .A1 ( n19 ) , .A2 ( gre_a_INV_243_0 ) , .A3 ( en ) , 
    .Z ( N37 ) ) ;
an03d0 ctmTdsLR_1_1055 ( .A1 ( n20 ) , .A2 ( gre_a_INV_243_0 ) , .A3 ( en ) , 
    .Z ( N38 ) ) ;
an03d0 ctmTdsLR_1_1056 ( .A1 ( n21 ) , .A2 ( gre_a_INV_243_0 ) , .A3 ( en ) , 
    .Z ( N39 ) ) ;
nr02d0 U52 ( .A1 ( cnt[0] ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][0] ) ) ;
nr02d0 U53 ( .A1 ( n33 ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][1] ) ) ;
nd02d0 U54 ( .A1 ( en ) , .A2 ( cnt[0] ) , .ZN ( n45 ) ) ;
xr02d1 U55 ( .A1 ( gre_a_INV_14_0 ) , .A2 ( n15 ) , .Z ( n44 ) ) ;
nd02d0 U56 ( .A1 ( n46 ) , .A2 ( cnt[2] ) , .ZN ( n15 ) ) ;
inv0d0 U57 ( .I ( cnt[0] ) , .ZN ( n33 ) ) ;
inv0d0 U58 ( .I ( cnt[1] ) , .ZN ( n34 ) ) ;
an02d0 U59 ( .A1 ( cnt[1] ) , .A2 ( n33 ) , .Z ( n16 ) ) ;
an02d0 U60 ( .A1 ( cnt[1] ) , .A2 ( cnt[0] ) , .Z ( n17 ) ) ;
an02d0 U61 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][0] ) , .Z ( n18 ) ) ;
an02d0 U62 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][1] ) , .Z ( n19 ) ) ;
an02d0 U63 ( .A1 ( cnt[2] ) , .A2 ( n16 ) , .Z ( n20 ) ) ;
an02d0 U64 ( .A1 ( cnt[2] ) , .A2 ( n17 ) , .Z ( n21 ) ) ;
endmodule


module addr_counter_WIDTH4_MAX_COUNT15_0 ( clk , rst , en , sensor_sel , 
    HFSNET_0 , HFSNET_1 , HFSNET_2 , HFSNET_3 , HFSNET_4 , HFSNET_5 ) ;
input  clk ;
input  rst ;
input  en ;
output [15:0] sensor_sel ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_2 ;
input  HFSNET_3 ;
input  HFSNET_4 ;
input  HFSNET_5 ;

wire [3:0] cnt ;

xr02d1 U5 ( .A1 ( cnt[2] ) , .A2 ( n4 ) , .Z ( n8 ) ) ;
xr02d1 U8 ( .A1 ( n34 ) , .A2 ( n6 ) , .Z ( n9 ) ) ;
xr02d1 U12 ( .A1 ( en ) , .A2 ( cnt[0] ) , .Z ( n11 ) ) ;
an03d0 ctmTdsLR_1_1037 ( .A1 ( tmp_net79 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N41 ) ) ;
inv0d0 gre_a_INV_595_inst_1585 ( .I ( cnt[3] ) , .ZN ( gre_a_INV_595_0 ) ) ;
inv0d0 gre_a_INV_255_inst_1586 ( .I ( cnt[3] ) , .ZN ( gre_a_INV_255_0 ) ) ;
inv0d0 ctmTdsLR_2_1038 ( .I ( n38 ) , .ZN ( tmp_net79 ) ) ;
an03d0 ctmTdsLR_1_1039 ( .A1 ( tmp_net80 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N42 ) ) ;
inv0d0 ctmTdsLR_2_1040 ( .I ( n39 ) , .ZN ( tmp_net80 ) ) ;
an02d0 U25 ( .A1 ( \sll_320/ML_int[4][3] ) , .A2 ( en ) , .Z ( N35 ) ) ;
an02d0 U26 ( .A1 ( \sll_320/ML_int[4][2] ) , .A2 ( en ) , .Z ( N34 ) ) ;
an02d0 U27 ( .A1 ( \sll_320/ML_int[4][1] ) , .A2 ( en ) , .Z ( N33 ) ) ;
an02d0 U28 ( .A1 ( \sll_320/ML_int[4][0] ) , .A2 ( en ) , .Z ( N32 ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( N33 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_2 ) , .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( N32 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_2 ) , .Q ( sensor_sel[0] ) ) ;
dfcrq1 \sensor_sel_reg[15] ( .D ( N47 ) , .CP ( clk ) , .CDN ( HFSNET_5 ) , 
    .Q ( sensor_sel[15] ) ) ;
dfcrq1 \sensor_sel_reg[14] ( .D ( N46 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[14] ) ) ;
dfcrq1 \sensor_sel_reg[13] ( .D ( N45 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[13] ) ) ;
dfcrq1 \sensor_sel_reg[12] ( .D ( N44 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( sensor_sel[12] ) ) ;
dfcrq1 \sensor_sel_reg[11] ( .D ( N43 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_5 ) , .Q ( sensor_sel[11] ) ) ;
dfcrq1 \sensor_sel_reg[10] ( .D ( N42 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_2 ) , .Q ( sensor_sel[10] ) ) ;
dfcrq1 \sensor_sel_reg[9] ( .D ( N41 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_2 ) , .Q ( sensor_sel[9] ) ) ;
dfcrq1 \sensor_sel_reg[8] ( .D ( N40 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_2 ) , .Q ( sensor_sel[8] ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( N39 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_3 ) , .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( N38 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_4 ) , .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( N37 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_2 ) , .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( N36 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_2 ) , .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( N35 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_2 ) , .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( N34 ) , .CP ( HFSNET_1 ) , 
    .CDN ( HFSNET_2 ) , .Q ( sensor_sel[2] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n11 ) , .CP ( HFSNET_0 ) , .CDN ( rst ) , 
    .Q ( cnt[0] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n9 ) , .CP ( HFSNET_1 ) , .CDN ( rst ) , 
    .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[3] ( .D ( n7 ) , .CP ( HFSNET_1 ) , .CDN ( HFSNET_5 ) , 
    .Q ( cnt[3] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n8 ) , .CP ( HFSNET_1 ) , .CDN ( HFSNET_5 ) , 
    .Q ( cnt[2] ) ) ;
an03d0 ctmTdsLR_1_917 ( .A1 ( tmp_net45 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N40 ) ) ;
inv0d0 U6 ( .I ( cnt[2] ) , .ZN ( n35 ) ) ;
inv0d0 ctmTdsLR_2_918 ( .I ( n37 ) , .ZN ( tmp_net45 ) ) ;
an03d0 ctmTdsLR_1_919 ( .A1 ( tmp_net46 ) , .A2 ( cnt[3] ) , .A3 ( en ) , 
    .Z ( N43 ) ) ;
inv0d0 ctmTdsLR_2_920 ( .I ( n40 ) , .ZN ( tmp_net46 ) ) ;
an03d0 ctmTdsLR_1_921 ( .A1 ( cnt[3] ) , .A2 ( n21 ) , .A3 ( en ) , 
    .Z ( N47 ) ) ;
an03d0 ctmTdsLR_1_922 ( .A1 ( cnt[3] ) , .A2 ( n18 ) , .A3 ( en ) , 
    .Z ( N44 ) ) ;
nr02d0 U32 ( .A1 ( cnt[3] ) , .A2 ( n37 ) , .ZN ( \sll_320/ML_int[4][0] ) ) ;
nr02d0 U33 ( .A1 ( cnt[3] ) , .A2 ( n38 ) , .ZN ( \sll_320/ML_int[4][1] ) ) ;
nr02d0 U34 ( .A1 ( cnt[3] ) , .A2 ( n39 ) , .ZN ( \sll_320/ML_int[4][2] ) ) ;
nr02d0 U35 ( .A1 ( cnt[3] ) , .A2 ( n40 ) , .ZN ( \sll_320/ML_int[4][3] ) ) ;
an03d0 ctmTdsLR_1_1041 ( .A1 ( cnt[3] ) , .A2 ( n19 ) , .A3 ( en ) , 
    .Z ( N45 ) ) ;
an03d0 ctmTdsLR_1_1042 ( .A1 ( cnt[3] ) , .A2 ( n20 ) , .A3 ( en ) , 
    .Z ( N46 ) ) ;
nr02d0 U40 ( .A1 ( n34 ) , .A2 ( n6 ) , .ZN ( n4 ) ) ;
nd02d0 U41 ( .A1 ( \sll_320/ML_int[2][0] ) , .A2 ( n35 ) , .ZN ( n37 ) ) ;
nd02d0 U42 ( .A1 ( \sll_320/ML_int[2][1] ) , .A2 ( n35 ) , .ZN ( n38 ) ) ;
nd02d0 U43 ( .A1 ( n16 ) , .A2 ( n35 ) , .ZN ( n39 ) ) ;
nd02d0 U44 ( .A1 ( n17 ) , .A2 ( n35 ) , .ZN ( n40 ) ) ;
an03d0 ctmTdsLR_1_1043 ( .A1 ( n18 ) , .A2 ( gre_a_INV_255_0 ) , .A3 ( en ) , 
    .Z ( N36 ) ) ;
an03d0 ctmTdsLR_1_1044 ( .A1 ( n19 ) , .A2 ( gre_a_INV_255_0 ) , .A3 ( en ) , 
    .Z ( N37 ) ) ;
an03d0 ctmTdsLR_1_1045 ( .A1 ( n20 ) , .A2 ( gre_a_INV_255_0 ) , .A3 ( en ) , 
    .Z ( N38 ) ) ;
an03d0 ctmTdsLR_1_1046 ( .A1 ( n21 ) , .A2 ( gre_a_INV_255_0 ) , .A3 ( en ) , 
    .Z ( N39 ) ) ;
nr02d0 U52 ( .A1 ( cnt[0] ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][0] ) ) ;
nr02d0 U53 ( .A1 ( n33 ) , .A2 ( cnt[1] ) , .ZN ( \sll_320/ML_int[2][1] ) ) ;
nd02d0 U54 ( .A1 ( en ) , .A2 ( cnt[0] ) , .ZN ( n6 ) ) ;
xr02d1 U55 ( .A1 ( gre_a_INV_595_0 ) , .A2 ( n15 ) , .Z ( n7 ) ) ;
nd02d0 U56 ( .A1 ( n4 ) , .A2 ( cnt[2] ) , .ZN ( n15 ) ) ;
inv0d0 U57 ( .I ( cnt[0] ) , .ZN ( n33 ) ) ;
inv0d0 U58 ( .I ( cnt[1] ) , .ZN ( n34 ) ) ;
an02d0 U59 ( .A1 ( cnt[1] ) , .A2 ( n33 ) , .Z ( n16 ) ) ;
an02d0 U60 ( .A1 ( cnt[1] ) , .A2 ( cnt[0] ) , .Z ( n17 ) ) ;
an02d0 U61 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][0] ) , .Z ( n18 ) ) ;
an02d0 U62 ( .A1 ( cnt[2] ) , .A2 ( \sll_320/ML_int[2][1] ) , .Z ( n19 ) ) ;
an02d0 U63 ( .A1 ( cnt[2] ) , .A2 ( n16 ) , .Z ( n20 ) ) ;
an02d0 U64 ( .A1 ( cnt[2] ) , .A2 ( n17 ) , .Z ( n21 ) ) ;
endmodule


module reconfigurable_sensor_system_256_NUM_SENSORS256_NUM_LANES16 ( f_clk , 
    rst , mode , sensor_sel , HFSNET_104 , HFSNET_105 , HFSNET_110 , 
    HFSNET_111 , HFSNET_131 , HFSNET_132 , HFSNET_133 , HFSNET_134 , 
    HFSNET_135 , HFSNET_136 , HFSNET_137 ) ;
input  [15:0] f_clk ;
input  rst ;
input  [1:0] mode ;
output [255:0] sensor_sel ;
input  HFSNET_104 ;
input  HFSNET_105 ;
input  HFSNET_110 ;
input  HFSNET_111 ;
input  HFSNET_131 ;
input  HFSNET_132 ;
input  HFSNET_133 ;
input  HFSNET_134 ;
input  HFSNET_135 ;
input  HFSNET_136 ;
input  HFSNET_137 ;

an02d2 U257 ( .A1 ( n655 ) , .A2 ( mode[1] ) , .Z ( n514 ) ) ;
an02d0 U260 ( .A1 ( mode[1] ) , .A2 ( mode[0] ) , .Z ( N8 ) ) ;
aoi22d1 U262 ( .A1 ( \G3[0].sel_local[72] ) , .A2 ( HFSNET_27 ) , 
    .B1 ( \G2[0].sel_local[36] ) , .B2 ( HFSNET_67 ) , .ZN ( n3 ) ) ;
aoi22d1 U263 ( .A1 ( \G1[0].sel_local[18] ) , .A2 ( n515 ) , 
    .B1 ( \G0[0].sel_local[9] ) , .B2 ( HFSNET_47 ) , .ZN ( n2 ) ) ;
aoi22d1 U264 ( .A1 ( \G3[0].sel_local[27] ) , .A2 ( HFSNET_23 ) , 
    .B1 ( \G2[2].sel_local[13] ) , .B2 ( HFSNET_65 ) , .ZN ( n5 ) ) ;
aoi22d1 U265 ( .A1 ( \G1[6].sel_local[6] ) , .A2 ( HFSNET_75 ) , 
    .B1 ( \G0[6].sel_local[3] ) , .B2 ( HFSNET_40 ) , .ZN ( n4 ) ) ;
aoi22d1 U266 ( .A1 ( \G3[0].sel_local[19] ) , .A2 ( HFSNET_29 ) , 
    .B1 ( \G2[2].sel_local[9] ) , .B2 ( HFSNET_69 ) , .ZN ( n7 ) ) ;
aoi22d1 U267 ( .A1 ( \G1[6].sel_local[4] ) , .A2 ( HFSNET_75 ) , 
    .B1 ( \G0[6].sel_local[2] ) , .B2 ( HFSNET_40 ) , .ZN ( n6 ) ) ;
aoi22d1 U268 ( .A1 ( \G3[0].sel_local[11] ) , .A2 ( HFSNET_29 ) , 
    .B1 ( \G2[2].sel_local[5] ) , .B2 ( HFSNET_70 ) , .ZN ( n9 ) ) ;
aoi22d1 U269 ( .A1 ( \G1[6].sel_local[2] ) , .A2 ( HFSNET_75 ) , 
    .B1 ( \G0[6].sel_local[1] ) , .B2 ( HFSNET_40 ) , .ZN ( n8 ) ) ;
aoi22d1 U270 ( .A1 ( \G3[0].sel_local[3] ) , .A2 ( HFSNET_29 ) , 
    .B1 ( \G2[2].sel_local[1] ) , .B2 ( HFSNET_70 ) , .ZN ( n11 ) ) ;
aoi22d1 U271 ( .A1 ( \G1[6].sel_local[0] ) , .A2 ( HFSNET_75 ) , 
    .B1 ( \G0[6].sel_local[0] ) , .B2 ( HFSNET_40 ) , .ZN ( n10 ) ) ;
aoi22d1 U272 ( .A1 ( \G3[1].sel_local[122] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[1].sel_local[61] ) , .B2 ( HFSNET_64 ) , .ZN ( n13 ) ) ;
aoi22d1 U273 ( .A1 ( \G1[5].sel_local[30] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[5].sel_local[15] ) , .B2 ( HFSNET_39 ) , .ZN ( n12 ) ) ;
aoi22d1 U274 ( .A1 ( \G3[1].sel_local[114] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[57] ) , .B2 ( HFSNET_62 ) , .ZN ( n15 ) ) ;
aoi22d1 U275 ( .A1 ( \G1[5].sel_local[28] ) , .A2 ( HFSNET_78 ) , 
    .B1 ( \G0[5].sel_local[14] ) , .B2 ( HFSNET_43 ) , .ZN ( n14 ) ) ;
aoi22d1 U276 ( .A1 ( \G3[1].sel_local[106] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[53] ) , .B2 ( HFSNET_62 ) , .ZN ( n17 ) ) ;
aoi22d1 U277 ( .A1 ( \G1[5].sel_local[26] ) , .A2 ( HFSNET_78 ) , 
    .B1 ( \G0[5].sel_local[13] ) , .B2 ( HFSNET_43 ) , .ZN ( n16 ) ) ;
aoi22d1 U278 ( .A1 ( \G3[1].sel_local[98] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[49] ) , .B2 ( HFSNET_56 ) , .ZN ( n19 ) ) ;
aoi22d1 U279 ( .A1 ( \G1[5].sel_local[24] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[5].sel_local[12] ) , .B2 ( HFSNET_43 ) , .ZN ( n18 ) ) ;
aoi22d1 U280 ( .A1 ( \G3[1].sel_local[90] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[45] ) , .B2 ( HFSNET_56 ) , .ZN ( n21 ) ) ;
aoi22d1 U281 ( .A1 ( \G1[5].sel_local[22] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[5].sel_local[11] ) , .B2 ( HFSNET_43 ) , .ZN ( n20 ) ) ;
aoi22d1 U282 ( .A1 ( \G3[1].sel_local[82] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[41] ) , .B2 ( HFSNET_56 ) , .ZN ( n23 ) ) ;
aoi22d1 U283 ( .A1 ( \G1[5].sel_local[20] ) , .A2 ( HFSNET_78 ) , 
    .B1 ( \G0[5].sel_local[10] ) , .B2 ( HFSNET_43 ) , .ZN ( n22 ) ) ;
aoi22d1 U284 ( .A1 ( \G3[0].sel_local[64] ) , .A2 ( HFSNET_27 ) , 
    .B1 ( \G2[0].sel_local[32] ) , .B2 ( HFSNET_67 ) , .ZN ( n25 ) ) ;
aoi22d1 U285 ( .A1 ( \G1[0].sel_local[16] ) , .A2 ( n515 ) , 
    .B1 ( \G0[0].sel_local[8] ) , .B2 ( HFSNET_47 ) , .ZN ( n24 ) ) ;
aoi22d1 U286 ( .A1 ( \G3[1].sel_local[74] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[37] ) , .B2 ( HFSNET_61 ) , .ZN ( n27 ) ) ;
aoi22d1 U287 ( .A1 ( \G1[5].sel_local[18] ) , .A2 ( HFSNET_78 ) , 
    .B1 ( \G0[5].sel_local[9] ) , .B2 ( HFSNET_43 ) , .ZN ( n26 ) ) ;
aoi22d1 U288 ( .A1 ( \G3[1].sel_local[66] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[33] ) , .B2 ( HFSNET_62 ) , .ZN ( n29 ) ) ;
aoi22d1 U289 ( .A1 ( \G1[5].sel_local[16] ) , .A2 ( HFSNET_78 ) , 
    .B1 ( \G0[5].sel_local[8] ) , .B2 ( HFSNET_43 ) , .ZN ( n28 ) ) ;
aoi22d1 U290 ( .A1 ( \G3[1].sel_local[58] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[29] ) , .B2 ( HFSNET_61 ) , .ZN ( n31 ) ) ;
aoi22d1 U291 ( .A1 ( \G1[5].sel_local[14] ) , .A2 ( HFSNET_78 ) , 
    .B1 ( \G0[5].sel_local[7] ) , .B2 ( HFSNET_43 ) , .ZN ( n30 ) ) ;
aoi22d1 U292 ( .A1 ( \G3[1].sel_local[50] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[25] ) , .B2 ( HFSNET_62 ) , .ZN ( n33 ) ) ;
aoi22d1 U293 ( .A1 ( \G1[5].sel_local[12] ) , .A2 ( HFSNET_78 ) , 
    .B1 ( \G0[5].sel_local[6] ) , .B2 ( HFSNET_43 ) , .ZN ( n32 ) ) ;
aoi22d1 U294 ( .A1 ( \G3[1].sel_local[42] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[21] ) , .B2 ( HFSNET_61 ) , .ZN ( n35 ) ) ;
aoi22d1 U295 ( .A1 ( \G1[5].sel_local[10] ) , .A2 ( HFSNET_78 ) , 
    .B1 ( \G0[5].sel_local[5] ) , .B2 ( HFSNET_43 ) , .ZN ( n34 ) ) ;
aoi22d1 U296 ( .A1 ( \G3[1].sel_local[34] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[17] ) , .B2 ( HFSNET_62 ) , .ZN ( n37 ) ) ;
aoi22d1 U297 ( .A1 ( \G1[5].sel_local[8] ) , .A2 ( HFSNET_78 ) , 
    .B1 ( \G0[5].sel_local[4] ) , .B2 ( HFSNET_43 ) , .ZN ( n36 ) ) ;
aoi22d1 U298 ( .A1 ( \G3[1].sel_local[26] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[13] ) , .B2 ( HFSNET_56 ) , .ZN ( n39 ) ) ;
aoi22d1 U299 ( .A1 ( \G1[5].sel_local[6] ) , .A2 ( HFSNET_78 ) , 
    .B1 ( \G0[5].sel_local[3] ) , .B2 ( HFSNET_43 ) , .ZN ( n38 ) ) ;
aoi22d1 U300 ( .A1 ( \G3[1].sel_local[18] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[9] ) , .B2 ( HFSNET_64 ) , .ZN ( n41 ) ) ;
aoi22d1 U301 ( .A1 ( \G1[5].sel_local[4] ) , .A2 ( HFSNET_78 ) , 
    .B1 ( \G0[5].sel_local[2] ) , .B2 ( HFSNET_43 ) , .ZN ( n40 ) ) ;
aoi22d1 U302 ( .A1 ( \G3[1].sel_local[10] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[5] ) , .B2 ( HFSNET_56 ) , .ZN ( n43 ) ) ;
aoi22d1 U303 ( .A1 ( \G1[5].sel_local[2] ) , .A2 ( HFSNET_78 ) , 
    .B1 ( \G0[5].sel_local[1] ) , .B2 ( HFSNET_43 ) , .ZN ( n42 ) ) ;
aoi22d1 U304 ( .A1 ( \G3[1].sel_local[2] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[1].sel_local[1] ) , .B2 ( HFSNET_64 ) , .ZN ( n45 ) ) ;
aoi22d1 U305 ( .A1 ( \G1[5].sel_local[0] ) , .A2 ( HFSNET_78 ) , 
    .B1 ( \G0[5].sel_local[0] ) , .B2 ( HFSNET_43 ) , .ZN ( n44 ) ) ;
aoi22d1 U306 ( .A1 ( \G3[0].sel_local[56] ) , .A2 ( HFSNET_26 ) , 
    .B1 ( \G2[0].sel_local[28] ) , .B2 ( HFSNET_67 ) , .ZN ( n47 ) ) ;
aoi22d1 U307 ( .A1 ( \G1[0].sel_local[14] ) , .A2 ( n515 ) , 
    .B1 ( \G0[0].sel_local[7] ) , .B2 ( HFSNET_47 ) , .ZN ( n46 ) ) ;
aoi22d1 U308 ( .A1 ( \G3[0].sel_local[122] ) , .A2 ( HFSNET_26 ) , 
    .B1 ( \G2[0].sel_local[61] ) , .B2 ( HFSNET_67 ) , .ZN ( n49 ) ) ;
aoi22d1 U309 ( .A1 ( \G1[4].sel_local[30] ) , .A2 ( HFSNET_73 ) , 
    .B1 ( \G0[4].sel_local[15] ) , .B2 ( HFSNET_41 ) , .ZN ( n48 ) ) ;
aoi22d1 U310 ( .A1 ( \G3[0].sel_local[114] ) , .A2 ( HFSNET_27 ) , 
    .B1 ( \G2[0].sel_local[57] ) , .B2 ( HFSNET_67 ) , .ZN ( n51 ) ) ;
aoi22d1 U311 ( .A1 ( \G1[4].sel_local[28] ) , .A2 ( HFSNET_73 ) , 
    .B1 ( \G0[4].sel_local[14] ) , .B2 ( HFSNET_41 ) , .ZN ( n50 ) ) ;
aoi22d1 U312 ( .A1 ( \G3[0].sel_local[106] ) , .A2 ( HFSNET_27 ) , 
    .B1 ( \G2[0].sel_local[53] ) , .B2 ( HFSNET_67 ) , .ZN ( n53 ) ) ;
aoi22d1 U313 ( .A1 ( \G1[4].sel_local[26] ) , .A2 ( HFSNET_73 ) , 
    .B1 ( \G0[4].sel_local[13] ) , .B2 ( HFSNET_41 ) , .ZN ( n52 ) ) ;
aoi22d1 U314 ( .A1 ( \G3[0].sel_local[98] ) , .A2 ( HFSNET_27 ) , 
    .B1 ( \G2[0].sel_local[49] ) , .B2 ( HFSNET_67 ) , .ZN ( n55 ) ) ;
aoi22d1 U315 ( .A1 ( \G1[4].sel_local[24] ) , .A2 ( HFSNET_73 ) , 
    .B1 ( \G0[4].sel_local[12] ) , .B2 ( HFSNET_41 ) , .ZN ( n54 ) ) ;
aoi22d1 U316 ( .A1 ( \G3[0].sel_local[90] ) , .A2 ( HFSNET_27 ) , 
    .B1 ( \G2[0].sel_local[45] ) , .B2 ( HFSNET_67 ) , .ZN ( n57 ) ) ;
aoi22d1 U317 ( .A1 ( \G1[4].sel_local[22] ) , .A2 ( HFSNET_73 ) , 
    .B1 ( \G0[4].sel_local[11] ) , .B2 ( HFSNET_41 ) , .ZN ( n56 ) ) ;
aoi22d1 U318 ( .A1 ( \G3[0].sel_local[82] ) , .A2 ( HFSNET_27 ) , 
    .B1 ( \G2[0].sel_local[41] ) , .B2 ( HFSNET_67 ) , .ZN ( n59 ) ) ;
aoi22d1 U319 ( .A1 ( \G1[4].sel_local[20] ) , .A2 ( HFSNET_73 ) , 
    .B1 ( \G0[4].sel_local[10] ) , .B2 ( HFSNET_41 ) , .ZN ( n58 ) ) ;
aoi22d1 U320 ( .A1 ( \G3[0].sel_local[74] ) , .A2 ( HFSNET_27 ) , 
    .B1 ( \G2[0].sel_local[37] ) , .B2 ( HFSNET_67 ) , .ZN ( n61 ) ) ;
aoi22d1 U321 ( .A1 ( \G1[4].sel_local[18] ) , .A2 ( HFSNET_73 ) , 
    .B1 ( \G0[4].sel_local[9] ) , .B2 ( HFSNET_41 ) , .ZN ( n60 ) ) ;
aoi22d1 U322 ( .A1 ( \G3[0].sel_local[66] ) , .A2 ( HFSNET_26 ) , 
    .B1 ( \G2[0].sel_local[33] ) , .B2 ( HFSNET_67 ) , .ZN ( n63 ) ) ;
aoi22d1 U323 ( .A1 ( \G1[4].sel_local[16] ) , .A2 ( HFSNET_73 ) , 
    .B1 ( \G0[4].sel_local[8] ) , .B2 ( HFSNET_41 ) , .ZN ( n62 ) ) ;
aoi22d1 U324 ( .A1 ( \G3[0].sel_local[58] ) , .A2 ( HFSNET_26 ) , 
    .B1 ( \G2[0].sel_local[29] ) , .B2 ( HFSNET_67 ) , .ZN ( n65 ) ) ;
aoi22d1 U325 ( .A1 ( \G1[4].sel_local[14] ) , .A2 ( HFSNET_73 ) , 
    .B1 ( \G0[4].sel_local[7] ) , .B2 ( HFSNET_41 ) , .ZN ( n64 ) ) ;
aoi22d1 U326 ( .A1 ( \G3[0].sel_local[50] ) , .A2 ( HFSNET_27 ) , 
    .B1 ( \G2[0].sel_local[25] ) , .B2 ( HFSNET_67 ) , .ZN ( n67 ) ) ;
aoi22d1 U327 ( .A1 ( \G1[4].sel_local[12] ) , .A2 ( HFSNET_73 ) , 
    .B1 ( \G0[4].sel_local[6] ) , .B2 ( HFSNET_41 ) , .ZN ( n66 ) ) ;
aoi22d1 U328 ( .A1 ( \G3[0].sel_local[48] ) , .A2 ( HFSNET_27 ) , 
    .B1 ( \G2[0].sel_local[24] ) , .B2 ( HFSNET_67 ) , .ZN ( n69 ) ) ;
aoi22d1 U329 ( .A1 ( \G1[0].sel_local[12] ) , .A2 ( n515 ) , 
    .B1 ( \G0[0].sel_local[6] ) , .B2 ( HFSNET_47 ) , .ZN ( n68 ) ) ;
aoi22d1 U330 ( .A1 ( \G3[0].sel_local[42] ) , .A2 ( HFSNET_27 ) , 
    .B1 ( \G2[0].sel_local[21] ) , .B2 ( HFSNET_67 ) , .ZN ( n71 ) ) ;
aoi22d1 U331 ( .A1 ( \G1[4].sel_local[10] ) , .A2 ( HFSNET_73 ) , 
    .B1 ( \G0[4].sel_local[5] ) , .B2 ( HFSNET_41 ) , .ZN ( n70 ) ) ;
aoi22d1 U332 ( .A1 ( \G3[0].sel_local[34] ) , .A2 ( HFSNET_27 ) , 
    .B1 ( \G2[0].sel_local[17] ) , .B2 ( HFSNET_67 ) , .ZN ( n73 ) ) ;
aoi22d1 U333 ( .A1 ( \G1[4].sel_local[8] ) , .A2 ( HFSNET_73 ) , 
    .B1 ( \G0[4].sel_local[4] ) , .B2 ( HFSNET_41 ) , .ZN ( n72 ) ) ;
aoi22d1 U334 ( .A1 ( \G3[0].sel_local[26] ) , .A2 ( HFSNET_27 ) , 
    .B1 ( \G2[0].sel_local[13] ) , .B2 ( HFSNET_67 ) , .ZN ( n75 ) ) ;
aoi22d1 U335 ( .A1 ( \G1[4].sel_local[6] ) , .A2 ( HFSNET_73 ) , 
    .B1 ( \G0[4].sel_local[3] ) , .B2 ( HFSNET_41 ) , .ZN ( n74 ) ) ;
aoi22d1 U336 ( .A1 ( \G3[0].sel_local[18] ) , .A2 ( HFSNET_27 ) , 
    .B1 ( \G2[0].sel_local[9] ) , .B2 ( HFSNET_67 ) , .ZN ( n77 ) ) ;
aoi22d1 U337 ( .A1 ( \G1[4].sel_local[4] ) , .A2 ( HFSNET_73 ) , 
    .B1 ( \G0[4].sel_local[2] ) , .B2 ( HFSNET_41 ) , .ZN ( n76 ) ) ;
aoi22d1 U338 ( .A1 ( \G3[0].sel_local[10] ) , .A2 ( HFSNET_22 ) , 
    .B1 ( \G2[0].sel_local[5] ) , .B2 ( n514 ) , .ZN ( n79 ) ) ;
aoi22d1 U339 ( .A1 ( \G1[4].sel_local[2] ) , .A2 ( HFSNET_73 ) , 
    .B1 ( \G0[4].sel_local[1] ) , .B2 ( HFSNET_41 ) , .ZN ( n78 ) ) ;
aoi22d1 U340 ( .A1 ( \G3[0].sel_local[2] ) , .A2 ( HFSNET_23 ) , 
    .B1 ( \G2[0].sel_local[1] ) , .B2 ( n514 ) , .ZN ( n81 ) ) ;
aoi22d1 U341 ( .A1 ( \G1[4].sel_local[0] ) , .A2 ( HFSNET_73 ) , 
    .B1 ( \G0[4].sel_local[0] ) , .B2 ( HFSNET_41 ) , .ZN ( n80 ) ) ;
aoi22d1 U342 ( .A1 ( \G3[1].sel_local[121] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[60] ) , .B2 ( HFSNET_59 ) , .ZN ( n83 ) ) ;
aoi22d1 U343 ( .A1 ( \G1[3].sel_local[30] ) , .A2 ( HFSNET_80 ) , 
    .B1 ( \G0[3].sel_local[15] ) , .B2 ( HFSNET_55 ) , .ZN ( n82 ) ) ;
aoi22d1 U344 ( .A1 ( \G3[1].sel_local[113] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[56] ) , .B2 ( HFSNET_59 ) , .ZN ( n85 ) ) ;
aoi22d1 U345 ( .A1 ( \G1[3].sel_local[28] ) , .A2 ( HFSNET_80 ) , 
    .B1 ( \G0[3].sel_local[14] ) , .B2 ( HFSNET_55 ) , .ZN ( n84 ) ) ;
aoi22d1 U346 ( .A1 ( \G3[1].sel_local[105] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[52] ) , .B2 ( HFSNET_59 ) , .ZN ( n87 ) ) ;
aoi22d1 U347 ( .A1 ( \G1[3].sel_local[26] ) , .A2 ( HFSNET_80 ) , 
    .B1 ( \G0[3].sel_local[13] ) , .B2 ( HFSNET_55 ) , .ZN ( n86 ) ) ;
aoi22d1 U348 ( .A1 ( \G3[1].sel_local[97] ) , .A2 ( HFSNET_31 ) , 
    .B1 ( \G2[3].sel_local[48] ) , .B2 ( HFSNET_59 ) , .ZN ( n89 ) ) ;
aoi22d1 U349 ( .A1 ( \G1[3].sel_local[24] ) , .A2 ( HFSNET_80 ) , 
    .B1 ( \G0[3].sel_local[12] ) , .B2 ( HFSNET_55 ) , .ZN ( n88 ) ) ;
aoi22d1 U350 ( .A1 ( \G3[0].sel_local[40] ) , .A2 ( HFSNET_22 ) , 
    .B1 ( \G2[0].sel_local[20] ) , .B2 ( n514 ) , .ZN ( n91 ) ) ;
aoi22d1 U351 ( .A1 ( \G1[0].sel_local[10] ) , .A2 ( n515 ) , 
    .B1 ( \G0[0].sel_local[5] ) , .B2 ( HFSNET_47 ) , .ZN ( n90 ) ) ;
aoi22d1 U352 ( .A1 ( \G3[1].sel_local[89] ) , .A2 ( HFSNET_31 ) , 
    .B1 ( \G2[3].sel_local[44] ) , .B2 ( HFSNET_59 ) , .ZN ( n93 ) ) ;
aoi22d1 U353 ( .A1 ( \G1[3].sel_local[22] ) , .A2 ( HFSNET_80 ) , 
    .B1 ( \G0[3].sel_local[11] ) , .B2 ( HFSNET_55 ) , .ZN ( n92 ) ) ;
aoi22d1 U354 ( .A1 ( \G3[1].sel_local[81] ) , .A2 ( HFSNET_34 ) , 
    .B1 ( \G2[3].sel_local[40] ) , .B2 ( HFSNET_60 ) , .ZN ( n95 ) ) ;
aoi22d1 U355 ( .A1 ( \G1[3].sel_local[20] ) , .A2 ( HFSNET_80 ) , 
    .B1 ( \G0[3].sel_local[10] ) , .B2 ( HFSNET_55 ) , .ZN ( n94 ) ) ;
aoi22d1 U356 ( .A1 ( \G3[1].sel_local[73] ) , .A2 ( HFSNET_34 ) , 
    .B1 ( \G2[3].sel_local[36] ) , .B2 ( HFSNET_60 ) , .ZN ( n97 ) ) ;
aoi22d1 U357 ( .A1 ( \G1[3].sel_local[18] ) , .A2 ( HFSNET_80 ) , 
    .B1 ( \G0[3].sel_local[9] ) , .B2 ( HFSNET_55 ) , .ZN ( n96 ) ) ;
aoi22d1 U358 ( .A1 ( \G3[1].sel_local[65] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[32] ) , .B2 ( HFSNET_59 ) , .ZN ( n99 ) ) ;
aoi22d1 U359 ( .A1 ( \G1[3].sel_local[16] ) , .A2 ( HFSNET_80 ) , 
    .B1 ( \G0[3].sel_local[8] ) , .B2 ( HFSNET_55 ) , .ZN ( n98 ) ) ;
aoi22d1 U360 ( .A1 ( \G3[1].sel_local[57] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[28] ) , .B2 ( HFSNET_59 ) , .ZN ( n101 ) ) ;
aoi22d1 U361 ( .A1 ( \G1[3].sel_local[14] ) , .A2 ( HFSNET_80 ) , 
    .B1 ( \G0[3].sel_local[7] ) , .B2 ( HFSNET_55 ) , .ZN ( n100 ) ) ;
aoi22d1 U362 ( .A1 ( \G3[1].sel_local[49] ) , .A2 ( HFSNET_32 ) , 
    .B1 ( \G2[3].sel_local[24] ) , .B2 ( HFSNET_59 ) , .ZN ( n103 ) ) ;
aoi22d1 U363 ( .A1 ( \G1[3].sel_local[12] ) , .A2 ( HFSNET_80 ) , 
    .B1 ( \G0[3].sel_local[6] ) , .B2 ( HFSNET_55 ) , .ZN ( n102 ) ) ;
aoi22d1 U364 ( .A1 ( \G3[1].sel_local[41] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[20] ) , .B2 ( HFSNET_59 ) , .ZN ( n105 ) ) ;
aoi22d1 U365 ( .A1 ( \G1[3].sel_local[10] ) , .A2 ( HFSNET_80 ) , 
    .B1 ( \G0[3].sel_local[5] ) , .B2 ( HFSNET_55 ) , .ZN ( n104 ) ) ;
aoi22d1 U366 ( .A1 ( \G3[1].sel_local[33] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[16] ) , .B2 ( HFSNET_59 ) , .ZN ( n107 ) ) ;
aoi22d1 U367 ( .A1 ( \G1[3].sel_local[8] ) , .A2 ( HFSNET_80 ) , 
    .B1 ( \G0[3].sel_local[4] ) , .B2 ( HFSNET_55 ) , .ZN ( n106 ) ) ;
aoi22d1 U368 ( .A1 ( \G3[1].sel_local[25] ) , .A2 ( HFSNET_34 ) , 
    .B1 ( \G2[3].sel_local[12] ) , .B2 ( HFSNET_60 ) , .ZN ( n109 ) ) ;
aoi22d1 U369 ( .A1 ( \G1[3].sel_local[6] ) , .A2 ( HFSNET_80 ) , 
    .B1 ( \G0[3].sel_local[3] ) , .B2 ( HFSNET_55 ) , .ZN ( n108 ) ) ;
aoi22d1 U370 ( .A1 ( \G3[1].sel_local[17] ) , .A2 ( HFSNET_34 ) , 
    .B1 ( \G2[3].sel_local[8] ) , .B2 ( HFSNET_60 ) , .ZN ( n111 ) ) ;
aoi22d1 U371 ( .A1 ( \G1[3].sel_local[4] ) , .A2 ( HFSNET_80 ) , 
    .B1 ( \G0[3].sel_local[2] ) , .B2 ( HFSNET_55 ) , .ZN ( n110 ) ) ;
aoi22d1 U372 ( .A1 ( \G3[0].sel_local[32] ) , .A2 ( HFSNET_23 ) , 
    .B1 ( \G2[0].sel_local[16] ) , .B2 ( HFSNET_65 ) , .ZN ( n113 ) ) ;
aoi22d1 U373 ( .A1 ( \G1[0].sel_local[8] ) , .A2 ( n515 ) , 
    .B1 ( \G0[0].sel_local[4] ) , .B2 ( HFSNET_48 ) , .ZN ( n112 ) ) ;
aoi22d1 U374 ( .A1 ( \G3[1].sel_local[9] ) , .A2 ( HFSNET_34 ) , 
    .B1 ( \G2[3].sel_local[4] ) , .B2 ( HFSNET_60 ) , .ZN ( n115 ) ) ;
aoi22d1 U375 ( .A1 ( \G1[3].sel_local[2] ) , .A2 ( HFSNET_80 ) , 
    .B1 ( \G0[3].sel_local[1] ) , .B2 ( HFSNET_55 ) , .ZN ( n114 ) ) ;
aoi22d1 U376 ( .A1 ( \G3[1].sel_local[1] ) , .A2 ( HFSNET_34 ) , 
    .B1 ( \G2[3].sel_local[0] ) , .B2 ( HFSNET_60 ) , .ZN ( n117 ) ) ;
aoi22d1 U377 ( .A1 ( \G1[3].sel_local[0] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[3].sel_local[0] ) , .B2 ( HFSNET_55 ) , .ZN ( n116 ) ) ;
aoi22d1 U378 ( .A1 ( \G3[0].sel_local[121] ) , .A2 ( HFSNET_23 ) , 
    .B1 ( \G2[2].sel_local[60] ) , .B2 ( HFSNET_65 ) , .ZN ( n119 ) ) ;
aoi22d1 U379 ( .A1 ( \G1[2].sel_local[30] ) , .A2 ( HFSNET_87 ) , 
    .B1 ( \G0[2].sel_local[15] ) , .B2 ( HFSNET_48 ) , .ZN ( n118 ) ) ;
aoi22d1 U380 ( .A1 ( \G3[0].sel_local[113] ) , .A2 ( HFSNET_23 ) , 
    .B1 ( \G2[2].sel_local[56] ) , .B2 ( HFSNET_65 ) , .ZN ( n121 ) ) ;
aoi22d1 U381 ( .A1 ( \G1[2].sel_local[28] ) , .A2 ( HFSNET_87 ) , 
    .B1 ( \G0[2].sel_local[14] ) , .B2 ( HFSNET_48 ) , .ZN ( n120 ) ) ;
aoi22d1 U382 ( .A1 ( \G3[0].sel_local[105] ) , .A2 ( HFSNET_23 ) , 
    .B1 ( \G2[2].sel_local[52] ) , .B2 ( HFSNET_65 ) , .ZN ( n123 ) ) ;
aoi22d1 U383 ( .A1 ( \G1[2].sel_local[26] ) , .A2 ( HFSNET_87 ) , 
    .B1 ( \G0[2].sel_local[13] ) , .B2 ( HFSNET_48 ) , .ZN ( n122 ) ) ;
aoi22d1 U384 ( .A1 ( \G3[0].sel_local[97] ) , .A2 ( HFSNET_29 ) , 
    .B1 ( \G2[2].sel_local[48] ) , .B2 ( HFSNET_65 ) , .ZN ( n125 ) ) ;
aoi22d1 U385 ( .A1 ( \G1[2].sel_local[24] ) , .A2 ( HFSNET_87 ) , 
    .B1 ( \G0[2].sel_local[12] ) , .B2 ( HFSNET_48 ) , .ZN ( n124 ) ) ;
aoi22d1 U386 ( .A1 ( \G3[0].sel_local[89] ) , .A2 ( HFSNET_29 ) , 
    .B1 ( \G2[2].sel_local[44] ) , .B2 ( HFSNET_70 ) , .ZN ( n127 ) ) ;
aoi22d1 U387 ( .A1 ( \G1[2].sel_local[22] ) , .A2 ( HFSNET_87 ) , 
    .B1 ( \G0[2].sel_local[11] ) , .B2 ( HFSNET_48 ) , .ZN ( n126 ) ) ;
aoi22d1 U388 ( .A1 ( \G3[0].sel_local[81] ) , .A2 ( HFSNET_29 ) , 
    .B1 ( \G2[2].sel_local[40] ) , .B2 ( HFSNET_70 ) , .ZN ( n129 ) ) ;
aoi22d1 U389 ( .A1 ( \G1[2].sel_local[20] ) , .A2 ( HFSNET_87 ) , 
    .B1 ( \G0[2].sel_local[10] ) , .B2 ( HFSNET_48 ) , .ZN ( n128 ) ) ;
aoi22d1 U390 ( .A1 ( \G3[0].sel_local[73] ) , .A2 ( HFSNET_29 ) , 
    .B1 ( \G2[2].sel_local[36] ) , .B2 ( HFSNET_70 ) , .ZN ( n131 ) ) ;
aoi22d1 U391 ( .A1 ( \G1[2].sel_local[18] ) , .A2 ( HFSNET_87 ) , 
    .B1 ( \G0[2].sel_local[9] ) , .B2 ( HFSNET_48 ) , .ZN ( n130 ) ) ;
aoi22d1 U392 ( .A1 ( \G3[0].sel_local[65] ) , .A2 ( HFSNET_29 ) , 
    .B1 ( \G2[2].sel_local[32] ) , .B2 ( HFSNET_70 ) , .ZN ( n133 ) ) ;
aoi22d1 U393 ( .A1 ( \G1[2].sel_local[16] ) , .A2 ( HFSNET_87 ) , 
    .B1 ( \G0[2].sel_local[8] ) , .B2 ( HFSNET_48 ) , .ZN ( n132 ) ) ;
aoi22d1 U394 ( .A1 ( \G3[0].sel_local[24] ) , .A2 ( HFSNET_23 ) , 
    .B1 ( \G2[0].sel_local[12] ) , .B2 ( HFSNET_65 ) , .ZN ( n135 ) ) ;
aoi22d1 U395 ( .A1 ( \G1[0].sel_local[6] ) , .A2 ( HFSNET_87 ) , 
    .B1 ( \G0[0].sel_local[3] ) , .B2 ( HFSNET_48 ) , .ZN ( n134 ) ) ;
aoi22d1 U396 ( .A1 ( \G3[0].sel_local[57] ) , .A2 ( HFSNET_23 ) , 
    .B1 ( \G2[2].sel_local[28] ) , .B2 ( HFSNET_65 ) , .ZN ( n137 ) ) ;
aoi22d1 U397 ( .A1 ( \G1[2].sel_local[14] ) , .A2 ( HFSNET_87 ) , 
    .B1 ( \G0[2].sel_local[7] ) , .B2 ( HFSNET_48 ) , .ZN ( n136 ) ) ;
aoi22d1 U398 ( .A1 ( \G3[0].sel_local[49] ) , .A2 ( HFSNET_23 ) , 
    .B1 ( \G2[2].sel_local[24] ) , .B2 ( HFSNET_65 ) , .ZN ( n139 ) ) ;
aoi22d1 U399 ( .A1 ( \G1[2].sel_local[12] ) , .A2 ( HFSNET_87 ) , 
    .B1 ( \G0[2].sel_local[6] ) , .B2 ( HFSNET_48 ) , .ZN ( n138 ) ) ;
aoi22d1 U400 ( .A1 ( \G3[0].sel_local[41] ) , .A2 ( HFSNET_23 ) , 
    .B1 ( \G2[2].sel_local[20] ) , .B2 ( HFSNET_65 ) , .ZN ( n141 ) ) ;
aoi22d1 U401 ( .A1 ( \G1[2].sel_local[10] ) , .A2 ( HFSNET_87 ) , 
    .B1 ( \G0[2].sel_local[5] ) , .B2 ( HFSNET_48 ) , .ZN ( n140 ) ) ;
aoi22d1 U402 ( .A1 ( \G3[0].sel_local[33] ) , .A2 ( HFSNET_23 ) , 
    .B1 ( \G2[2].sel_local[16] ) , .B2 ( HFSNET_65 ) , .ZN ( n143 ) ) ;
aoi22d1 U403 ( .A1 ( \G1[2].sel_local[8] ) , .A2 ( HFSNET_87 ) , 
    .B1 ( \G0[2].sel_local[4] ) , .B2 ( HFSNET_48 ) , .ZN ( n142 ) ) ;
aoi22d1 U404 ( .A1 ( \G3[0].sel_local[25] ) , .A2 ( HFSNET_29 ) , 
    .B1 ( \G2[2].sel_local[12] ) , .B2 ( HFSNET_70 ) , .ZN ( n145 ) ) ;
aoi22d1 U405 ( .A1 ( \G1[2].sel_local[6] ) , .A2 ( HFSNET_87 ) , 
    .B1 ( \G0[2].sel_local[3] ) , .B2 ( HFSNET_48 ) , .ZN ( n144 ) ) ;
aoi22d1 U406 ( .A1 ( \G3[0].sel_local[17] ) , .A2 ( HFSNET_29 ) , 
    .B1 ( \G2[2].sel_local[8] ) , .B2 ( HFSNET_70 ) , .ZN ( n147 ) ) ;
aoi22d1 U407 ( .A1 ( \G1[2].sel_local[4] ) , .A2 ( HFSNET_87 ) , 
    .B1 ( \G0[2].sel_local[2] ) , .B2 ( HFSNET_48 ) , .ZN ( n146 ) ) ;
aoi22d1 U408 ( .A1 ( \G3[0].sel_local[9] ) , .A2 ( HFSNET_29 ) , 
    .B1 ( \G2[2].sel_local[4] ) , .B2 ( HFSNET_70 ) , .ZN ( n149 ) ) ;
aoi22d1 U409 ( .A1 ( \G1[2].sel_local[2] ) , .A2 ( HFSNET_87 ) , 
    .B1 ( \G0[2].sel_local[1] ) , .B2 ( HFSNET_48 ) , .ZN ( n148 ) ) ;
aoi22d1 U410 ( .A1 ( \G3[0].sel_local[1] ) , .A2 ( HFSNET_29 ) , 
    .B1 ( \G2[2].sel_local[0] ) , .B2 ( HFSNET_70 ) , .ZN ( n151 ) ) ;
aoi22d1 U411 ( .A1 ( \G1[2].sel_local[0] ) , .A2 ( HFSNET_87 ) , 
    .B1 ( \G0[2].sel_local[0] ) , .B2 ( HFSNET_48 ) , .ZN ( n150 ) ) ;
aoi22d1 U412 ( .A1 ( \G3[1].sel_local[120] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[60] ) , .B2 ( HFSNET_62 ) , .ZN ( n153 ) ) ;
aoi22d1 U413 ( .A1 ( \G1[1].sel_local[30] ) , .A2 ( HFSNET_86 ) , 
    .B1 ( \G0[1].sel_local[15] ) , .B2 ( HFSNET_45 ) , .ZN ( n152 ) ) ;
aoi22d1 U414 ( .A1 ( \G3[1].sel_local[112] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[56] ) , .B2 ( HFSNET_61 ) , .ZN ( n155 ) ) ;
aoi22d1 U415 ( .A1 ( \G1[1].sel_local[28] ) , .A2 ( HFSNET_86 ) , 
    .B1 ( \G0[1].sel_local[14] ) , .B2 ( HFSNET_45 ) , .ZN ( n154 ) ) ;
aoi22d1 U416 ( .A1 ( \G3[0].sel_local[16] ) , .A2 ( HFSNET_23 ) , 
    .B1 ( \G2[0].sel_local[8] ) , .B2 ( n514 ) , .ZN ( n157 ) ) ;
aoi22d1 U417 ( .A1 ( \G1[0].sel_local[4] ) , .A2 ( n515 ) , 
    .B1 ( \G0[0].sel_local[2] ) , .B2 ( HFSNET_47 ) , .ZN ( n156 ) ) ;
aoi22d1 U418 ( .A1 ( \G3[1].sel_local[104] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[52] ) , .B2 ( HFSNET_62 ) , .ZN ( n159 ) ) ;
aoi22d1 U419 ( .A1 ( \G1[1].sel_local[26] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[1].sel_local[13] ) , .B2 ( HFSNET_45 ) , .ZN ( n158 ) ) ;
aoi22d1 U420 ( .A1 ( \G3[1].sel_local[96] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[48] ) , .B2 ( HFSNET_56 ) , .ZN ( n161 ) ) ;
aoi22d1 U421 ( .A1 ( \G1[1].sel_local[24] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[1].sel_local[12] ) , .B2 ( HFSNET_55 ) , .ZN ( n160 ) ) ;
aoi22d1 U422 ( .A1 ( \G3[1].sel_local[88] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[44] ) , .B2 ( HFSNET_60 ) , .ZN ( n163 ) ) ;
aoi22d1 U423 ( .A1 ( \G1[1].sel_local[22] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[1].sel_local[11] ) , .B2 ( HFSNET_45 ) , .ZN ( n162 ) ) ;
aoi22d1 U424 ( .A1 ( \G3[1].sel_local[80] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[40] ) , .B2 ( HFSNET_61 ) , .ZN ( n165 ) ) ;
aoi22d1 U425 ( .A1 ( \G1[1].sel_local[20] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[1].sel_local[10] ) , .B2 ( HFSNET_45 ) , .ZN ( n164 ) ) ;
aoi22d1 U426 ( .A1 ( \G3[1].sel_local[72] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[36] ) , .B2 ( HFSNET_61 ) , .ZN ( n167 ) ) ;
aoi22d1 U427 ( .A1 ( \G1[1].sel_local[18] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[1].sel_local[9] ) , .B2 ( HFSNET_45 ) , .ZN ( n166 ) ) ;
aoi22d1 U428 ( .A1 ( \G3[1].sel_local[127] ) , .A2 ( HFSNET_32 ) , 
    .B1 ( \G2[3].sel_local[63] ) , .B2 ( HFSNET_57 ) , .ZN ( n169 ) ) ;
aoi22d1 U429 ( .A1 ( \G1[7].sel_local[31] ) , .A2 ( HFSNET_83 ) , 
    .B1 ( \G0[15].sel_local[15] ) , .B2 ( HFSNET_54 ) , .ZN ( n168 ) ) ;
aoi22d1 U430 ( .A1 ( \G3[1].sel_local[119] ) , .A2 ( HFSNET_32 ) , 
    .B1 ( \G2[3].sel_local[59] ) , .B2 ( HFSNET_57 ) , .ZN ( n171 ) ) ;
aoi22d1 U431 ( .A1 ( \G1[7].sel_local[29] ) , .A2 ( HFSNET_83 ) , 
    .B1 ( \G0[15].sel_local[14] ) , .B2 ( HFSNET_54 ) , .ZN ( n170 ) ) ;
aoi22d1 U432 ( .A1 ( \G3[1].sel_local[111] ) , .A2 ( HFSNET_32 ) , 
    .B1 ( \G2[3].sel_local[55] ) , .B2 ( HFSNET_57 ) , .ZN ( n173 ) ) ;
aoi22d1 U433 ( .A1 ( \G1[7].sel_local[27] ) , .A2 ( HFSNET_83 ) , 
    .B1 ( \G0[15].sel_local[13] ) , .B2 ( HFSNET_54 ) , .ZN ( n172 ) ) ;
aoi22d1 U434 ( .A1 ( \G3[1].sel_local[103] ) , .A2 ( HFSNET_32 ) , 
    .B1 ( \G2[3].sel_local[51] ) , .B2 ( HFSNET_57 ) , .ZN ( n175 ) ) ;
aoi22d1 U435 ( .A1 ( \G1[7].sel_local[25] ) , .A2 ( HFSNET_83 ) , 
    .B1 ( \G0[15].sel_local[12] ) , .B2 ( HFSNET_54 ) , .ZN ( n174 ) ) ;
aoi22d1 U436 ( .A1 ( \G3[1].sel_local[95] ) , .A2 ( HFSNET_32 ) , 
    .B1 ( \G2[3].sel_local[47] ) , .B2 ( HFSNET_57 ) , .ZN ( n177 ) ) ;
aoi22d1 U437 ( .A1 ( \G1[7].sel_local[23] ) , .A2 ( HFSNET_83 ) , 
    .B1 ( \G0[15].sel_local[11] ) , .B2 ( HFSNET_54 ) , .ZN ( n176 ) ) ;
aoi22d1 U438 ( .A1 ( \G3[1].sel_local[87] ) , .A2 ( HFSNET_32 ) , 
    .B1 ( \G2[3].sel_local[43] ) , .B2 ( HFSNET_59 ) , .ZN ( n179 ) ) ;
aoi22d1 U439 ( .A1 ( \G1[7].sel_local[21] ) , .A2 ( HFSNET_83 ) , 
    .B1 ( \G0[15].sel_local[10] ) , .B2 ( HFSNET_54 ) , .ZN ( n178 ) ) ;
aoi22d1 U440 ( .A1 ( \G3[1].sel_local[64] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[32] ) , .B2 ( HFSNET_61 ) , .ZN ( n181 ) ) ;
aoi22d1 U441 ( .A1 ( \G1[1].sel_local[16] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[1].sel_local[8] ) , .B2 ( HFSNET_45 ) , .ZN ( n180 ) ) ;
aoi22d1 U442 ( .A1 ( \G3[1].sel_local[79] ) , .A2 ( HFSNET_31 ) , 
    .B1 ( \G2[3].sel_local[39] ) , .B2 ( HFSNET_59 ) , .ZN ( n183 ) ) ;
aoi22d1 U443 ( .A1 ( \G1[7].sel_local[19] ) , .A2 ( HFSNET_83 ) , 
    .B1 ( \G0[15].sel_local[9] ) , .B2 ( HFSNET_54 ) , .ZN ( n182 ) ) ;
aoi22d1 U444 ( .A1 ( \G3[1].sel_local[71] ) , .A2 ( HFSNET_32 ) , 
    .B1 ( \G2[3].sel_local[35] ) , .B2 ( HFSNET_57 ) , .ZN ( n185 ) ) ;
aoi22d1 U445 ( .A1 ( \G1[7].sel_local[17] ) , .A2 ( HFSNET_83 ) , 
    .B1 ( \G0[15].sel_local[8] ) , .B2 ( HFSNET_54 ) , .ZN ( n184 ) ) ;
aoi22d1 U446 ( .A1 ( \G3[1].sel_local[63] ) , .A2 ( HFSNET_32 ) , 
    .B1 ( \G2[3].sel_local[31] ) , .B2 ( HFSNET_57 ) , .ZN ( n187 ) ) ;
aoi22d1 U447 ( .A1 ( \G1[7].sel_local[15] ) , .A2 ( HFSNET_83 ) , 
    .B1 ( \G0[15].sel_local[7] ) , .B2 ( HFSNET_54 ) , .ZN ( n186 ) ) ;
aoi22d1 U448 ( .A1 ( \G3[1].sel_local[55] ) , .A2 ( HFSNET_32 ) , 
    .B1 ( \G2[3].sel_local[27] ) , .B2 ( HFSNET_57 ) , .ZN ( n189 ) ) ;
aoi22d1 U449 ( .A1 ( \G1[7].sel_local[13] ) , .A2 ( HFSNET_83 ) , 
    .B1 ( \G0[15].sel_local[6] ) , .B2 ( HFSNET_54 ) , .ZN ( n188 ) ) ;
aoi22d1 U450 ( .A1 ( \G3[1].sel_local[47] ) , .A2 ( HFSNET_32 ) , 
    .B1 ( \G2[3].sel_local[23] ) , .B2 ( HFSNET_57 ) , .ZN ( n191 ) ) ;
aoi22d1 U451 ( .A1 ( \G1[7].sel_local[11] ) , .A2 ( HFSNET_83 ) , 
    .B1 ( \G0[15].sel_local[5] ) , .B2 ( HFSNET_54 ) , .ZN ( n190 ) ) ;
aoi22d1 U452 ( .A1 ( \G3[1].sel_local[39] ) , .A2 ( HFSNET_32 ) , 
    .B1 ( \G2[3].sel_local[19] ) , .B2 ( HFSNET_57 ) , .ZN ( n193 ) ) ;
aoi22d1 U453 ( .A1 ( \G1[7].sel_local[9] ) , .A2 ( HFSNET_83 ) , 
    .B1 ( \G0[15].sel_local[4] ) , .B2 ( HFSNET_54 ) , .ZN ( n192 ) ) ;
aoi22d1 U454 ( .A1 ( \G3[1].sel_local[31] ) , .A2 ( HFSNET_32 ) , 
    .B1 ( \G2[3].sel_local[15] ) , .B2 ( HFSNET_59 ) , .ZN ( n195 ) ) ;
aoi22d1 U455 ( .A1 ( \G1[7].sel_local[7] ) , .A2 ( HFSNET_83 ) , 
    .B1 ( \G0[15].sel_local[3] ) , .B2 ( HFSNET_54 ) , .ZN ( n194 ) ) ;
aoi22d1 U456 ( .A1 ( \G3[1].sel_local[23] ) , .A2 ( HFSNET_32 ) , 
    .B1 ( \G2[3].sel_local[11] ) , .B2 ( HFSNET_59 ) , .ZN ( n197 ) ) ;
aoi22d1 U457 ( .A1 ( \G1[7].sel_local[5] ) , .A2 ( HFSNET_83 ) , 
    .B1 ( \G0[15].sel_local[2] ) , .B2 ( HFSNET_54 ) , .ZN ( n196 ) ) ;
aoi22d1 U458 ( .A1 ( \G3[1].sel_local[15] ) , .A2 ( HFSNET_32 ) , 
    .B1 ( \G2[3].sel_local[7] ) , .B2 ( HFSNET_59 ) , .ZN ( n199 ) ) ;
aoi22d1 U459 ( .A1 ( \G1[7].sel_local[3] ) , .A2 ( HFSNET_83 ) , 
    .B1 ( \G0[15].sel_local[1] ) , .B2 ( HFSNET_54 ) , .ZN ( n198 ) ) ;
aoi22d1 U460 ( .A1 ( \G3[1].sel_local[7] ) , .A2 ( HFSNET_37 ) , 
    .B1 ( \G2[3].sel_local[3] ) , .B2 ( HFSNET_60 ) , .ZN ( n201 ) ) ;
aoi22d1 U461 ( .A1 ( \G1[7].sel_local[1] ) , .A2 ( HFSNET_83 ) , 
    .B1 ( \G0[15].sel_local[0] ) , .B2 ( HFSNET_54 ) , .ZN ( n200 ) ) ;
aoi22d1 U462 ( .A1 ( \G3[1].sel_local[56] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[28] ) , .B2 ( HFSNET_61 ) , .ZN ( n203 ) ) ;
aoi22d1 U463 ( .A1 ( \G1[1].sel_local[14] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[1].sel_local[7] ) , .B2 ( HFSNET_45 ) , .ZN ( n202 ) ) ;
aoi22d1 U464 ( .A1 ( \G3[0].sel_local[127] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[63] ) , .B2 ( HFSNET_63 ) , .ZN ( n205 ) ) ;
aoi22d1 U465 ( .A1 ( \G1[6].sel_local[31] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[14].sel_local[15] ) , .B2 ( HFSNET_39 ) , .ZN ( n204 ) ) ;
aoi22d1 U466 ( .A1 ( \G3[0].sel_local[119] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[59] ) , .B2 ( HFSNET_64 ) , .ZN ( n207 ) ) ;
aoi22d1 U467 ( .A1 ( \G1[6].sel_local[29] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[14].sel_local[14] ) , .B2 ( HFSNET_39 ) , .ZN ( n206 ) ) ;
aoi22d1 U468 ( .A1 ( \G3[0].sel_local[111] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[55] ) , .B2 ( HFSNET_63 ) , .ZN ( n209 ) ) ;
aoi22d1 U469 ( .A1 ( \G1[6].sel_local[27] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[14].sel_local[13] ) , .B2 ( HFSNET_39 ) , .ZN ( n208 ) ) ;
aoi22d1 U470 ( .A1 ( \G3[0].sel_local[103] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[51] ) , .B2 ( HFSNET_63 ) , .ZN ( n211 ) ) ;
aoi22d1 U471 ( .A1 ( \G1[6].sel_local[25] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[14].sel_local[12] ) , .B2 ( HFSNET_39 ) , .ZN ( n210 ) ) ;
aoi22d1 U472 ( .A1 ( \G3[0].sel_local[95] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[47] ) , .B2 ( HFSNET_64 ) , .ZN ( n213 ) ) ;
aoi22d1 U473 ( .A1 ( \G1[6].sel_local[23] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[14].sel_local[11] ) , .B2 ( HFSNET_39 ) , .ZN ( n212 ) ) ;
aoi22d1 U474 ( .A1 ( \G3[0].sel_local[87] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[43] ) , .B2 ( HFSNET_64 ) , .ZN ( n215 ) ) ;
aoi22d1 U475 ( .A1 ( \G1[6].sel_local[21] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[14].sel_local[10] ) , .B2 ( HFSNET_39 ) , .ZN ( n214 ) ) ;
aoi22d1 U476 ( .A1 ( \G3[0].sel_local[79] ) , .A2 ( HFSNET_29 ) , 
    .B1 ( \G2[2].sel_local[39] ) , .B2 ( HFSNET_70 ) , .ZN ( n217 ) ) ;
aoi22d1 U477 ( .A1 ( \G1[6].sel_local[19] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[14].sel_local[9] ) , .B2 ( HFSNET_39 ) , .ZN ( n216 ) ) ;
aoi22d1 U478 ( .A1 ( \G3[0].sel_local[71] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[35] ) , .B2 ( HFSNET_64 ) , .ZN ( n219 ) ) ;
aoi22d1 U479 ( .A1 ( \G1[6].sel_local[17] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[14].sel_local[8] ) , .B2 ( HFSNET_39 ) , .ZN ( n218 ) ) ;
aoi22d1 U480 ( .A1 ( \G3[0].sel_local[63] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[31] ) , .B2 ( HFSNET_64 ) , .ZN ( n221 ) ) ;
aoi22d1 U481 ( .A1 ( \G1[6].sel_local[15] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[14].sel_local[7] ) , .B2 ( HFSNET_39 ) , .ZN ( n220 ) ) ;
aoi22d1 U482 ( .A1 ( \G3[0].sel_local[55] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[27] ) , .B2 ( HFSNET_63 ) , .ZN ( n223 ) ) ;
aoi22d1 U483 ( .A1 ( \G1[6].sel_local[13] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[14].sel_local[6] ) , .B2 ( HFSNET_39 ) , .ZN ( n222 ) ) ;
aoi22d1 U484 ( .A1 ( \G3[1].sel_local[48] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[24] ) , .B2 ( HFSNET_61 ) , .ZN ( n225 ) ) ;
aoi22d1 U485 ( .A1 ( \G1[1].sel_local[12] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[1].sel_local[6] ) , .B2 ( HFSNET_45 ) , .ZN ( n224 ) ) ;
aoi22d1 U486 ( .A1 ( \G3[0].sel_local[47] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[23] ) , .B2 ( HFSNET_63 ) , .ZN ( n227 ) ) ;
aoi22d1 U487 ( .A1 ( \G1[6].sel_local[11] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[14].sel_local[5] ) , .B2 ( HFSNET_39 ) , .ZN ( n226 ) ) ;
aoi22d1 U488 ( .A1 ( \G3[0].sel_local[39] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[19] ) , .B2 ( HFSNET_63 ) , .ZN ( n229 ) ) ;
aoi22d1 U489 ( .A1 ( \G1[6].sel_local[9] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[14].sel_local[4] ) , .B2 ( HFSNET_39 ) , .ZN ( n228 ) ) ;
aoi22d1 U490 ( .A1 ( \G3[0].sel_local[31] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[15] ) , .B2 ( HFSNET_64 ) , .ZN ( n231 ) ) ;
aoi22d1 U491 ( .A1 ( \G1[6].sel_local[7] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[14].sel_local[3] ) , .B2 ( HFSNET_39 ) , .ZN ( n230 ) ) ;
aoi22d1 U492 ( .A1 ( \G3[0].sel_local[23] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[11] ) , .B2 ( HFSNET_64 ) , .ZN ( n233 ) ) ;
aoi22d1 U493 ( .A1 ( \G1[6].sel_local[5] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[14].sel_local[2] ) , .B2 ( HFSNET_39 ) , .ZN ( n232 ) ) ;
aoi22d1 U494 ( .A1 ( \G3[0].sel_local[15] ) , .A2 ( HFSNET_29 ) , 
    .B1 ( \G2[2].sel_local[7] ) , .B2 ( HFSNET_70 ) , .ZN ( n235 ) ) ;
aoi22d1 U495 ( .A1 ( \G1[6].sel_local[3] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[14].sel_local[1] ) , .B2 ( HFSNET_39 ) , .ZN ( n234 ) ) ;
aoi22d1 U496 ( .A1 ( \G3[0].sel_local[7] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[3] ) , .B2 ( HFSNET_64 ) , .ZN ( n237 ) ) ;
aoi22d1 U497 ( .A1 ( \G1[6].sel_local[1] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[14].sel_local[0] ) , .B2 ( HFSNET_39 ) , .ZN ( n236 ) ) ;
aoi22d1 U498 ( .A1 ( \G3[1].sel_local[126] ) , .A2 ( HFSNET_36 ) , 
    .B1 ( \G2[1].sel_local[63] ) , .B2 ( HFSNET_61 ) , .ZN ( n239 ) ) ;
aoi22d1 U499 ( .A1 ( \G1[5].sel_local[31] ) , .A2 ( HFSNET_76 ) , 
    .B1 ( \G0[13].sel_local[15] ) , .B2 ( HFSNET_44 ) , .ZN ( n238 ) ) ;
aoi22d1 U500 ( .A1 ( \G3[1].sel_local[118] ) , .A2 ( HFSNET_36 ) , 
    .B1 ( \G2[1].sel_local[59] ) , .B2 ( HFSNET_61 ) , .ZN ( n241 ) ) ;
aoi22d1 U501 ( .A1 ( \G1[5].sel_local[29] ) , .A2 ( HFSNET_77 ) , 
    .B1 ( \G0[13].sel_local[14] ) , .B2 ( HFSNET_44 ) , .ZN ( n240 ) ) ;
aoi22d1 U502 ( .A1 ( \G3[1].sel_local[110] ) , .A2 ( HFSNET_36 ) , 
    .B1 ( \G2[1].sel_local[55] ) , .B2 ( HFSNET_61 ) , .ZN ( n243 ) ) ;
aoi22d1 U503 ( .A1 ( \G1[5].sel_local[27] ) , .A2 ( HFSNET_76 ) , 
    .B1 ( \G0[13].sel_local[13] ) , .B2 ( HFSNET_44 ) , .ZN ( n242 ) ) ;
aoi22d1 U504 ( .A1 ( \G3[1].sel_local[102] ) , .A2 ( HFSNET_36 ) , 
    .B1 ( \G2[1].sel_local[51] ) , .B2 ( HFSNET_61 ) , .ZN ( n245 ) ) ;
aoi22d1 U505 ( .A1 ( \G1[5].sel_local[25] ) , .A2 ( HFSNET_77 ) , 
    .B1 ( \G0[13].sel_local[12] ) , .B2 ( HFSNET_44 ) , .ZN ( n244 ) ) ;
aoi22d1 U506 ( .A1 ( \G3[1].sel_local[40] ) , .A2 ( HFSNET_35 ) , 
    .B1 ( \G2[1].sel_local[20] ) , .B2 ( HFSNET_61 ) , .ZN ( n247 ) ) ;
aoi22d1 U507 ( .A1 ( \G1[1].sel_local[10] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[1].sel_local[5] ) , .B2 ( HFSNET_45 ) , .ZN ( n246 ) ) ;
aoi22d1 U508 ( .A1 ( \G3[1].sel_local[94] ) , .A2 ( HFSNET_37 ) , 
    .B1 ( \G2[1].sel_local[47] ) , .B2 ( HFSNET_60 ) , .ZN ( n249 ) ) ;
aoi22d1 U509 ( .A1 ( \G1[5].sel_local[23] ) , .A2 ( HFSNET_77 ) , 
    .B1 ( \G0[13].sel_local[11] ) , .B2 ( HFSNET_44 ) , .ZN ( n248 ) ) ;
aoi22d1 U510 ( .A1 ( \G3[1].sel_local[86] ) , .A2 ( HFSNET_37 ) , 
    .B1 ( \G2[1].sel_local[43] ) , .B2 ( HFSNET_60 ) , .ZN ( n251 ) ) ;
aoi22d1 U511 ( .A1 ( \G1[5].sel_local[21] ) , .A2 ( HFSNET_76 ) , 
    .B1 ( \G0[13].sel_local[10] ) , .B2 ( HFSNET_44 ) , .ZN ( n250 ) ) ;
aoi22d1 U512 ( .A1 ( \G3[1].sel_local[78] ) , .A2 ( HFSNET_36 ) , 
    .B1 ( \G2[1].sel_local[39] ) , .B2 ( HFSNET_61 ) , .ZN ( n253 ) ) ;
aoi22d1 U513 ( .A1 ( \G1[5].sel_local[19] ) , .A2 ( HFSNET_76 ) , 
    .B1 ( \G0[13].sel_local[9] ) , .B2 ( HFSNET_44 ) , .ZN ( n252 ) ) ;
aoi22d1 U514 ( .A1 ( \G3[1].sel_local[70] ) , .A2 ( HFSNET_36 ) , 
    .B1 ( \G2[1].sel_local[35] ) , .B2 ( HFSNET_61 ) , .ZN ( n255 ) ) ;
aoi22d1 U515 ( .A1 ( \G1[5].sel_local[17] ) , .A2 ( HFSNET_76 ) , 
    .B1 ( \G0[13].sel_local[8] ) , .B2 ( HFSNET_44 ) , .ZN ( n254 ) ) ;
aoi22d1 U516 ( .A1 ( \G3[1].sel_local[62] ) , .A2 ( HFSNET_36 ) , 
    .B1 ( \G2[1].sel_local[31] ) , .B2 ( HFSNET_61 ) , .ZN ( n257 ) ) ;
aoi22d1 U517 ( .A1 ( \G1[5].sel_local[15] ) , .A2 ( HFSNET_76 ) , 
    .B1 ( \G0[13].sel_local[7] ) , .B2 ( HFSNET_44 ) , .ZN ( n256 ) ) ;
aoi22d1 U518 ( .A1 ( \G3[1].sel_local[54] ) , .A2 ( HFSNET_36 ) , 
    .B1 ( \G2[1].sel_local[27] ) , .B2 ( HFSNET_61 ) , .ZN ( n259 ) ) ;
aoi22d1 U519 ( .A1 ( \G1[5].sel_local[13] ) , .A2 ( HFSNET_76 ) , 
    .B1 ( \G0[13].sel_local[6] ) , .B2 ( HFSNET_44 ) , .ZN ( n258 ) ) ;
aoi22d1 U520 ( .A1 ( \G3[1].sel_local[46] ) , .A2 ( HFSNET_36 ) , 
    .B1 ( \G2[1].sel_local[23] ) , .B2 ( HFSNET_61 ) , .ZN ( n261 ) ) ;
aoi22d1 U521 ( .A1 ( \G1[5].sel_local[11] ) , .A2 ( HFSNET_76 ) , 
    .B1 ( \G0[13].sel_local[5] ) , .B2 ( HFSNET_44 ) , .ZN ( n260 ) ) ;
aoi22d1 U522 ( .A1 ( \G3[1].sel_local[38] ) , .A2 ( HFSNET_36 ) , 
    .B1 ( \G2[1].sel_local[19] ) , .B2 ( HFSNET_61 ) , .ZN ( n263 ) ) ;
aoi22d1 U523 ( .A1 ( \G1[5].sel_local[9] ) , .A2 ( HFSNET_76 ) , 
    .B1 ( \G0[13].sel_local[4] ) , .B2 ( HFSNET_44 ) , .ZN ( n262 ) ) ;
aoi22d1 U524 ( .A1 ( \G3[1].sel_local[30] ) , .A2 ( HFSNET_37 ) , 
    .B1 ( \G2[1].sel_local[15] ) , .B2 ( HFSNET_60 ) , .ZN ( n265 ) ) ;
aoi22d1 U525 ( .A1 ( \G1[5].sel_local[7] ) , .A2 ( HFSNET_76 ) , 
    .B1 ( \G0[13].sel_local[3] ) , .B2 ( HFSNET_44 ) , .ZN ( n264 ) ) ;
aoi22d1 U526 ( .A1 ( \G3[1].sel_local[22] ) , .A2 ( HFSNET_37 ) , 
    .B1 ( \G2[1].sel_local[11] ) , .B2 ( HFSNET_60 ) , .ZN ( n267 ) ) ;
aoi22d1 U527 ( .A1 ( \G1[5].sel_local[5] ) , .A2 ( HFSNET_76 ) , 
    .B1 ( \G0[13].sel_local[2] ) , .B2 ( HFSNET_44 ) , .ZN ( n266 ) ) ;
aoi22d1 U528 ( .A1 ( \G3[1].sel_local[32] ) , .A2 ( HFSNET_35 ) , 
    .B1 ( \G2[1].sel_local[16] ) , .B2 ( HFSNET_61 ) , .ZN ( n269 ) ) ;
aoi22d1 U529 ( .A1 ( \G1[1].sel_local[8] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[1].sel_local[4] ) , .B2 ( HFSNET_45 ) , .ZN ( n268 ) ) ;
aoi22d1 U530 ( .A1 ( \G3[1].sel_local[14] ) , .A2 ( HFSNET_37 ) , 
    .B1 ( \G2[1].sel_local[7] ) , .B2 ( HFSNET_60 ) , .ZN ( n271 ) ) ;
aoi22d1 U531 ( .A1 ( \G1[5].sel_local[3] ) , .A2 ( HFSNET_76 ) , 
    .B1 ( \G0[13].sel_local[1] ) , .B2 ( HFSNET_44 ) , .ZN ( n270 ) ) ;
aoi22d1 U532 ( .A1 ( \G3[1].sel_local[6] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[3] ) , .B2 ( HFSNET_60 ) , .ZN ( n273 ) ) ;
aoi22d1 U533 ( .A1 ( \G1[5].sel_local[1] ) , .A2 ( HFSNET_76 ) , 
    .B1 ( \G0[13].sel_local[0] ) , .B2 ( HFSNET_44 ) , .ZN ( n272 ) ) ;
aoi22d1 U534 ( .A1 ( \G3[0].sel_local[126] ) , .A2 ( HFSNET_25 ) , 
    .B1 ( \G2[0].sel_local[63] ) , .B2 ( HFSNET_69 ) , .ZN ( n275 ) ) ;
aoi22d1 U535 ( .A1 ( \G1[4].sel_local[31] ) , .A2 ( HFSNET_74 ) , 
    .B1 ( \G0[12].sel_local[15] ) , .B2 ( HFSNET_42 ) , .ZN ( n274 ) ) ;
aoi22d1 U536 ( .A1 ( \G3[0].sel_local[118] ) , .A2 ( HFSNET_25 ) , 
    .B1 ( \G2[0].sel_local[59] ) , .B2 ( HFSNET_67 ) , .ZN ( n277 ) ) ;
aoi22d1 U537 ( .A1 ( \G1[4].sel_local[29] ) , .A2 ( HFSNET_74 ) , 
    .B1 ( \G0[12].sel_local[14] ) , .B2 ( HFSNET_42 ) , .ZN ( n276 ) ) ;
aoi22d1 U538 ( .A1 ( \G3[0].sel_local[110] ) , .A2 ( HFSNET_25 ) , 
    .B1 ( \G2[0].sel_local[55] ) , .B2 ( HFSNET_67 ) , .ZN ( n279 ) ) ;
aoi22d1 U539 ( .A1 ( \G1[4].sel_local[27] ) , .A2 ( HFSNET_74 ) , 
    .B1 ( \G0[12].sel_local[13] ) , .B2 ( HFSNET_42 ) , .ZN ( n278 ) ) ;
aoi22d1 U540 ( .A1 ( \G3[0].sel_local[102] ) , .A2 ( HFSNET_25 ) , 
    .B1 ( \G2[0].sel_local[51] ) , .B2 ( HFSNET_67 ) , .ZN ( n281 ) ) ;
aoi22d1 U541 ( .A1 ( \G1[4].sel_local[25] ) , .A2 ( HFSNET_74 ) , 
    .B1 ( \G0[12].sel_local[12] ) , .B2 ( HFSNET_42 ) , .ZN ( n280 ) ) ;
aoi22d1 U542 ( .A1 ( \G3[0].sel_local[94] ) , .A2 ( HFSNET_25 ) , 
    .B1 ( \G2[0].sel_local[47] ) , .B2 ( HFSNET_67 ) , .ZN ( n283 ) ) ;
aoi22d1 U543 ( .A1 ( \G1[4].sel_local[23] ) , .A2 ( HFSNET_74 ) , 
    .B1 ( \G0[12].sel_local[11] ) , .B2 ( HFSNET_42 ) , .ZN ( n282 ) ) ;
aoi22d1 U544 ( .A1 ( \G3[0].sel_local[86] ) , .A2 ( HFSNET_28 ) , 
    .B1 ( \G2[0].sel_local[43] ) , .B2 ( HFSNET_69 ) , .ZN ( n285 ) ) ;
aoi22d1 U545 ( .A1 ( \G1[4].sel_local[21] ) , .A2 ( HFSNET_74 ) , 
    .B1 ( \G0[12].sel_local[10] ) , .B2 ( HFSNET_42 ) , .ZN ( n284 ) ) ;
aoi22d1 U546 ( .A1 ( \G3[0].sel_local[78] ) , .A2 ( HFSNET_28 ) , 
    .B1 ( \G2[0].sel_local[39] ) , .B2 ( HFSNET_69 ) , .ZN ( n287 ) ) ;
aoi22d1 U547 ( .A1 ( \G1[4].sel_local[19] ) , .A2 ( HFSNET_74 ) , 
    .B1 ( \G0[12].sel_local[9] ) , .B2 ( HFSNET_42 ) , .ZN ( n286 ) ) ;
aoi22d1 U548 ( .A1 ( \G3[0].sel_local[70] ) , .A2 ( HFSNET_24 ) , 
    .B1 ( \G2[0].sel_local[35] ) , .B2 ( HFSNET_69 ) , .ZN ( n289 ) ) ;
aoi22d1 U549 ( .A1 ( \G1[4].sel_local[17] ) , .A2 ( HFSNET_74 ) , 
    .B1 ( \G0[12].sel_local[8] ) , .B2 ( HFSNET_42 ) , .ZN ( n288 ) ) ;
aoi22d1 U550 ( .A1 ( \G3[0].sel_local[8] ) , .A2 ( HFSNET_28 ) , 
    .B1 ( \G2[0].sel_local[4] ) , .B2 ( HFSNET_69 ) , .ZN ( n291 ) ) ;
aoi22d1 U551 ( .A1 ( \G1[0].sel_local[2] ) , .A2 ( n515 ) , 
    .B1 ( \G0[0].sel_local[1] ) , .B2 ( HFSNET_47 ) , .ZN ( n290 ) ) ;
aoi22d1 U552 ( .A1 ( \G3[1].sel_local[24] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[12] ) , .B2 ( HFSNET_60 ) , .ZN ( n293 ) ) ;
aoi22d1 U553 ( .A1 ( \G1[1].sel_local[6] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[1].sel_local[3] ) , .B2 ( HFSNET_45 ) , .ZN ( n292 ) ) ;
aoi22d1 U554 ( .A1 ( \G3[0].sel_local[62] ) , .A2 ( HFSNET_25 ) , 
    .B1 ( \G2[0].sel_local[31] ) , .B2 ( HFSNET_69 ) , .ZN ( n295 ) ) ;
aoi22d1 U555 ( .A1 ( \G1[4].sel_local[15] ) , .A2 ( HFSNET_74 ) , 
    .B1 ( \G0[12].sel_local[7] ) , .B2 ( HFSNET_42 ) , .ZN ( n294 ) ) ;
aoi22d1 U556 ( .A1 ( \G3[0].sel_local[54] ) , .A2 ( HFSNET_26 ) , 
    .B1 ( \G2[0].sel_local[27] ) , .B2 ( HFSNET_67 ) , .ZN ( n297 ) ) ;
aoi22d1 U557 ( .A1 ( \G1[4].sel_local[13] ) , .A2 ( HFSNET_74 ) , 
    .B1 ( \G0[12].sel_local[6] ) , .B2 ( HFSNET_42 ) , .ZN ( n296 ) ) ;
aoi22d1 U558 ( .A1 ( \G3[0].sel_local[46] ) , .A2 ( HFSNET_27 ) , 
    .B1 ( \G2[0].sel_local[23] ) , .B2 ( n514 ) , .ZN ( n299 ) ) ;
aoi22d1 U559 ( .A1 ( \G1[4].sel_local[11] ) , .A2 ( HFSNET_74 ) , 
    .B1 ( \G0[12].sel_local[5] ) , .B2 ( HFSNET_42 ) , .ZN ( n298 ) ) ;
aoi22d1 U560 ( .A1 ( \G3[0].sel_local[38] ) , .A2 ( HFSNET_25 ) , 
    .B1 ( \G2[0].sel_local[19] ) , .B2 ( HFSNET_67 ) , .ZN ( n301 ) ) ;
aoi22d1 U561 ( .A1 ( \G1[4].sel_local[9] ) , .A2 ( HFSNET_74 ) , 
    .B1 ( \G0[12].sel_local[4] ) , .B2 ( HFSNET_42 ) , .ZN ( n300 ) ) ;
aoi22d1 U562 ( .A1 ( \G3[0].sel_local[30] ) , .A2 ( HFSNET_28 ) , 
    .B1 ( \G2[0].sel_local[15] ) , .B2 ( HFSNET_69 ) , .ZN ( n303 ) ) ;
aoi22d1 U563 ( .A1 ( \G1[4].sel_local[7] ) , .A2 ( HFSNET_74 ) , 
    .B1 ( \G0[12].sel_local[3] ) , .B2 ( HFSNET_40 ) , .ZN ( n302 ) ) ;
aoi22d1 U564 ( .A1 ( \G3[0].sel_local[22] ) , .A2 ( HFSNET_28 ) , 
    .B1 ( \G2[0].sel_local[11] ) , .B2 ( HFSNET_69 ) , .ZN ( n305 ) ) ;
aoi22d1 U565 ( .A1 ( \G1[4].sel_local[5] ) , .A2 ( HFSNET_74 ) , 
    .B1 ( \G0[12].sel_local[2] ) , .B2 ( HFSNET_42 ) , .ZN ( n304 ) ) ;
aoi22d1 U566 ( .A1 ( \G3[0].sel_local[14] ) , .A2 ( HFSNET_28 ) , 
    .B1 ( \G2[0].sel_local[7] ) , .B2 ( HFSNET_69 ) , .ZN ( n307 ) ) ;
aoi22d1 U567 ( .A1 ( \G1[4].sel_local[3] ) , .A2 ( HFSNET_75 ) , 
    .B1 ( \G0[12].sel_local[1] ) , .B2 ( HFSNET_40 ) , .ZN ( n306 ) ) ;
aoi22d1 U568 ( .A1 ( \G3[0].sel_local[6] ) , .A2 ( HFSNET_28 ) , 
    .B1 ( \G2[0].sel_local[3] ) , .B2 ( HFSNET_69 ) , .ZN ( n309 ) ) ;
aoi22d1 U569 ( .A1 ( \G1[4].sel_local[1] ) , .A2 ( HFSNET_75 ) , 
    .B1 ( \G0[12].sel_local[0] ) , .B2 ( HFSNET_40 ) , .ZN ( n308 ) ) ;
aoi22d1 U570 ( .A1 ( \G3[1].sel_local[125] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[62] ) , .B2 ( HFSNET_57 ) , .ZN ( n311 ) ) ;
aoi22d1 U571 ( .A1 ( \G1[3].sel_local[31] ) , .A2 ( HFSNET_81 ) , 
    .B1 ( \G0[11].sel_local[15] ) , .B2 ( HFSNET_51 ) , .ZN ( n310 ) ) ;
aoi22d1 U572 ( .A1 ( \G3[1].sel_local[117] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[58] ) , .B2 ( HFSNET_57 ) , .ZN ( n313 ) ) ;
aoi22d1 U573 ( .A1 ( \G1[3].sel_local[29] ) , .A2 ( HFSNET_81 ) , 
    .B1 ( \G0[11].sel_local[14] ) , .B2 ( HFSNET_51 ) , .ZN ( n312 ) ) ;
aoi22d1 U574 ( .A1 ( \G3[1].sel_local[16] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[8] ) , .B2 ( HFSNET_56 ) , .ZN ( n315 ) ) ;
aoi22d1 U575 ( .A1 ( \G1[1].sel_local[4] ) , .A2 ( HFSNET_79 ) , 
    .B1 ( \G0[1].sel_local[2] ) , .B2 ( HFSNET_45 ) , .ZN ( n314 ) ) ;
aoi22d1 U576 ( .A1 ( \G3[1].sel_local[109] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[54] ) , .B2 ( HFSNET_57 ) , .ZN ( n317 ) ) ;
aoi22d1 U577 ( .A1 ( \G1[3].sel_local[27] ) , .A2 ( HFSNET_81 ) , 
    .B1 ( \G0[11].sel_local[13] ) , .B2 ( HFSNET_51 ) , .ZN ( n316 ) ) ;
aoi22d1 U578 ( .A1 ( \G3[1].sel_local[101] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[50] ) , .B2 ( HFSNET_57 ) , .ZN ( n319 ) ) ;
aoi22d1 U579 ( .A1 ( \G1[3].sel_local[25] ) , .A2 ( HFSNET_81 ) , 
    .B1 ( \G0[11].sel_local[12] ) , .B2 ( HFSNET_51 ) , .ZN ( n318 ) ) ;
aoi22d1 U580 ( .A1 ( \G3[1].sel_local[93] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[46] ) , .B2 ( HFSNET_59 ) , .ZN ( n321 ) ) ;
aoi22d1 U581 ( .A1 ( \G1[3].sel_local[23] ) , .A2 ( HFSNET_81 ) , 
    .B1 ( \G0[11].sel_local[11] ) , .B2 ( HFSNET_51 ) , .ZN ( n320 ) ) ;
aoi22d1 U582 ( .A1 ( \G3[1].sel_local[85] ) , .A2 ( HFSNET_34 ) , 
    .B1 ( \G2[3].sel_local[42] ) , .B2 ( HFSNET_60 ) , .ZN ( n323 ) ) ;
aoi22d1 U583 ( .A1 ( \G1[3].sel_local[21] ) , .A2 ( HFSNET_81 ) , 
    .B1 ( \G0[11].sel_local[10] ) , .B2 ( HFSNET_51 ) , .ZN ( n322 ) ) ;
aoi22d1 U584 ( .A1 ( \G3[1].sel_local[77] ) , .A2 ( HFSNET_34 ) , 
    .B1 ( \G2[3].sel_local[38] ) , .B2 ( HFSNET_60 ) , .ZN ( n325 ) ) ;
aoi22d1 U585 ( .A1 ( \G1[3].sel_local[19] ) , .A2 ( HFSNET_81 ) , 
    .B1 ( \G0[11].sel_local[9] ) , .B2 ( HFSNET_51 ) , .ZN ( n324 ) ) ;
aoi22d1 U586 ( .A1 ( \G3[1].sel_local[69] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[34] ) , .B2 ( HFSNET_59 ) , .ZN ( n327 ) ) ;
aoi22d1 U587 ( .A1 ( \G1[3].sel_local[17] ) , .A2 ( HFSNET_81 ) , 
    .B1 ( \G0[11].sel_local[8] ) , .B2 ( HFSNET_51 ) , .ZN ( n326 ) ) ;
aoi22d1 U588 ( .A1 ( \G3[1].sel_local[61] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[30] ) , .B2 ( HFSNET_57 ) , .ZN ( n329 ) ) ;
aoi22d1 U589 ( .A1 ( \G1[3].sel_local[15] ) , .A2 ( HFSNET_81 ) , 
    .B1 ( \G0[11].sel_local[7] ) , .B2 ( HFSNET_51 ) , .ZN ( n328 ) ) ;
aoi22d1 U590 ( .A1 ( \G3[1].sel_local[53] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[26] ) , .B2 ( HFSNET_57 ) , .ZN ( n331 ) ) ;
aoi22d1 U591 ( .A1 ( \G1[3].sel_local[13] ) , .A2 ( HFSNET_81 ) , 
    .B1 ( \G0[11].sel_local[6] ) , .B2 ( HFSNET_51 ) , .ZN ( n330 ) ) ;
aoi22d1 U592 ( .A1 ( \G3[1].sel_local[45] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[22] ) , .B2 ( HFSNET_59 ) , .ZN ( n333 ) ) ;
aoi22d1 U593 ( .A1 ( \G1[3].sel_local[11] ) , .A2 ( HFSNET_81 ) , 
    .B1 ( \G0[11].sel_local[5] ) , .B2 ( HFSNET_51 ) , .ZN ( n332 ) ) ;
aoi22d1 U594 ( .A1 ( \G3[1].sel_local[37] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[18] ) , .B2 ( HFSNET_57 ) , .ZN ( n335 ) ) ;
aoi22d1 U595 ( .A1 ( \G1[3].sel_local[9] ) , .A2 ( HFSNET_81 ) , 
    .B1 ( \G0[11].sel_local[4] ) , .B2 ( HFSNET_51 ) , .ZN ( n334 ) ) ;
aoi22d1 U596 ( .A1 ( \G3[1].sel_local[8] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[4] ) , .B2 ( HFSNET_60 ) , .ZN ( n337 ) ) ;
aoi22d1 U597 ( .A1 ( \G1[1].sel_local[2] ) , .A2 ( HFSNET_86 ) , 
    .B1 ( \G0[1].sel_local[1] ) , .B2 ( HFSNET_45 ) , .ZN ( n336 ) ) ;
aoi22d1 U598 ( .A1 ( \G3[1].sel_local[29] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[14] ) , .B2 ( HFSNET_59 ) , .ZN ( n339 ) ) ;
aoi22d1 U599 ( .A1 ( \G1[3].sel_local[7] ) , .A2 ( HFSNET_84 ) , 
    .B1 ( \G0[11].sel_local[3] ) , .B2 ( HFSNET_49 ) , .ZN ( n338 ) ) ;
aoi22d1 U600 ( .A1 ( \G3[1].sel_local[21] ) , .A2 ( HFSNET_34 ) , 
    .B1 ( \G2[3].sel_local[10] ) , .B2 ( HFSNET_60 ) , .ZN ( n341 ) ) ;
aoi22d1 U601 ( .A1 ( \G1[3].sel_local[5] ) , .A2 ( HFSNET_81 ) , 
    .B1 ( \G0[11].sel_local[2] ) , .B2 ( HFSNET_49 ) , .ZN ( n340 ) ) ;
aoi22d1 U602 ( .A1 ( \G3[1].sel_local[13] ) , .A2 ( HFSNET_34 ) , 
    .B1 ( \G2[3].sel_local[6] ) , .B2 ( HFSNET_60 ) , .ZN ( n343 ) ) ;
aoi22d1 U603 ( .A1 ( \G1[3].sel_local[3] ) , .A2 ( HFSNET_84 ) , 
    .B1 ( \G0[11].sel_local[1] ) , .B2 ( HFSNET_49 ) , .ZN ( n342 ) ) ;
aoi22d1 U604 ( .A1 ( \G3[1].sel_local[5] ) , .A2 ( HFSNET_34 ) , 
    .B1 ( \G2[3].sel_local[2] ) , .B2 ( HFSNET_60 ) , .ZN ( n345 ) ) ;
aoi22d1 U605 ( .A1 ( \G1[3].sel_local[1] ) , .A2 ( HFSNET_84 ) , 
    .B1 ( \G0[11].sel_local[0] ) , .B2 ( HFSNET_49 ) , .ZN ( n344 ) ) ;
aoi22d1 U606 ( .A1 ( \G3[0].sel_local[125] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[62] ) , .B2 ( HFSNET_63 ) , .ZN ( n347 ) ) ;
aoi22d1 U607 ( .A1 ( \G1[2].sel_local[31] ) , .A2 ( n515 ) , 
    .B1 ( \G0[10].sel_local[15] ) , .B2 ( HFSNET_53 ) , .ZN ( n346 ) ) ;
aoi22d1 U608 ( .A1 ( \G3[0].sel_local[117] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[58] ) , .B2 ( HFSNET_63 ) , .ZN ( n349 ) ) ;
aoi22d1 U609 ( .A1 ( \G1[2].sel_local[29] ) , .A2 ( n515 ) , 
    .B1 ( \G0[10].sel_local[14] ) , .B2 ( HFSNET_53 ) , .ZN ( n348 ) ) ;
aoi22d1 U610 ( .A1 ( \G3[0].sel_local[109] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[54] ) , .B2 ( HFSNET_63 ) , .ZN ( n351 ) ) ;
aoi22d1 U611 ( .A1 ( \G1[2].sel_local[27] ) , .A2 ( n515 ) , 
    .B1 ( \G0[10].sel_local[13] ) , .B2 ( HFSNET_53 ) , .ZN ( n350 ) ) ;
aoi22d1 U612 ( .A1 ( \G3[0].sel_local[101] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[50] ) , .B2 ( HFSNET_63 ) , .ZN ( n353 ) ) ;
aoi22d1 U613 ( .A1 ( \G1[2].sel_local[25] ) , .A2 ( n515 ) , 
    .B1 ( \G0[10].sel_local[12] ) , .B2 ( HFSNET_53 ) , .ZN ( n352 ) ) ;
aoi22d1 U614 ( .A1 ( \G3[0].sel_local[93] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[46] ) , .B2 ( HFSNET_63 ) , .ZN ( n355 ) ) ;
aoi22d1 U615 ( .A1 ( \G1[2].sel_local[23] ) , .A2 ( n515 ) , 
    .B1 ( \G0[10].sel_local[11] ) , .B2 ( HFSNET_53 ) , .ZN ( n354 ) ) ;
aoi22d1 U616 ( .A1 ( \G3[0].sel_local[85] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[42] ) , .B2 ( HFSNET_63 ) , .ZN ( n357 ) ) ;
aoi22d1 U617 ( .A1 ( \G1[2].sel_local[21] ) , .A2 ( HFSNET_90 ) , 
    .B1 ( \G0[10].sel_local[10] ) , .B2 ( HFSNET_53 ) , .ZN ( n356 ) ) ;
aoi22d1 U618 ( .A1 ( \G3[1].sel_local[0] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[0] ) , .B2 ( HFSNET_56 ) , .ZN ( n359 ) ) ;
aoi22d1 U619 ( .A1 ( \G1[1].sel_local[0] ) , .A2 ( HFSNET_86 ) , 
    .B1 ( \G0[1].sel_local[0] ) , .B2 ( HFSNET_45 ) , .ZN ( n358 ) ) ;
aoi22d1 U620 ( .A1 ( \G3[0].sel_local[77] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[38] ) , .B2 ( HFSNET_63 ) , .ZN ( n361 ) ) ;
aoi22d1 U621 ( .A1 ( \G1[2].sel_local[19] ) , .A2 ( HFSNET_90 ) , 
    .B1 ( \G0[10].sel_local[9] ) , .B2 ( HFSNET_53 ) , .ZN ( n360 ) ) ;
aoi22d1 U622 ( .A1 ( \G3[0].sel_local[69] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[34] ) , .B2 ( HFSNET_64 ) , .ZN ( n363 ) ) ;
aoi22d1 U623 ( .A1 ( \G1[2].sel_local[17] ) , .A2 ( HFSNET_85 ) , 
    .B1 ( \G0[10].sel_local[8] ) , .B2 ( HFSNET_53 ) , .ZN ( n362 ) ) ;
aoi22d1 U624 ( .A1 ( \G3[0].sel_local[61] ) , .A2 ( HFSNET_23 ) , 
    .B1 ( \G2[2].sel_local[30] ) , .B2 ( HFSNET_71 ) , .ZN ( n365 ) ) ;
aoi22d1 U625 ( .A1 ( \G1[2].sel_local[15] ) , .A2 ( HFSNET_85 ) , 
    .B1 ( \G0[10].sel_local[7] ) , .B2 ( HFSNET_53 ) , .ZN ( n364 ) ) ;
aoi22d1 U626 ( .A1 ( \G3[0].sel_local[53] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[26] ) , .B2 ( HFSNET_71 ) , .ZN ( n367 ) ) ;
aoi22d1 U627 ( .A1 ( \G1[2].sel_local[13] ) , .A2 ( HFSNET_90 ) , 
    .B1 ( \G0[10].sel_local[6] ) , .B2 ( HFSNET_53 ) , .ZN ( n366 ) ) ;
aoi22d1 U628 ( .A1 ( \G3[0].sel_local[45] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[22] ) , .B2 ( HFSNET_71 ) , .ZN ( n369 ) ) ;
aoi22d1 U629 ( .A1 ( \G1[2].sel_local[11] ) , .A2 ( HFSNET_90 ) , 
    .B1 ( \G0[10].sel_local[5] ) , .B2 ( HFSNET_53 ) , .ZN ( n368 ) ) ;
aoi22d1 U630 ( .A1 ( \G3[0].sel_local[37] ) , .A2 ( HFSNET_23 ) , 
    .B1 ( \G2[2].sel_local[18] ) , .B2 ( HFSNET_65 ) , .ZN ( n371 ) ) ;
aoi22d1 U631 ( .A1 ( \G1[2].sel_local[9] ) , .A2 ( HFSNET_90 ) , 
    .B1 ( \G0[10].sel_local[4] ) , .B2 ( HFSNET_53 ) , .ZN ( n370 ) ) ;
aoi22d1 U632 ( .A1 ( \G3[0].sel_local[29] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[14] ) , .B2 ( HFSNET_63 ) , .ZN ( n373 ) ) ;
aoi22d1 U633 ( .A1 ( \G1[2].sel_local[7] ) , .A2 ( HFSNET_90 ) , 
    .B1 ( \G0[10].sel_local[3] ) , .B2 ( HFSNET_53 ) , .ZN ( n372 ) ) ;
aoi22d1 U634 ( .A1 ( \G3[0].sel_local[21] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[10] ) , .B2 ( HFSNET_63 ) , .ZN ( n375 ) ) ;
aoi22d1 U635 ( .A1 ( \G1[2].sel_local[5] ) , .A2 ( HFSNET_85 ) , 
    .B1 ( \G0[10].sel_local[2] ) , .B2 ( HFSNET_53 ) , .ZN ( n374 ) ) ;
aoi22d1 U636 ( .A1 ( \G3[0].sel_local[13] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[6] ) , .B2 ( HFSNET_71 ) , .ZN ( n377 ) ) ;
aoi22d1 U637 ( .A1 ( \G1[2].sel_local[3] ) , .A2 ( HFSNET_90 ) , 
    .B1 ( \G0[10].sel_local[1] ) , .B2 ( HFSNET_53 ) , .ZN ( n376 ) ) ;
aoi22d1 U638 ( .A1 ( \G3[0].sel_local[5] ) , .A2 ( HFSNET_30 ) , 
    .B1 ( \G2[2].sel_local[2] ) , .B2 ( HFSNET_63 ) , .ZN ( n379 ) ) ;
aoi22d1 U639 ( .A1 ( \G1[2].sel_local[1] ) , .A2 ( HFSNET_90 ) , 
    .B1 ( \G0[10].sel_local[0] ) , .B2 ( HFSNET_53 ) , .ZN ( n378 ) ) ;
aoi22d1 U640 ( .A1 ( \G3[0].sel_local[120] ) , .A2 ( HFSNET_22 ) , 
    .B1 ( \G2[0].sel_local[60] ) , .B2 ( HFSNET_66 ) , .ZN ( n381 ) ) ;
aoi22d1 U641 ( .A1 ( \G1[0].sel_local[30] ) , .A2 ( HFSNET_89 ) , 
    .B1 ( \G0[0].sel_local[15] ) , .B2 ( HFSNET_48 ) , .ZN ( n380 ) ) ;
aoi22d1 U642 ( .A1 ( \G3[1].sel_local[124] ) , .A2 ( HFSNET_35 ) , 
    .B1 ( \G2[1].sel_local[62] ) , .B2 ( HFSNET_56 ) , .ZN ( n383 ) ) ;
aoi22d1 U643 ( .A1 ( \G1[1].sel_local[31] ) , .A2 ( HFSNET_85 ) , 
    .B1 ( \G0[9].sel_local[15] ) , .B2 ( HFSNET_52 ) , .ZN ( n382 ) ) ;
aoi22d1 U644 ( .A1 ( \G3[1].sel_local[116] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[58] ) , .B2 ( HFSNET_60 ) , .ZN ( n385 ) ) ;
aoi22d1 U645 ( .A1 ( \G1[1].sel_local[29] ) , .A2 ( HFSNET_85 ) , 
    .B1 ( \G0[9].sel_local[14] ) , .B2 ( HFSNET_52 ) , .ZN ( n384 ) ) ;
aoi22d1 U646 ( .A1 ( \G3[1].sel_local[108] ) , .A2 ( HFSNET_35 ) , 
    .B1 ( \G2[1].sel_local[54] ) , .B2 ( HFSNET_61 ) , .ZN ( n387 ) ) ;
aoi22d1 U647 ( .A1 ( \G1[1].sel_local[27] ) , .A2 ( HFSNET_84 ) , 
    .B1 ( \G0[9].sel_local[13] ) , .B2 ( HFSNET_52 ) , .ZN ( n386 ) ) ;
aoi22d1 U648 ( .A1 ( \G3[1].sel_local[100] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[50] ) , .B2 ( HFSNET_56 ) , .ZN ( n389 ) ) ;
aoi22d1 U649 ( .A1 ( \G1[1].sel_local[25] ) , .A2 ( HFSNET_84 ) , 
    .B1 ( \G0[9].sel_local[12] ) , .B2 ( HFSNET_52 ) , .ZN ( n388 ) ) ;
aoi22d1 U650 ( .A1 ( \G3[1].sel_local[92] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[46] ) , .B2 ( HFSNET_60 ) , .ZN ( n391 ) ) ;
aoi22d1 U651 ( .A1 ( \G1[1].sel_local[23] ) , .A2 ( HFSNET_84 ) , 
    .B1 ( \G0[9].sel_local[11] ) , .B2 ( HFSNET_52 ) , .ZN ( n390 ) ) ;
aoi22d1 U652 ( .A1 ( \G3[1].sel_local[84] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[42] ) , .B2 ( HFSNET_60 ) , .ZN ( n393 ) ) ;
aoi22d1 U653 ( .A1 ( \G1[1].sel_local[21] ) , .A2 ( HFSNET_84 ) , 
    .B1 ( \G0[9].sel_local[10] ) , .B2 ( HFSNET_52 ) , .ZN ( n392 ) ) ;
aoi22d1 U654 ( .A1 ( \G3[1].sel_local[76] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[38] ) , .B2 ( HFSNET_60 ) , .ZN ( n395 ) ) ;
aoi22d1 U655 ( .A1 ( \G1[1].sel_local[19] ) , .A2 ( HFSNET_84 ) , 
    .B1 ( \G0[9].sel_local[9] ) , .B2 ( HFSNET_52 ) , .ZN ( n394 ) ) ;
aoi22d1 U656 ( .A1 ( \G3[1].sel_local[68] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[34] ) , .B2 ( HFSNET_60 ) , .ZN ( n397 ) ) ;
aoi22d1 U657 ( .A1 ( \G1[1].sel_local[17] ) , .A2 ( HFSNET_84 ) , 
    .B1 ( \G0[9].sel_local[8] ) , .B2 ( HFSNET_52 ) , .ZN ( n396 ) ) ;
aoi22d1 U658 ( .A1 ( \G3[1].sel_local[60] ) , .A2 ( HFSNET_35 ) , 
    .B1 ( \G2[1].sel_local[30] ) , .B2 ( HFSNET_61 ) , .ZN ( n399 ) ) ;
aoi22d1 U659 ( .A1 ( \G1[1].sel_local[15] ) , .A2 ( HFSNET_85 ) , 
    .B1 ( \G0[9].sel_local[7] ) , .B2 ( HFSNET_52 ) , .ZN ( n398 ) ) ;
aoi22d1 U660 ( .A1 ( \G3[1].sel_local[52] ) , .A2 ( HFSNET_35 ) , 
    .B1 ( \G2[1].sel_local[26] ) , .B2 ( HFSNET_61 ) , .ZN ( n401 ) ) ;
aoi22d1 U661 ( .A1 ( \G1[1].sel_local[13] ) , .A2 ( HFSNET_85 ) , 
    .B1 ( \G0[9].sel_local[6] ) , .B2 ( HFSNET_52 ) , .ZN ( n400 ) ) ;
aoi22d1 U662 ( .A1 ( \G3[0].sel_local[112] ) , .A2 ( HFSNET_22 ) , 
    .B1 ( \G2[0].sel_local[56] ) , .B2 ( n514 ) , .ZN ( n403 ) ) ;
aoi22d1 U663 ( .A1 ( \G1[0].sel_local[28] ) , .A2 ( HFSNET_89 ) , 
    .B1 ( \G0[0].sel_local[14] ) , .B2 ( HFSNET_48 ) , .ZN ( n402 ) ) ;
aoi22d1 U664 ( .A1 ( \G3[1].sel_local[44] ) , .A2 ( HFSNET_35 ) , 
    .B1 ( \G2[1].sel_local[22] ) , .B2 ( HFSNET_61 ) , .ZN ( n405 ) ) ;
aoi22d1 U665 ( .A1 ( \G1[1].sel_local[11] ) , .A2 ( HFSNET_85 ) , 
    .B1 ( \G0[9].sel_local[5] ) , .B2 ( HFSNET_52 ) , .ZN ( n404 ) ) ;
aoi22d1 U666 ( .A1 ( \G3[1].sel_local[36] ) , .A2 ( HFSNET_35 ) , 
    .B1 ( \G2[1].sel_local[18] ) , .B2 ( HFSNET_61 ) , .ZN ( n407 ) ) ;
aoi22d1 U667 ( .A1 ( \G1[1].sel_local[9] ) , .A2 ( HFSNET_85 ) , 
    .B1 ( \G0[9].sel_local[4] ) , .B2 ( HFSNET_52 ) , .ZN ( n406 ) ) ;
aoi22d1 U668 ( .A1 ( \G3[1].sel_local[28] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[14] ) , .B2 ( HFSNET_60 ) , .ZN ( n409 ) ) ;
aoi22d1 U669 ( .A1 ( \G1[1].sel_local[7] ) , .A2 ( HFSNET_85 ) , 
    .B1 ( \G0[9].sel_local[3] ) , .B2 ( HFSNET_52 ) , .ZN ( n408 ) ) ;
aoi22d1 U670 ( .A1 ( \G3[1].sel_local[20] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[10] ) , .B2 ( HFSNET_56 ) , .ZN ( n411 ) ) ;
aoi22d1 U671 ( .A1 ( \G1[1].sel_local[5] ) , .A2 ( HFSNET_85 ) , 
    .B1 ( \G0[9].sel_local[2] ) , .B2 ( HFSNET_52 ) , .ZN ( n410 ) ) ;
aoi22d1 U672 ( .A1 ( \G3[1].sel_local[12] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[6] ) , .B2 ( HFSNET_56 ) , .ZN ( n413 ) ) ;
aoi22d1 U673 ( .A1 ( \G1[1].sel_local[3] ) , .A2 ( HFSNET_85 ) , 
    .B1 ( \G0[9].sel_local[1] ) , .B2 ( HFSNET_52 ) , .ZN ( n412 ) ) ;
aoi22d1 U674 ( .A1 ( \G3[1].sel_local[4] ) , .A2 ( HFSNET_38 ) , 
    .B1 ( \G2[1].sel_local[2] ) , .B2 ( HFSNET_64 ) , .ZN ( n415 ) ) ;
aoi22d1 U675 ( .A1 ( \G1[1].sel_local[1] ) , .A2 ( HFSNET_85 ) , 
    .B1 ( \G0[9].sel_local[0] ) , .B2 ( HFSNET_52 ) , .ZN ( n414 ) ) ;
aoi22d1 U676 ( .A1 ( \G3[0].sel_local[124] ) , .A2 ( HFSNET_22 ) , 
    .B1 ( \G2[0].sel_local[62] ) , .B2 ( HFSNET_66 ) , .ZN ( n417 ) ) ;
aoi22d1 U677 ( .A1 ( \G1[0].sel_local[31] ) , .A2 ( HFSNET_88 ) , 
    .B1 ( \G0[8].sel_local[15] ) , .B2 ( HFSNET_46 ) , .ZN ( n416 ) ) ;
aoi22d1 U678 ( .A1 ( \G3[0].sel_local[116] ) , .A2 ( HFSNET_22 ) , 
    .B1 ( \G2[0].sel_local[58] ) , .B2 ( n514 ) , .ZN ( n419 ) ) ;
aoi22d1 U679 ( .A1 ( \G1[0].sel_local[29] ) , .A2 ( HFSNET_88 ) , 
    .B1 ( \G0[8].sel_local[14] ) , .B2 ( HFSNET_46 ) , .ZN ( n418 ) ) ;
aoi22d1 U680 ( .A1 ( \G3[0].sel_local[108] ) , .A2 ( HFSNET_22 ) , 
    .B1 ( \G2[0].sel_local[54] ) , .B2 ( n514 ) , .ZN ( n421 ) ) ;
aoi22d1 U681 ( .A1 ( \G1[0].sel_local[27] ) , .A2 ( HFSNET_88 ) , 
    .B1 ( \G0[8].sel_local[13] ) , .B2 ( HFSNET_46 ) , .ZN ( n420 ) ) ;
aoi22d1 U682 ( .A1 ( \G3[0].sel_local[100] ) , .A2 ( HFSNET_22 ) , 
    .B1 ( \G2[0].sel_local[50] ) , .B2 ( n514 ) , .ZN ( n423 ) ) ;
aoi22d1 U683 ( .A1 ( \G1[0].sel_local[25] ) , .A2 ( HFSNET_88 ) , 
    .B1 ( \G0[8].sel_local[12] ) , .B2 ( HFSNET_46 ) , .ZN ( n422 ) ) ;
aoi22d1 U684 ( .A1 ( \G3[0].sel_local[104] ) , .A2 ( HFSNET_22 ) , 
    .B1 ( \G2[0].sel_local[52] ) , .B2 ( n514 ) , .ZN ( n425 ) ) ;
aoi22d1 U685 ( .A1 ( \G1[0].sel_local[26] ) , .A2 ( HFSNET_88 ) , 
    .B1 ( \G0[0].sel_local[13] ) , .B2 ( HFSNET_47 ) , .ZN ( n424 ) ) ;
aoi22d1 U686 ( .A1 ( \G3[0].sel_local[92] ) , .A2 ( HFSNET_22 ) , 
    .B1 ( \G2[0].sel_local[46] ) , .B2 ( n514 ) , .ZN ( n427 ) ) ;
aoi22d1 U687 ( .A1 ( \G1[0].sel_local[23] ) , .A2 ( HFSNET_88 ) , 
    .B1 ( \G0[8].sel_local[11] ) , .B2 ( HFSNET_46 ) , .ZN ( n426 ) ) ;
aoi22d1 U688 ( .A1 ( \G3[0].sel_local[84] ) , .A2 ( HFSNET_22 ) , 
    .B1 ( \G2[0].sel_local[42] ) , .B2 ( n514 ) , .ZN ( n429 ) ) ;
aoi22d1 U689 ( .A1 ( \G1[0].sel_local[21] ) , .A2 ( HFSNET_88 ) , 
    .B1 ( \G0[8].sel_local[10] ) , .B2 ( HFSNET_46 ) , .ZN ( n428 ) ) ;
aoi22d1 U690 ( .A1 ( \G3[0].sel_local[76] ) , .A2 ( HFSNET_22 ) , 
    .B1 ( \G2[0].sel_local[38] ) , .B2 ( HFSNET_68 ) , .ZN ( n431 ) ) ;
aoi22d1 U691 ( .A1 ( \G1[0].sel_local[19] ) , .A2 ( HFSNET_88 ) , 
    .B1 ( \G0[8].sel_local[9] ) , .B2 ( HFSNET_46 ) , .ZN ( n430 ) ) ;
aoi22d1 U692 ( .A1 ( \G3[0].sel_local[68] ) , .A2 ( HFSNET_22 ) , 
    .B1 ( \G2[0].sel_local[34] ) , .B2 ( HFSNET_68 ) , .ZN ( n433 ) ) ;
aoi22d1 U693 ( .A1 ( \G1[0].sel_local[17] ) , .A2 ( HFSNET_88 ) , 
    .B1 ( \G0[8].sel_local[8] ) , .B2 ( HFSNET_46 ) , .ZN ( n432 ) ) ;
aoi22d1 U694 ( .A1 ( \G3[0].sel_local[60] ) , .A2 ( HFSNET_22 ) , 
    .B1 ( \G2[0].sel_local[30] ) , .B2 ( HFSNET_66 ) , .ZN ( n435 ) ) ;
aoi22d1 U695 ( .A1 ( \G1[0].sel_local[15] ) , .A2 ( HFSNET_88 ) , 
    .B1 ( \G0[8].sel_local[7] ) , .B2 ( HFSNET_46 ) , .ZN ( n434 ) ) ;
aoi22d1 U696 ( .A1 ( \G3[0].sel_local[52] ) , .A2 ( HFSNET_22 ) , 
    .B1 ( \G2[0].sel_local[26] ) , .B2 ( n514 ) , .ZN ( n437 ) ) ;
aoi22d1 U697 ( .A1 ( \G1[0].sel_local[13] ) , .A2 ( HFSNET_88 ) , 
    .B1 ( \G0[8].sel_local[6] ) , .B2 ( HFSNET_46 ) , .ZN ( n436 ) ) ;
aoi22d1 U698 ( .A1 ( \G3[0].sel_local[44] ) , .A2 ( HFSNET_22 ) , 
    .B1 ( \G2[0].sel_local[22] ) , .B2 ( n514 ) , .ZN ( n439 ) ) ;
aoi22d1 U699 ( .A1 ( \G1[0].sel_local[11] ) , .A2 ( HFSNET_88 ) , 
    .B1 ( \G0[8].sel_local[5] ) , .B2 ( HFSNET_46 ) , .ZN ( n438 ) ) ;
aoi22d1 U700 ( .A1 ( \G3[0].sel_local[36] ) , .A2 ( HFSNET_22 ) , 
    .B1 ( \G2[0].sel_local[18] ) , .B2 ( n514 ) , .ZN ( n441 ) ) ;
aoi22d1 U701 ( .A1 ( \G1[0].sel_local[9] ) , .A2 ( HFSNET_88 ) , 
    .B1 ( \G0[8].sel_local[4] ) , .B2 ( HFSNET_46 ) , .ZN ( n440 ) ) ;
aoi22d1 U702 ( .A1 ( \G3[0].sel_local[28] ) , .A2 ( HFSNET_22 ) , 
    .B1 ( \G2[0].sel_local[14] ) , .B2 ( HFSNET_68 ) , .ZN ( n443 ) ) ;
aoi22d1 U703 ( .A1 ( \G1[0].sel_local[7] ) , .A2 ( HFSNET_88 ) , 
    .B1 ( \G0[8].sel_local[3] ) , .B2 ( HFSNET_46 ) , .ZN ( n442 ) ) ;
aoi22d1 U704 ( .A1 ( \G3[0].sel_local[20] ) , .A2 ( HFSNET_22 ) , 
    .B1 ( \G2[0].sel_local[10] ) , .B2 ( n514 ) , .ZN ( n445 ) ) ;
aoi22d1 U705 ( .A1 ( \G1[0].sel_local[5] ) , .A2 ( HFSNET_88 ) , 
    .B1 ( \G0[8].sel_local[2] ) , .B2 ( HFSNET_46 ) , .ZN ( n444 ) ) ;
aoi22d1 U706 ( .A1 ( \G3[0].sel_local[96] ) , .A2 ( HFSNET_22 ) , 
    .B1 ( \G2[0].sel_local[48] ) , .B2 ( HFSNET_68 ) , .ZN ( n447 ) ) ;
aoi22d1 U707 ( .A1 ( \G1[0].sel_local[24] ) , .A2 ( HFSNET_88 ) , 
    .B1 ( \G0[0].sel_local[12] ) , .B2 ( HFSNET_47 ) , .ZN ( n446 ) ) ;
aoi22d1 U708 ( .A1 ( \G3[0].sel_local[12] ) , .A2 ( HFSNET_22 ) , 
    .B1 ( \G2[0].sel_local[6] ) , .B2 ( HFSNET_68 ) , .ZN ( n449 ) ) ;
aoi22d1 U709 ( .A1 ( \G1[0].sel_local[3] ) , .A2 ( HFSNET_88 ) , 
    .B1 ( \G0[8].sel_local[1] ) , .B2 ( HFSNET_46 ) , .ZN ( n448 ) ) ;
aoi22d1 U710 ( .A1 ( \G3[0].sel_local[4] ) , .A2 ( HFSNET_22 ) , 
    .B1 ( \G2[0].sel_local[2] ) , .B2 ( n514 ) , .ZN ( n451 ) ) ;
aoi22d1 U711 ( .A1 ( \G1[0].sel_local[1] ) , .A2 ( HFSNET_88 ) , 
    .B1 ( \G0[8].sel_local[0] ) , .B2 ( HFSNET_46 ) , .ZN ( n450 ) ) ;
aoi22d1 U712 ( .A1 ( \G3[1].sel_local[123] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[61] ) , .B2 ( HFSNET_57 ) , .ZN ( n453 ) ) ;
aoi22d1 U713 ( .A1 ( \G1[7].sel_local[30] ) , .A2 ( HFSNET_82 ) , 
    .B1 ( \G0[7].sel_local[15] ) , .B2 ( HFSNET_50 ) , .ZN ( n452 ) ) ;
aoi22d1 U714 ( .A1 ( \G3[1].sel_local[115] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[57] ) , .B2 ( HFSNET_57 ) , .ZN ( n455 ) ) ;
aoi22d1 U715 ( .A1 ( \G1[7].sel_local[28] ) , .A2 ( HFSNET_82 ) , 
    .B1 ( \G0[7].sel_local[14] ) , .B2 ( HFSNET_50 ) , .ZN ( n454 ) ) ;
aoi22d1 U716 ( .A1 ( \G3[1].sel_local[107] ) , .A2 ( HFSNET_34 ) , 
    .B1 ( \G2[3].sel_local[53] ) , .B2 ( HFSNET_60 ) , .ZN ( n457 ) ) ;
aoi22d1 U717 ( .A1 ( \G1[7].sel_local[26] ) , .A2 ( HFSNET_82 ) , 
    .B1 ( \G0[7].sel_local[13] ) , .B2 ( HFSNET_50 ) , .ZN ( n456 ) ) ;
aoi22d1 U718 ( .A1 ( \G3[1].sel_local[99] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[49] ) , .B2 ( HFSNET_59 ) , .ZN ( n459 ) ) ;
aoi22d1 U719 ( .A1 ( \G1[7].sel_local[24] ) , .A2 ( HFSNET_82 ) , 
    .B1 ( \G0[7].sel_local[12] ) , .B2 ( HFSNET_50 ) , .ZN ( n458 ) ) ;
aoi22d1 U720 ( .A1 ( \G3[1].sel_local[91] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[45] ) , .B2 ( HFSNET_58 ) , .ZN ( n461 ) ) ;
aoi22d1 U721 ( .A1 ( \G1[7].sel_local[22] ) , .A2 ( HFSNET_82 ) , 
    .B1 ( \G0[7].sel_local[11] ) , .B2 ( HFSNET_50 ) , .ZN ( n460 ) ) ;
aoi22d1 U722 ( .A1 ( \G3[1].sel_local[83] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[41] ) , .B2 ( HFSNET_58 ) , .ZN ( n463 ) ) ;
aoi22d1 U723 ( .A1 ( \G1[7].sel_local[20] ) , .A2 ( HFSNET_82 ) , 
    .B1 ( \G0[7].sel_local[10] ) , .B2 ( HFSNET_50 ) , .ZN ( n462 ) ) ;
aoi22d1 U724 ( .A1 ( \G3[1].sel_local[75] ) , .A2 ( HFSNET_34 ) , 
    .B1 ( \G2[3].sel_local[37] ) , .B2 ( HFSNET_60 ) , .ZN ( n465 ) ) ;
aoi22d1 U725 ( .A1 ( \G1[7].sel_local[18] ) , .A2 ( HFSNET_82 ) , 
    .B1 ( \G0[7].sel_local[9] ) , .B2 ( HFSNET_50 ) , .ZN ( n464 ) ) ;
aoi22d1 U726 ( .A1 ( \G3[1].sel_local[67] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[33] ) , .B2 ( HFSNET_57 ) , .ZN ( n467 ) ) ;
aoi22d1 U727 ( .A1 ( \G1[7].sel_local[16] ) , .A2 ( HFSNET_82 ) , 
    .B1 ( \G0[7].sel_local[8] ) , .B2 ( HFSNET_50 ) , .ZN ( n466 ) ) ;
aoi22d1 U728 ( .A1 ( \G3[0].sel_local[88] ) , .A2 ( HFSNET_22 ) , 
    .B1 ( \G2[0].sel_local[44] ) , .B2 ( n514 ) , .ZN ( n469 ) ) ;
aoi22d1 U729 ( .A1 ( \G1[0].sel_local[22] ) , .A2 ( HFSNET_89 ) , 
    .B1 ( \G0[0].sel_local[11] ) , .B2 ( HFSNET_47 ) , .ZN ( n468 ) ) ;
aoi22d1 U730 ( .A1 ( \G3[1].sel_local[59] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[29] ) , .B2 ( HFSNET_59 ) , .ZN ( n471 ) ) ;
aoi22d1 U731 ( .A1 ( \G1[7].sel_local[14] ) , .A2 ( HFSNET_82 ) , 
    .B1 ( \G0[7].sel_local[7] ) , .B2 ( HFSNET_50 ) , .ZN ( n470 ) ) ;
aoi22d1 U732 ( .A1 ( \G3[1].sel_local[51] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[25] ) , .B2 ( HFSNET_57 ) , .ZN ( n473 ) ) ;
aoi22d1 U733 ( .A1 ( \G1[7].sel_local[12] ) , .A2 ( HFSNET_82 ) , 
    .B1 ( \G0[7].sel_local[6] ) , .B2 ( HFSNET_50 ) , .ZN ( n472 ) ) ;
aoi22d1 U734 ( .A1 ( \G3[1].sel_local[43] ) , .A2 ( HFSNET_34 ) , 
    .B1 ( \G2[3].sel_local[21] ) , .B2 ( HFSNET_60 ) , .ZN ( n475 ) ) ;
aoi22d1 U735 ( .A1 ( \G1[7].sel_local[10] ) , .A2 ( HFSNET_82 ) , 
    .B1 ( \G0[7].sel_local[5] ) , .B2 ( HFSNET_50 ) , .ZN ( n474 ) ) ;
aoi22d1 U736 ( .A1 ( \G3[1].sel_local[35] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[17] ) , .B2 ( HFSNET_59 ) , .ZN ( n477 ) ) ;
aoi22d1 U737 ( .A1 ( \G1[7].sel_local[8] ) , .A2 ( HFSNET_82 ) , 
    .B1 ( \G0[7].sel_local[4] ) , .B2 ( HFSNET_50 ) , .ZN ( n476 ) ) ;
aoi22d1 U738 ( .A1 ( \G3[1].sel_local[27] ) , .A2 ( HFSNET_33 ) , 
    .B1 ( \G2[3].sel_local[13] ) , .B2 ( HFSNET_58 ) , .ZN ( n479 ) ) ;
aoi22d1 U739 ( .A1 ( \G1[7].sel_local[6] ) , .A2 ( HFSNET_81 ) , 
    .B1 ( \G0[7].sel_local[3] ) , .B2 ( HFSNET_51 ) , .ZN ( n478 ) ) ;
aoi22d1 U740 ( .A1 ( \G3[1].sel_local[19] ) , .A2 ( HFSNET_34 ) , 
    .B1 ( \G2[3].sel_local[9] ) , .B2 ( HFSNET_58 ) , .ZN ( n481 ) ) ;
aoi22d1 U741 ( .A1 ( \G1[7].sel_local[4] ) , .A2 ( HFSNET_81 ) , 
    .B1 ( \G0[7].sel_local[2] ) , .B2 ( HFSNET_51 ) , .ZN ( n480 ) ) ;
aoi22d1 U742 ( .A1 ( \G3[1].sel_local[11] ) , .A2 ( HFSNET_34 ) , 
    .B1 ( \G2[3].sel_local[5] ) , .B2 ( HFSNET_60 ) , .ZN ( n483 ) ) ;
aoi22d1 U743 ( .A1 ( \G1[7].sel_local[2] ) , .A2 ( HFSNET_81 ) , 
    .B1 ( \G0[7].sel_local[1] ) , .B2 ( HFSNET_51 ) , .ZN ( n482 ) ) ;
aoi22d1 U744 ( .A1 ( \G3[1].sel_local[3] ) , .A2 ( HFSNET_34 ) , 
    .B1 ( \G2[3].sel_local[1] ) , .B2 ( HFSNET_60 ) , .ZN ( n485 ) ) ;
aoi22d1 U745 ( .A1 ( \G1[7].sel_local[0] ) , .A2 ( HFSNET_81 ) , 
    .B1 ( \G0[7].sel_local[0] ) , .B2 ( HFSNET_51 ) , .ZN ( n484 ) ) ;
aoi22d1 U746 ( .A1 ( \G3[0].sel_local[123] ) , .A2 ( HFSNET_23 ) , 
    .B1 ( \G2[2].sel_local[61] ) , .B2 ( n514 ) , .ZN ( n487 ) ) ;
aoi22d1 U747 ( .A1 ( \G1[6].sel_local[30] ) , .A2 ( HFSNET_75 ) , 
    .B1 ( \G0[6].sel_local[15] ) , .B2 ( HFSNET_40 ) , .ZN ( n486 ) ) ;
aoi22d1 U748 ( .A1 ( \G3[0].sel_local[115] ) , .A2 ( HFSNET_23 ) , 
    .B1 ( \G2[2].sel_local[57] ) , .B2 ( HFSNET_65 ) , .ZN ( n489 ) ) ;
aoi22d1 U749 ( .A1 ( \G1[6].sel_local[28] ) , .A2 ( HFSNET_75 ) , 
    .B1 ( \G0[6].sel_local[14] ) , .B2 ( HFSNET_40 ) , .ZN ( n488 ) ) ;
aoi22d1 U750 ( .A1 ( \G3[0].sel_local[80] ) , .A2 ( HFSNET_22 ) , 
    .B1 ( \G2[0].sel_local[40] ) , .B2 ( n514 ) , .ZN ( n491 ) ) ;
aoi22d1 U751 ( .A1 ( \G1[0].sel_local[20] ) , .A2 ( n515 ) , 
    .B1 ( \G0[0].sel_local[10] ) , .B2 ( HFSNET_47 ) , .ZN ( n490 ) ) ;
aoi22d1 U752 ( .A1 ( \G3[0].sel_local[107] ) , .A2 ( HFSNET_23 ) , 
    .B1 ( \G2[2].sel_local[53] ) , .B2 ( HFSNET_65 ) , .ZN ( n493 ) ) ;
aoi22d1 U753 ( .A1 ( \G1[6].sel_local[26] ) , .A2 ( HFSNET_75 ) , 
    .B1 ( \G0[6].sel_local[13] ) , .B2 ( HFSNET_40 ) , .ZN ( n492 ) ) ;
aoi22d1 U754 ( .A1 ( \G3[0].sel_local[99] ) , .A2 ( HFSNET_23 ) , 
    .B1 ( \G2[2].sel_local[49] ) , .B2 ( HFSNET_65 ) , .ZN ( n495 ) ) ;
aoi22d1 U755 ( .A1 ( \G1[6].sel_local[24] ) , .A2 ( HFSNET_75 ) , 
    .B1 ( \G0[6].sel_local[12] ) , .B2 ( HFSNET_40 ) , .ZN ( n494 ) ) ;
aoi22d1 U756 ( .A1 ( \G3[0].sel_local[91] ) , .A2 ( HFSNET_23 ) , 
    .B1 ( \G2[2].sel_local[45] ) , .B2 ( HFSNET_65 ) , .ZN ( n497 ) ) ;
aoi22d1 U757 ( .A1 ( \G1[6].sel_local[22] ) , .A2 ( HFSNET_75 ) , 
    .B1 ( \G0[6].sel_local[11] ) , .B2 ( HFSNET_40 ) , .ZN ( n496 ) ) ;
aoi22d1 U758 ( .A1 ( \G3[0].sel_local[83] ) , .A2 ( HFSNET_23 ) , 
    .B1 ( \G2[2].sel_local[41] ) , .B2 ( HFSNET_65 ) , .ZN ( n499 ) ) ;
aoi22d1 U759 ( .A1 ( \G1[6].sel_local[20] ) , .A2 ( HFSNET_75 ) , 
    .B1 ( \G0[6].sel_local[10] ) , .B2 ( HFSNET_40 ) , .ZN ( n498 ) ) ;
aoi22d1 U760 ( .A1 ( \G3[0].sel_local[75] ) , .A2 ( HFSNET_29 ) , 
    .B1 ( \G2[2].sel_local[37] ) , .B2 ( HFSNET_69 ) , .ZN ( n501 ) ) ;
aoi22d1 U761 ( .A1 ( \G1[6].sel_local[18] ) , .A2 ( HFSNET_75 ) , 
    .B1 ( \G0[6].sel_local[9] ) , .B2 ( HFSNET_40 ) , .ZN ( n500 ) ) ;
aoi22d1 U762 ( .A1 ( \G3[0].sel_local[67] ) , .A2 ( HFSNET_23 ) , 
    .B1 ( \G2[2].sel_local[33] ) , .B2 ( n514 ) , .ZN ( n503 ) ) ;
aoi22d1 U763 ( .A1 ( \G1[6].sel_local[16] ) , .A2 ( HFSNET_75 ) , 
    .B1 ( \G0[6].sel_local[8] ) , .B2 ( HFSNET_40 ) , .ZN ( n502 ) ) ;
aoi22d1 U764 ( .A1 ( \G3[0].sel_local[59] ) , .A2 ( HFSNET_23 ) , 
    .B1 ( \G2[2].sel_local[29] ) , .B2 ( HFSNET_65 ) , .ZN ( n505 ) ) ;
aoi22d1 U765 ( .A1 ( \G1[6].sel_local[14] ) , .A2 ( HFSNET_75 ) , 
    .B1 ( \G0[6].sel_local[7] ) , .B2 ( HFSNET_40 ) , .ZN ( n504 ) ) ;
aoi22d1 U766 ( .A1 ( \G3[0].sel_local[51] ) , .A2 ( HFSNET_23 ) , 
    .B1 ( \G2[2].sel_local[25] ) , .B2 ( n514 ) , .ZN ( n507 ) ) ;
aoi22d1 U767 ( .A1 ( \G1[6].sel_local[12] ) , .A2 ( HFSNET_75 ) , 
    .B1 ( \G0[6].sel_local[6] ) , .B2 ( HFSNET_40 ) , .ZN ( n506 ) ) ;
aoi22d1 U768 ( .A1 ( \G3[0].sel_local[43] ) , .A2 ( HFSNET_22 ) , 
    .B1 ( \G2[2].sel_local[21] ) , .B2 ( n514 ) , .ZN ( n509 ) ) ;
aoi22d1 U769 ( .A1 ( \G1[6].sel_local[10] ) , .A2 ( HFSNET_75 ) , 
    .B1 ( \G0[6].sel_local[5] ) , .B2 ( HFSNET_40 ) , .ZN ( n508 ) ) ;
aoi22d1 U770 ( .A1 ( \G3[0].sel_local[35] ) , .A2 ( HFSNET_23 ) , 
    .B1 ( \G2[2].sel_local[17] ) , .B2 ( n514 ) , .ZN ( n511 ) ) ;
aoi22d1 U771 ( .A1 ( \G1[6].sel_local[8] ) , .A2 ( HFSNET_75 ) , 
    .B1 ( \G0[6].sel_local[4] ) , .B2 ( HFSNET_40 ) , .ZN ( n510 ) ) ;
aoi22d1 U772 ( .A1 ( \G3[0].sel_local[0] ) , .A2 ( HFSNET_22 ) , 
    .B1 ( \G2[0].sel_local[0] ) , .B2 ( n514 ) , .ZN ( n513 ) ) ;
aoi22d1 U773 ( .A1 ( \G1[0].sel_local[0] ) , .A2 ( n515 ) , 
    .B1 ( \G0[0].sel_local[0] ) , .B2 ( HFSNET_47 ) , .ZN ( n512 ) ) ;
addr_counter_WIDTH4_MAX_COUNT15_0 \G0[0].U0 ( .clk ( HFSNET_19 ) , 
    .rst ( HFSNET_112 ) , .en ( HFSNET_47 ) ,
    .sensor_sel ( { \G0[0].sel_local[15] , \G0[0].sel_local[14] , 
        \G0[0].sel_local[13] , \G0[0].sel_local[12] , \G0[0].sel_local[11] , 
        \G0[0].sel_local[10] , \G0[0].sel_local[9] , \G0[0].sel_local[8] , 
        \G0[0].sel_local[7] , \G0[0].sel_local[6] , \G0[0].sel_local[5] , 
        \G0[0].sel_local[4] , \G0[0].sel_local[3] , \G0[0].sel_local[2] , 
        \G0[0].sel_local[1] , \G0[0].sel_local[0] } ) ,
    .HFSNET_0 ( HFSNET_20 ) , .HFSNET_1 ( HFSNET_21 ) , 
    .HFSNET_2 ( HFSNET_116 ) , .HFSNET_3 ( HFSNET_117 ) , 
    .HFSNET_4 ( HFSNET_118 ) , .HFSNET_5 ( HFSNET_121 ) ) ;
addr_counter_WIDTH4_MAX_COUNT15_15 \G0[1].U0 ( .clk ( HFSNET_13 ) , 
    .rst ( HFSNET_101 ) , .en ( HFSNET_45 ) ,
    .sensor_sel ( { \G0[1].sel_local[15] , \G0[1].sel_local[14] , 
        \G0[1].sel_local[13] , \G0[1].sel_local[12] , \G0[1].sel_local[11] , 
        \G0[1].sel_local[10] , \G0[1].sel_local[9] , \G0[1].sel_local[8] , 
        \G0[1].sel_local[7] , \G0[1].sel_local[6] , \G0[1].sel_local[5] , 
        \G0[1].sel_local[4] , \G0[1].sel_local[3] , \G0[1].sel_local[2] , 
        \G0[1].sel_local[1] , \G0[1].sel_local[0] } ) ,
    .HFSNET_0 ( HFSNET_15 ) , .HFSNET_1 ( HFSNET_123 ) , 
    .HFSNET_2 ( HFSNET_124 ) ) ;
addr_counter_WIDTH4_MAX_COUNT15_14 \G0[2].U0 ( .clk ( HFSNET_9 ) , 
    .rst ( HFSNET_116 ) , .en ( HFSNET_48 ) ,
    .sensor_sel ( { \G0[2].sel_local[15] , \G0[2].sel_local[14] , 
        \G0[2].sel_local[13] , \G0[2].sel_local[12] , \G0[2].sel_local[11] , 
        \G0[2].sel_local[10] , \G0[2].sel_local[9] , \G0[2].sel_local[8] , 
        \G0[2].sel_local[7] , \G0[2].sel_local[6] , \G0[2].sel_local[5] , 
        \G0[2].sel_local[4] , \G0[2].sel_local[3] , \G0[2].sel_local[2] , 
        \G0[2].sel_local[1] , \G0[2].sel_local[0] } ) ,
    .HFSNET_0 ( HFSNET_10 ) , .HFSNET_1 ( HFSNET_121 ) , 
    .HFSNET_2 ( HFSNET_122 ) , .HFSNET_3 ( HFSNET_123 ) ) ;
addr_counter_WIDTH4_MAX_COUNT15_13 \G0[3].U0 ( .clk ( HFSNET_7 ) , 
    .rst ( HFSNET_100 ) , .en ( HFSNET_55 ) ,
    .sensor_sel ( { \G0[3].sel_local[15] , \G0[3].sel_local[14] , 
        \G0[3].sel_local[13] , \G0[3].sel_local[12] , \G0[3].sel_local[11] , 
        \G0[3].sel_local[10] , \G0[3].sel_local[9] , \G0[3].sel_local[8] , 
        \G0[3].sel_local[7] , \G0[3].sel_local[6] , \G0[3].sel_local[5] , 
        \G0[3].sel_local[4] , \G0[3].sel_local[3] , \G0[3].sel_local[2] , 
        \G0[3].sel_local[1] , \G0[3].sel_local[0] } ) ,
    .HFSNET_0 ( HFSNET_101 ) , .HFSNET_1 ( HFSNET_103 ) ) ;
addr_counter_WIDTH4_MAX_COUNT15_12 \G0[4].U0 ( .clk ( f_clk[4] ) , 
    .rst ( HFSNET_127 ) , .en ( HFSNET_41 ) ,
    .sensor_sel ( { \G0[4].sel_local[15] , \G0[4].sel_local[14] , 
        \G0[4].sel_local[13] , \G0[4].sel_local[12] , \G0[4].sel_local[11] , 
        \G0[4].sel_local[10] , \G0[4].sel_local[9] , \G0[4].sel_local[8] , 
        \G0[4].sel_local[7] , \G0[4].sel_local[6] , \G0[4].sel_local[5] , 
        \G0[4].sel_local[4] , \G0[4].sel_local[3] , \G0[4].sel_local[2] , 
        \G0[4].sel_local[1] , \G0[4].sel_local[0] } ) ,
    .HFSNET_0 ( HFSNET_6 ) , .HFSNET_1 ( HFSNET_128 ) , 
    .HFSNET_2 ( HFSNET_129 ) ) ;
addr_counter_WIDTH4_MAX_COUNT15_11 \G0[5].U0 ( .clk ( HFSNET_3 ) , 
    .rst ( HFSNET_130 ) , .en ( HFSNET_39 ) ,
    .sensor_sel ( { \G0[5].sel_local[15] , \G0[5].sel_local[14] , 
        \G0[5].sel_local[13] , \G0[5].sel_local[12] , \G0[5].sel_local[11] , 
        \G0[5].sel_local[10] , \G0[5].sel_local[9] , \G0[5].sel_local[8] , 
        \G0[5].sel_local[7] , \G0[5].sel_local[6] , \G0[5].sel_local[5] , 
        \G0[5].sel_local[4] , \G0[5].sel_local[3] , \G0[5].sel_local[2] , 
        \G0[5].sel_local[1] , \G0[5].sel_local[0] } ) ,
    .HFSNET_0 ( HFSNET_43 ) , .HFSNET_1 ( HFSNET_133 ) , 
    .HFSNET_2 ( HFSNET_135 ) ) ;
addr_counter_WIDTH4_MAX_COUNT15_10 \G0[6].U0 ( .clk ( f_clk[6] ) , 
    .rst ( HFSNET_126 ) , .en ( HFSNET_40 ) ,
    .sensor_sel ( { \G0[6].sel_local[15] , \G0[6].sel_local[14] , 
        \G0[6].sel_local[13] , \G0[6].sel_local[12] , \G0[6].sel_local[11] , 
        \G0[6].sel_local[10] , \G0[6].sel_local[9] , \G0[6].sel_local[8] , 
        \G0[6].sel_local[7] , \G0[6].sel_local[6] , \G0[6].sel_local[5] , 
        \G0[6].sel_local[4] , \G0[6].sel_local[3] , \G0[6].sel_local[2] , 
        \G0[6].sel_local[1] , \G0[6].sel_local[0] } ) ,
    .HFSNET_0 ( HFSNET_42 ) , .HFSNET_1 ( HFSNET_129 ) , 
    .HFSNET_2 ( HFSNET_131 ) ) ;
addr_counter_WIDTH4_MAX_COUNT15_9 \G0[7].U0 ( .clk ( HFSNET_0 ) , 
    .rst ( HFSNET_96 ) , .en ( HFSNET_50 ) ,
    .sensor_sel ( { \G0[7].sel_local[15] , \G0[7].sel_local[14] , 
        \G0[7].sel_local[13] , \G0[7].sel_local[12] , \G0[7].sel_local[11] , 
        \G0[7].sel_local[10] , \G0[7].sel_local[9] , \G0[7].sel_local[8] , 
        \G0[7].sel_local[7] , \G0[7].sel_local[6] , \G0[7].sel_local[5] , 
        \G0[7].sel_local[4] , \G0[7].sel_local[3] , \G0[7].sel_local[2] , 
        \G0[7].sel_local[1] , \G0[7].sel_local[0] } ) ,
    .HFSNET_0 ( HFSNET_51 ) , .HFSNET_1 ( HFSNET_97 ) ) ;
addr_counter_WIDTH4_MAX_COUNT15_8 \G0[8].U0 ( .clk ( f_clk[8] ) , 
    .rst ( HFSNET_112 ) , .en ( HFSNET_46 ) ,
    .sensor_sel ( { \G0[8].sel_local[15] , \G0[8].sel_local[14] , 
        \G0[8].sel_local[13] , \G0[8].sel_local[12] , \G0[8].sel_local[11] , 
        \G0[8].sel_local[10] , \G0[8].sel_local[9] , \G0[8].sel_local[8] , 
        \G0[8].sel_local[7] , \G0[8].sel_local[6] , \G0[8].sel_local[5] , 
        \G0[8].sel_local[4] , \G0[8].sel_local[3] , \G0[8].sel_local[2] , 
        \G0[8].sel_local[1] , \G0[8].sel_local[0] } ) ,
    .HFSNET_0 ( HFSNET_113 ) , .HFSNET_1 ( HFSNET_114 ) ) ;
addr_counter_WIDTH4_MAX_COUNT15_7 \G0[9].U0 ( .clk ( f_clk[9] ) , 
    .rst ( HFSNET_94 ) , .en ( HFSNET_49 ) ,
    .sensor_sel ( { \G0[9].sel_local[15] , \G0[9].sel_local[14] , 
        \G0[9].sel_local[13] , \G0[9].sel_local[12] , \G0[9].sel_local[11] , 
        \G0[9].sel_local[10] , \G0[9].sel_local[9] , \G0[9].sel_local[8] , 
        \G0[9].sel_local[7] , \G0[9].sel_local[6] , \G0[9].sel_local[5] , 
        \G0[9].sel_local[4] , \G0[9].sel_local[3] , \G0[9].sel_local[2] , 
        \G0[9].sel_local[1] , \G0[9].sel_local[0] } ) ,
    .HFSNET_0 ( HFSNET_52 ) , .HFSNET_1 ( HFSNET_95 ) , 
    .HFSNET_2 ( HFSNET_100 ) ) ;
addr_counter_WIDTH4_MAX_COUNT15_6 \G0[10].U0 ( .clk ( f_clk[10] ) , 
    .rst ( HFSNET_95 ) , .en ( HFSNET_53 ) ,
    .sensor_sel ( { \G0[10].sel_local[15] , \G0[10].sel_local[14] , 
        \G0[10].sel_local[13] , \G0[10].sel_local[12] , 
        \G0[10].sel_local[11] , \G0[10].sel_local[10] , \G0[10].sel_local[9] , 
        \G0[10].sel_local[8] , \G0[10].sel_local[7] , \G0[10].sel_local[6] , 
        \G0[10].sel_local[5] , \G0[10].sel_local[4] , \G0[10].sel_local[3] , 
        \G0[10].sel_local[2] , \G0[10].sel_local[1] , \G0[10].sel_local[0] } ) ,
    .HFSNET_0 ( HFSNET_122 ) ) ;
addr_counter_WIDTH4_MAX_COUNT15_5 \G0[11].U0 ( .clk ( f_clk[11] ) , 
    .rst ( HFSNET_94 ) , .en ( HFSNET_49 ) ,
    .sensor_sel ( { \G0[11].sel_local[15] , \G0[11].sel_local[14] , 
        \G0[11].sel_local[13] , \G0[11].sel_local[12] , 
        \G0[11].sel_local[11] , \G0[11].sel_local[10] , \G0[11].sel_local[9] , 
        \G0[11].sel_local[8] , \G0[11].sel_local[7] , \G0[11].sel_local[6] , 
        \G0[11].sel_local[5] , \G0[11].sel_local[4] , \G0[11].sel_local[3] , 
        \G0[11].sel_local[2] , \G0[11].sel_local[1] , \G0[11].sel_local[0] } ) ,
    .HFSNET_0 ( HFSNET_96 ) ) ;
addr_counter_WIDTH4_MAX_COUNT15_4 \G0[12].U0 ( .clk ( f_clk[12] ) , 
    .rst ( HFSNET_105 ) , .en ( HFSNET_42 ) ,
    .sensor_sel ( { \G0[12].sel_local[15] , \G0[12].sel_local[14] , 
        \G0[12].sel_local[13] , \G0[12].sel_local[12] , 
        \G0[12].sel_local[11] , \G0[12].sel_local[10] , \G0[12].sel_local[9] , 
        \G0[12].sel_local[8] , \G0[12].sel_local[7] , \G0[12].sel_local[6] , 
        \G0[12].sel_local[5] , \G0[12].sel_local[4] , \G0[12].sel_local[3] , 
        \G0[12].sel_local[2] , \G0[12].sel_local[1] , \G0[12].sel_local[0] } ) ,
    .HFSNET_0 ( HFSNET_110 ) , .HFSNET_1 ( HFSNET_129 ) , 
    .HFSNET_2 ( HFSNET_111 ) , .HFSNET_3 ( HFSNET_131 ) ) ;
addr_counter_WIDTH4_MAX_COUNT15_3 \G0[13].U0 ( .clk ( f_clk[13] ) , 
    .rst ( HFSNET_104 ) , .en ( HFSNET_44 ) ,
    .sensor_sel ( { \G0[13].sel_local[15] , \G0[13].sel_local[14] , 
        \G0[13].sel_local[13] , \G0[13].sel_local[12] , 
        \G0[13].sel_local[11] , \G0[13].sel_local[10] , \G0[13].sel_local[9] , 
        \G0[13].sel_local[8] , \G0[13].sel_local[7] , \G0[13].sel_local[6] , 
        \G0[13].sel_local[5] , \G0[13].sel_local[4] , \G0[13].sel_local[3] , 
        \G0[13].sel_local[2] , \G0[13].sel_local[1] , \G0[13].sel_local[0] } ) ,
    .HFSNET_0 ( HFSNET_136 ) , .HFSNET_1 ( HFSNET_137 ) ) ;
addr_counter_WIDTH4_MAX_COUNT15_2 \G0[14].U0 ( .clk ( f_clk[14] ) , 
    .rst ( HFSNET_119 ) , .en ( HFSNET_39 ) ,
    .sensor_sel ( { \G0[14].sel_local[15] , \G0[14].sel_local[14] , 
        \G0[14].sel_local[13] , \G0[14].sel_local[12] , 
        \G0[14].sel_local[11] , \G0[14].sel_local[10] , \G0[14].sel_local[9] , 
        \G0[14].sel_local[8] , \G0[14].sel_local[7] , \G0[14].sel_local[6] , 
        \G0[14].sel_local[5] , \G0[14].sel_local[4] , \G0[14].sel_local[3] , 
        \G0[14].sel_local[2] , \G0[14].sel_local[1] , \G0[14].sel_local[0] } ) ,
    .HFSNET_0 ( HFSNET_120 ) , .HFSNET_1 ( HFSNET_130 ) , 
    .HFSNET_2 ( HFSNET_134 ) , .HFSNET_3 ( HFSNET_135 ) ) ;
addr_counter_WIDTH4_MAX_COUNT15_1 \G0[15].U0 ( .clk ( f_clk[15] ) , 
    .rst ( HFSNET_92 ) , .en ( HFSNET_54 ) ,
    .sensor_sel ( { \G0[15].sel_local[15] , \G0[15].sel_local[14] , 
        \G0[15].sel_local[13] , \G0[15].sel_local[12] , 
        \G0[15].sel_local[11] , \G0[15].sel_local[10] , \G0[15].sel_local[9] , 
        \G0[15].sel_local[8] , \G0[15].sel_local[7] , \G0[15].sel_local[6] , 
        \G0[15].sel_local[5] , \G0[15].sel_local[4] , \G0[15].sel_local[3] , 
        \G0[15].sel_local[2] , \G0[15].sel_local[1] , \G0[15].sel_local[0] } ) ,
    .HFSNET_0 ( HFSNET_106 ) ) ;
addr_counter_WIDTH5_MAX_COUNT31_0 \G1[0].U1 ( .clk ( HFSNET_19 ) , 
    .rst ( HFSNET_112 ) , .en ( HFSNET_88 ) ,
    .sensor_sel ( { \G1[0].sel_local[31] , \G1[0].sel_local[30] , 
        \G1[0].sel_local[29] , \G1[0].sel_local[28] , \G1[0].sel_local[27] , 
        \G1[0].sel_local[26] , \G1[0].sel_local[25] , \G1[0].sel_local[24] , 
        \G1[0].sel_local[23] , \G1[0].sel_local[22] , \G1[0].sel_local[21] , 
        \G1[0].sel_local[20] , \G1[0].sel_local[19] , \G1[0].sel_local[18] , 
        \G1[0].sel_local[17] , \G1[0].sel_local[16] , \G1[0].sel_local[15] , 
        \G1[0].sel_local[14] , \G1[0].sel_local[13] , \G1[0].sel_local[12] , 
        \G1[0].sel_local[11] , \G1[0].sel_local[10] , \G1[0].sel_local[9] , 
        \G1[0].sel_local[8] , \G1[0].sel_local[7] , \G1[0].sel_local[6] , 
        \G1[0].sel_local[5] , \G1[0].sel_local[4] , \G1[0].sel_local[3] , 
        \G1[0].sel_local[2] , \G1[0].sel_local[1] , \G1[0].sel_local[0] } ) ,
    .HFSNET_0 ( HFSNET_20 ) , .HFSNET_1 ( HFSNET_89 ) , 
    .HFSNET_2 ( HFSNET_113 ) , .HFSNET_3 ( HFSNET_114 ) , 
    .HFSNET_4 ( HFSNET_121 ) ) ;
addr_counter_WIDTH5_MAX_COUNT31_7 \G1[1].U1 ( .clk ( HFSNET_13 ) , 
    .rst ( HFSNET_95 ) , .en ( HFSNET_85 ) ,
    .sensor_sel ( { \G1[1].sel_local[31] , \G1[1].sel_local[30] , 
        \G1[1].sel_local[29] , \G1[1].sel_local[28] , \G1[1].sel_local[27] , 
        \G1[1].sel_local[26] , \G1[1].sel_local[25] , \G1[1].sel_local[24] , 
        \G1[1].sel_local[23] , \G1[1].sel_local[22] , \G1[1].sel_local[21] , 
        \G1[1].sel_local[20] , \G1[1].sel_local[19] , \G1[1].sel_local[18] , 
        \G1[1].sel_local[17] , \G1[1].sel_local[16] , \G1[1].sel_local[15] , 
        \G1[1].sel_local[14] , \G1[1].sel_local[13] , \G1[1].sel_local[12] , 
        \G1[1].sel_local[11] , \G1[1].sel_local[10] , \G1[1].sel_local[9] , 
        \G1[1].sel_local[8] , \G1[1].sel_local[7] , \G1[1].sel_local[6] , 
        \G1[1].sel_local[5] , \G1[1].sel_local[4] , \G1[1].sel_local[3] , 
        \G1[1].sel_local[2] , \G1[1].sel_local[1] , \G1[1].sel_local[0] } ) ,
    .HFSNET_1 ( HFSNET_15 ) , .HFSNET_2 ( HFSNET_86 ) , 
    .HFSNET_3 ( HFSNET_100 ) , .HFSNET_4 ( HFSNET_101 ) , 
    .HFSNET_5 ( HFSNET_122 ) , .HFSNET_6 ( HFSNET_123 ) ) ;
addr_counter_WIDTH5_MAX_COUNT31_6 \G1[2].U1 ( .clk ( HFSNET_10 ) , 
    .rst ( HFSNET_121 ) , .en ( HFSNET_87 ) ,
    .sensor_sel ( { \G1[2].sel_local[31] , \G1[2].sel_local[30] , 
        \G1[2].sel_local[29] , \G1[2].sel_local[28] , \G1[2].sel_local[27] , 
        \G1[2].sel_local[26] , \G1[2].sel_local[25] , \G1[2].sel_local[24] , 
        \G1[2].sel_local[23] , \G1[2].sel_local[22] , \G1[2].sel_local[21] , 
        \G1[2].sel_local[20] , \G1[2].sel_local[19] , \G1[2].sel_local[18] , 
        \G1[2].sel_local[17] , \G1[2].sel_local[16] , \G1[2].sel_local[15] , 
        \G1[2].sel_local[14] , \G1[2].sel_local[13] , \G1[2].sel_local[12] , 
        \G1[2].sel_local[11] , \G1[2].sel_local[10] , \G1[2].sel_local[9] , 
        \G1[2].sel_local[8] , \G1[2].sel_local[7] , \G1[2].sel_local[6] , 
        \G1[2].sel_local[5] , \G1[2].sel_local[4] , \G1[2].sel_local[3] , 
        \G1[2].sel_local[2] , \G1[2].sel_local[1] , \G1[2].sel_local[0] } ) ,
    .HFSNET_1 ( HFSNET_11 ) , .HFSNET_2 ( HFSNET_89 ) , 
    .HFSNET_3 ( HFSNET_90 ) , .HFSNET_4 ( n515 ) , .HFSNET_5 ( HFSNET_122 ) ) ;
addr_counter_WIDTH5_MAX_COUNT31_5 \G1[3].U1 ( .clk ( HFSNET_7 ) , 
    .rst ( HFSNET_94 ) , .en ( HFSNET_80 ) ,
    .sensor_sel ( { \G1[3].sel_local[31] , \G1[3].sel_local[30] , 
        \G1[3].sel_local[29] , \G1[3].sel_local[28] , \G1[3].sel_local[27] , 
        \G1[3].sel_local[26] , \G1[3].sel_local[25] , \G1[3].sel_local[24] , 
        \G1[3].sel_local[23] , \G1[3].sel_local[22] , \G1[3].sel_local[21] , 
        \G1[3].sel_local[20] , \G1[3].sel_local[19] , \G1[3].sel_local[18] , 
        \G1[3].sel_local[17] , \G1[3].sel_local[16] , \G1[3].sel_local[15] , 
        \G1[3].sel_local[14] , \G1[3].sel_local[13] , \G1[3].sel_local[12] , 
        \G1[3].sel_local[11] , \G1[3].sel_local[10] , \G1[3].sel_local[9] , 
        \G1[3].sel_local[8] , \G1[3].sel_local[7] , \G1[3].sel_local[6] , 
        \G1[3].sel_local[5] , \G1[3].sel_local[4] , \G1[3].sel_local[3] , 
        \G1[3].sel_local[2] , \G1[3].sel_local[1] , \G1[3].sel_local[0] } ) ,
    .HFSNET_1 ( HFSNET_8 ) , .HFSNET_2 ( f_clk[3] ) , 
    .HFSNET_3 ( HFSNET_81 ) , .HFSNET_4 ( HFSNET_84 ) , 
    .HFSNET_5 ( HFSNET_96 ) , .HFSNET_6 ( HFSNET_100 ) , 
    .HFSNET_7 ( HFSNET_102 ) , .HFSNET_8 ( HFSNET_103 ) ) ;
addr_counter_WIDTH5_MAX_COUNT31_4 \G1[4].U1 ( .clk ( f_clk[4] ) , 
    .rst ( HFSNET_110 ) , .en ( HFSNET_74 ) ,
    .sensor_sel ( { \G1[4].sel_local[31] , \G1[4].sel_local[30] , 
        \G1[4].sel_local[29] , \G1[4].sel_local[28] , \G1[4].sel_local[27] , 
        \G1[4].sel_local[26] , \G1[4].sel_local[25] , \G1[4].sel_local[24] , 
        \G1[4].sel_local[23] , \G1[4].sel_local[22] , \G1[4].sel_local[21] , 
        \G1[4].sel_local[20] , \G1[4].sel_local[19] , \G1[4].sel_local[18] , 
        \G1[4].sel_local[17] , \G1[4].sel_local[16] , \G1[4].sel_local[15] , 
        \G1[4].sel_local[14] , \G1[4].sel_local[13] , \G1[4].sel_local[12] , 
        \G1[4].sel_local[11] , \G1[4].sel_local[10] , \G1[4].sel_local[9] , 
        \G1[4].sel_local[8] , \G1[4].sel_local[7] , \G1[4].sel_local[6] , 
        \G1[4].sel_local[5] , \G1[4].sel_local[4] , \G1[4].sel_local[3] , 
        \G1[4].sel_local[2] , \G1[4].sel_local[1] , \G1[4].sel_local[0] } ) ,
    .HFSNET_0 ( HFSNET_6 ) , .HFSNET_2 ( HFSNET_128 ) , 
    .HFSNET_3 ( HFSNET_129 ) ) ;
addr_counter_WIDTH5_MAX_COUNT31_3 \G1[5].U1 ( .clk ( HFSNET_3 ) , 
    .rst ( HFSNET_107 ) , .en ( HFSNET_76 ) ,
    .sensor_sel ( { \G1[5].sel_local[31] , \G1[5].sel_local[30] , 
        \G1[5].sel_local[29] , \G1[5].sel_local[28] , \G1[5].sel_local[27] , 
        \G1[5].sel_local[26] , \G1[5].sel_local[25] , \G1[5].sel_local[24] , 
        \G1[5].sel_local[23] , \G1[5].sel_local[22] , \G1[5].sel_local[21] , 
        \G1[5].sel_local[20] , \G1[5].sel_local[19] , \G1[5].sel_local[18] , 
        \G1[5].sel_local[17] , \G1[5].sel_local[16] , \G1[5].sel_local[15] , 
        \G1[5].sel_local[14] , \G1[5].sel_local[13] , \G1[5].sel_local[12] , 
        \G1[5].sel_local[11] , \G1[5].sel_local[10] , \G1[5].sel_local[9] , 
        \G1[5].sel_local[8] , \G1[5].sel_local[7] , \G1[5].sel_local[6] , 
        \G1[5].sel_local[5] , \G1[5].sel_local[4] , \G1[5].sel_local[3] , 
        \G1[5].sel_local[2] , \G1[5].sel_local[1] , \G1[5].sel_local[0] } ) ,
    .HFSNET_0 ( f_clk[5] ) , .HFSNET_1 ( HFSNET_77 ) , 
    .HFSNET_2 ( HFSNET_78 ) , .HFSNET_3 ( HFSNET_132 ) , 
    .HFSNET_4 ( HFSNET_133 ) , .HFSNET_5 ( HFSNET_137 ) ) ;
addr_counter_WIDTH5_MAX_COUNT31_2 \G1[6].U1 ( .clk ( f_clk[6] ) , 
    .rst ( HFSNET_119 ) , .en ( HFSNET_75 ) ,
    .sensor_sel ( { \G1[6].sel_local[31] , \G1[6].sel_local[30] , 
        \G1[6].sel_local[29] , \G1[6].sel_local[28] , \G1[6].sel_local[27] , 
        \G1[6].sel_local[26] , \G1[6].sel_local[25] , \G1[6].sel_local[24] , 
        \G1[6].sel_local[23] , \G1[6].sel_local[22] , \G1[6].sel_local[21] , 
        \G1[6].sel_local[20] , \G1[6].sel_local[19] , \G1[6].sel_local[18] , 
        \G1[6].sel_local[17] , \G1[6].sel_local[16] , \G1[6].sel_local[15] , 
        \G1[6].sel_local[14] , \G1[6].sel_local[13] , \G1[6].sel_local[12] , 
        \G1[6].sel_local[11] , \G1[6].sel_local[10] , \G1[6].sel_local[9] , 
        \G1[6].sel_local[8] , \G1[6].sel_local[7] , \G1[6].sel_local[6] , 
        \G1[6].sel_local[5] , \G1[6].sel_local[4] , \G1[6].sel_local[3] , 
        \G1[6].sel_local[2] , \G1[6].sel_local[1] , \G1[6].sel_local[0] } ) ,
    .HFSNET_0 ( f_clk[6] ) , .HFSNET_2 ( HFSNET_79 ) , 
    .HFSNET_4 ( HFSNET_130 ) , .HFSNET_5 ( HFSNET_111 ) , 
    .HFSNET_6 ( HFSNET_131 ) ) ;
addr_counter_WIDTH5_MAX_COUNT31_1 \G1[7].U1 ( .clk ( HFSNET_0 ) , 
    .rst ( HFSNET_93 ) , .en ( HFSNET_82 ) ,
    .sensor_sel ( { \G1[7].sel_local[31] , \G1[7].sel_local[30] , 
        \G1[7].sel_local[29] , \G1[7].sel_local[28] , \G1[7].sel_local[27] , 
        \G1[7].sel_local[26] , \G1[7].sel_local[25] , \G1[7].sel_local[24] , 
        \G1[7].sel_local[23] , \G1[7].sel_local[22] , \G1[7].sel_local[21] , 
        \G1[7].sel_local[20] , \G1[7].sel_local[19] , \G1[7].sel_local[18] , 
        \G1[7].sel_local[17] , \G1[7].sel_local[16] , \G1[7].sel_local[15] , 
        \G1[7].sel_local[14] , \G1[7].sel_local[13] , \G1[7].sel_local[12] , 
        \G1[7].sel_local[11] , \G1[7].sel_local[10] , \G1[7].sel_local[9] , 
        \G1[7].sel_local[8] , \G1[7].sel_local[7] , \G1[7].sel_local[6] , 
        \G1[7].sel_local[5] , \G1[7].sel_local[4] , \G1[7].sel_local[3] , 
        \G1[7].sel_local[2] , \G1[7].sel_local[1] , \G1[7].sel_local[0] } ) ,
    .HFSNET_0 ( f_clk[7] ) , .HFSNET_1 ( HFSNET_86 ) , 
    .HFSNET_3 ( HFSNET_97 ) ) ;
addr_counter_WIDTH6_MAX_COUNT63_0 \G2[0].U2 ( .clk ( HFSNET_17 ) , 
    .rst ( HFSNET_112 ) , .en ( HFSNET_66 ) ,
    .sensor_sel ( { \G2[0].sel_local[63] , \G2[0].sel_local[62] , 
        \G2[0].sel_local[61] , \G2[0].sel_local[60] , \G2[0].sel_local[59] , 
        \G2[0].sel_local[58] , \G2[0].sel_local[57] , \G2[0].sel_local[56] , 
        \G2[0].sel_local[55] , \G2[0].sel_local[54] , \G2[0].sel_local[53] , 
        \G2[0].sel_local[52] , \G2[0].sel_local[51] , \G2[0].sel_local[50] , 
        \G2[0].sel_local[49] , \G2[0].sel_local[48] , \G2[0].sel_local[47] , 
        \G2[0].sel_local[46] , \G2[0].sel_local[45] , \G2[0].sel_local[44] , 
        \G2[0].sel_local[43] , \G2[0].sel_local[42] , \G2[0].sel_local[41] , 
        \G2[0].sel_local[40] , \G2[0].sel_local[39] , \G2[0].sel_local[38] , 
        \G2[0].sel_local[37] , \G2[0].sel_local[36] , \G2[0].sel_local[35] , 
        \G2[0].sel_local[34] , \G2[0].sel_local[33] , \G2[0].sel_local[32] , 
        \G2[0].sel_local[31] , \G2[0].sel_local[30] , \G2[0].sel_local[29] , 
        \G2[0].sel_local[28] , \G2[0].sel_local[27] , \G2[0].sel_local[26] , 
        \G2[0].sel_local[25] , \G2[0].sel_local[24] , \G2[0].sel_local[23] , 
        \G2[0].sel_local[22] , \G2[0].sel_local[21] , \G2[0].sel_local[20] , 
        \G2[0].sel_local[19] , \G2[0].sel_local[18] , \G2[0].sel_local[17] , 
        \G2[0].sel_local[16] , \G2[0].sel_local[15] , \G2[0].sel_local[14] , 
        \G2[0].sel_local[13] , \G2[0].sel_local[12] , \G2[0].sel_local[11] , 
        \G2[0].sel_local[10] , \G2[0].sel_local[9] , \G2[0].sel_local[8] , 
        \G2[0].sel_local[7] , \G2[0].sel_local[6] , \G2[0].sel_local[5] , 
        \G2[0].sel_local[4] , \G2[0].sel_local[3] , \G2[0].sel_local[2] , 
        \G2[0].sel_local[1] , \G2[0].sel_local[0] } ) ,
    .HFSNET_2 ( HFSNET_18 ) , .HFSNET_4 ( HFSNET_20 ) , 
    .HFSNET_5 ( HFSNET_21 ) , .HFSNET_6 ( HFSNET_68 ) , .HFSNET_8 ( n514 ) , 
    .HFSNET_9 ( HFSNET_114 ) , .HFSNET_10 ( HFSNET_115 ) , 
    .HFSNET_11 ( HFSNET_117 ) ) ;
addr_counter_WIDTH6_MAX_COUNT63_3 \G2[1].U2 ( .clk ( HFSNET_12 ) , 
    .rst ( HFSNET_101 ) , .en ( HFSNET_56 ) ,
    .sensor_sel ( { \G2[1].sel_local[63] , \G2[1].sel_local[62] , 
        \G2[1].sel_local[61] , \G2[1].sel_local[60] , \G2[1].sel_local[59] , 
        \G2[1].sel_local[58] , \G2[1].sel_local[57] , \G2[1].sel_local[56] , 
        \G2[1].sel_local[55] , \G2[1].sel_local[54] , \G2[1].sel_local[53] , 
        \G2[1].sel_local[52] , \G2[1].sel_local[51] , \G2[1].sel_local[50] , 
        \G2[1].sel_local[49] , \G2[1].sel_local[48] , \G2[1].sel_local[47] , 
        \G2[1].sel_local[46] , \G2[1].sel_local[45] , \G2[1].sel_local[44] , 
        \G2[1].sel_local[43] , \G2[1].sel_local[42] , \G2[1].sel_local[41] , 
        \G2[1].sel_local[40] , \G2[1].sel_local[39] , \G2[1].sel_local[38] , 
        \G2[1].sel_local[37] , \G2[1].sel_local[36] , \G2[1].sel_local[35] , 
        \G2[1].sel_local[34] , \G2[1].sel_local[33] , \G2[1].sel_local[32] , 
        \G2[1].sel_local[31] , \G2[1].sel_local[30] , \G2[1].sel_local[29] , 
        \G2[1].sel_local[28] , \G2[1].sel_local[27] , \G2[1].sel_local[26] , 
        \G2[1].sel_local[25] , \G2[1].sel_local[24] , \G2[1].sel_local[23] , 
        \G2[1].sel_local[22] , \G2[1].sel_local[21] , \G2[1].sel_local[20] , 
        \G2[1].sel_local[19] , \G2[1].sel_local[18] , \G2[1].sel_local[17] , 
        \G2[1].sel_local[16] , \G2[1].sel_local[15] , \G2[1].sel_local[14] , 
        \G2[1].sel_local[13] , \G2[1].sel_local[12] , \G2[1].sel_local[11] , 
        \G2[1].sel_local[10] , \G2[1].sel_local[9] , \G2[1].sel_local[8] , 
        \G2[1].sel_local[7] , \G2[1].sel_local[6] , \G2[1].sel_local[5] , 
        \G2[1].sel_local[4] , \G2[1].sel_local[3] , \G2[1].sel_local[2] , 
        \G2[1].sel_local[1] , \G2[1].sel_local[0] } ) ,
    .HFSNET_2 ( HFSNET_13 ) , .HFSNET_3 ( HFSNET_14 ) , 
    .HFSNET_4 ( HFSNET_15 ) , .HFSNET_5 ( HFSNET_61 ) , 
    .HFSNET_6 ( HFSNET_62 ) , .HFSNET_7 ( HFSNET_64 ) , 
    .HFSNET_8 ( HFSNET_107 ) , .HFSNET_9 ( HFSNET_108 ) , 
    .HFSNET_10 ( HFSNET_109 ) , .HFSNET_11 ( HFSNET_120 ) , 
    .HFSNET_12 ( HFSNET_124 ) , .HFSNET_13 ( HFSNET_135 ) ) ;
addr_counter_WIDTH6_MAX_COUNT63_2 \G2[2].U2 ( .clk ( HFSNET_9 ) , 
    .rst ( HFSNET_116 ) , .en ( HFSNET_63 ) ,
    .sensor_sel ( { \G2[2].sel_local[63] , \G2[2].sel_local[62] , 
        \G2[2].sel_local[61] , \G2[2].sel_local[60] , \G2[2].sel_local[59] , 
        \G2[2].sel_local[58] , \G2[2].sel_local[57] , \G2[2].sel_local[56] , 
        \G2[2].sel_local[55] , \G2[2].sel_local[54] , \G2[2].sel_local[53] , 
        \G2[2].sel_local[52] , \G2[2].sel_local[51] , \G2[2].sel_local[50] , 
        \G2[2].sel_local[49] , \G2[2].sel_local[48] , \G2[2].sel_local[47] , 
        \G2[2].sel_local[46] , \G2[2].sel_local[45] , \G2[2].sel_local[44] , 
        \G2[2].sel_local[43] , \G2[2].sel_local[42] , \G2[2].sel_local[41] , 
        \G2[2].sel_local[40] , \G2[2].sel_local[39] , \G2[2].sel_local[38] , 
        \G2[2].sel_local[37] , \G2[2].sel_local[36] , \G2[2].sel_local[35] , 
        \G2[2].sel_local[34] , \G2[2].sel_local[33] , \G2[2].sel_local[32] , 
        \G2[2].sel_local[31] , \G2[2].sel_local[30] , \G2[2].sel_local[29] , 
        \G2[2].sel_local[28] , \G2[2].sel_local[27] , \G2[2].sel_local[26] , 
        \G2[2].sel_local[25] , \G2[2].sel_local[24] , \G2[2].sel_local[23] , 
        \G2[2].sel_local[22] , \G2[2].sel_local[21] , \G2[2].sel_local[20] , 
        \G2[2].sel_local[19] , \G2[2].sel_local[18] , \G2[2].sel_local[17] , 
        \G2[2].sel_local[16] , \G2[2].sel_local[15] , \G2[2].sel_local[14] , 
        \G2[2].sel_local[13] , \G2[2].sel_local[12] , \G2[2].sel_local[11] , 
        \G2[2].sel_local[10] , \G2[2].sel_local[9] , \G2[2].sel_local[8] , 
        \G2[2].sel_local[7] , \G2[2].sel_local[6] , \G2[2].sel_local[5] , 
        \G2[2].sel_local[4] , \G2[2].sel_local[3] , \G2[2].sel_local[2] , 
        \G2[2].sel_local[1] , \G2[2].sel_local[0] } ) ,
    .HFSNET_2 ( HFSNET_11 ) , .HFSNET_3 ( HFSNET_65 ) , 
    .HFSNET_4 ( HFSNET_70 ) , .HFSNET_5 ( HFSNET_71 ) , .HFSNET_6 ( n514 ) , 
    .HFSNET_7 ( HFSNET_118 ) , .HFSNET_8 ( HFSNET_119 ) , 
    .HFSNET_9 ( HFSNET_120 ) , .HFSNET_10 ( HFSNET_123 ) , 
    .HFSNET_11 ( HFSNET_124 ) , .HFSNET_12 ( HFSNET_125 ) ) ;
addr_counter_WIDTH6_MAX_COUNT63_1 \G2[3].U2 ( .clk ( HFSNET_7 ) , 
    .rst ( HFSNET_92 ) , .en ( HFSNET_57 ) ,
    .sensor_sel ( { \G2[3].sel_local[63] , \G2[3].sel_local[62] , 
        \G2[3].sel_local[61] , \G2[3].sel_local[60] , \G2[3].sel_local[59] , 
        \G2[3].sel_local[58] , \G2[3].sel_local[57] , \G2[3].sel_local[56] , 
        \G2[3].sel_local[55] , \G2[3].sel_local[54] , \G2[3].sel_local[53] , 
        \G2[3].sel_local[52] , \G2[3].sel_local[51] , \G2[3].sel_local[50] , 
        \G2[3].sel_local[49] , \G2[3].sel_local[48] , \G2[3].sel_local[47] , 
        \G2[3].sel_local[46] , \G2[3].sel_local[45] , \G2[3].sel_local[44] , 
        \G2[3].sel_local[43] , \G2[3].sel_local[42] , \G2[3].sel_local[41] , 
        \G2[3].sel_local[40] , \G2[3].sel_local[39] , \G2[3].sel_local[38] , 
        \G2[3].sel_local[37] , \G2[3].sel_local[36] , \G2[3].sel_local[35] , 
        \G2[3].sel_local[34] , \G2[3].sel_local[33] , \G2[3].sel_local[32] , 
        \G2[3].sel_local[31] , \G2[3].sel_local[30] , \G2[3].sel_local[29] , 
        \G2[3].sel_local[28] , \G2[3].sel_local[27] , \G2[3].sel_local[26] , 
        \G2[3].sel_local[25] , \G2[3].sel_local[24] , \G2[3].sel_local[23] , 
        \G2[3].sel_local[22] , \G2[3].sel_local[21] , \G2[3].sel_local[20] , 
        \G2[3].sel_local[19] , \G2[3].sel_local[18] , \G2[3].sel_local[17] , 
        \G2[3].sel_local[16] , \G2[3].sel_local[15] , \G2[3].sel_local[14] , 
        \G2[3].sel_local[13] , \G2[3].sel_local[12] , \G2[3].sel_local[11] , 
        \G2[3].sel_local[10] , \G2[3].sel_local[9] , \G2[3].sel_local[8] , 
        \G2[3].sel_local[7] , \G2[3].sel_local[6] , \G2[3].sel_local[5] , 
        \G2[3].sel_local[4] , \G2[3].sel_local[3] , \G2[3].sel_local[2] , 
        \G2[3].sel_local[1] , \G2[3].sel_local[0] } ) ,
    .HFSNET_2 ( HFSNET_8 ) , .HFSNET_3 ( f_clk[3] ) , 
    .HFSNET_7 ( HFSNET_58 ) , .HFSNET_8 ( HFSNET_59 ) , 
    .HFSNET_9 ( HFSNET_60 ) , .HFSNET_10 ( HFSNET_93 ) , 
    .HFSNET_11 ( HFSNET_96 ) , .HFSNET_12 ( HFSNET_97 ) , 
    .HFSNET_13 ( HFSNET_98 ) , .HFSNET_14 ( HFSNET_99 ) , 
    .HFSNET_15 ( HFSNET_102 ) ) ;
addr_counter_WIDTH7_MAX_COUNT127_0 \G3[0].U3 ( .clk ( HFSNET_17 ) , 
    .rst ( HFSNET_115 ) , .en ( HFSNET_22 ) ,
    .sensor_sel ( { \G3[0].sel_local[127] , \G3[0].sel_local[126] , 
        \G3[0].sel_local[125] , \G3[0].sel_local[124] , 
        \G3[0].sel_local[123] , \G3[0].sel_local[122] , 
        \G3[0].sel_local[121] , \G3[0].sel_local[120] , 
        \G3[0].sel_local[119] , \G3[0].sel_local[118] , 
        \G3[0].sel_local[117] , \G3[0].sel_local[116] , 
        \G3[0].sel_local[115] , \G3[0].sel_local[114] , 
        \G3[0].sel_local[113] , \G3[0].sel_local[112] , 
        \G3[0].sel_local[111] , \G3[0].sel_local[110] , 
        \G3[0].sel_local[109] , \G3[0].sel_local[108] , 
        \G3[0].sel_local[107] , \G3[0].sel_local[106] , 
        \G3[0].sel_local[105] , \G3[0].sel_local[104] , 
        \G3[0].sel_local[103] , \G3[0].sel_local[102] , 
        \G3[0].sel_local[101] , \G3[0].sel_local[100] , \G3[0].sel_local[99] , 
        \G3[0].sel_local[98] , \G3[0].sel_local[97] , \G3[0].sel_local[96] , 
        \G3[0].sel_local[95] , \G3[0].sel_local[94] , \G3[0].sel_local[93] , 
        \G3[0].sel_local[92] , \G3[0].sel_local[91] , \G3[0].sel_local[90] , 
        \G3[0].sel_local[89] , \G3[0].sel_local[88] , \G3[0].sel_local[87] , 
        \G3[0].sel_local[86] , \G3[0].sel_local[85] , \G3[0].sel_local[84] , 
        \G3[0].sel_local[83] , \G3[0].sel_local[82] , \G3[0].sel_local[81] , 
        \G3[0].sel_local[80] , \G3[0].sel_local[79] , \G3[0].sel_local[78] , 
        \G3[0].sel_local[77] , \G3[0].sel_local[76] , \G3[0].sel_local[75] , 
        \G3[0].sel_local[74] , \G3[0].sel_local[73] , \G3[0].sel_local[72] , 
        \G3[0].sel_local[71] , \G3[0].sel_local[70] , \G3[0].sel_local[69] , 
        \G3[0].sel_local[68] , \G3[0].sel_local[67] , \G3[0].sel_local[66] , 
        \G3[0].sel_local[65] , \G3[0].sel_local[64] , \G3[0].sel_local[63] , 
        \G3[0].sel_local[62] , \G3[0].sel_local[61] , \G3[0].sel_local[60] , 
        \G3[0].sel_local[59] , \G3[0].sel_local[58] , \G3[0].sel_local[57] , 
        \G3[0].sel_local[56] , \G3[0].sel_local[55] , \G3[0].sel_local[54] , 
        \G3[0].sel_local[53] , \G3[0].sel_local[52] , \G3[0].sel_local[51] , 
        \G3[0].sel_local[50] , \G3[0].sel_local[49] , \G3[0].sel_local[48] , 
        \G3[0].sel_local[47] , \G3[0].sel_local[46] , \G3[0].sel_local[45] , 
        \G3[0].sel_local[44] , \G3[0].sel_local[43] , \G3[0].sel_local[42] , 
        \G3[0].sel_local[41] , \G3[0].sel_local[40] , \G3[0].sel_local[39] , 
        \G3[0].sel_local[38] , \G3[0].sel_local[37] , \G3[0].sel_local[36] , 
        \G3[0].sel_local[35] , \G3[0].sel_local[34] , \G3[0].sel_local[33] , 
        \G3[0].sel_local[32] , \G3[0].sel_local[31] , \G3[0].sel_local[30] , 
        \G3[0].sel_local[29] , \G3[0].sel_local[28] , \G3[0].sel_local[27] , 
        \G3[0].sel_local[26] , \G3[0].sel_local[25] , \G3[0].sel_local[24] , 
        \G3[0].sel_local[23] , \G3[0].sel_local[22] , \G3[0].sel_local[21] , 
        \G3[0].sel_local[20] , \G3[0].sel_local[19] , \G3[0].sel_local[18] , 
        \G3[0].sel_local[17] , \G3[0].sel_local[16] , \G3[0].sel_local[15] , 
        \G3[0].sel_local[14] , \G3[0].sel_local[13] , \G3[0].sel_local[12] , 
        \G3[0].sel_local[11] , \G3[0].sel_local[10] , \G3[0].sel_local[9] , 
        \G3[0].sel_local[8] , \G3[0].sel_local[7] , \G3[0].sel_local[6] , 
        \G3[0].sel_local[5] , \G3[0].sel_local[4] , \G3[0].sel_local[3] , 
        \G3[0].sel_local[2] , \G3[0].sel_local[1] , \G3[0].sel_local[0] } ) ,
    .HFSNET_2 ( HFSNET_18 ) , .HFSNET_3 ( HFSNET_21 ) , 
    .HFSNET_6 ( f_clk[0] ) , .HFSNET_8 ( HFSNET_23 ) , 
    .HFSNET_9 ( HFSNET_24 ) , .HFSNET_10 ( HFSNET_25 ) , 
    .HFSNET_11 ( HFSNET_26 ) , .HFSNET_12 ( HFSNET_27 ) , 
    .HFSNET_13 ( HFSNET_28 ) , .HFSNET_14 ( HFSNET_29 ) , 
    .HFSNET_15 ( HFSNET_30 ) , .HFSNET_19 ( HFSNET_116 ) , 
    .HFSNET_20 ( HFSNET_117 ) , .HFSNET_21 ( HFSNET_118 ) , 
    .HFSNET_22 ( HFSNET_119 ) , .HFSNET_23 ( HFSNET_125 ) , 
    .HFSNET_24 ( HFSNET_126 ) , .HFSNET_25 ( HFSNET_127 ) , 
    .HFSNET_26 ( HFSNET_129 ) ) ;
addr_counter_WIDTH7_MAX_COUNT127_1 \G3[1].U3 ( .clk ( HFSNET_12 ) , 
    .rst ( HFSNET_98 ) , .en ( HFSNET_31 ) ,
    .sensor_sel ( { \G3[1].sel_local[127] , \G3[1].sel_local[126] , 
        \G3[1].sel_local[125] , \G3[1].sel_local[124] , 
        \G3[1].sel_local[123] , \G3[1].sel_local[122] , 
        \G3[1].sel_local[121] , \G3[1].sel_local[120] , 
        \G3[1].sel_local[119] , \G3[1].sel_local[118] , 
        \G3[1].sel_local[117] , \G3[1].sel_local[116] , 
        \G3[1].sel_local[115] , \G3[1].sel_local[114] , 
        \G3[1].sel_local[113] , \G3[1].sel_local[112] , 
        \G3[1].sel_local[111] , \G3[1].sel_local[110] , 
        \G3[1].sel_local[109] , \G3[1].sel_local[108] , 
        \G3[1].sel_local[107] , \G3[1].sel_local[106] , 
        \G3[1].sel_local[105] , \G3[1].sel_local[104] , 
        \G3[1].sel_local[103] , \G3[1].sel_local[102] , 
        \G3[1].sel_local[101] , \G3[1].sel_local[100] , \G3[1].sel_local[99] , 
        \G3[1].sel_local[98] , \G3[1].sel_local[97] , \G3[1].sel_local[96] , 
        \G3[1].sel_local[95] , \G3[1].sel_local[94] , \G3[1].sel_local[93] , 
        \G3[1].sel_local[92] , \G3[1].sel_local[91] , \G3[1].sel_local[90] , 
        \G3[1].sel_local[89] , \G3[1].sel_local[88] , \G3[1].sel_local[87] , 
        \G3[1].sel_local[86] , \G3[1].sel_local[85] , \G3[1].sel_local[84] , 
        \G3[1].sel_local[83] , \G3[1].sel_local[82] , \G3[1].sel_local[81] , 
        \G3[1].sel_local[80] , \G3[1].sel_local[79] , \G3[1].sel_local[78] , 
        \G3[1].sel_local[77] , \G3[1].sel_local[76] , \G3[1].sel_local[75] , 
        \G3[1].sel_local[74] , \G3[1].sel_local[73] , \G3[1].sel_local[72] , 
        \G3[1].sel_local[71] , \G3[1].sel_local[70] , \G3[1].sel_local[69] , 
        \G3[1].sel_local[68] , \G3[1].sel_local[67] , \G3[1].sel_local[66] , 
        \G3[1].sel_local[65] , \G3[1].sel_local[64] , \G3[1].sel_local[63] , 
        \G3[1].sel_local[62] , \G3[1].sel_local[61] , \G3[1].sel_local[60] , 
        \G3[1].sel_local[59] , \G3[1].sel_local[58] , \G3[1].sel_local[57] , 
        \G3[1].sel_local[56] , \G3[1].sel_local[55] , \G3[1].sel_local[54] , 
        \G3[1].sel_local[53] , \G3[1].sel_local[52] , \G3[1].sel_local[51] , 
        \G3[1].sel_local[50] , \G3[1].sel_local[49] , \G3[1].sel_local[48] , 
        \G3[1].sel_local[47] , \G3[1].sel_local[46] , \G3[1].sel_local[45] , 
        \G3[1].sel_local[44] , \G3[1].sel_local[43] , \G3[1].sel_local[42] , 
        \G3[1].sel_local[41] , \G3[1].sel_local[40] , \G3[1].sel_local[39] , 
        \G3[1].sel_local[38] , \G3[1].sel_local[37] , \G3[1].sel_local[36] , 
        \G3[1].sel_local[35] , \G3[1].sel_local[34] , \G3[1].sel_local[33] , 
        \G3[1].sel_local[32] , \G3[1].sel_local[31] , \G3[1].sel_local[30] , 
        \G3[1].sel_local[29] , \G3[1].sel_local[28] , \G3[1].sel_local[27] , 
        \G3[1].sel_local[26] , \G3[1].sel_local[25] , \G3[1].sel_local[24] , 
        \G3[1].sel_local[23] , \G3[1].sel_local[22] , \G3[1].sel_local[21] , 
        \G3[1].sel_local[20] , \G3[1].sel_local[19] , \G3[1].sel_local[18] , 
        \G3[1].sel_local[17] , \G3[1].sel_local[16] , \G3[1].sel_local[15] , 
        \G3[1].sel_local[14] , \G3[1].sel_local[13] , \G3[1].sel_local[12] , 
        \G3[1].sel_local[11] , \G3[1].sel_local[10] , \G3[1].sel_local[9] , 
        \G3[1].sel_local[8] , \G3[1].sel_local[7] , \G3[1].sel_local[6] , 
        \G3[1].sel_local[5] , \G3[1].sel_local[4] , \G3[1].sel_local[3] , 
        \G3[1].sel_local[2] , \G3[1].sel_local[1] , \G3[1].sel_local[0] } ) ,
    .HFSNET_3 ( HFSNET_14 ) , .HFSNET_4 ( HFSNET_15 ) , 
    .HFSNET_5 ( f_clk[1] ) , .HFSNET_8 ( HFSNET_35 ) , 
    .HFSNET_10 ( HFSNET_36 ) , .HFSNET_11 ( HFSNET_37 ) , .HFSNET_12 ( N8 ) , 
    .HFSNET_13 ( HFSNET_99 ) , .HFSNET_14 ( HFSNET_102 ) , 
    .HFSNET_15 ( HFSNET_103 ) , .HFSNET_16 ( rst ) , 
    .HFSNET_17 ( HFSNET_104 ) , .HFSNET_18 ( HFSNET_106 ) , 
    .HFSNET_19 ( HFSNET_107 ) , .HFSNET_20 ( HFSNET_108 ) , 
    .HFSNET_21 ( HFSNET_109 ) ) ;
buffd3 HFSBUF_22691_143 ( .I ( HFSNET_98 ) , .Z ( HFSNET_92 ) ) ;
buffd3 HFSBUF_15666_144 ( .I ( HFSNET_98 ) , .Z ( HFSNET_93 ) ) ;
buffd1 HFSBUF_873_102 ( .I ( HFSNET_60 ) , .Z ( HFSNET_56 ) ) ;
buffd1 HFSBUF_1280_104 ( .I ( HFSNET_60 ) , .Z ( HFSNET_57 ) ) ;
buffd1 HFSBUF_1674_105 ( .I ( HFSNET_60 ) , .Z ( HFSNET_58 ) ) ;
buffd1 HFSBUF_1073_106 ( .I ( HFSNET_60 ) , .Z ( HFSNET_59 ) ) ;
buffd1 HFSBUF_2697_107 ( .I ( HFSNET_64 ) , .Z ( HFSNET_60 ) ) ;
buffd1 HFSBUF_251_108 ( .I ( HFSNET_62 ) , .Z ( HFSNET_61 ) ) ;
buffd1 HFSBUF_4306_121 ( .I ( HFSNET_79 ) , .Z ( HFSNET_73 ) ) ;
buffd1 HFSBUF_315_63 ( .I ( HFSNET_30 ) , .Z ( HFSNET_22 ) ) ;
buffd1 HFSBUF_165_64 ( .I ( HFSNET_30 ) , .Z ( HFSNET_23 ) ) ;
buffd1 HFSBUF_1560_65 ( .I ( HFSNET_30 ) , .Z ( HFSNET_24 ) ) ;
buffd1 HFSBUF_1354_66 ( .I ( HFSNET_30 ) , .Z ( HFSNET_25 ) ) ;
buffd1 HFSBUF_1117_67 ( .I ( HFSNET_30 ) , .Z ( HFSNET_26 ) ) ;
buffd1 HFSBUF_741_68 ( .I ( HFSNET_30 ) , .Z ( HFSNET_27 ) ) ;
buffd1 HFSBUF_1918_69 ( .I ( HFSNET_30 ) , .Z ( HFSNET_28 ) ) ;
buffd1 HFSBUF_2162_70 ( .I ( HFSNET_30 ) , .Z ( HFSNET_29 ) ) ;
buffd1 HFSBUF_7549_73 ( .I ( N8 ) , .Z ( HFSNET_30 ) ) ;
buffd1 HFSBUF_4673_123 ( .I ( HFSNET_79 ) , .Z ( HFSNET_74 ) ) ;
buffd1 HFSBUF_4962_124 ( .I ( HFSNET_79 ) , .Z ( HFSNET_75 ) ) ;
buffd1 HFSBUF_5255_76 ( .I ( HFSNET_37 ) , .Z ( HFSNET_31 ) ) ;
buffd1 HFSBUF_4463_85 ( .I ( HFSNET_45 ) , .Z ( HFSNET_39 ) ) ;
buffd1 HFSBUF_5771_126 ( .I ( HFSNET_79 ) , .Z ( HFSNET_76 ) ) ;
buffd1 HFSBUF_557_109 ( .I ( HFSNET_64 ) , .Z ( HFSNET_62 ) ) ;
buffd1 HFSBUF_5004_78 ( .I ( HFSNET_37 ) , .Z ( HFSNET_32 ) ) ;
buffd1 HFSBUF_4001_79 ( .I ( HFSNET_37 ) , .Z ( HFSNET_33 ) ) ;
buffd1 HFSBUF_4087_80 ( .I ( HFSNET_37 ) , .Z ( HFSNET_34 ) ) ;
buffd1 HFSBUF_3648_81 ( .I ( HFSNET_37 ) , .Z ( HFSNET_35 ) ) ;
buffd1 HFSBUF_6130_82 ( .I ( HFSNET_37 ) , .Z ( HFSNET_36 ) ) ;
buffd1 HFSBUF_6575_83 ( .I ( HFSNET_38 ) , .Z ( HFSNET_37 ) ) ;
buffd1 HFSBUF_3792_110 ( .I ( HFSNET_64 ) , .Z ( HFSNET_63 ) ) ;
buffd1 HFSBUF_4182_111 ( .I ( n514 ) , .Z ( HFSNET_64 ) ) ;
buffd1 HFSBUF_4728_112 ( .I ( n514 ) , .Z ( HFSNET_65 ) ) ;
buffd1 HFSBUF_5620_127 ( .I ( HFSNET_79 ) , .Z ( HFSNET_77 ) ) ;
buffd1 HFSBUF_5526_128 ( .I ( HFSNET_79 ) , .Z ( HFSNET_78 ) ) ;
buffd1 HFSBUF_7592_129 ( .I ( n515 ) , .Z ( HFSNET_79 ) ) ;
buffd1 HFSBUF_1223_130 ( .I ( HFSNET_86 ) , .Z ( HFSNET_80 ) ) ;
buffd3 HFSBUF_20232_145 ( .I ( HFSNET_98 ) , .Z ( HFSNET_94 ) ) ;
buffd3 HFSBUF_19189_146 ( .I ( HFSNET_98 ) , .Z ( HFSNET_95 ) ) ;
buffd3 HFSBUF_21436_147 ( .I ( HFSNET_98 ) , .Z ( HFSNET_96 ) ) ;
buffd3 HFSBUF_18093_148 ( .I ( HFSNET_98 ) , .Z ( HFSNET_97 ) ) ;
buffd3 HFSBUF_23707_149 ( .I ( HFSNET_135 ) , .Z ( HFSNET_98 ) ) ;
buffd3 HFSBUF_9336_150 ( .I ( HFSNET_103 ) , .Z ( HFSNET_99 ) ) ;
buffd1 HFSBUF_3660_86 ( .I ( HFSNET_45 ) , .Z ( HFSNET_40 ) ) ;
buffd1 HFSBUF_3280_87 ( .I ( HFSNET_45 ) , .Z ( HFSNET_41 ) ) ;
buffd1 HFSBUF_3442_88 ( .I ( HFSNET_45 ) , .Z ( HFSNET_42 ) ) ;
buffd1 HFSBUF_4059_89 ( .I ( HFSNET_45 ) , .Z ( HFSNET_43 ) ) ;
buffd1 HFSBUF_3922_90 ( .I ( HFSNET_45 ) , .Z ( HFSNET_44 ) ) ;
buffd1 HFSBUF_5377_91 ( .I ( n516 ) , .Z ( HFSNET_45 ) ) ;
buffd1 HFSBUF_785_92 ( .I ( HFSNET_48 ) , .Z ( HFSNET_46 ) ) ;
buffd1 HFSBUF_624_93 ( .I ( HFSNET_48 ) , .Z ( HFSNET_47 ) ) ;
buffd1 HFSBUF_1145_94 ( .I ( n516 ) , .Z ( HFSNET_48 ) ) ;
buffd1 HFSBUF_1468_95 ( .I ( HFSNET_53 ) , .Z ( HFSNET_49 ) ) ;
buffd1 HFSBUF_1708_96 ( .I ( HFSNET_53 ) , .Z ( HFSNET_50 ) ) ;
buffd1 HFSBUF_1607_97 ( .I ( HFSNET_53 ) , .Z ( HFSNET_51 ) ) ;
buffd1 HFSBUF_1326_98 ( .I ( HFSNET_53 ) , .Z ( HFSNET_52 ) ) ;
buffd1 HFSBUF_2417_99 ( .I ( n516 ) , .Z ( HFSNET_53 ) ) ;
buffd1 HFSBUF_153_100 ( .I ( HFSNET_55 ) , .Z ( HFSNET_54 ) ) ;
buffd1 HFSBUF_402_101 ( .I ( n516 ) , .Z ( HFSNET_55 ) ) ;
buffd1 HFSBUF_5255_113 ( .I ( n514 ) , .Z ( HFSNET_66 ) ) ;
buffd1 HFSBUF_4980_115 ( .I ( n514 ) , .Z ( HFSNET_67 ) ) ;
buffd1 HFSBUF_5588_116 ( .I ( n514 ) , .Z ( HFSNET_68 ) ) ;
buffd1 HFSBUF_4329_117 ( .I ( n514 ) , .Z ( HFSNET_69 ) ) ;
buffd1 HFSBUF_4512_118 ( .I ( n514 ) , .Z ( HFSNET_70 ) ) ;
buffd1 HFSBUF_6524_119 ( .I ( n514 ) , .Z ( HFSNET_71 ) ) ;
buffd1 HFSBUF_947_131 ( .I ( HFSNET_86 ) , .Z ( HFSNET_81 ) ) ;
buffd1 HFSBUF_704_132 ( .I ( HFSNET_86 ) , .Z ( HFSNET_82 ) ) ;
buffd1 HFSBUF_381_133 ( .I ( HFSNET_86 ) , .Z ( HFSNET_83 ) ) ;
buffd1 HFSBUF_1500_135 ( .I ( HFSNET_86 ) , .Z ( HFSNET_84 ) ) ;
buffd1 HFSBUF_294_136 ( .I ( HFSNET_86 ) , .Z ( HFSNET_85 ) ) ;
buffd1 HFSBUF_3655_137 ( .I ( n515 ) , .Z ( HFSNET_86 ) ) ;
buffd1 HFSBUF_3035_138 ( .I ( n515 ) , .Z ( HFSNET_87 ) ) ;
buffd1 HFSBUF_2559_139 ( .I ( n515 ) , .Z ( HFSNET_88 ) ) ;
buffd1 HFSBUF_2373_140 ( .I ( n515 ) , .Z ( HFSNET_89 ) ) ;
buffd1 HFSBUF_2086_141 ( .I ( n515 ) , .Z ( HFSNET_90 ) ) ;
buffd3 HFSBUF_12095_151 ( .I ( HFSNET_103 ) , .Z ( HFSNET_100 ) ) ;
buffd3 HFSBUF_11174_152 ( .I ( HFSNET_103 ) , .Z ( HFSNET_101 ) ) ;
buffd3 HFSBUF_10528_153 ( .I ( HFSNET_103 ) , .Z ( HFSNET_102 ) ) ;
buffd3 HFSBUF_24069_154 ( .I ( HFSNET_135 ) , .Z ( HFSNET_103 ) ) ;
buffd3 HFSBUF_1980_157 ( .I ( HFSNET_135 ) , .Z ( HFSNET_106 ) ) ;
buffd3 HFSBUF_7844_158 ( .I ( HFSNET_135 ) , .Z ( HFSNET_107 ) ) ;
buffd3 HFSBUF_5892_159 ( .I ( HFSNET_135 ) , .Z ( HFSNET_108 ) ) ;
buffd3 HFSBUF_4714_160 ( .I ( HFSNET_135 ) , .Z ( HFSNET_109 ) ) ;
buffd3 HFSBUF_49216_169 ( .I ( HFSNET_115 ) , .Z ( HFSNET_112 ) ) ;
buffd1 HFSBUF_49969_170 ( .I ( HFSNET_114 ) , .Z ( HFSNET_113 ) ) ;
buffd3 HFSBUF_50872_171 ( .I ( HFSNET_115 ) , .Z ( HFSNET_114 ) ) ;
buffd3 HFSBUF_51325_172 ( .I ( HFSNET_135 ) , .Z ( HFSNET_115 ) ) ;
buffd3 HFSBUF_57302_173 ( .I ( HFSNET_126 ) , .Z ( HFSNET_116 ) ) ;
buffd3 HFSBUF_52945_174 ( .I ( HFSNET_126 ) , .Z ( HFSNET_117 ) ) ;
buffd3 HFSBUF_54229_175 ( .I ( HFSNET_126 ) , .Z ( HFSNET_118 ) ) ;
buffd3 HFSBUF_66884_176 ( .I ( HFSNET_126 ) , .Z ( HFSNET_119 ) ) ;
buffd1 HFSBUF_7339_84 ( .I ( N8 ) , .Z ( HFSNET_38 ) ) ;
buffd3 HFSBUF_64301_177 ( .I ( HFSNET_126 ) , .Z ( HFSNET_120 ) ) ;
buffd3 HFSBUF_60656_178 ( .I ( HFSNET_126 ) , .Z ( HFSNET_121 ) ) ;
buffd3 HFSBUF_62213_179 ( .I ( HFSNET_126 ) , .Z ( HFSNET_122 ) ) ;
buffd3 HFSBUF_58632_180 ( .I ( HFSNET_126 ) , .Z ( HFSNET_123 ) ) ;
buffd3 HFSBUF_63219_181 ( .I ( HFSNET_126 ) , .Z ( HFSNET_124 ) ) ;
buffd3 HFSBUF_65545_182 ( .I ( HFSNET_126 ) , .Z ( HFSNET_125 ) ) ;
bufbd4 HFSBUF_69237_183 ( .I ( HFSNET_135 ) , .Z ( HFSNET_126 ) ) ;
buffd3 HFSBUF_75074_184 ( .I ( HFSNET_131 ) , .Z ( HFSNET_127 ) ) ;
buffd1 HFSBUF_76080_185 ( .I ( HFSNET_131 ) , .Z ( HFSNET_128 ) ) ;
buffd3 HFSBUF_73981_186 ( .I ( HFSNET_131 ) , .Z ( HFSNET_129 ) ) ;
buffd3 HFSBUF_71341_187 ( .I ( HFSNET_131 ) , .Z ( HFSNET_130 ) ) ;
nr02d1 U138 ( .A1 ( n655 ) , .A2 ( mode[1] ) , .ZN ( n515 ) ) ;
nr02d0 U139 ( .A1 ( mode[1] ) , .A2 ( mode[0] ) , .ZN ( n516 ) ) ;
inv0d0 U141 ( .I ( mode[0] ) , .ZN ( n655 ) ) ;
nd02d1 U143 ( .A1 ( n24 ) , .A2 ( n25 ) , .ZN ( sensor_sel[8] ) ) ;
nd02d1 U144 ( .A1 ( n2 ) , .A2 ( n3 ) , .ZN ( sensor_sel[9] ) ) ;
nd02d1 U145 ( .A1 ( n30 ) , .A2 ( n31 ) , .ZN ( sensor_sel[87] ) ) ;
nd02d1 U146 ( .A1 ( n28 ) , .A2 ( n29 ) , .ZN ( sensor_sel[88] ) ) ;
nd02d1 U147 ( .A1 ( n26 ) , .A2 ( n27 ) , .ZN ( sensor_sel[89] ) ) ;
nd02d1 U148 ( .A1 ( n22 ) , .A2 ( n23 ) , .ZN ( sensor_sel[90] ) ) ;
nd02d1 U149 ( .A1 ( n20 ) , .A2 ( n21 ) , .ZN ( sensor_sel[91] ) ) ;
nd02d1 U150 ( .A1 ( n18 ) , .A2 ( n19 ) , .ZN ( sensor_sel[92] ) ) ;
nd02d1 U151 ( .A1 ( n16 ) , .A2 ( n17 ) , .ZN ( sensor_sel[93] ) ) ;
nd02d1 U152 ( .A1 ( n14 ) , .A2 ( n15 ) , .ZN ( sensor_sel[94] ) ) ;
nd02d1 U153 ( .A1 ( n12 ) , .A2 ( n13 ) , .ZN ( sensor_sel[95] ) ) ;
nd02d0 U154 ( .A1 ( n10 ) , .A2 ( n11 ) , .ZN ( sensor_sel[96] ) ) ;
nd02d1 U155 ( .A1 ( n8 ) , .A2 ( n9 ) , .ZN ( sensor_sel[97] ) ) ;
nd02d1 U156 ( .A1 ( n6 ) , .A2 ( n7 ) , .ZN ( sensor_sel[98] ) ) ;
nd02d1 U157 ( .A1 ( n4 ) , .A2 ( n5 ) , .ZN ( sensor_sel[99] ) ) ;
nd02d0 U158 ( .A1 ( n512 ) , .A2 ( n513 ) , .ZN ( sensor_sel[0] ) ) ;
nd02d1 U159 ( .A1 ( n290 ) , .A2 ( n291 ) , .ZN ( sensor_sel[1] ) ) ;
nd02d1 U160 ( .A1 ( n156 ) , .A2 ( n157 ) , .ZN ( sensor_sel[2] ) ) ;
nd02d1 U161 ( .A1 ( n134 ) , .A2 ( n135 ) , .ZN ( sensor_sel[3] ) ) ;
nd02d1 U162 ( .A1 ( n112 ) , .A2 ( n113 ) , .ZN ( sensor_sel[4] ) ) ;
nd02d1 U163 ( .A1 ( n90 ) , .A2 ( n91 ) , .ZN ( sensor_sel[5] ) ) ;
nd02d1 U164 ( .A1 ( n68 ) , .A2 ( n69 ) , .ZN ( sensor_sel[6] ) ) ;
nd02d1 U165 ( .A1 ( n46 ) , .A2 ( n47 ) , .ZN ( sensor_sel[7] ) ) ;
nd02d1 U166 ( .A1 ( n490 ) , .A2 ( n491 ) , .ZN ( sensor_sel[10] ) ) ;
nd02d1 U167 ( .A1 ( n468 ) , .A2 ( n469 ) , .ZN ( sensor_sel[11] ) ) ;
nd02d1 U168 ( .A1 ( n446 ) , .A2 ( n447 ) , .ZN ( sensor_sel[12] ) ) ;
nd02d1 U169 ( .A1 ( n424 ) , .A2 ( n425 ) , .ZN ( sensor_sel[13] ) ) ;
nd02d1 U170 ( .A1 ( n402 ) , .A2 ( n403 ) , .ZN ( sensor_sel[14] ) ) ;
nd02d1 U171 ( .A1 ( n380 ) , .A2 ( n381 ) , .ZN ( sensor_sel[15] ) ) ;
nd02d0 U172 ( .A1 ( n358 ) , .A2 ( n359 ) , .ZN ( sensor_sel[16] ) ) ;
nd02d1 U173 ( .A1 ( n336 ) , .A2 ( n337 ) , .ZN ( sensor_sel[17] ) ) ;
nd02d1 U174 ( .A1 ( n314 ) , .A2 ( n315 ) , .ZN ( sensor_sel[18] ) ) ;
nd02d1 U175 ( .A1 ( n292 ) , .A2 ( n293 ) , .ZN ( sensor_sel[19] ) ) ;
nd02d1 U176 ( .A1 ( n268 ) , .A2 ( n269 ) , .ZN ( sensor_sel[20] ) ) ;
nd02d1 U177 ( .A1 ( n246 ) , .A2 ( n247 ) , .ZN ( sensor_sel[21] ) ) ;
nd02d1 U178 ( .A1 ( n224 ) , .A2 ( n225 ) , .ZN ( sensor_sel[22] ) ) ;
nd02d1 U179 ( .A1 ( n202 ) , .A2 ( n203 ) , .ZN ( sensor_sel[23] ) ) ;
nd02d1 U180 ( .A1 ( n180 ) , .A2 ( n181 ) , .ZN ( sensor_sel[24] ) ) ;
nd02d1 U181 ( .A1 ( n166 ) , .A2 ( n167 ) , .ZN ( sensor_sel[25] ) ) ;
nd02d1 U182 ( .A1 ( n164 ) , .A2 ( n165 ) , .ZN ( sensor_sel[26] ) ) ;
nd02d1 U183 ( .A1 ( n162 ) , .A2 ( n163 ) , .ZN ( sensor_sel[27] ) ) ;
nd02d1 U184 ( .A1 ( n160 ) , .A2 ( n161 ) , .ZN ( sensor_sel[28] ) ) ;
nd02d1 U185 ( .A1 ( n158 ) , .A2 ( n159 ) , .ZN ( sensor_sel[29] ) ) ;
nd02d0 U186 ( .A1 ( n154 ) , .A2 ( n155 ) , .ZN ( sensor_sel[30] ) ) ;
nd02d1 U187 ( .A1 ( n152 ) , .A2 ( n153 ) , .ZN ( sensor_sel[31] ) ) ;
nd02d0 U188 ( .A1 ( n150 ) , .A2 ( n151 ) , .ZN ( sensor_sel[32] ) ) ;
nd02d1 U189 ( .A1 ( n148 ) , .A2 ( n149 ) , .ZN ( sensor_sel[33] ) ) ;
nd02d1 U190 ( .A1 ( n146 ) , .A2 ( n147 ) , .ZN ( sensor_sel[34] ) ) ;
nd02d1 U191 ( .A1 ( n144 ) , .A2 ( n145 ) , .ZN ( sensor_sel[35] ) ) ;
nd02d1 U192 ( .A1 ( n142 ) , .A2 ( n143 ) , .ZN ( sensor_sel[36] ) ) ;
nd02d1 U193 ( .A1 ( n140 ) , .A2 ( n141 ) , .ZN ( sensor_sel[37] ) ) ;
nd02d1 U194 ( .A1 ( n138 ) , .A2 ( n139 ) , .ZN ( sensor_sel[38] ) ) ;
nd02d1 U195 ( .A1 ( n136 ) , .A2 ( n137 ) , .ZN ( sensor_sel[39] ) ) ;
nd02d1 U196 ( .A1 ( n132 ) , .A2 ( n133 ) , .ZN ( sensor_sel[40] ) ) ;
nd02d1 U197 ( .A1 ( n130 ) , .A2 ( n131 ) , .ZN ( sensor_sel[41] ) ) ;
nd02d1 U198 ( .A1 ( n128 ) , .A2 ( n129 ) , .ZN ( sensor_sel[42] ) ) ;
nd02d1 U199 ( .A1 ( n126 ) , .A2 ( n127 ) , .ZN ( sensor_sel[43] ) ) ;
nd02d1 U200 ( .A1 ( n124 ) , .A2 ( n125 ) , .ZN ( sensor_sel[44] ) ) ;
nd02d1 U201 ( .A1 ( n122 ) , .A2 ( n123 ) , .ZN ( sensor_sel[45] ) ) ;
nd02d1 U202 ( .A1 ( n120 ) , .A2 ( n121 ) , .ZN ( sensor_sel[46] ) ) ;
nd02d1 U203 ( .A1 ( n118 ) , .A2 ( n119 ) , .ZN ( sensor_sel[47] ) ) ;
nd02d0 U204 ( .A1 ( n116 ) , .A2 ( n117 ) , .ZN ( sensor_sel[48] ) ) ;
nd02d1 U205 ( .A1 ( n114 ) , .A2 ( n115 ) , .ZN ( sensor_sel[49] ) ) ;
nd02d1 U206 ( .A1 ( n110 ) , .A2 ( n111 ) , .ZN ( sensor_sel[50] ) ) ;
nd02d1 U207 ( .A1 ( n108 ) , .A2 ( n109 ) , .ZN ( sensor_sel[51] ) ) ;
nd02d1 U208 ( .A1 ( n106 ) , .A2 ( n107 ) , .ZN ( sensor_sel[52] ) ) ;
nd02d1 U209 ( .A1 ( n104 ) , .A2 ( n105 ) , .ZN ( sensor_sel[53] ) ) ;
nd02d1 U210 ( .A1 ( n102 ) , .A2 ( n103 ) , .ZN ( sensor_sel[54] ) ) ;
nd02d1 U211 ( .A1 ( n100 ) , .A2 ( n101 ) , .ZN ( sensor_sel[55] ) ) ;
nd02d1 U212 ( .A1 ( n98 ) , .A2 ( n99 ) , .ZN ( sensor_sel[56] ) ) ;
nd02d1 U213 ( .A1 ( n96 ) , .A2 ( n97 ) , .ZN ( sensor_sel[57] ) ) ;
nd02d1 U214 ( .A1 ( n94 ) , .A2 ( n95 ) , .ZN ( sensor_sel[58] ) ) ;
nd02d1 U215 ( .A1 ( n92 ) , .A2 ( n93 ) , .ZN ( sensor_sel[59] ) ) ;
nd02d1 U216 ( .A1 ( n88 ) , .A2 ( n89 ) , .ZN ( sensor_sel[60] ) ) ;
nd02d1 U217 ( .A1 ( n86 ) , .A2 ( n87 ) , .ZN ( sensor_sel[61] ) ) ;
nd02d1 U218 ( .A1 ( n84 ) , .A2 ( n85 ) , .ZN ( sensor_sel[62] ) ) ;
nd02d1 U219 ( .A1 ( n82 ) , .A2 ( n83 ) , .ZN ( sensor_sel[63] ) ) ;
nd02d0 U220 ( .A1 ( n80 ) , .A2 ( n81 ) , .ZN ( sensor_sel[64] ) ) ;
nd02d1 U221 ( .A1 ( n78 ) , .A2 ( n79 ) , .ZN ( sensor_sel[65] ) ) ;
nd02d1 U222 ( .A1 ( n76 ) , .A2 ( n77 ) , .ZN ( sensor_sel[66] ) ) ;
nd02d1 U223 ( .A1 ( n74 ) , .A2 ( n75 ) , .ZN ( sensor_sel[67] ) ) ;
nd02d1 U224 ( .A1 ( n72 ) , .A2 ( n73 ) , .ZN ( sensor_sel[68] ) ) ;
nd02d1 U225 ( .A1 ( n70 ) , .A2 ( n71 ) , .ZN ( sensor_sel[69] ) ) ;
nd02d1 U226 ( .A1 ( n66 ) , .A2 ( n67 ) , .ZN ( sensor_sel[70] ) ) ;
nd02d1 U227 ( .A1 ( n64 ) , .A2 ( n65 ) , .ZN ( sensor_sel[71] ) ) ;
nd02d1 U228 ( .A1 ( n62 ) , .A2 ( n63 ) , .ZN ( sensor_sel[72] ) ) ;
nd02d1 U229 ( .A1 ( n60 ) , .A2 ( n61 ) , .ZN ( sensor_sel[73] ) ) ;
nd02d1 U230 ( .A1 ( n58 ) , .A2 ( n59 ) , .ZN ( sensor_sel[74] ) ) ;
nd02d1 U231 ( .A1 ( n56 ) , .A2 ( n57 ) , .ZN ( sensor_sel[75] ) ) ;
nd02d1 U232 ( .A1 ( n54 ) , .A2 ( n55 ) , .ZN ( sensor_sel[76] ) ) ;
nd02d1 U233 ( .A1 ( n52 ) , .A2 ( n53 ) , .ZN ( sensor_sel[77] ) ) ;
nd02d1 U234 ( .A1 ( n50 ) , .A2 ( n51 ) , .ZN ( sensor_sel[78] ) ) ;
nd02d1 U235 ( .A1 ( n48 ) , .A2 ( n49 ) , .ZN ( sensor_sel[79] ) ) ;
nd02d0 U236 ( .A1 ( n44 ) , .A2 ( n45 ) , .ZN ( sensor_sel[80] ) ) ;
nd02d1 U237 ( .A1 ( n42 ) , .A2 ( n43 ) , .ZN ( sensor_sel[81] ) ) ;
nd02d1 U238 ( .A1 ( n40 ) , .A2 ( n41 ) , .ZN ( sensor_sel[82] ) ) ;
nd02d1 U239 ( .A1 ( n38 ) , .A2 ( n39 ) , .ZN ( sensor_sel[83] ) ) ;
nd02d1 U240 ( .A1 ( n36 ) , .A2 ( n37 ) , .ZN ( sensor_sel[84] ) ) ;
nd02d1 U241 ( .A1 ( n34 ) , .A2 ( n35 ) , .ZN ( sensor_sel[85] ) ) ;
nd02d1 U242 ( .A1 ( n32 ) , .A2 ( n33 ) , .ZN ( sensor_sel[86] ) ) ;
nd02d1 U243 ( .A1 ( n510 ) , .A2 ( n511 ) , .ZN ( sensor_sel[100] ) ) ;
nd02d1 U244 ( .A1 ( n508 ) , .A2 ( n509 ) , .ZN ( sensor_sel[101] ) ) ;
nd02d1 U245 ( .A1 ( n506 ) , .A2 ( n507 ) , .ZN ( sensor_sel[102] ) ) ;
nd02d1 U246 ( .A1 ( n504 ) , .A2 ( n505 ) , .ZN ( sensor_sel[103] ) ) ;
nd02d1 U247 ( .A1 ( n502 ) , .A2 ( n503 ) , .ZN ( sensor_sel[104] ) ) ;
nd02d1 U248 ( .A1 ( n500 ) , .A2 ( n501 ) , .ZN ( sensor_sel[105] ) ) ;
nd02d1 U249 ( .A1 ( n498 ) , .A2 ( n499 ) , .ZN ( sensor_sel[106] ) ) ;
nd02d1 U250 ( .A1 ( n496 ) , .A2 ( n497 ) , .ZN ( sensor_sel[107] ) ) ;
nd02d1 U251 ( .A1 ( n494 ) , .A2 ( n495 ) , .ZN ( sensor_sel[108] ) ) ;
nd02d1 U252 ( .A1 ( n492 ) , .A2 ( n493 ) , .ZN ( sensor_sel[109] ) ) ;
nd02d1 U253 ( .A1 ( n488 ) , .A2 ( n489 ) , .ZN ( sensor_sel[110] ) ) ;
nd02d1 U254 ( .A1 ( n486 ) , .A2 ( n487 ) , .ZN ( sensor_sel[111] ) ) ;
nd02d0 U255 ( .A1 ( n484 ) , .A2 ( n485 ) , .ZN ( sensor_sel[112] ) ) ;
nd02d1 U256 ( .A1 ( n482 ) , .A2 ( n483 ) , .ZN ( sensor_sel[113] ) ) ;
nd02d1 U258 ( .A1 ( n480 ) , .A2 ( n481 ) , .ZN ( sensor_sel[114] ) ) ;
nd02d1 U259 ( .A1 ( n478 ) , .A2 ( n479 ) , .ZN ( sensor_sel[115] ) ) ;
nd02d1 U261 ( .A1 ( n476 ) , .A2 ( n477 ) , .ZN ( sensor_sel[116] ) ) ;
nd02d1 U774 ( .A1 ( n474 ) , .A2 ( n475 ) , .ZN ( sensor_sel[117] ) ) ;
nd02d1 U775 ( .A1 ( n472 ) , .A2 ( n473 ) , .ZN ( sensor_sel[118] ) ) ;
nd02d1 U776 ( .A1 ( n470 ) , .A2 ( n471 ) , .ZN ( sensor_sel[119] ) ) ;
nd02d1 U777 ( .A1 ( n466 ) , .A2 ( n467 ) , .ZN ( sensor_sel[120] ) ) ;
nd02d1 U778 ( .A1 ( n464 ) , .A2 ( n465 ) , .ZN ( sensor_sel[121] ) ) ;
nd02d1 U779 ( .A1 ( n462 ) , .A2 ( n463 ) , .ZN ( sensor_sel[122] ) ) ;
nd02d1 U780 ( .A1 ( n460 ) , .A2 ( n461 ) , .ZN ( sensor_sel[123] ) ) ;
nd02d1 U781 ( .A1 ( n458 ) , .A2 ( n459 ) , .ZN ( sensor_sel[124] ) ) ;
nd02d1 U782 ( .A1 ( n456 ) , .A2 ( n457 ) , .ZN ( sensor_sel[125] ) ) ;
nd02d1 U783 ( .A1 ( n454 ) , .A2 ( n455 ) , .ZN ( sensor_sel[126] ) ) ;
nd02d1 U784 ( .A1 ( n452 ) , .A2 ( n453 ) , .ZN ( sensor_sel[127] ) ) ;
nd02d0 U785 ( .A1 ( n450 ) , .A2 ( n451 ) , .ZN ( sensor_sel[128] ) ) ;
nd02d1 U786 ( .A1 ( n448 ) , .A2 ( n449 ) , .ZN ( sensor_sel[129] ) ) ;
nd02d1 U787 ( .A1 ( n444 ) , .A2 ( n445 ) , .ZN ( sensor_sel[130] ) ) ;
nd02d1 U788 ( .A1 ( n442 ) , .A2 ( n443 ) , .ZN ( sensor_sel[131] ) ) ;
nd02d1 U789 ( .A1 ( n440 ) , .A2 ( n441 ) , .ZN ( sensor_sel[132] ) ) ;
nd02d1 U790 ( .A1 ( n438 ) , .A2 ( n439 ) , .ZN ( sensor_sel[133] ) ) ;
nd02d1 U791 ( .A1 ( n436 ) , .A2 ( n437 ) , .ZN ( sensor_sel[134] ) ) ;
nd02d1 U792 ( .A1 ( n434 ) , .A2 ( n435 ) , .ZN ( sensor_sel[135] ) ) ;
nd02d1 U793 ( .A1 ( n432 ) , .A2 ( n433 ) , .ZN ( sensor_sel[136] ) ) ;
nd02d1 U794 ( .A1 ( n430 ) , .A2 ( n431 ) , .ZN ( sensor_sel[137] ) ) ;
nd02d1 U795 ( .A1 ( n428 ) , .A2 ( n429 ) , .ZN ( sensor_sel[138] ) ) ;
nd02d1 U796 ( .A1 ( n426 ) , .A2 ( n427 ) , .ZN ( sensor_sel[139] ) ) ;
nd02d1 U797 ( .A1 ( n422 ) , .A2 ( n423 ) , .ZN ( sensor_sel[140] ) ) ;
nd02d1 U798 ( .A1 ( n420 ) , .A2 ( n421 ) , .ZN ( sensor_sel[141] ) ) ;
nd02d1 U799 ( .A1 ( n418 ) , .A2 ( n419 ) , .ZN ( sensor_sel[142] ) ) ;
nd02d1 U800 ( .A1 ( n416 ) , .A2 ( n417 ) , .ZN ( sensor_sel[143] ) ) ;
nd02d0 U801 ( .A1 ( n414 ) , .A2 ( n415 ) , .ZN ( sensor_sel[144] ) ) ;
nd02d1 U802 ( .A1 ( n412 ) , .A2 ( n413 ) , .ZN ( sensor_sel[145] ) ) ;
nd02d1 U803 ( .A1 ( n410 ) , .A2 ( n411 ) , .ZN ( sensor_sel[146] ) ) ;
nd02d1 U804 ( .A1 ( n408 ) , .A2 ( n409 ) , .ZN ( sensor_sel[147] ) ) ;
nd02d1 U805 ( .A1 ( n406 ) , .A2 ( n407 ) , .ZN ( sensor_sel[148] ) ) ;
nd02d1 U806 ( .A1 ( n404 ) , .A2 ( n405 ) , .ZN ( sensor_sel[149] ) ) ;
nd02d1 U807 ( .A1 ( n400 ) , .A2 ( n401 ) , .ZN ( sensor_sel[150] ) ) ;
nd02d1 U808 ( .A1 ( n398 ) , .A2 ( n399 ) , .ZN ( sensor_sel[151] ) ) ;
nd02d1 U809 ( .A1 ( n396 ) , .A2 ( n397 ) , .ZN ( sensor_sel[152] ) ) ;
nd02d1 U810 ( .A1 ( n394 ) , .A2 ( n395 ) , .ZN ( sensor_sel[153] ) ) ;
nd02d1 U811 ( .A1 ( n392 ) , .A2 ( n393 ) , .ZN ( sensor_sel[154] ) ) ;
nd02d1 U812 ( .A1 ( n390 ) , .A2 ( n391 ) , .ZN ( sensor_sel[155] ) ) ;
nd02d1 U813 ( .A1 ( n388 ) , .A2 ( n389 ) , .ZN ( sensor_sel[156] ) ) ;
nd02d1 U814 ( .A1 ( n386 ) , .A2 ( n387 ) , .ZN ( sensor_sel[157] ) ) ;
nd02d1 U815 ( .A1 ( n384 ) , .A2 ( n385 ) , .ZN ( sensor_sel[158] ) ) ;
nd02d1 U816 ( .A1 ( n382 ) , .A2 ( n383 ) , .ZN ( sensor_sel[159] ) ) ;
nd02d0 U817 ( .A1 ( n378 ) , .A2 ( n379 ) , .ZN ( sensor_sel[160] ) ) ;
nd02d1 U818 ( .A1 ( n376 ) , .A2 ( n377 ) , .ZN ( sensor_sel[161] ) ) ;
nd02d1 U819 ( .A1 ( n374 ) , .A2 ( n375 ) , .ZN ( sensor_sel[162] ) ) ;
nd02d1 U820 ( .A1 ( n372 ) , .A2 ( n373 ) , .ZN ( sensor_sel[163] ) ) ;
nd02d1 U821 ( .A1 ( n370 ) , .A2 ( n371 ) , .ZN ( sensor_sel[164] ) ) ;
nd02d1 U822 ( .A1 ( n368 ) , .A2 ( n369 ) , .ZN ( sensor_sel[165] ) ) ;
nd02d1 U823 ( .A1 ( n366 ) , .A2 ( n367 ) , .ZN ( sensor_sel[166] ) ) ;
nd02d1 U824 ( .A1 ( n364 ) , .A2 ( n365 ) , .ZN ( sensor_sel[167] ) ) ;
nd02d1 U825 ( .A1 ( n362 ) , .A2 ( n363 ) , .ZN ( sensor_sel[168] ) ) ;
nd02d1 U826 ( .A1 ( n360 ) , .A2 ( n361 ) , .ZN ( sensor_sel[169] ) ) ;
nd02d1 U827 ( .A1 ( n356 ) , .A2 ( n357 ) , .ZN ( sensor_sel[170] ) ) ;
nd02d1 U828 ( .A1 ( n354 ) , .A2 ( n355 ) , .ZN ( sensor_sel[171] ) ) ;
nd02d1 U829 ( .A1 ( n352 ) , .A2 ( n353 ) , .ZN ( sensor_sel[172] ) ) ;
nd02d1 U830 ( .A1 ( n350 ) , .A2 ( n351 ) , .ZN ( sensor_sel[173] ) ) ;
nd02d1 U831 ( .A1 ( n348 ) , .A2 ( n349 ) , .ZN ( sensor_sel[174] ) ) ;
nd02d1 U832 ( .A1 ( n346 ) , .A2 ( n347 ) , .ZN ( sensor_sel[175] ) ) ;
nd02d0 U833 ( .A1 ( n344 ) , .A2 ( n345 ) , .ZN ( sensor_sel[176] ) ) ;
nd02d1 U834 ( .A1 ( n342 ) , .A2 ( n343 ) , .ZN ( sensor_sel[177] ) ) ;
nd02d1 U835 ( .A1 ( n340 ) , .A2 ( n341 ) , .ZN ( sensor_sel[178] ) ) ;
nd02d1 U836 ( .A1 ( n338 ) , .A2 ( n339 ) , .ZN ( sensor_sel[179] ) ) ;
nd02d1 U837 ( .A1 ( n334 ) , .A2 ( n335 ) , .ZN ( sensor_sel[180] ) ) ;
nd02d1 U838 ( .A1 ( n332 ) , .A2 ( n333 ) , .ZN ( sensor_sel[181] ) ) ;
nd02d1 U839 ( .A1 ( n330 ) , .A2 ( n331 ) , .ZN ( sensor_sel[182] ) ) ;
nd02d1 U840 ( .A1 ( n328 ) , .A2 ( n329 ) , .ZN ( sensor_sel[183] ) ) ;
nd02d1 U841 ( .A1 ( n326 ) , .A2 ( n327 ) , .ZN ( sensor_sel[184] ) ) ;
nd02d1 U842 ( .A1 ( n324 ) , .A2 ( n325 ) , .ZN ( sensor_sel[185] ) ) ;
nd02d1 U843 ( .A1 ( n322 ) , .A2 ( n323 ) , .ZN ( sensor_sel[186] ) ) ;
nd02d1 U844 ( .A1 ( n320 ) , .A2 ( n321 ) , .ZN ( sensor_sel[187] ) ) ;
nd02d1 U845 ( .A1 ( n318 ) , .A2 ( n319 ) , .ZN ( sensor_sel[188] ) ) ;
nd02d1 U846 ( .A1 ( n316 ) , .A2 ( n317 ) , .ZN ( sensor_sel[189] ) ) ;
nd02d1 U847 ( .A1 ( n312 ) , .A2 ( n313 ) , .ZN ( sensor_sel[190] ) ) ;
nd02d1 U848 ( .A1 ( n310 ) , .A2 ( n311 ) , .ZN ( sensor_sel[191] ) ) ;
nd02d0 U849 ( .A1 ( n308 ) , .A2 ( n309 ) , .ZN ( sensor_sel[192] ) ) ;
nd02d1 U850 ( .A1 ( n306 ) , .A2 ( n307 ) , .ZN ( sensor_sel[193] ) ) ;
nd02d1 U851 ( .A1 ( n304 ) , .A2 ( n305 ) , .ZN ( sensor_sel[194] ) ) ;
nd02d1 U852 ( .A1 ( n302 ) , .A2 ( n303 ) , .ZN ( sensor_sel[195] ) ) ;
nd02d1 U853 ( .A1 ( n300 ) , .A2 ( n301 ) , .ZN ( sensor_sel[196] ) ) ;
nd02d1 U854 ( .A1 ( n298 ) , .A2 ( n299 ) , .ZN ( sensor_sel[197] ) ) ;
nd02d1 U855 ( .A1 ( n296 ) , .A2 ( n297 ) , .ZN ( sensor_sel[198] ) ) ;
nd02d1 U856 ( .A1 ( n294 ) , .A2 ( n295 ) , .ZN ( sensor_sel[199] ) ) ;
nd02d1 U857 ( .A1 ( n288 ) , .A2 ( n289 ) , .ZN ( sensor_sel[200] ) ) ;
nd02d1 U858 ( .A1 ( n286 ) , .A2 ( n287 ) , .ZN ( sensor_sel[201] ) ) ;
nd02d1 U859 ( .A1 ( n284 ) , .A2 ( n285 ) , .ZN ( sensor_sel[202] ) ) ;
nd02d1 U860 ( .A1 ( n282 ) , .A2 ( n283 ) , .ZN ( sensor_sel[203] ) ) ;
nd02d1 U861 ( .A1 ( n280 ) , .A2 ( n281 ) , .ZN ( sensor_sel[204] ) ) ;
nd02d1 U862 ( .A1 ( n278 ) , .A2 ( n279 ) , .ZN ( sensor_sel[205] ) ) ;
nd02d1 U863 ( .A1 ( n276 ) , .A2 ( n277 ) , .ZN ( sensor_sel[206] ) ) ;
nd02d1 U864 ( .A1 ( n274 ) , .A2 ( n275 ) , .ZN ( sensor_sel[207] ) ) ;
nd02d0 U865 ( .A1 ( n272 ) , .A2 ( n273 ) , .ZN ( sensor_sel[208] ) ) ;
nd02d1 U866 ( .A1 ( n270 ) , .A2 ( n271 ) , .ZN ( sensor_sel[209] ) ) ;
nd02d0 U867 ( .A1 ( n266 ) , .A2 ( n267 ) , .ZN ( sensor_sel[210] ) ) ;
nd02d1 U868 ( .A1 ( n264 ) , .A2 ( n265 ) , .ZN ( sensor_sel[211] ) ) ;
nd02d1 U869 ( .A1 ( n262 ) , .A2 ( n263 ) , .ZN ( sensor_sel[212] ) ) ;
nd02d0 U870 ( .A1 ( n260 ) , .A2 ( n261 ) , .ZN ( sensor_sel[213] ) ) ;
nd02d1 U871 ( .A1 ( n258 ) , .A2 ( n259 ) , .ZN ( sensor_sel[214] ) ) ;
nd02d1 U872 ( .A1 ( n256 ) , .A2 ( n257 ) , .ZN ( sensor_sel[215] ) ) ;
nd02d1 U873 ( .A1 ( n254 ) , .A2 ( n255 ) , .ZN ( sensor_sel[216] ) ) ;
nd02d1 U874 ( .A1 ( n252 ) , .A2 ( n253 ) , .ZN ( sensor_sel[217] ) ) ;
nd02d1 U875 ( .A1 ( n250 ) , .A2 ( n251 ) , .ZN ( sensor_sel[218] ) ) ;
nd02d1 U876 ( .A1 ( n248 ) , .A2 ( n249 ) , .ZN ( sensor_sel[219] ) ) ;
nd02d1 U877 ( .A1 ( n244 ) , .A2 ( n245 ) , .ZN ( sensor_sel[220] ) ) ;
nd02d1 U878 ( .A1 ( n242 ) , .A2 ( n243 ) , .ZN ( sensor_sel[221] ) ) ;
nd02d1 U879 ( .A1 ( n240 ) , .A2 ( n241 ) , .ZN ( sensor_sel[222] ) ) ;
nd02d1 U880 ( .A1 ( n238 ) , .A2 ( n239 ) , .ZN ( sensor_sel[223] ) ) ;
nd02d0 U881 ( .A1 ( n236 ) , .A2 ( n237 ) , .ZN ( sensor_sel[224] ) ) ;
nd02d1 U882 ( .A1 ( n234 ) , .A2 ( n235 ) , .ZN ( sensor_sel[225] ) ) ;
nd02d1 U883 ( .A1 ( n232 ) , .A2 ( n233 ) , .ZN ( sensor_sel[226] ) ) ;
nd02d1 U884 ( .A1 ( n230 ) , .A2 ( n231 ) , .ZN ( sensor_sel[227] ) ) ;
nd02d1 U885 ( .A1 ( n228 ) , .A2 ( n229 ) , .ZN ( sensor_sel[228] ) ) ;
nd02d1 U886 ( .A1 ( n226 ) , .A2 ( n227 ) , .ZN ( sensor_sel[229] ) ) ;
nd02d1 U887 ( .A1 ( n222 ) , .A2 ( n223 ) , .ZN ( sensor_sel[230] ) ) ;
nd02d1 U888 ( .A1 ( n220 ) , .A2 ( n221 ) , .ZN ( sensor_sel[231] ) ) ;
nd02d1 U889 ( .A1 ( n218 ) , .A2 ( n219 ) , .ZN ( sensor_sel[232] ) ) ;
nd02d1 U890 ( .A1 ( n216 ) , .A2 ( n217 ) , .ZN ( sensor_sel[233] ) ) ;
nd02d1 U891 ( .A1 ( n214 ) , .A2 ( n215 ) , .ZN ( sensor_sel[234] ) ) ;
nd02d1 U892 ( .A1 ( n212 ) , .A2 ( n213 ) , .ZN ( sensor_sel[235] ) ) ;
nd02d1 U893 ( .A1 ( n210 ) , .A2 ( n211 ) , .ZN ( sensor_sel[236] ) ) ;
nd02d1 U894 ( .A1 ( n208 ) , .A2 ( n209 ) , .ZN ( sensor_sel[237] ) ) ;
nd02d1 U895 ( .A1 ( n206 ) , .A2 ( n207 ) , .ZN ( sensor_sel[238] ) ) ;
nd02d1 U896 ( .A1 ( n204 ) , .A2 ( n205 ) , .ZN ( sensor_sel[239] ) ) ;
nd02d0 U897 ( .A1 ( n200 ) , .A2 ( n201 ) , .ZN ( sensor_sel[240] ) ) ;
nd02d1 U898 ( .A1 ( n198 ) , .A2 ( n199 ) , .ZN ( sensor_sel[241] ) ) ;
nd02d1 U899 ( .A1 ( n196 ) , .A2 ( n197 ) , .ZN ( sensor_sel[242] ) ) ;
nd02d1 U900 ( .A1 ( n194 ) , .A2 ( n195 ) , .ZN ( sensor_sel[243] ) ) ;
nd02d1 U901 ( .A1 ( n192 ) , .A2 ( n193 ) , .ZN ( sensor_sel[244] ) ) ;
nd02d1 U902 ( .A1 ( n190 ) , .A2 ( n191 ) , .ZN ( sensor_sel[245] ) ) ;
nd02d1 U903 ( .A1 ( n188 ) , .A2 ( n189 ) , .ZN ( sensor_sel[246] ) ) ;
nd02d1 U904 ( .A1 ( n186 ) , .A2 ( n187 ) , .ZN ( sensor_sel[247] ) ) ;
nd02d1 U905 ( .A1 ( n184 ) , .A2 ( n185 ) , .ZN ( sensor_sel[248] ) ) ;
nd02d1 U906 ( .A1 ( n182 ) , .A2 ( n183 ) , .ZN ( sensor_sel[249] ) ) ;
nd02d1 U907 ( .A1 ( n178 ) , .A2 ( n179 ) , .ZN ( sensor_sel[250] ) ) ;
nd02d1 U908 ( .A1 ( n176 ) , .A2 ( n177 ) , .ZN ( sensor_sel[251] ) ) ;
nd02d1 U909 ( .A1 ( n174 ) , .A2 ( n175 ) , .ZN ( sensor_sel[252] ) ) ;
nd02d1 U910 ( .A1 ( n172 ) , .A2 ( n173 ) , .ZN ( sensor_sel[253] ) ) ;
nd02d1 U911 ( .A1 ( n170 ) , .A2 ( n171 ) , .ZN ( sensor_sel[254] ) ) ;
nd02d1 U912 ( .A1 ( n168 ) , .A2 ( n169 ) , .ZN ( sensor_sel[255] ) ) ;
buffd3 HFSBUF_342_0 ( .I ( f_clk[7] ) , .Z ( HFSNET_0 ) ) ;
buffd3 HFSBUF_326_4 ( .I ( f_clk[5] ) , .Z ( HFSNET_3 ) ) ;
buffd3 HFSBUF_192_7 ( .I ( f_clk[4] ) , .Z ( HFSNET_6 ) ) ;
buffd3 HFSBUF_397_27 ( .I ( f_clk[3] ) , .Z ( HFSNET_7 ) ) ;
buffd3 HFSBUF_617_28 ( .I ( f_clk[3] ) , .Z ( HFSNET_8 ) ) ;
buffd3 HFSBUF_706_31 ( .I ( HFSNET_11 ) , .Z ( HFSNET_9 ) ) ;
buffd3 HFSBUF_474_33 ( .I ( HFSNET_11 ) , .Z ( HFSNET_10 ) ) ;
buffd3 HFSBUF_872_34 ( .I ( f_clk[2] ) , .Z ( HFSNET_11 ) ) ;
buffd3 HFSBUF_1026_47 ( .I ( HFSNET_15 ) , .Z ( HFSNET_12 ) ) ;
buffd3 HFSBUF_122_49 ( .I ( HFSNET_15 ) , .Z ( HFSNET_13 ) ) ;
buffd3 HFSBUF_701_50 ( .I ( HFSNET_15 ) , .Z ( HFSNET_14 ) ) ;
buffd3 HFSBUF_1951_51 ( .I ( f_clk[1] ) , .Z ( HFSNET_15 ) ) ;
buffd3 HFSBUF_1246_54 ( .I ( HFSNET_18 ) , .Z ( HFSNET_17 ) ) ;
buffd3 HFSBUF_1970_56 ( .I ( f_clk[0] ) , .Z ( HFSNET_18 ) ) ;
buffd3 HFSBUF_414_59 ( .I ( HFSNET_21 ) , .Z ( HFSNET_19 ) ) ;
buffd3 HFSBUF_567_60 ( .I ( HFSNET_21 ) , .Z ( HFSNET_20 ) ) ;
buffd3 HFSBUF_865_61 ( .I ( f_clk[0] ) , .Z ( HFSNET_21 ) ) ;
endmodule


module f_div_WIDTH16_DW01_inc_0_DW01_inc_31 ( A , SUM ) ;
input  [15:0] A ;
output [15:0] SUM ;

wire [14:2] carry ;

ah01d1 U1_1_13 ( .A ( A[13] ) , .B ( carry[13] ) , .CO ( carry[14] ) , 
    .S ( SUM[13] ) ) ;
ah01d1 U1_1_12 ( .A ( A[12] ) , .B ( carry[12] ) , .CO ( carry[13] ) , 
    .S ( SUM[12] ) ) ;
ah01d1 U1_1_11 ( .A ( A[11] ) , .B ( carry[11] ) , .CO ( carry[12] ) , 
    .S ( SUM[11] ) ) ;
ah01d1 U1_1_10 ( .A ( A[10] ) , .B ( carry[10] ) , .CO ( carry[11] ) , 
    .S ( SUM[10] ) ) ;
ah01d1 U1_1_9 ( .A ( A[9] ) , .B ( carry[9] ) , .CO ( carry[10] ) , 
    .S ( SUM[9] ) ) ;
ah01d1 U1_1_8 ( .A ( A[8] ) , .B ( carry[8] ) , .CO ( carry[9] ) , 
    .S ( SUM[8] ) ) ;
ah01d1 U1_1_7 ( .A ( A[7] ) , .B ( carry[7] ) , .CO ( carry[8] ) , 
    .S ( SUM[7] ) ) ;
ah01d1 U1_1_6 ( .A ( A[6] ) , .B ( carry[6] ) , .CO ( carry[7] ) , 
    .S ( SUM[6] ) ) ;
ah01d1 U1_1_5 ( .A ( A[5] ) , .B ( carry[5] ) , .CO ( carry[6] ) , 
    .S ( SUM[5] ) ) ;
ah01d1 U1_1_4 ( .A ( A[4] ) , .B ( carry[4] ) , .CO ( carry[5] ) , 
    .S ( SUM[4] ) ) ;
ah01d1 U1_1_3 ( .A ( A[3] ) , .B ( carry[3] ) , .CO ( carry[4] ) , 
    .S ( SUM[3] ) ) ;
ah01d0 U1_1_2 ( .A ( A[2] ) , .B ( carry[2] ) , .CO ( carry[3] ) , 
    .S ( SUM[2] ) ) ;
ah01d0 U1_1_1 ( .A ( A[1] ) , .B ( A[0] ) , .CO ( carry[2] ) , .S ( SUM[1] ) ) ;
inv0d0 U1 ( .I ( A[0] ) , .ZN ( SUM[0] ) ) ;
aoim22d1 ctmTdsLR_1_239 ( .A1 ( A[14] ) , .A2 ( carry[14] ) , .B1 ( A[14] ) , 
    .B2 ( carry[14] ) , .Z ( SUM[14] ) ) ;
nd02d1 ctmTdsLR_2_240 ( .A1 ( carry[14] ) , .A2 ( A[14] ) , 
    .ZN ( tmp_net14 ) ) ;
oaim22d1 ctmTdsLR_3_241 ( .A1 ( A[15] ) , .A2 ( tmp_net14 ) , .B1 ( A[15] ) , 
    .B2 ( tmp_net14 ) , .ZN ( SUM[15] ) ) ;
endmodule


module f_div_WIDTH16 ( clk , rst , taps , ZCTSNET_0 ) ;
input  clk ;
input  rst ;
output [15:0] taps ;
input  ZCTSNET_0 ;

f_div_WIDTH16_DW01_inc_0_DW01_inc_31 add_171 ( .A ( taps ) ,
    .SUM ( { N16 , N15 , N14 , N13 , N12 , N11 , N10 , N9 , N8 , N7 , N6 , 
        N5 , N4 , N3 , N2 , N1 } ) ) ;
dfcrq1 \taps_reg[1] ( .D ( N2 ) , .CP ( ZCTSNET_0 ) , .CDN ( rst ) , 
    .Q ( taps[1] ) ) ;
dfcrq1 \taps_reg[2] ( .D ( N3 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( taps[2] ) ) ;
dfcrq1 \taps_reg[3] ( .D ( N4 ) , .CP ( ZCTSNET_0 ) , .CDN ( rst ) , 
    .Q ( taps[3] ) ) ;
dfcrq1 \taps_reg[4] ( .D ( N5 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( taps[4] ) ) ;
dfcrq1 \taps_reg[5] ( .D ( N6 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( taps[5] ) ) ;
dfcrq1 \taps_reg[6] ( .D ( N7 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( taps[6] ) ) ;
dfcrq1 \taps_reg[7] ( .D ( N8 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( taps[7] ) ) ;
dfcrq1 \taps_reg[8] ( .D ( N9 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( taps[8] ) ) ;
dfcrq1 \taps_reg[9] ( .D ( N10 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( taps[9] ) ) ;
dfcrq1 \taps_reg[10] ( .D ( N11 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( taps[10] ) ) ;
dfcrq1 \taps_reg[11] ( .D ( N12 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( taps[11] ) ) ;
dfcrq1 \taps_reg[12] ( .D ( N13 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( taps[12] ) ) ;
dfcrq1 \taps_reg[13] ( .D ( N14 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( taps[13] ) ) ;
dfcrq1 \taps_reg[14] ( .D ( N15 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( taps[14] ) ) ;
dfcrq1 \taps_reg[15] ( .D ( N16 ) , .CP ( ZCTSNET_0 ) , .CDN ( rst ) , 
    .Q ( taps[15] ) ) ;
dfcrq2 \taps_reg[0] ( .D ( N1 ) , .CP ( ZCTSNET_0 ) , .CDN ( rst ) , 
    .Q ( taps[0] ) ) ;
endmodule


module controller_NUM_LANES16 ( clk , rst , cfg_wr , lane_sel , f_sel , 
    mode_wr , mode_in , mode_out , freeze , f_out , HFSNET_0 , HFSNET_1 , 
    HFSNET_3 , HFSNET_4 ) ;
input  clk ;
input  rst ;
input  cfg_wr ;
input  [3:0] lane_sel ;
input  [3:0] f_sel ;
input  mode_wr ;
input  [1:0] mode_in ;
output [1:0] mode_out ;
input  freeze ;
output [15:0] f_out ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  HFSNET_3 ;
input  HFSNET_4 ;

wire [15:0] clk_taps ;

lanlq1 \CLK_GATE[0].latch_en_reg ( .D ( n416 ) , .EN ( N110 ) , 
    .Q ( \CLK_GATE[0].latch_en ) ) ;
lanlq1 \CLK_GATE[1].latch_en_reg ( .D ( n416 ) , .EN ( N112 ) , 
    .Q ( \CLK_GATE[1].latch_en ) ) ;
lanlq1 \CLK_GATE[2].latch_en_reg ( .D ( n107 ) , .EN ( N114 ) , 
    .Q ( \CLK_GATE[2].latch_en ) ) ;
lanlq1 \CLK_GATE[3].latch_en_reg ( .D ( n107 ) , .EN ( N116 ) , 
    .Q ( \CLK_GATE[3].latch_en ) ) ;
lanlq1 \CLK_GATE[4].latch_en_reg ( .D ( n106 ) , .EN ( N118 ) , 
    .Q ( \CLK_GATE[4].latch_en ) ) ;
lanlq1 \CLK_GATE[5].latch_en_reg ( .D ( n106 ) , .EN ( N120 ) , 
    .Q ( \CLK_GATE[5].latch_en ) ) ;
lanlq1 \CLK_GATE[6].latch_en_reg ( .D ( n106 ) , .EN ( N122 ) , 
    .Q ( \CLK_GATE[6].latch_en ) ) ;
lanlq1 \CLK_GATE[7].latch_en_reg ( .D ( n106 ) , .EN ( N124 ) , 
    .Q ( \CLK_GATE[7].latch_en ) ) ;
lanlq1 \CLK_GATE[8].latch_en_reg ( .D ( n105 ) , .EN ( N126 ) , 
    .Q ( \CLK_GATE[8].latch_en ) ) ;
lanlq1 \CLK_GATE[9].latch_en_reg ( .D ( n105 ) , .EN ( N128 ) , 
    .Q ( \CLK_GATE[9].latch_en ) ) ;
lanlq1 \CLK_GATE[10].latch_en_reg ( .D ( n105 ) , .EN ( N130 ) , 
    .Q ( \CLK_GATE[10].latch_en ) ) ;
lanlq1 \CLK_GATE[11].latch_en_reg ( .D ( n105 ) , .EN ( N132 ) , 
    .Q ( \CLK_GATE[11].latch_en ) ) ;
lanlq1 \CLK_GATE[12].latch_en_reg ( .D ( n105 ) , .EN ( N134 ) , 
    .Q ( \CLK_GATE[12].latch_en ) ) ;
lanlq1 \CLK_GATE[13].latch_en_reg ( .D ( n105 ) , .EN ( N136 ) , 
    .Q ( \CLK_GATE[13].latch_en ) ) ;
lanlq1 \CLK_GATE[14].latch_en_reg ( .D ( n105 ) , .EN ( N138 ) , 
    .Q ( \CLK_GATE[14].latch_en ) ) ;
lanlq1 \CLK_GATE[15].latch_en_reg ( .D ( n105 ) , .EN ( N140 ) , 
    .Q ( \CLK_GATE[15].latch_en ) ) ;
oai21d1 U5 ( .B1 ( mode_out[0] ) , .B2 ( freeze ) , .A ( n406 ) , 
    .ZN ( n107 ) ) ;
aor22d1 U8 ( .A1 ( n415 ) , .A2 ( mode_out[0] ) , .B1 ( mode_wr ) , 
    .B2 ( mode_in[0] ) , .Z ( n37 ) ) ;
aor22d1 U9 ( .A1 ( n415 ) , .A2 ( mode_out[1] ) , .B1 ( mode_in[1] ) , 
    .B2 ( mode_wr ) , .Z ( n38 ) ) ;
oaim22d1 U11 ( .A1 ( n3 ) , .A2 ( n414 ) , .B1 ( N89 ) , .B2 ( n3 ) , 
    .ZN ( n39 ) ) ;
oaim22d1 U12 ( .A1 ( n3 ) , .A2 ( n413 ) , .B1 ( N90 ) , .B2 ( n3 ) , 
    .ZN ( n40 ) ) ;
oaim22d1 U13 ( .A1 ( n3 ) , .A2 ( n412 ) , .B1 ( N91 ) , .B2 ( n3 ) , 
    .ZN ( n41 ) ) ;
oaim22d1 U14 ( .A1 ( n3 ) , .A2 ( n411 ) , .B1 ( N92 ) , .B2 ( n3 ) , 
    .ZN ( n42 ) ) ;
oaim22d1 U16 ( .A1 ( n414 ) , .A2 ( n10 ) , .B1 ( N85 ) , .B2 ( n10 ) , 
    .ZN ( n43 ) ) ;
oaim22d1 U17 ( .A1 ( n413 ) , .A2 ( n10 ) , .B1 ( N86 ) , .B2 ( n10 ) , 
    .ZN ( n44 ) ) ;
oaim22d1 U18 ( .A1 ( n412 ) , .A2 ( n10 ) , .B1 ( N87 ) , .B2 ( n10 ) , 
    .ZN ( n45 ) ) ;
oaim22d1 U19 ( .A1 ( n411 ) , .A2 ( n10 ) , .B1 ( N88 ) , .B2 ( n10 ) , 
    .ZN ( n46 ) ) ;
oaim22d1 U21 ( .A1 ( n414 ) , .A2 ( n12 ) , .B1 ( N81 ) , .B2 ( n12 ) , 
    .ZN ( n47 ) ) ;
oaim22d1 U22 ( .A1 ( n413 ) , .A2 ( n12 ) , .B1 ( N82 ) , .B2 ( n12 ) , 
    .ZN ( n48 ) ) ;
oaim22d1 U23 ( .A1 ( n412 ) , .A2 ( n12 ) , .B1 ( N83 ) , .B2 ( n12 ) , 
    .ZN ( n49 ) ) ;
oaim22d1 U24 ( .A1 ( n411 ) , .A2 ( n12 ) , .B1 ( N84 ) , .B2 ( n12 ) , 
    .ZN ( n50 ) ) ;
oaim22d1 U26 ( .A1 ( n414 ) , .A2 ( n14 ) , .B1 ( N77 ) , .B2 ( n14 ) , 
    .ZN ( n51 ) ) ;
oaim22d1 U27 ( .A1 ( n413 ) , .A2 ( n14 ) , .B1 ( N78 ) , .B2 ( n14 ) , 
    .ZN ( n52 ) ) ;
oaim22d1 U28 ( .A1 ( n412 ) , .A2 ( n14 ) , .B1 ( N79 ) , .B2 ( n14 ) , 
    .ZN ( n53 ) ) ;
oaim22d1 U29 ( .A1 ( n411 ) , .A2 ( n14 ) , .B1 ( N80 ) , .B2 ( n14 ) , 
    .ZN ( n54 ) ) ;
oaim22d1 U31 ( .A1 ( n414 ) , .A2 ( n15 ) , .B1 ( N73 ) , .B2 ( n15 ) , 
    .ZN ( n55 ) ) ;
oaim22d1 U32 ( .A1 ( n413 ) , .A2 ( n15 ) , .B1 ( N74 ) , .B2 ( n15 ) , 
    .ZN ( n56 ) ) ;
oaim22d1 U33 ( .A1 ( n412 ) , .A2 ( n15 ) , .B1 ( N75 ) , .B2 ( n15 ) , 
    .ZN ( n57 ) ) ;
oaim22d1 U34 ( .A1 ( n411 ) , .A2 ( n15 ) , .B1 ( N76 ) , .B2 ( n15 ) , 
    .ZN ( n58 ) ) ;
oaim22d1 U36 ( .A1 ( n414 ) , .A2 ( n17 ) , .B1 ( N69 ) , .B2 ( n17 ) , 
    .ZN ( n59 ) ) ;
oaim22d1 U37 ( .A1 ( n413 ) , .A2 ( n17 ) , .B1 ( N70 ) , .B2 ( n17 ) , 
    .ZN ( n60 ) ) ;
oaim22d1 U38 ( .A1 ( n412 ) , .A2 ( n17 ) , .B1 ( N71 ) , .B2 ( n17 ) , 
    .ZN ( n61 ) ) ;
oaim22d1 U39 ( .A1 ( n411 ) , .A2 ( n17 ) , .B1 ( N72 ) , .B2 ( n17 ) , 
    .ZN ( n62 ) ) ;
oaim22d1 U41 ( .A1 ( n414 ) , .A2 ( n18 ) , .B1 ( N65 ) , .B2 ( n18 ) , 
    .ZN ( n63 ) ) ;
oaim22d1 U42 ( .A1 ( n413 ) , .A2 ( n18 ) , .B1 ( N66 ) , .B2 ( n18 ) , 
    .ZN ( n64 ) ) ;
oaim22d1 U43 ( .A1 ( n412 ) , .A2 ( n18 ) , .B1 ( N67 ) , .B2 ( n18 ) , 
    .ZN ( n65 ) ) ;
oaim22d1 U44 ( .A1 ( n411 ) , .A2 ( n18 ) , .B1 ( N68 ) , .B2 ( n18 ) , 
    .ZN ( n66 ) ) ;
oaim22d1 U47 ( .A1 ( n414 ) , .A2 ( n21 ) , .B1 ( N61 ) , .B2 ( n21 ) , 
    .ZN ( n67 ) ) ;
oaim22d1 U48 ( .A1 ( n413 ) , .A2 ( n21 ) , .B1 ( N62 ) , .B2 ( n21 ) , 
    .ZN ( n68 ) ) ;
oaim22d1 U49 ( .A1 ( n412 ) , .A2 ( n21 ) , .B1 ( N63 ) , .B2 ( n21 ) , 
    .ZN ( n69 ) ) ;
oaim22d1 U50 ( .A1 ( n411 ) , .A2 ( n21 ) , .B1 ( N64 ) , .B2 ( n21 ) , 
    .ZN ( n70 ) ) ;
oaim22d1 U54 ( .A1 ( n414 ) , .A2 ( n23 ) , .B1 ( N57 ) , .B2 ( n23 ) , 
    .ZN ( n71 ) ) ;
oaim22d1 U55 ( .A1 ( n413 ) , .A2 ( n23 ) , .B1 ( N58 ) , .B2 ( n23 ) , 
    .ZN ( n72 ) ) ;
oaim22d1 U56 ( .A1 ( n412 ) , .A2 ( n23 ) , .B1 ( N59 ) , .B2 ( n23 ) , 
    .ZN ( n73 ) ) ;
oaim22d1 U57 ( .A1 ( n411 ) , .A2 ( n23 ) , .B1 ( N60 ) , .B2 ( n23 ) , 
    .ZN ( n74 ) ) ;
oaim22d1 U59 ( .A1 ( n414 ) , .A2 ( n25 ) , .B1 ( N53 ) , .B2 ( n25 ) , 
    .ZN ( n75 ) ) ;
oaim22d1 U60 ( .A1 ( n413 ) , .A2 ( n25 ) , .B1 ( N54 ) , .B2 ( n25 ) , 
    .ZN ( n76 ) ) ;
oaim22d1 U61 ( .A1 ( n412 ) , .A2 ( n25 ) , .B1 ( N55 ) , .B2 ( n25 ) , 
    .ZN ( n77 ) ) ;
oaim22d1 U62 ( .A1 ( n411 ) , .A2 ( n25 ) , .B1 ( N56 ) , .B2 ( n25 ) , 
    .ZN ( n78 ) ) ;
oaim22d1 U65 ( .A1 ( n414 ) , .A2 ( n29 ) , .B1 ( N49 ) , .B2 ( n29 ) , 
    .ZN ( n79 ) ) ;
oaim22d1 U66 ( .A1 ( n413 ) , .A2 ( n29 ) , .B1 ( N50 ) , .B2 ( n29 ) , 
    .ZN ( n80 ) ) ;
oaim22d1 U67 ( .A1 ( n412 ) , .A2 ( n29 ) , .B1 ( N51 ) , .B2 ( n29 ) , 
    .ZN ( n81 ) ) ;
oaim22d1 U68 ( .A1 ( n411 ) , .A2 ( n29 ) , .B1 ( N52 ) , .B2 ( n29 ) , 
    .ZN ( n82 ) ) ;
oaim22d1 U70 ( .A1 ( n414 ) , .A2 ( n30 ) , .B1 ( N45 ) , .B2 ( n30 ) , 
    .ZN ( n83 ) ) ;
oaim22d1 U71 ( .A1 ( n413 ) , .A2 ( n30 ) , .B1 ( N46 ) , .B2 ( n30 ) , 
    .ZN ( n84 ) ) ;
oaim22d1 U72 ( .A1 ( n412 ) , .A2 ( n30 ) , .B1 ( N47 ) , .B2 ( n30 ) , 
    .ZN ( n85 ) ) ;
oaim22d1 U73 ( .A1 ( n411 ) , .A2 ( n30 ) , .B1 ( N48 ) , .B2 ( n30 ) , 
    .ZN ( n86 ) ) ;
oaim22d1 U77 ( .A1 ( n414 ) , .A2 ( n31 ) , .B1 ( N41 ) , .B2 ( n31 ) , 
    .ZN ( n87 ) ) ;
oaim22d1 U78 ( .A1 ( n413 ) , .A2 ( n31 ) , .B1 ( N42 ) , .B2 ( n31 ) , 
    .ZN ( n88 ) ) ;
oaim22d1 U79 ( .A1 ( n412 ) , .A2 ( n31 ) , .B1 ( N43 ) , .B2 ( n31 ) , 
    .ZN ( n89 ) ) ;
oaim22d1 U80 ( .A1 ( n411 ) , .A2 ( n31 ) , .B1 ( N44 ) , .B2 ( n31 ) , 
    .ZN ( n90 ) ) ;
oaim22d1 U82 ( .A1 ( n414 ) , .A2 ( n32 ) , .B1 ( N37 ) , .B2 ( n32 ) , 
    .ZN ( n91 ) ) ;
oaim22d1 U83 ( .A1 ( n413 ) , .A2 ( n32 ) , .B1 ( N38 ) , .B2 ( n32 ) , 
    .ZN ( n92 ) ) ;
oaim22d1 U84 ( .A1 ( n412 ) , .A2 ( n32 ) , .B1 ( N39 ) , .B2 ( n32 ) , 
    .ZN ( n93 ) ) ;
oaim22d1 U85 ( .A1 ( n411 ) , .A2 ( n32 ) , .B1 ( N40 ) , .B2 ( n32 ) , 
    .ZN ( n94 ) ) ;
oaim22d1 U89 ( .A1 ( n414 ) , .A2 ( n33 ) , .B1 ( N33 ) , .B2 ( n33 ) , 
    .ZN ( n95 ) ) ;
oaim22d1 U90 ( .A1 ( n413 ) , .A2 ( n33 ) , .B1 ( N34 ) , .B2 ( n33 ) , 
    .ZN ( n96 ) ) ;
oaim22d1 U91 ( .A1 ( n412 ) , .A2 ( n33 ) , .B1 ( N35 ) , .B2 ( n33 ) , 
    .ZN ( n97 ) ) ;
oaim22d1 U92 ( .A1 ( n411 ) , .A2 ( n33 ) , .B1 ( N36 ) , .B2 ( n33 ) , 
    .ZN ( n98 ) ) ;
oaim22d1 U95 ( .A1 ( n414 ) , .A2 ( n35 ) , .B1 ( N29 ) , .B2 ( n35 ) , 
    .ZN ( n99 ) ) ;
oaim22d1 U97 ( .A1 ( n413 ) , .A2 ( n35 ) , .B1 ( N30 ) , .B2 ( n35 ) , 
    .ZN ( n100 ) ) ;
oaim22d1 U99 ( .A1 ( n412 ) , .A2 ( n35 ) , .B1 ( N31 ) , .B2 ( n35 ) , 
    .ZN ( n101 ) ) ;
oaim22d1 U102 ( .A1 ( n411 ) , .A2 ( n35 ) , .B1 ( N32 ) , .B2 ( n35 ) , 
    .ZN ( n103 ) ) ;
an02d0 U46 ( .A1 ( lane_sel[0] ) , .A2 ( n20 ) , .Z ( n9 ) ) ;
an02d0 U52 ( .A1 ( n20 ) , .A2 ( n410 ) , .Z ( n11 ) ) ;
an02d0 U53 ( .A1 ( lane_sel[3] ) , .A2 ( cfg_wr ) , .Z ( n20 ) ) ;
an02d0 U94 ( .A1 ( n34 ) , .A2 ( lane_sel[0] ) , .Z ( n24 ) ) ;
an02d0 U105 ( .A1 ( n34 ) , .A2 ( n410 ) , .Z ( n26 ) ) ;
an02d2 U112 ( .A1 ( N124 ) , .A2 ( \CLK_GATE[7].latch_en ) , .Z ( f_out[7] ) ) ;
an02d2 U113 ( .A1 ( N122 ) , .A2 ( \CLK_GATE[6].latch_en ) , .Z ( f_out[6] ) ) ;
an02d2 U114 ( .A1 ( N120 ) , .A2 ( \CLK_GATE[5].latch_en ) , .Z ( f_out[5] ) ) ;
an02d2 U115 ( .A1 ( N118 ) , .A2 ( \CLK_GATE[4].latch_en ) , .Z ( f_out[4] ) ) ;
an02d4 U116 ( .A1 ( N116 ) , .A2 ( \CLK_GATE[3].latch_en ) , .Z ( f_out[3] ) ) ;
an02d0 U117 ( .A1 ( N114 ) , .A2 ( \CLK_GATE[2].latch_en ) , .Z ( f_out[2] ) ) ;
an02d4 U118 ( .A1 ( N112 ) , .A2 ( \CLK_GATE[1].latch_en ) , .Z ( f_out[1] ) ) ;
an02d4 U125 ( .A1 ( N110 ) , .A2 ( \CLK_GATE[0].latch_en ) , .Z ( f_out[0] ) ) ;
f_div_WIDTH16 u_div ( .clk ( ZCTSNET_5 ) , .rst ( HFSNET_2 ) , 
    .taps ( clk_taps ) , .ZCTSNET_0 ( ZCTSNET_6 ) ) ;
dfcrq1 \mode_out_reg[1] ( .D ( n38 ) , .CP ( ZCTSNET_6 ) , .CDN ( HFSNET_3 ) , 
    .Q ( mode_out[1] ) ) ;
dfcrq1 \mode_out_reg[0] ( .D ( n37 ) , .CP ( ZCTSNET_6 ) , .CDN ( HFSNET_3 ) , 
    .Q ( mode_out[0] ) ) ;
dfcrq1 \sel_reg_reg[9][3] ( .D ( n66 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_4 ) , .Q ( N68 ) ) ;
dfcrq1 \sel_reg_reg[9][2] ( .D ( n65 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_4 ) , .Q ( N67 ) ) ;
dfcrq1 \sel_reg_reg[9][1] ( .D ( n64 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_4 ) , .Q ( N66 ) ) ;
dfcrq1 \sel_reg_reg[9][0] ( .D ( n63 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_4 ) , .Q ( N65 ) ) ;
dfcrq1 \sel_reg_reg[1][3] ( .D ( n98 ) , .CP ( ZCTSNET_5 ) , .CDN ( rst ) , 
    .Q ( N36 ) ) ;
dfcrq1 \sel_reg_reg[1][2] ( .D ( n97 ) , .CP ( ZCTSNET_5 ) , 
    .CDN ( HFSNET_2 ) , .Q ( N35 ) ) ;
dfcrq1 \sel_reg_reg[1][1] ( .D ( n96 ) , .CP ( ZCTSNET_5 ) , 
    .CDN ( HFSNET_2 ) , .Q ( N34 ) ) ;
dfcrq1 \sel_reg_reg[1][0] ( .D ( n95 ) , .CP ( ZCTSNET_5 ) , .CDN ( rst ) , 
    .Q ( N33 ) ) ;
dfcrq1 \sel_reg_reg[11][3] ( .D ( n58 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_4 ) , .Q ( N76 ) ) ;
dfcrq1 \sel_reg_reg[11][2] ( .D ( n57 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_3 ) , .Q ( N75 ) ) ;
dfcrq1 \sel_reg_reg[11][1] ( .D ( n56 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_4 ) , .Q ( N74 ) ) ;
dfcrq1 \sel_reg_reg[11][0] ( .D ( n55 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_4 ) , .Q ( N73 ) ) ;
dfcrq1 \sel_reg_reg[3][3] ( .D ( n90 ) , .CP ( ZCTSNET_5 ) , .CDN ( rst ) , 
    .Q ( N44 ) ) ;
dfcrq1 \sel_reg_reg[3][2] ( .D ( n89 ) , .CP ( ZCTSNET_5 ) , .CDN ( rst ) , 
    .Q ( N43 ) ) ;
dfcrq1 \sel_reg_reg[3][1] ( .D ( n88 ) , .CP ( ZCTSNET_5 ) , .CDN ( rst ) , 
    .Q ( N42 ) ) ;
dfcrq1 \sel_reg_reg[3][0] ( .D ( n87 ) , .CP ( ZCTSNET_5 ) , .CDN ( rst ) , 
    .Q ( N41 ) ) ;
dfcrq1 \sel_reg_reg[15][3] ( .D ( n42 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_1 ) , .Q ( N92 ) ) ;
dfcrq1 \sel_reg_reg[15][2] ( .D ( n41 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_3 ) , .Q ( N91 ) ) ;
dfcrq1 \sel_reg_reg[15][1] ( .D ( n40 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_1 ) , .Q ( N90 ) ) ;
dfcrq1 \sel_reg_reg[15][0] ( .D ( n39 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_1 ) , .Q ( N89 ) ) ;
dfcrq1 \sel_reg_reg[13][3] ( .D ( n50 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_1 ) , .Q ( N84 ) ) ;
dfcrq1 \sel_reg_reg[13][2] ( .D ( n49 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_1 ) , .Q ( N83 ) ) ;
dfcrq1 \sel_reg_reg[13][1] ( .D ( n48 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_1 ) , .Q ( N82 ) ) ;
dfcrq1 \sel_reg_reg[13][0] ( .D ( n47 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_1 ) , .Q ( N81 ) ) ;
dfcrq1 \sel_reg_reg[12][3] ( .D ( n54 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_1 ) , .Q ( N80 ) ) ;
dfcrq1 \sel_reg_reg[12][2] ( .D ( n53 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_1 ) , .Q ( N79 ) ) ;
dfcrq1 \sel_reg_reg[12][1] ( .D ( n52 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_1 ) , .Q ( N78 ) ) ;
dfcrq1 \sel_reg_reg[12][0] ( .D ( n51 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_1 ) , .Q ( N77 ) ) ;
dfcrq1 \sel_reg_reg[10][3] ( .D ( n62 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_4 ) , .Q ( N72 ) ) ;
dfcrq1 \sel_reg_reg[10][2] ( .D ( n61 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_4 ) , .Q ( N71 ) ) ;
dfcrq1 \sel_reg_reg[10][1] ( .D ( n60 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_4 ) , .Q ( N70 ) ) ;
dfcrq1 \sel_reg_reg[10][0] ( .D ( n59 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_4 ) , .Q ( N69 ) ) ;
dfcrq1 \sel_reg_reg[8][3] ( .D ( n70 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_4 ) , .Q ( N64 ) ) ;
dfcrq1 \sel_reg_reg[8][2] ( .D ( n69 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_4 ) , .Q ( N63 ) ) ;
dfcrq1 \sel_reg_reg[8][1] ( .D ( n68 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_4 ) , .Q ( N62 ) ) ;
dfcrq1 \sel_reg_reg[8][0] ( .D ( n67 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_4 ) , .Q ( N61 ) ) ;
dfcrq1 \sel_reg_reg[7][3] ( .D ( n74 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_4 ) , .Q ( N60 ) ) ;
dfcrq1 \sel_reg_reg[7][2] ( .D ( n73 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_4 ) , .Q ( N59 ) ) ;
dfcrq1 \sel_reg_reg[7][1] ( .D ( n72 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_4 ) , .Q ( N58 ) ) ;
dfcrq1 \sel_reg_reg[7][0] ( .D ( n71 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_4 ) , .Q ( N57 ) ) ;
dfcrq1 \sel_reg_reg[5][3] ( .D ( n82 ) , .CP ( ZCTSNET_5 ) , 
    .CDN ( HFSNET_0 ) , .Q ( N52 ) ) ;
dfcrq1 \sel_reg_reg[5][2] ( .D ( n81 ) , .CP ( ZCTSNET_5 ) , 
    .CDN ( HFSNET_0 ) , .Q ( N51 ) ) ;
dfcrq1 \sel_reg_reg[5][1] ( .D ( n80 ) , .CP ( ZCTSNET_5 ) , .CDN ( rst ) , 
    .Q ( N50 ) ) ;
dfcrq1 \sel_reg_reg[5][0] ( .D ( n79 ) , .CP ( ZCTSNET_5 ) , .CDN ( rst ) , 
    .Q ( N49 ) ) ;
dfcrq1 \sel_reg_reg[6][3] ( .D ( n78 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_1 ) , .Q ( N56 ) ) ;
dfcrq1 \sel_reg_reg[6][2] ( .D ( n77 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_1 ) , .Q ( N55 ) ) ;
dfcrq1 \sel_reg_reg[6][1] ( .D ( n76 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_1 ) , .Q ( N54 ) ) ;
dfcrq1 \sel_reg_reg[6][0] ( .D ( n75 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_2 ) , .Q ( N53 ) ) ;
dfcrq1 \sel_reg_reg[4][3] ( .D ( n86 ) , .CP ( ZCTSNET_5 ) , 
    .CDN ( HFSNET_0 ) , .Q ( N48 ) ) ;
dfcrq1 \sel_reg_reg[4][2] ( .D ( n85 ) , .CP ( ZCTSNET_5 ) , 
    .CDN ( HFSNET_0 ) , .Q ( N47 ) ) ;
dfcrq1 \sel_reg_reg[4][1] ( .D ( n84 ) , .CP ( ZCTSNET_5 ) , 
    .CDN ( HFSNET_0 ) , .Q ( N46 ) ) ;
dfcrq1 \sel_reg_reg[4][0] ( .D ( n83 ) , .CP ( ZCTSNET_5 ) , 
    .CDN ( HFSNET_0 ) , .Q ( N45 ) ) ;
dfcrq1 \sel_reg_reg[2][3] ( .D ( n94 ) , .CP ( ZCTSNET_5 ) , .CDN ( rst ) , 
    .Q ( N40 ) ) ;
dfcrq1 \sel_reg_reg[2][2] ( .D ( n93 ) , .CP ( ZCTSNET_5 ) , .CDN ( rst ) , 
    .Q ( N39 ) ) ;
dfcrq1 \sel_reg_reg[2][1] ( .D ( n92 ) , .CP ( ZCTSNET_5 ) , .CDN ( rst ) , 
    .Q ( N38 ) ) ;
dfcrq1 \sel_reg_reg[2][0] ( .D ( n91 ) , .CP ( ZCTSNET_5 ) , .CDN ( rst ) , 
    .Q ( N37 ) ) ;
dfcrq1 \sel_reg_reg[0][3] ( .D ( n103 ) , .CP ( ZCTSNET_5 ) , .CDN ( rst ) , 
    .Q ( N32 ) ) ;
dfcrq1 \sel_reg_reg[0][2] ( .D ( n101 ) , .CP ( ZCTSNET_5 ) , 
    .CDN ( HFSNET_2 ) , .Q ( N31 ) ) ;
dfcrq1 \sel_reg_reg[0][1] ( .D ( n100 ) , .CP ( ZCTSNET_5 ) , .CDN ( rst ) , 
    .Q ( N30 ) ) ;
dfcrq1 \sel_reg_reg[0][0] ( .D ( n99 ) , .CP ( ZCTSNET_5 ) , .CDN ( rst ) , 
    .Q ( N29 ) ) ;
dfcrq1 \sel_reg_reg[14][3] ( .D ( n46 ) , .CP ( ZCTSNET_5 ) , 
    .CDN ( HFSNET_2 ) , .Q ( N88 ) ) ;
dfcrq1 \sel_reg_reg[14][2] ( .D ( n45 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_1 ) , .Q ( N87 ) ) ;
dfcrq1 \sel_reg_reg[14][1] ( .D ( n44 ) , .CP ( ZCTSNET_6 ) , 
    .CDN ( HFSNET_1 ) , .Q ( N86 ) ) ;
dfcrq1 \sel_reg_reg[14][0] ( .D ( n43 ) , .CP ( ZCTSNET_5 ) , 
    .CDN ( HFSNET_2 ) , .Q ( N85 ) ) ;
buffd1 HFSBUF_90597_200 ( .I ( HFSNET_4 ) , .Z ( HFSNET_2 ) ) ;
buffda ZCTSBUF_5848_564 ( .I ( clk ) , .Z ( ZCTSNET_5 ) ) ;
buffda ZCTSBUF_7231_565 ( .I ( clk ) , .Z ( ZCTSNET_6 ) ) ;
an02d2 U7 ( .A1 ( N140 ) , .A2 ( \CLK_GATE[15].latch_en ) , .Z ( f_out[15] ) ) ;
an02d2 U10 ( .A1 ( N138 ) , .A2 ( \CLK_GATE[14].latch_en ) , 
    .Z ( f_out[14] ) ) ;
an02d2 U15 ( .A1 ( N136 ) , .A2 ( \CLK_GATE[13].latch_en ) , 
    .Z ( f_out[13] ) ) ;
an02d2 U20 ( .A1 ( N134 ) , .A2 ( \CLK_GATE[12].latch_en ) , 
    .Z ( f_out[12] ) ) ;
an02d2 U25 ( .A1 ( N132 ) , .A2 ( \CLK_GATE[11].latch_en ) , 
    .Z ( f_out[11] ) ) ;
an02d2 U30 ( .A1 ( N130 ) , .A2 ( \CLK_GATE[10].latch_en ) , 
    .Z ( f_out[10] ) ) ;
an02d2 U35 ( .A1 ( N128 ) , .A2 ( \CLK_GATE[9].latch_en ) , .Z ( f_out[9] ) ) ;
an02d2 U40 ( .A1 ( N126 ) , .A2 ( \CLK_GATE[8].latch_en ) , .Z ( f_out[8] ) ) ;
nd02d1 U45 ( .A1 ( n8 ) , .A2 ( n11 ) , .ZN ( n10 ) ) ;
nd02d1 U51 ( .A1 ( n26 ) , .A2 ( n8 ) , .ZN ( n25 ) ) ;
nd02d1 U63 ( .A1 ( n13 ) , .A2 ( n9 ) , .ZN ( n12 ) ) ;
nd02d0 U64 ( .A1 ( n13 ) , .A2 ( n11 ) , .ZN ( n14 ) ) ;
nd02d1 U69 ( .A1 ( n16 ) , .A2 ( n9 ) , .ZN ( n15 ) ) ;
nd02d0 U74 ( .A1 ( n16 ) , .A2 ( n11 ) , .ZN ( n17 ) ) ;
nd02d1 U75 ( .A1 ( n9 ) , .A2 ( n19 ) , .ZN ( n18 ) ) ;
nd02d0 U76 ( .A1 ( n19 ) , .A2 ( n11 ) , .ZN ( n21 ) ) ;
nd02d1 U81 ( .A1 ( n24 ) , .A2 ( n8 ) , .ZN ( n23 ) ) ;
nd02d1 U86 ( .A1 ( n24 ) , .A2 ( n13 ) , .ZN ( n29 ) ) ;
nd02d1 U87 ( .A1 ( n26 ) , .A2 ( n13 ) , .ZN ( n30 ) ) ;
nd02d1 U88 ( .A1 ( n24 ) , .A2 ( n16 ) , .ZN ( n31 ) ) ;
nd02d0 U93 ( .A1 ( n26 ) , .A2 ( n16 ) , .ZN ( n32 ) ) ;
nd02d1 U96 ( .A1 ( n24 ) , .A2 ( n19 ) , .ZN ( n33 ) ) ;
nd02d1 U98 ( .A1 ( n26 ) , .A2 ( n19 ) , .ZN ( n35 ) ) ;
nd02d1 U100 ( .A1 ( n8 ) , .A2 ( n9 ) , .ZN ( n3 ) ) ;
nr02d0 U101 ( .A1 ( n408 ) , .A2 ( n409 ) , .ZN ( n8 ) ) ;
inv0d0 U103 ( .I ( n106 ) , .ZN ( n406 ) ) ;
nr02d1 U106 ( .A1 ( mode_out[0] ) , .A2 ( n406 ) , .ZN ( n105 ) ) ;
nr02d0 U107 ( .A1 ( freeze ) , .A2 ( mode_out[1] ) , .ZN ( n106 ) ) ;
nr02d0 U108 ( .A1 ( n408 ) , .A2 ( lane_sel[1] ) , .ZN ( n13 ) ) ;
nr02d0 U109 ( .A1 ( n409 ) , .A2 ( lane_sel[2] ) , .ZN ( n16 ) ) ;
nr02d0 U110 ( .A1 ( lane_sel[2] ) , .A2 ( lane_sel[1] ) , .ZN ( n19 ) ) ;
inv0d0 U111 ( .I ( N92 ) , .ZN ( n405 ) ) ;
inv0d0 U119 ( .I ( N88 ) , .ZN ( n386 ) ) ;
inv0d0 U120 ( .I ( N84 ) , .ZN ( n367 ) ) ;
inv0d0 U121 ( .I ( N80 ) , .ZN ( n348 ) ) ;
inv0d0 U122 ( .I ( N76 ) , .ZN ( n329 ) ) ;
inv0d0 U123 ( .I ( N72 ) , .ZN ( n310 ) ) ;
inv0d0 U124 ( .I ( N68 ) , .ZN ( n291 ) ) ;
inv0d0 U126 ( .I ( N64 ) , .ZN ( n272 ) ) ;
inv0d0 U127 ( .I ( N60 ) , .ZN ( n253 ) ) ;
inv0d0 U128 ( .I ( N56 ) , .ZN ( n234 ) ) ;
inv0d0 U129 ( .I ( N52 ) , .ZN ( n215 ) ) ;
inv0d0 U130 ( .I ( N48 ) , .ZN ( n196 ) ) ;
inv0d0 U131 ( .I ( N44 ) , .ZN ( n177 ) ) ;
inv0d0 U132 ( .I ( N40 ) , .ZN ( n158 ) ) ;
inv0d0 U133 ( .I ( N36 ) , .ZN ( n139 ) ) ;
inv0d0 U134 ( .I ( N32 ) , .ZN ( n120 ) ) ;
nr02d0 U135 ( .A1 ( n407 ) , .A2 ( lane_sel[3] ) , .ZN ( n34 ) ) ;
inv0d0 U136 ( .I ( cfg_wr ) , .ZN ( n407 ) ) ;
inv0d0 U137 ( .I ( lane_sel[1] ) , .ZN ( n409 ) ) ;
inv0d1 U138 ( .I ( f_sel[0] ) , .ZN ( n414 ) ) ;
inv0d1 U139 ( .I ( f_sel[1] ) , .ZN ( n413 ) ) ;
inv0d1 U140 ( .I ( f_sel[2] ) , .ZN ( n412 ) ) ;
inv0d1 U141 ( .I ( f_sel[3] ) , .ZN ( n411 ) ) ;
inv0d0 U142 ( .I ( lane_sel[2] ) , .ZN ( n408 ) ) ;
inv0d0 U144 ( .I ( N89 ) , .ZN ( n403 ) ) ;
inv0d0 U145 ( .I ( N85 ) , .ZN ( n384 ) ) ;
inv0d0 U146 ( .I ( N81 ) , .ZN ( n365 ) ) ;
inv0d0 U147 ( .I ( N77 ) , .ZN ( n346 ) ) ;
inv0d0 U148 ( .I ( N73 ) , .ZN ( n327 ) ) ;
inv0d0 U149 ( .I ( N69 ) , .ZN ( n308 ) ) ;
inv0d0 U150 ( .I ( N65 ) , .ZN ( n289 ) ) ;
inv0d0 U151 ( .I ( N61 ) , .ZN ( n270 ) ) ;
inv0d0 U152 ( .I ( N57 ) , .ZN ( n251 ) ) ;
inv0d0 U153 ( .I ( N53 ) , .ZN ( n232 ) ) ;
inv0d0 U154 ( .I ( N49 ) , .ZN ( n213 ) ) ;
inv0d0 U155 ( .I ( N45 ) , .ZN ( n194 ) ) ;
inv0d0 U156 ( .I ( N41 ) , .ZN ( n175 ) ) ;
inv0d0 U157 ( .I ( N37 ) , .ZN ( n156 ) ) ;
inv0d0 U158 ( .I ( N33 ) , .ZN ( n137 ) ) ;
inv0d0 U159 ( .I ( N29 ) , .ZN ( n118 ) ) ;
inv0d0 U160 ( .I ( N90 ) , .ZN ( n404 ) ) ;
inv0d0 U161 ( .I ( N86 ) , .ZN ( n385 ) ) ;
inv0d0 U162 ( .I ( N82 ) , .ZN ( n366 ) ) ;
inv0d0 U163 ( .I ( N78 ) , .ZN ( n347 ) ) ;
inv0d0 U164 ( .I ( N74 ) , .ZN ( n328 ) ) ;
inv0d0 U165 ( .I ( N70 ) , .ZN ( n309 ) ) ;
inv0d0 U166 ( .I ( N66 ) , .ZN ( n290 ) ) ;
inv0d0 U167 ( .I ( N62 ) , .ZN ( n271 ) ) ;
inv0d0 U168 ( .I ( N58 ) , .ZN ( n252 ) ) ;
inv0d0 U169 ( .I ( N54 ) , .ZN ( n233 ) ) ;
inv0d0 U170 ( .I ( N50 ) , .ZN ( n214 ) ) ;
inv0d0 U171 ( .I ( N46 ) , .ZN ( n195 ) ) ;
inv0d0 U172 ( .I ( N42 ) , .ZN ( n176 ) ) ;
inv0d0 U173 ( .I ( N38 ) , .ZN ( n157 ) ) ;
inv0d0 U174 ( .I ( N34 ) , .ZN ( n138 ) ) ;
inv0d0 U175 ( .I ( N30 ) , .ZN ( n119 ) ) ;
inv0d0 U176 ( .I ( mode_wr ) , .ZN ( n415 ) ) ;
inv0d0 U177 ( .I ( freeze ) , .ZN ( n416 ) ) ;
inv0d0 U178 ( .I ( lane_sel[0] ) , .ZN ( n410 ) ) ;
nr02d0 U179 ( .A1 ( n119 ) , .A2 ( N29 ) , .ZN ( n108 ) ) ;
nr02d0 U180 ( .A1 ( n119 ) , .A2 ( n118 ) , .ZN ( n104 ) ) ;
aoi22d1 U181 ( .A1 ( clk_taps[2] ) , .A2 ( n108 ) , .B1 ( clk_taps[3] ) , 
    .B2 ( n104 ) , .ZN ( n102 ) ) ;
nr02d0 U182 ( .A1 ( N29 ) , .A2 ( N30 ) , .ZN ( n110 ) ) ;
nr02d0 U183 ( .A1 ( n118 ) , .A2 ( N30 ) , .ZN ( n109 ) ) ;
aoi22d1 U184 ( .A1 ( clk_taps[0] ) , .A2 ( n110 ) , .B1 ( clk_taps[1] ) , 
    .B2 ( n109 ) , .ZN ( n36 ) ) ;
aoi22d1 U185 ( .A1 ( clk_taps[6] ) , .A2 ( n108 ) , .B1 ( clk_taps[7] ) , 
    .B2 ( n104 ) , .ZN ( n27 ) ) ;
aoi22d1 U186 ( .A1 ( clk_taps[4] ) , .A2 ( n110 ) , .B1 ( clk_taps[5] ) , 
    .B2 ( n109 ) , .ZN ( n22 ) ) ;
oaim21d1 U187 ( .B1 ( n27 ) , .B2 ( n22 ) , .A ( N31 ) , .ZN ( n28 ) ) ;
aon211d1 U188 ( .C1 ( n102 ) , .C2 ( n36 ) , .B ( N31 ) , .A ( n28 ) , 
    .ZN ( n117 ) ) ;
aoi22d1 U189 ( .A1 ( clk_taps[10] ) , .A2 ( n108 ) , .B1 ( clk_taps[11] ) , 
    .B2 ( n104 ) , .ZN ( n115 ) ) ;
aoi22d1 U190 ( .A1 ( clk_taps[8] ) , .A2 ( n110 ) , .B1 ( clk_taps[9] ) , 
    .B2 ( n109 ) , .ZN ( n114 ) ) ;
aoi22d1 U191 ( .A1 ( clk_taps[14] ) , .A2 ( n108 ) , .B1 ( clk_taps[15] ) , 
    .B2 ( n104 ) , .ZN ( n112 ) ) ;
aoi22d1 U192 ( .A1 ( clk_taps[12] ) , .A2 ( n110 ) , .B1 ( clk_taps[13] ) , 
    .B2 ( n109 ) , .ZN ( n111 ) ) ;
oaim21d1 U193 ( .B1 ( n112 ) , .B2 ( n111 ) , .A ( N31 ) , .ZN ( n113 ) ) ;
aon211d1 U194 ( .C1 ( n115 ) , .C2 ( n114 ) , .B ( N31 ) , .A ( n113 ) , 
    .ZN ( n116 ) ) ;
aor22d1 U195 ( .A1 ( n117 ) , .A2 ( n120 ) , .B1 ( N32 ) , .B2 ( n116 ) , 
    .Z ( N110 ) ) ;
nr02d0 U196 ( .A1 ( n138 ) , .A2 ( N33 ) , .ZN ( n127 ) ) ;
nr02d0 U197 ( .A1 ( n138 ) , .A2 ( n137 ) , .ZN ( n126 ) ) ;
aoi22d1 U198 ( .A1 ( clk_taps[2] ) , .A2 ( n127 ) , .B1 ( clk_taps[3] ) , 
    .B2 ( n126 ) , .ZN ( n125 ) ) ;
nr02d0 U199 ( .A1 ( N33 ) , .A2 ( N34 ) , .ZN ( n129 ) ) ;
nr02d0 U200 ( .A1 ( n137 ) , .A2 ( N34 ) , .ZN ( n128 ) ) ;
aoi22d1 U201 ( .A1 ( clk_taps[0] ) , .A2 ( n129 ) , .B1 ( clk_taps[1] ) , 
    .B2 ( n128 ) , .ZN ( n124 ) ) ;
aoi22d1 U202 ( .A1 ( clk_taps[6] ) , .A2 ( n127 ) , .B1 ( clk_taps[7] ) , 
    .B2 ( n126 ) , .ZN ( n122 ) ) ;
aoi22d1 U203 ( .A1 ( clk_taps[4] ) , .A2 ( n129 ) , .B1 ( clk_taps[5] ) , 
    .B2 ( n128 ) , .ZN ( n121 ) ) ;
oaim21d1 U204 ( .B1 ( n122 ) , .B2 ( n121 ) , .A ( N35 ) , .ZN ( n123 ) ) ;
aon211d1 U205 ( .C1 ( n125 ) , .C2 ( n124 ) , .B ( N35 ) , .A ( n123 ) , 
    .ZN ( n136 ) ) ;
aoi22d1 U206 ( .A1 ( clk_taps[10] ) , .A2 ( n127 ) , .B1 ( clk_taps[11] ) , 
    .B2 ( n126 ) , .ZN ( n134 ) ) ;
aoi22d1 U207 ( .A1 ( clk_taps[8] ) , .A2 ( n129 ) , .B1 ( clk_taps[9] ) , 
    .B2 ( n128 ) , .ZN ( n133 ) ) ;
aoi22d1 U208 ( .A1 ( clk_taps[14] ) , .A2 ( n127 ) , .B1 ( clk_taps[15] ) , 
    .B2 ( n126 ) , .ZN ( n131 ) ) ;
aoi22d1 U209 ( .A1 ( clk_taps[12] ) , .A2 ( n129 ) , .B1 ( clk_taps[13] ) , 
    .B2 ( n128 ) , .ZN ( n130 ) ) ;
oaim21d1 U210 ( .B1 ( n131 ) , .B2 ( n130 ) , .A ( N35 ) , .ZN ( n132 ) ) ;
aon211d1 U211 ( .C1 ( n134 ) , .C2 ( n133 ) , .B ( N35 ) , .A ( n132 ) , 
    .ZN ( n135 ) ) ;
aor22d1 U212 ( .A1 ( n136 ) , .A2 ( n139 ) , .B1 ( N36 ) , .B2 ( n135 ) , 
    .Z ( N112 ) ) ;
nr02d0 U213 ( .A1 ( n157 ) , .A2 ( N37 ) , .ZN ( n146 ) ) ;
nr02d0 U214 ( .A1 ( n157 ) , .A2 ( n156 ) , .ZN ( n145 ) ) ;
aoi22d1 U215 ( .A1 ( clk_taps[2] ) , .A2 ( n146 ) , .B1 ( clk_taps[3] ) , 
    .B2 ( n145 ) , .ZN ( n144 ) ) ;
nr02d0 U216 ( .A1 ( N37 ) , .A2 ( N38 ) , .ZN ( n148 ) ) ;
nr02d0 U217 ( .A1 ( n156 ) , .A2 ( N38 ) , .ZN ( n147 ) ) ;
aoi22d1 U218 ( .A1 ( clk_taps[0] ) , .A2 ( n148 ) , .B1 ( clk_taps[1] ) , 
    .B2 ( n147 ) , .ZN ( n143 ) ) ;
aoi22d1 U219 ( .A1 ( clk_taps[6] ) , .A2 ( n146 ) , .B1 ( clk_taps[7] ) , 
    .B2 ( n145 ) , .ZN ( n141 ) ) ;
aoi22d1 U220 ( .A1 ( clk_taps[4] ) , .A2 ( n148 ) , .B1 ( clk_taps[5] ) , 
    .B2 ( n147 ) , .ZN ( n140 ) ) ;
oaim21d1 U221 ( .B1 ( n141 ) , .B2 ( n140 ) , .A ( N39 ) , .ZN ( n142 ) ) ;
aon211d1 U222 ( .C1 ( n144 ) , .C2 ( n143 ) , .B ( N39 ) , .A ( n142 ) , 
    .ZN ( n155 ) ) ;
aoi22d1 U223 ( .A1 ( clk_taps[10] ) , .A2 ( n146 ) , .B1 ( clk_taps[11] ) , 
    .B2 ( n145 ) , .ZN ( n153 ) ) ;
aoi22d1 U224 ( .A1 ( clk_taps[8] ) , .A2 ( n148 ) , .B1 ( clk_taps[9] ) , 
    .B2 ( n147 ) , .ZN ( n152 ) ) ;
aoi22d1 U225 ( .A1 ( clk_taps[14] ) , .A2 ( n146 ) , .B1 ( clk_taps[15] ) , 
    .B2 ( n145 ) , .ZN ( n150 ) ) ;
aoi22d1 U226 ( .A1 ( clk_taps[12] ) , .A2 ( n148 ) , .B1 ( clk_taps[13] ) , 
    .B2 ( n147 ) , .ZN ( n149 ) ) ;
oaim21d1 U227 ( .B1 ( n150 ) , .B2 ( n149 ) , .A ( N39 ) , .ZN ( n151 ) ) ;
aon211d1 U228 ( .C1 ( n153 ) , .C2 ( n152 ) , .B ( N39 ) , .A ( n151 ) , 
    .ZN ( n154 ) ) ;
aor22d1 U229 ( .A1 ( n155 ) , .A2 ( n158 ) , .B1 ( N40 ) , .B2 ( n154 ) , 
    .Z ( N114 ) ) ;
nr02d0 U230 ( .A1 ( n176 ) , .A2 ( N41 ) , .ZN ( n165 ) ) ;
nr02d0 U231 ( .A1 ( n176 ) , .A2 ( n175 ) , .ZN ( n164 ) ) ;
aoi22d1 U232 ( .A1 ( clk_taps[2] ) , .A2 ( n165 ) , .B1 ( clk_taps[3] ) , 
    .B2 ( n164 ) , .ZN ( n163 ) ) ;
nr02d0 U233 ( .A1 ( N41 ) , .A2 ( N42 ) , .ZN ( n167 ) ) ;
nr02d0 U234 ( .A1 ( n175 ) , .A2 ( N42 ) , .ZN ( n166 ) ) ;
aoi22d1 U235 ( .A1 ( clk_taps[0] ) , .A2 ( n167 ) , .B1 ( clk_taps[1] ) , 
    .B2 ( n166 ) , .ZN ( n162 ) ) ;
aoi22d1 U236 ( .A1 ( clk_taps[6] ) , .A2 ( n165 ) , .B1 ( clk_taps[7] ) , 
    .B2 ( n164 ) , .ZN ( n160 ) ) ;
aoi22d1 U237 ( .A1 ( clk_taps[4] ) , .A2 ( n167 ) , .B1 ( clk_taps[5] ) , 
    .B2 ( n166 ) , .ZN ( n159 ) ) ;
oaim21d1 U238 ( .B1 ( n160 ) , .B2 ( n159 ) , .A ( N43 ) , .ZN ( n161 ) ) ;
aon211d1 U239 ( .C1 ( n163 ) , .C2 ( n162 ) , .B ( N43 ) , .A ( n161 ) , 
    .ZN ( n174 ) ) ;
aoi22d1 U240 ( .A1 ( clk_taps[10] ) , .A2 ( n165 ) , .B1 ( clk_taps[11] ) , 
    .B2 ( n164 ) , .ZN ( n172 ) ) ;
aoi22d1 U241 ( .A1 ( clk_taps[8] ) , .A2 ( n167 ) , .B1 ( clk_taps[9] ) , 
    .B2 ( n166 ) , .ZN ( n171 ) ) ;
aoi22d1 U242 ( .A1 ( clk_taps[14] ) , .A2 ( n165 ) , .B1 ( clk_taps[15] ) , 
    .B2 ( n164 ) , .ZN ( n169 ) ) ;
aoi22d1 U243 ( .A1 ( clk_taps[12] ) , .A2 ( n167 ) , .B1 ( clk_taps[13] ) , 
    .B2 ( n166 ) , .ZN ( n168 ) ) ;
oaim21d1 U244 ( .B1 ( n169 ) , .B2 ( n168 ) , .A ( N43 ) , .ZN ( n170 ) ) ;
aon211d1 U245 ( .C1 ( n172 ) , .C2 ( n171 ) , .B ( N43 ) , .A ( n170 ) , 
    .ZN ( n173 ) ) ;
aor22d1 U246 ( .A1 ( n174 ) , .A2 ( n177 ) , .B1 ( N44 ) , .B2 ( n173 ) , 
    .Z ( N116 ) ) ;
nr02d0 U247 ( .A1 ( n195 ) , .A2 ( N45 ) , .ZN ( n184 ) ) ;
nr02d0 U248 ( .A1 ( n195 ) , .A2 ( n194 ) , .ZN ( n183 ) ) ;
aoi22d1 U249 ( .A1 ( clk_taps[2] ) , .A2 ( n184 ) , .B1 ( clk_taps[3] ) , 
    .B2 ( n183 ) , .ZN ( n182 ) ) ;
nr02d0 U250 ( .A1 ( N45 ) , .A2 ( N46 ) , .ZN ( n186 ) ) ;
nr02d0 U251 ( .A1 ( n194 ) , .A2 ( N46 ) , .ZN ( n185 ) ) ;
aoi22d1 U252 ( .A1 ( clk_taps[0] ) , .A2 ( n186 ) , .B1 ( clk_taps[1] ) , 
    .B2 ( n185 ) , .ZN ( n181 ) ) ;
aoi22d1 U253 ( .A1 ( clk_taps[6] ) , .A2 ( n184 ) , .B1 ( clk_taps[7] ) , 
    .B2 ( n183 ) , .ZN ( n179 ) ) ;
aoi22d1 U254 ( .A1 ( clk_taps[4] ) , .A2 ( n186 ) , .B1 ( clk_taps[5] ) , 
    .B2 ( n185 ) , .ZN ( n178 ) ) ;
oaim21d1 U255 ( .B1 ( n179 ) , .B2 ( n178 ) , .A ( N47 ) , .ZN ( n180 ) ) ;
aon211d1 U256 ( .C1 ( n182 ) , .C2 ( n181 ) , .B ( N47 ) , .A ( n180 ) , 
    .ZN ( n193 ) ) ;
aoi22d1 U257 ( .A1 ( clk_taps[10] ) , .A2 ( n184 ) , .B1 ( clk_taps[11] ) , 
    .B2 ( n183 ) , .ZN ( n191 ) ) ;
aoi22d1 U258 ( .A1 ( clk_taps[8] ) , .A2 ( n186 ) , .B1 ( clk_taps[9] ) , 
    .B2 ( n185 ) , .ZN ( n190 ) ) ;
aoi22d1 U259 ( .A1 ( clk_taps[14] ) , .A2 ( n184 ) , .B1 ( clk_taps[15] ) , 
    .B2 ( n183 ) , .ZN ( n188 ) ) ;
aoi22d1 U260 ( .A1 ( clk_taps[12] ) , .A2 ( n186 ) , .B1 ( clk_taps[13] ) , 
    .B2 ( n185 ) , .ZN ( n187 ) ) ;
oaim21d1 U261 ( .B1 ( n188 ) , .B2 ( n187 ) , .A ( N47 ) , .ZN ( n189 ) ) ;
aon211d1 U262 ( .C1 ( n191 ) , .C2 ( n190 ) , .B ( N47 ) , .A ( n189 ) , 
    .ZN ( n192 ) ) ;
aor22d1 U263 ( .A1 ( n193 ) , .A2 ( n196 ) , .B1 ( N48 ) , .B2 ( n192 ) , 
    .Z ( N118 ) ) ;
nr02d0 U264 ( .A1 ( n214 ) , .A2 ( N49 ) , .ZN ( n203 ) ) ;
nr02d0 U265 ( .A1 ( n214 ) , .A2 ( n213 ) , .ZN ( n202 ) ) ;
aoi22d1 U266 ( .A1 ( clk_taps[2] ) , .A2 ( n203 ) , .B1 ( clk_taps[3] ) , 
    .B2 ( n202 ) , .ZN ( n201 ) ) ;
nr02d0 U267 ( .A1 ( N49 ) , .A2 ( N50 ) , .ZN ( n205 ) ) ;
nr02d0 U268 ( .A1 ( n213 ) , .A2 ( N50 ) , .ZN ( n204 ) ) ;
aoi22d1 U269 ( .A1 ( clk_taps[0] ) , .A2 ( n205 ) , .B1 ( clk_taps[1] ) , 
    .B2 ( n204 ) , .ZN ( n200 ) ) ;
aoi22d1 U270 ( .A1 ( clk_taps[6] ) , .A2 ( n203 ) , .B1 ( clk_taps[7] ) , 
    .B2 ( n202 ) , .ZN ( n198 ) ) ;
aoi22d1 U271 ( .A1 ( clk_taps[4] ) , .A2 ( n205 ) , .B1 ( clk_taps[5] ) , 
    .B2 ( n204 ) , .ZN ( n197 ) ) ;
oaim21d1 U272 ( .B1 ( n198 ) , .B2 ( n197 ) , .A ( N51 ) , .ZN ( n199 ) ) ;
aon211d1 U273 ( .C1 ( n201 ) , .C2 ( n200 ) , .B ( N51 ) , .A ( n199 ) , 
    .ZN ( n212 ) ) ;
aoi22d1 U274 ( .A1 ( clk_taps[10] ) , .A2 ( n203 ) , .B1 ( clk_taps[11] ) , 
    .B2 ( n202 ) , .ZN ( n210 ) ) ;
aoi22d1 U275 ( .A1 ( clk_taps[8] ) , .A2 ( n205 ) , .B1 ( clk_taps[9] ) , 
    .B2 ( n204 ) , .ZN ( n209 ) ) ;
aoi22d1 U276 ( .A1 ( clk_taps[14] ) , .A2 ( n203 ) , .B1 ( clk_taps[15] ) , 
    .B2 ( n202 ) , .ZN ( n207 ) ) ;
aoi22d1 U277 ( .A1 ( clk_taps[12] ) , .A2 ( n205 ) , .B1 ( clk_taps[13] ) , 
    .B2 ( n204 ) , .ZN ( n206 ) ) ;
oaim21d1 U278 ( .B1 ( n207 ) , .B2 ( n206 ) , .A ( N51 ) , .ZN ( n208 ) ) ;
aon211d1 U279 ( .C1 ( n210 ) , .C2 ( n209 ) , .B ( N51 ) , .A ( n208 ) , 
    .ZN ( n211 ) ) ;
aor22d1 U280 ( .A1 ( n212 ) , .A2 ( n215 ) , .B1 ( N52 ) , .B2 ( n211 ) , 
    .Z ( N120 ) ) ;
nr02d0 U281 ( .A1 ( n233 ) , .A2 ( N53 ) , .ZN ( n222 ) ) ;
nr02d0 U282 ( .A1 ( n233 ) , .A2 ( n232 ) , .ZN ( n221 ) ) ;
aoi22d1 U283 ( .A1 ( clk_taps[2] ) , .A2 ( n222 ) , .B1 ( clk_taps[3] ) , 
    .B2 ( n221 ) , .ZN ( n220 ) ) ;
nr02d0 U284 ( .A1 ( N53 ) , .A2 ( N54 ) , .ZN ( n224 ) ) ;
nr02d0 U285 ( .A1 ( n232 ) , .A2 ( N54 ) , .ZN ( n223 ) ) ;
aoi22d1 U286 ( .A1 ( clk_taps[0] ) , .A2 ( n224 ) , .B1 ( clk_taps[1] ) , 
    .B2 ( n223 ) , .ZN ( n219 ) ) ;
aoi22d1 U287 ( .A1 ( clk_taps[6] ) , .A2 ( n222 ) , .B1 ( clk_taps[7] ) , 
    .B2 ( n221 ) , .ZN ( n217 ) ) ;
aoi22d1 U288 ( .A1 ( clk_taps[4] ) , .A2 ( n224 ) , .B1 ( clk_taps[5] ) , 
    .B2 ( n223 ) , .ZN ( n216 ) ) ;
oaim21d1 U289 ( .B1 ( n217 ) , .B2 ( n216 ) , .A ( N55 ) , .ZN ( n218 ) ) ;
aon211d1 U290 ( .C1 ( n220 ) , .C2 ( n219 ) , .B ( N55 ) , .A ( n218 ) , 
    .ZN ( n231 ) ) ;
aoi22d1 U291 ( .A1 ( clk_taps[10] ) , .A2 ( n222 ) , .B1 ( clk_taps[11] ) , 
    .B2 ( n221 ) , .ZN ( n229 ) ) ;
aoi22d1 U292 ( .A1 ( clk_taps[8] ) , .A2 ( n224 ) , .B1 ( clk_taps[9] ) , 
    .B2 ( n223 ) , .ZN ( n228 ) ) ;
aoi22d1 U293 ( .A1 ( clk_taps[14] ) , .A2 ( n222 ) , .B1 ( clk_taps[15] ) , 
    .B2 ( n221 ) , .ZN ( n226 ) ) ;
aoi22d1 U294 ( .A1 ( clk_taps[12] ) , .A2 ( n224 ) , .B1 ( clk_taps[13] ) , 
    .B2 ( n223 ) , .ZN ( n225 ) ) ;
oaim21d1 U295 ( .B1 ( n226 ) , .B2 ( n225 ) , .A ( N55 ) , .ZN ( n227 ) ) ;
aon211d1 U296 ( .C1 ( n229 ) , .C2 ( n228 ) , .B ( N55 ) , .A ( n227 ) , 
    .ZN ( n230 ) ) ;
aor22d1 U297 ( .A1 ( n231 ) , .A2 ( n234 ) , .B1 ( N56 ) , .B2 ( n230 ) , 
    .Z ( N122 ) ) ;
nr02d0 U298 ( .A1 ( n252 ) , .A2 ( N57 ) , .ZN ( n241 ) ) ;
nr02d0 U299 ( .A1 ( n252 ) , .A2 ( n251 ) , .ZN ( n240 ) ) ;
aoi22d1 U300 ( .A1 ( clk_taps[2] ) , .A2 ( n241 ) , .B1 ( clk_taps[3] ) , 
    .B2 ( n240 ) , .ZN ( n239 ) ) ;
nr02d0 U301 ( .A1 ( N57 ) , .A2 ( N58 ) , .ZN ( n243 ) ) ;
nr02d0 U302 ( .A1 ( n251 ) , .A2 ( N58 ) , .ZN ( n242 ) ) ;
aoi22d1 U303 ( .A1 ( clk_taps[0] ) , .A2 ( n243 ) , .B1 ( clk_taps[1] ) , 
    .B2 ( n242 ) , .ZN ( n238 ) ) ;
aoi22d1 U304 ( .A1 ( clk_taps[6] ) , .A2 ( n241 ) , .B1 ( clk_taps[7] ) , 
    .B2 ( n240 ) , .ZN ( n236 ) ) ;
aoi22d1 U305 ( .A1 ( clk_taps[4] ) , .A2 ( n243 ) , .B1 ( clk_taps[5] ) , 
    .B2 ( n242 ) , .ZN ( n235 ) ) ;
oaim21d1 U306 ( .B1 ( n236 ) , .B2 ( n235 ) , .A ( N59 ) , .ZN ( n237 ) ) ;
aon211d1 U307 ( .C1 ( n239 ) , .C2 ( n238 ) , .B ( N59 ) , .A ( n237 ) , 
    .ZN ( n250 ) ) ;
aoi22d1 U308 ( .A1 ( clk_taps[10] ) , .A2 ( n241 ) , .B1 ( clk_taps[11] ) , 
    .B2 ( n240 ) , .ZN ( n248 ) ) ;
aoi22d1 U309 ( .A1 ( clk_taps[8] ) , .A2 ( n243 ) , .B1 ( clk_taps[9] ) , 
    .B2 ( n242 ) , .ZN ( n247 ) ) ;
aoi22d1 U310 ( .A1 ( clk_taps[14] ) , .A2 ( n241 ) , .B1 ( clk_taps[15] ) , 
    .B2 ( n240 ) , .ZN ( n245 ) ) ;
aoi22d1 U311 ( .A1 ( clk_taps[12] ) , .A2 ( n243 ) , .B1 ( clk_taps[13] ) , 
    .B2 ( n242 ) , .ZN ( n244 ) ) ;
oaim21d1 U312 ( .B1 ( n245 ) , .B2 ( n244 ) , .A ( N59 ) , .ZN ( n246 ) ) ;
aon211d1 U313 ( .C1 ( n248 ) , .C2 ( n247 ) , .B ( N59 ) , .A ( n246 ) , 
    .ZN ( n249 ) ) ;
aor22d1 U314 ( .A1 ( n250 ) , .A2 ( n253 ) , .B1 ( N60 ) , .B2 ( n249 ) , 
    .Z ( N124 ) ) ;
nr02d0 U315 ( .A1 ( n271 ) , .A2 ( N61 ) , .ZN ( n260 ) ) ;
nr02d0 U316 ( .A1 ( n271 ) , .A2 ( n270 ) , .ZN ( n259 ) ) ;
aoi22d1 U317 ( .A1 ( clk_taps[2] ) , .A2 ( n260 ) , .B1 ( clk_taps[3] ) , 
    .B2 ( n259 ) , .ZN ( n258 ) ) ;
nr02d0 U318 ( .A1 ( N61 ) , .A2 ( N62 ) , .ZN ( n262 ) ) ;
nr02d0 U319 ( .A1 ( n270 ) , .A2 ( N62 ) , .ZN ( n261 ) ) ;
aoi22d1 U320 ( .A1 ( clk_taps[0] ) , .A2 ( n262 ) , .B1 ( clk_taps[1] ) , 
    .B2 ( n261 ) , .ZN ( n257 ) ) ;
aoi22d1 U321 ( .A1 ( clk_taps[6] ) , .A2 ( n260 ) , .B1 ( clk_taps[7] ) , 
    .B2 ( n259 ) , .ZN ( n255 ) ) ;
aoi22d1 U322 ( .A1 ( clk_taps[4] ) , .A2 ( n262 ) , .B1 ( clk_taps[5] ) , 
    .B2 ( n261 ) , .ZN ( n254 ) ) ;
oaim21d1 U323 ( .B1 ( n255 ) , .B2 ( n254 ) , .A ( N63 ) , .ZN ( n256 ) ) ;
aon211d1 U324 ( .C1 ( n258 ) , .C2 ( n257 ) , .B ( N63 ) , .A ( n256 ) , 
    .ZN ( n269 ) ) ;
aoi22d1 U325 ( .A1 ( clk_taps[10] ) , .A2 ( n260 ) , .B1 ( clk_taps[11] ) , 
    .B2 ( n259 ) , .ZN ( n267 ) ) ;
aoi22d1 U326 ( .A1 ( clk_taps[8] ) , .A2 ( n262 ) , .B1 ( clk_taps[9] ) , 
    .B2 ( n261 ) , .ZN ( n266 ) ) ;
aoi22d1 U327 ( .A1 ( clk_taps[14] ) , .A2 ( n260 ) , .B1 ( clk_taps[15] ) , 
    .B2 ( n259 ) , .ZN ( n264 ) ) ;
aoi22d1 U328 ( .A1 ( clk_taps[12] ) , .A2 ( n262 ) , .B1 ( clk_taps[13] ) , 
    .B2 ( n261 ) , .ZN ( n263 ) ) ;
oaim21d1 U329 ( .B1 ( n264 ) , .B2 ( n263 ) , .A ( N63 ) , .ZN ( n265 ) ) ;
aon211d1 U330 ( .C1 ( n267 ) , .C2 ( n266 ) , .B ( N63 ) , .A ( n265 ) , 
    .ZN ( n268 ) ) ;
aor22d1 U331 ( .A1 ( n269 ) , .A2 ( n272 ) , .B1 ( N64 ) , .B2 ( n268 ) , 
    .Z ( N126 ) ) ;
nr02d0 U332 ( .A1 ( n290 ) , .A2 ( N65 ) , .ZN ( n279 ) ) ;
nr02d0 U333 ( .A1 ( n290 ) , .A2 ( n289 ) , .ZN ( n278 ) ) ;
aoi22d1 U334 ( .A1 ( clk_taps[2] ) , .A2 ( n279 ) , .B1 ( clk_taps[3] ) , 
    .B2 ( n278 ) , .ZN ( n277 ) ) ;
nr02d0 U335 ( .A1 ( N65 ) , .A2 ( N66 ) , .ZN ( n281 ) ) ;
nr02d0 U336 ( .A1 ( n289 ) , .A2 ( N66 ) , .ZN ( n280 ) ) ;
aoi22d1 U337 ( .A1 ( clk_taps[0] ) , .A2 ( n281 ) , .B1 ( clk_taps[1] ) , 
    .B2 ( n280 ) , .ZN ( n276 ) ) ;
aoi22d1 U338 ( .A1 ( clk_taps[6] ) , .A2 ( n279 ) , .B1 ( clk_taps[7] ) , 
    .B2 ( n278 ) , .ZN ( n274 ) ) ;
aoi22d1 U339 ( .A1 ( clk_taps[4] ) , .A2 ( n281 ) , .B1 ( clk_taps[5] ) , 
    .B2 ( n280 ) , .ZN ( n273 ) ) ;
oaim21d1 U340 ( .B1 ( n274 ) , .B2 ( n273 ) , .A ( N67 ) , .ZN ( n275 ) ) ;
aon211d1 U341 ( .C1 ( n277 ) , .C2 ( n276 ) , .B ( N67 ) , .A ( n275 ) , 
    .ZN ( n288 ) ) ;
aoi22d1 U342 ( .A1 ( clk_taps[10] ) , .A2 ( n279 ) , .B1 ( clk_taps[11] ) , 
    .B2 ( n278 ) , .ZN ( n286 ) ) ;
aoi22d1 U343 ( .A1 ( clk_taps[8] ) , .A2 ( n281 ) , .B1 ( clk_taps[9] ) , 
    .B2 ( n280 ) , .ZN ( n285 ) ) ;
aoi22d1 U344 ( .A1 ( clk_taps[14] ) , .A2 ( n279 ) , .B1 ( clk_taps[15] ) , 
    .B2 ( n278 ) , .ZN ( n283 ) ) ;
aoi22d1 U345 ( .A1 ( clk_taps[12] ) , .A2 ( n281 ) , .B1 ( clk_taps[13] ) , 
    .B2 ( n280 ) , .ZN ( n282 ) ) ;
oaim21d1 U346 ( .B1 ( n283 ) , .B2 ( n282 ) , .A ( N67 ) , .ZN ( n284 ) ) ;
aon211d1 U347 ( .C1 ( n286 ) , .C2 ( n285 ) , .B ( N67 ) , .A ( n284 ) , 
    .ZN ( n287 ) ) ;
aor22d1 U348 ( .A1 ( n288 ) , .A2 ( n291 ) , .B1 ( N68 ) , .B2 ( n287 ) , 
    .Z ( N128 ) ) ;
nr02d0 U349 ( .A1 ( n309 ) , .A2 ( N69 ) , .ZN ( n298 ) ) ;
nr02d0 U350 ( .A1 ( n309 ) , .A2 ( n308 ) , .ZN ( n297 ) ) ;
aoi22d1 U351 ( .A1 ( clk_taps[2] ) , .A2 ( n298 ) , .B1 ( clk_taps[3] ) , 
    .B2 ( n297 ) , .ZN ( n296 ) ) ;
nr02d0 U352 ( .A1 ( N69 ) , .A2 ( N70 ) , .ZN ( n300 ) ) ;
nr02d0 U353 ( .A1 ( n308 ) , .A2 ( N70 ) , .ZN ( n299 ) ) ;
aoi22d1 U354 ( .A1 ( clk_taps[0] ) , .A2 ( n300 ) , .B1 ( clk_taps[1] ) , 
    .B2 ( n299 ) , .ZN ( n295 ) ) ;
aoi22d1 U355 ( .A1 ( clk_taps[6] ) , .A2 ( n298 ) , .B1 ( clk_taps[7] ) , 
    .B2 ( n297 ) , .ZN ( n293 ) ) ;
aoi22d1 U356 ( .A1 ( clk_taps[4] ) , .A2 ( n300 ) , .B1 ( clk_taps[5] ) , 
    .B2 ( n299 ) , .ZN ( n292 ) ) ;
oaim21d1 U357 ( .B1 ( n293 ) , .B2 ( n292 ) , .A ( N71 ) , .ZN ( n294 ) ) ;
aon211d1 U358 ( .C1 ( n296 ) , .C2 ( n295 ) , .B ( N71 ) , .A ( n294 ) , 
    .ZN ( n307 ) ) ;
aoi22d1 U359 ( .A1 ( clk_taps[10] ) , .A2 ( n298 ) , .B1 ( clk_taps[11] ) , 
    .B2 ( n297 ) , .ZN ( n305 ) ) ;
aoi22d1 U360 ( .A1 ( clk_taps[8] ) , .A2 ( n300 ) , .B1 ( clk_taps[9] ) , 
    .B2 ( n299 ) , .ZN ( n304 ) ) ;
aoi22d1 U361 ( .A1 ( clk_taps[14] ) , .A2 ( n298 ) , .B1 ( clk_taps[15] ) , 
    .B2 ( n297 ) , .ZN ( n302 ) ) ;
aoi22d1 U362 ( .A1 ( clk_taps[12] ) , .A2 ( n300 ) , .B1 ( clk_taps[13] ) , 
    .B2 ( n299 ) , .ZN ( n301 ) ) ;
oaim21d1 U363 ( .B1 ( n302 ) , .B2 ( n301 ) , .A ( N71 ) , .ZN ( n303 ) ) ;
aon211d1 U364 ( .C1 ( n305 ) , .C2 ( n304 ) , .B ( N71 ) , .A ( n303 ) , 
    .ZN ( n306 ) ) ;
aor22d1 U365 ( .A1 ( n307 ) , .A2 ( n310 ) , .B1 ( N72 ) , .B2 ( n306 ) , 
    .Z ( N130 ) ) ;
nr02d0 U366 ( .A1 ( n328 ) , .A2 ( N73 ) , .ZN ( n317 ) ) ;
nr02d0 U367 ( .A1 ( n328 ) , .A2 ( n327 ) , .ZN ( n316 ) ) ;
aoi22d1 U368 ( .A1 ( clk_taps[2] ) , .A2 ( n317 ) , .B1 ( clk_taps[3] ) , 
    .B2 ( n316 ) , .ZN ( n315 ) ) ;
nr02d0 U369 ( .A1 ( N73 ) , .A2 ( N74 ) , .ZN ( n319 ) ) ;
nr02d0 U370 ( .A1 ( n327 ) , .A2 ( N74 ) , .ZN ( n318 ) ) ;
aoi22d1 U371 ( .A1 ( clk_taps[0] ) , .A2 ( n319 ) , .B1 ( clk_taps[1] ) , 
    .B2 ( n318 ) , .ZN ( n314 ) ) ;
aoi22d1 U372 ( .A1 ( clk_taps[6] ) , .A2 ( n317 ) , .B1 ( clk_taps[7] ) , 
    .B2 ( n316 ) , .ZN ( n312 ) ) ;
aoi22d1 U373 ( .A1 ( clk_taps[4] ) , .A2 ( n319 ) , .B1 ( clk_taps[5] ) , 
    .B2 ( n318 ) , .ZN ( n311 ) ) ;
oaim21d1 U374 ( .B1 ( n312 ) , .B2 ( n311 ) , .A ( N75 ) , .ZN ( n313 ) ) ;
aon211d1 U375 ( .C1 ( n315 ) , .C2 ( n314 ) , .B ( N75 ) , .A ( n313 ) , 
    .ZN ( n326 ) ) ;
aoi22d1 U376 ( .A1 ( clk_taps[10] ) , .A2 ( n317 ) , .B1 ( clk_taps[11] ) , 
    .B2 ( n316 ) , .ZN ( n324 ) ) ;
aoi22d1 U377 ( .A1 ( clk_taps[8] ) , .A2 ( n319 ) , .B1 ( clk_taps[9] ) , 
    .B2 ( n318 ) , .ZN ( n323 ) ) ;
aoi22d1 U378 ( .A1 ( clk_taps[14] ) , .A2 ( n317 ) , .B1 ( clk_taps[15] ) , 
    .B2 ( n316 ) , .ZN ( n321 ) ) ;
aoi22d1 U379 ( .A1 ( clk_taps[12] ) , .A2 ( n319 ) , .B1 ( clk_taps[13] ) , 
    .B2 ( n318 ) , .ZN ( n320 ) ) ;
oaim21d1 U380 ( .B1 ( n321 ) , .B2 ( n320 ) , .A ( N75 ) , .ZN ( n322 ) ) ;
aon211d1 U381 ( .C1 ( n324 ) , .C2 ( n323 ) , .B ( N75 ) , .A ( n322 ) , 
    .ZN ( n325 ) ) ;
aor22d1 U382 ( .A1 ( n326 ) , .A2 ( n329 ) , .B1 ( N76 ) , .B2 ( n325 ) , 
    .Z ( N132 ) ) ;
nr02d0 U383 ( .A1 ( n347 ) , .A2 ( N77 ) , .ZN ( n336 ) ) ;
nr02d0 U384 ( .A1 ( n347 ) , .A2 ( n346 ) , .ZN ( n335 ) ) ;
aoi22d1 U385 ( .A1 ( clk_taps[2] ) , .A2 ( n336 ) , .B1 ( clk_taps[3] ) , 
    .B2 ( n335 ) , .ZN ( n334 ) ) ;
nr02d0 U386 ( .A1 ( N77 ) , .A2 ( N78 ) , .ZN ( n338 ) ) ;
nr02d0 U387 ( .A1 ( n346 ) , .A2 ( N78 ) , .ZN ( n337 ) ) ;
aoi22d1 U388 ( .A1 ( clk_taps[0] ) , .A2 ( n338 ) , .B1 ( clk_taps[1] ) , 
    .B2 ( n337 ) , .ZN ( n333 ) ) ;
aoi22d1 U389 ( .A1 ( clk_taps[6] ) , .A2 ( n336 ) , .B1 ( clk_taps[7] ) , 
    .B2 ( n335 ) , .ZN ( n331 ) ) ;
aoi22d1 U390 ( .A1 ( clk_taps[4] ) , .A2 ( n338 ) , .B1 ( clk_taps[5] ) , 
    .B2 ( n337 ) , .ZN ( n330 ) ) ;
oaim21d1 U391 ( .B1 ( n331 ) , .B2 ( n330 ) , .A ( N79 ) , .ZN ( n332 ) ) ;
aon211d1 U392 ( .C1 ( n334 ) , .C2 ( n333 ) , .B ( N79 ) , .A ( n332 ) , 
    .ZN ( n345 ) ) ;
aoi22d1 U393 ( .A1 ( clk_taps[10] ) , .A2 ( n336 ) , .B1 ( clk_taps[11] ) , 
    .B2 ( n335 ) , .ZN ( n343 ) ) ;
aoi22d1 U394 ( .A1 ( clk_taps[8] ) , .A2 ( n338 ) , .B1 ( clk_taps[9] ) , 
    .B2 ( n337 ) , .ZN ( n342 ) ) ;
aoi22d1 U395 ( .A1 ( clk_taps[14] ) , .A2 ( n336 ) , .B1 ( clk_taps[15] ) , 
    .B2 ( n335 ) , .ZN ( n340 ) ) ;
aoi22d1 U396 ( .A1 ( clk_taps[12] ) , .A2 ( n338 ) , .B1 ( clk_taps[13] ) , 
    .B2 ( n337 ) , .ZN ( n339 ) ) ;
oaim21d1 U397 ( .B1 ( n340 ) , .B2 ( n339 ) , .A ( N79 ) , .ZN ( n341 ) ) ;
aon211d1 U398 ( .C1 ( n343 ) , .C2 ( n342 ) , .B ( N79 ) , .A ( n341 ) , 
    .ZN ( n344 ) ) ;
aor22d1 U399 ( .A1 ( n345 ) , .A2 ( n348 ) , .B1 ( N80 ) , .B2 ( n344 ) , 
    .Z ( N134 ) ) ;
nr02d0 U400 ( .A1 ( n366 ) , .A2 ( N81 ) , .ZN ( n355 ) ) ;
nr02d0 U401 ( .A1 ( n366 ) , .A2 ( n365 ) , .ZN ( n354 ) ) ;
aoi22d1 U402 ( .A1 ( clk_taps[2] ) , .A2 ( n355 ) , .B1 ( clk_taps[3] ) , 
    .B2 ( n354 ) , .ZN ( n353 ) ) ;
nr02d0 U403 ( .A1 ( N81 ) , .A2 ( N82 ) , .ZN ( n357 ) ) ;
nr02d0 U404 ( .A1 ( n365 ) , .A2 ( N82 ) , .ZN ( n356 ) ) ;
aoi22d1 U405 ( .A1 ( clk_taps[0] ) , .A2 ( n357 ) , .B1 ( clk_taps[1] ) , 
    .B2 ( n356 ) , .ZN ( n352 ) ) ;
aoi22d1 U406 ( .A1 ( clk_taps[6] ) , .A2 ( n355 ) , .B1 ( clk_taps[7] ) , 
    .B2 ( n354 ) , .ZN ( n350 ) ) ;
aoi22d1 U407 ( .A1 ( clk_taps[4] ) , .A2 ( n357 ) , .B1 ( clk_taps[5] ) , 
    .B2 ( n356 ) , .ZN ( n349 ) ) ;
oaim21d1 U408 ( .B1 ( n350 ) , .B2 ( n349 ) , .A ( N83 ) , .ZN ( n351 ) ) ;
aon211d1 U409 ( .C1 ( n353 ) , .C2 ( n352 ) , .B ( N83 ) , .A ( n351 ) , 
    .ZN ( n364 ) ) ;
aoi22d1 U410 ( .A1 ( clk_taps[10] ) , .A2 ( n355 ) , .B1 ( clk_taps[11] ) , 
    .B2 ( n354 ) , .ZN ( n362 ) ) ;
aoi22d1 U411 ( .A1 ( clk_taps[8] ) , .A2 ( n357 ) , .B1 ( clk_taps[9] ) , 
    .B2 ( n356 ) , .ZN ( n361 ) ) ;
aoi22d1 U412 ( .A1 ( clk_taps[14] ) , .A2 ( n355 ) , .B1 ( clk_taps[15] ) , 
    .B2 ( n354 ) , .ZN ( n359 ) ) ;
aoi22d1 U413 ( .A1 ( clk_taps[12] ) , .A2 ( n357 ) , .B1 ( clk_taps[13] ) , 
    .B2 ( n356 ) , .ZN ( n358 ) ) ;
oaim21d1 U414 ( .B1 ( n359 ) , .B2 ( n358 ) , .A ( N83 ) , .ZN ( n360 ) ) ;
aon211d1 U415 ( .C1 ( n362 ) , .C2 ( n361 ) , .B ( N83 ) , .A ( n360 ) , 
    .ZN ( n363 ) ) ;
aor22d1 U416 ( .A1 ( n364 ) , .A2 ( n367 ) , .B1 ( N84 ) , .B2 ( n363 ) , 
    .Z ( N136 ) ) ;
nr02d0 U417 ( .A1 ( n385 ) , .A2 ( N85 ) , .ZN ( n374 ) ) ;
nr02d0 U418 ( .A1 ( n385 ) , .A2 ( n384 ) , .ZN ( n373 ) ) ;
aoi22d1 U419 ( .A1 ( clk_taps[2] ) , .A2 ( n374 ) , .B1 ( clk_taps[3] ) , 
    .B2 ( n373 ) , .ZN ( n372 ) ) ;
nr02d0 U420 ( .A1 ( N85 ) , .A2 ( N86 ) , .ZN ( n376 ) ) ;
nr02d0 U421 ( .A1 ( n384 ) , .A2 ( N86 ) , .ZN ( n375 ) ) ;
aoi22d1 U422 ( .A1 ( clk_taps[0] ) , .A2 ( n376 ) , .B1 ( clk_taps[1] ) , 
    .B2 ( n375 ) , .ZN ( n371 ) ) ;
aoi22d1 U423 ( .A1 ( clk_taps[6] ) , .A2 ( n374 ) , .B1 ( clk_taps[7] ) , 
    .B2 ( n373 ) , .ZN ( n369 ) ) ;
aoi22d1 U424 ( .A1 ( clk_taps[4] ) , .A2 ( n376 ) , .B1 ( clk_taps[5] ) , 
    .B2 ( n375 ) , .ZN ( n368 ) ) ;
oaim21d1 U425 ( .B1 ( n369 ) , .B2 ( n368 ) , .A ( N87 ) , .ZN ( n370 ) ) ;
aon211d1 U426 ( .C1 ( n372 ) , .C2 ( n371 ) , .B ( N87 ) , .A ( n370 ) , 
    .ZN ( n383 ) ) ;
aoi22d1 U427 ( .A1 ( clk_taps[10] ) , .A2 ( n374 ) , .B1 ( clk_taps[11] ) , 
    .B2 ( n373 ) , .ZN ( n381 ) ) ;
aoi22d1 U428 ( .A1 ( clk_taps[8] ) , .A2 ( n376 ) , .B1 ( clk_taps[9] ) , 
    .B2 ( n375 ) , .ZN ( n380 ) ) ;
aoi22d1 U429 ( .A1 ( clk_taps[14] ) , .A2 ( n374 ) , .B1 ( clk_taps[15] ) , 
    .B2 ( n373 ) , .ZN ( n378 ) ) ;
aoi22d1 U430 ( .A1 ( clk_taps[12] ) , .A2 ( n376 ) , .B1 ( clk_taps[13] ) , 
    .B2 ( n375 ) , .ZN ( n377 ) ) ;
oaim21d1 U431 ( .B1 ( n378 ) , .B2 ( n377 ) , .A ( N87 ) , .ZN ( n379 ) ) ;
aon211d1 U432 ( .C1 ( n381 ) , .C2 ( n380 ) , .B ( N87 ) , .A ( n379 ) , 
    .ZN ( n382 ) ) ;
aor22d1 U433 ( .A1 ( n383 ) , .A2 ( n386 ) , .B1 ( N88 ) , .B2 ( n382 ) , 
    .Z ( N138 ) ) ;
nr02d0 U434 ( .A1 ( n404 ) , .A2 ( N89 ) , .ZN ( n393 ) ) ;
nr02d0 U435 ( .A1 ( n404 ) , .A2 ( n403 ) , .ZN ( n392 ) ) ;
aoi22d1 U436 ( .A1 ( clk_taps[2] ) , .A2 ( n393 ) , .B1 ( clk_taps[3] ) , 
    .B2 ( n392 ) , .ZN ( n391 ) ) ;
nr02d0 U437 ( .A1 ( N89 ) , .A2 ( N90 ) , .ZN ( n395 ) ) ;
nr02d0 U438 ( .A1 ( n403 ) , .A2 ( N90 ) , .ZN ( n394 ) ) ;
aoi22d1 U439 ( .A1 ( clk_taps[0] ) , .A2 ( n395 ) , .B1 ( clk_taps[1] ) , 
    .B2 ( n394 ) , .ZN ( n390 ) ) ;
aoi22d1 U440 ( .A1 ( clk_taps[6] ) , .A2 ( n393 ) , .B1 ( clk_taps[7] ) , 
    .B2 ( n392 ) , .ZN ( n388 ) ) ;
aoi22d1 U441 ( .A1 ( clk_taps[4] ) , .A2 ( n395 ) , .B1 ( clk_taps[5] ) , 
    .B2 ( n394 ) , .ZN ( n387 ) ) ;
oaim21d1 U442 ( .B1 ( n388 ) , .B2 ( n387 ) , .A ( N91 ) , .ZN ( n389 ) ) ;
aon211d1 U443 ( .C1 ( n391 ) , .C2 ( n390 ) , .B ( N91 ) , .A ( n389 ) , 
    .ZN ( n402 ) ) ;
aoi22d1 U444 ( .A1 ( clk_taps[10] ) , .A2 ( n393 ) , .B1 ( clk_taps[11] ) , 
    .B2 ( n392 ) , .ZN ( n400 ) ) ;
aoi22d1 U445 ( .A1 ( clk_taps[8] ) , .A2 ( n395 ) , .B1 ( clk_taps[9] ) , 
    .B2 ( n394 ) , .ZN ( n399 ) ) ;
aoi22d1 U446 ( .A1 ( clk_taps[14] ) , .A2 ( n393 ) , .B1 ( clk_taps[15] ) , 
    .B2 ( n392 ) , .ZN ( n397 ) ) ;
aoi22d1 U447 ( .A1 ( clk_taps[12] ) , .A2 ( n395 ) , .B1 ( clk_taps[13] ) , 
    .B2 ( n394 ) , .ZN ( n396 ) ) ;
oaim21d1 U448 ( .B1 ( n397 ) , .B2 ( n396 ) , .A ( N91 ) , .ZN ( n398 ) ) ;
aon211d1 U449 ( .C1 ( n400 ) , .C2 ( n399 ) , .B ( N91 ) , .A ( n398 ) , 
    .ZN ( n401 ) ) ;
aor22d1 U450 ( .A1 ( n402 ) , .A2 ( n405 ) , .B1 ( N92 ) , .B2 ( n401 ) , 
    .Z ( N140 ) ) ;
endmodule


module asic_256 ( clk , clk_pwm , rst , cfg_wr , lane_sel , f_sel , mode_wr , 
    mode_in , data_valid , digital_data , freeze , sensor_sel , pwm_out ) ;
input  clk ;
input  clk_pwm ;
input  rst ;
input  cfg_wr ;
input  [3:0] lane_sel ;
input  [3:0] f_sel ;
input  mode_wr ;
input  [1:0] mode_in ;
input  data_valid ;
input  [127:0] digital_data ;
input  freeze ;
output [255:0] sensor_sel ;
output [15:0] pwm_out ;

wire [1:0] mode_out_w ;
wire [15:0] f_out_w ;

controller_NUM_LANES16 u_ctrl ( .clk ( clk ) , .rst ( HFSNET_0 ) , 
    .cfg_wr ( cfg_wr ) , .lane_sel ( lane_sel ) , .f_sel ( f_sel ) , 
    .mode_wr ( mode_wr ) , .mode_in ( mode_in ) , .mode_out ( mode_out_w ) , 
    .freeze ( freeze ) , .f_out ( f_out_w ) , .HFSNET_0 ( HFSNET_1 ) , 
    .HFSNET_1 ( HFSNET_12 ) , .HFSNET_3 ( HFSNET_14 ) , 
    .HFSNET_4 ( HFSNET_15 ) ) ;
reconfigurable_sensor_system_256_NUM_SENSORS256_NUM_LANES16 u_sensor ( 
    .f_clk ( f_out_w ) , .rst ( HFSNET_0 ) , .mode ( mode_out_w ) , 
    .sensor_sel ( sensor_sel ) , .HFSNET_104 ( HFSNET_1 ) , 
    .HFSNET_105 ( HFSNET_2 ) , .HFSNET_110 ( HFSNET_3 ) , 
    .HFSNET_111 ( HFSNET_5 ) , .HFSNET_131 ( HFSNET_6 ) , 
    .HFSNET_132 ( HFSNET_7 ) , .HFSNET_133 ( HFSNET_8 ) , 
    .HFSNET_134 ( HFSNET_9 ) , .HFSNET_135 ( HFSNET_16 ) , 
    .HFSNET_136 ( HFSNET_12 ) , .HFSNET_137 ( HFSNET_13 ) ) ;
reconfigurable_signal_fixed_actuators_256_NUM_ACTUATORS16_DATA_WIDTH8_NUM_LANES16 u_actuators ( 
    .clk ( clk ) , .clk_pwm ( clk_pwm ) , .rst ( HFSNET_2 ) , 
    .mode ( mode_out_w ) , .data_valid ( data_valid ) , 
    .digital_data ( digital_data ) , .freeze ( freeze ) , 
    .pwm_out ( pwm_out ) , .HFSNET_2 ( HFSNET_3 ) , .HFSNET_3 ( HFSNET_4 ) , 
    .HFSNET_6 ( HFSNET_5 ) , .HFSNET_7 ( HFSNET_7 ) , 
    .HFSNET_12 ( HFSNET_8 ) , .HFSNET_13 ( HFSNET_9 ) , 
    .HFSNET_14 ( HFSNET_10 ) , .HFSNET_16 ( HFSNET_12 ) , 
    .HFSNET_17 ( HFSNET_13 ) , .HFSNET_19 ( HFSNET_14 ) , 
    .HFSNET_21 ( HFSNET_15 ) ) ;
buffd3 HFSBUF_3302_155 ( .I ( HFSNET_16 ) , .Z ( HFSNET_0 ) ) ;
buffd3 HFSBUF_852_156 ( .I ( HFSNET_16 ) , .Z ( HFSNET_1 ) ) ;
buffd3 HFSBUF_39253_163 ( .I ( HFSNET_4 ) , .Z ( HFSNET_2 ) ) ;
buffd3 HFSBUF_40351_164 ( .I ( HFSNET_4 ) , .Z ( HFSNET_3 ) ) ;
buffd3 HFSBUF_46342_167 ( .I ( HFSNET_16 ) , .Z ( HFSNET_4 ) ) ;
buffd3 HFSBUF_72739_188 ( .I ( HFSNET_6 ) , .Z ( HFSNET_5 ) ) ;
buffd3 HFSBUF_77176_189 ( .I ( HFSNET_16 ) , .Z ( HFSNET_6 ) ) ;
buffd3 HFSBUF_37181_194 ( .I ( HFSNET_10 ) , .Z ( HFSNET_7 ) ) ;
buffd3 HFSBUF_32537_195 ( .I ( HFSNET_10 ) , .Z ( HFSNET_8 ) ) ;
buffd3 HFSBUF_35312_196 ( .I ( HFSNET_10 ) , .Z ( HFSNET_9 ) ) ;
buffd3 HFSBUF_38026_198 ( .I ( HFSNET_16 ) , .Z ( HFSNET_10 ) ) ;
buffd1 HFSBUF_88519_201 ( .I ( HFSNET_15 ) , .Z ( HFSNET_12 ) ) ;
buffd3 HFSBUF_87208_203 ( .I ( HFSNET_15 ) , .Z ( HFSNET_13 ) ) ;
buffd3 HFSBUF_89708_205 ( .I ( HFSNET_15 ) , .Z ( HFSNET_14 ) ) ;
buffd3 HFSBUF_92274_209 ( .I ( HFSNET_16 ) , .Z ( HFSNET_15 ) ) ;
inv0d4 HFSINV_92573_210 ( .I ( rst ) , .ZN ( HFSNET_16 ) ) ;
endmodule


