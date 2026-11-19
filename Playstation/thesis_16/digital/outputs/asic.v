// IC Compiler II Version W-2024.09-SP1 Verilog Writer
// Generated on 11/19/2026 at 15:49:3
// Library Name: asic.nlib
// Block Name: asic
// User Label: route
// Write Command: write_verilog -hierarchy all /home/user17/project_Ultron/Playstation/thesis_16/digital/pnr/outputs/asic.v
module actuator_pwm_gen_1_DW01_inc_0_DW01_inc_3 ( A , SUM ) ;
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
aoim22d1 ctmTdsLR_1_83 ( .A1 ( A[6] ) , .A2 ( carry[6] ) , .B1 ( A[6] ) , 
    .B2 ( carry[6] ) , .Z ( SUM[6] ) ) ;
nd02d0 ctmTdsLR_2_84 ( .A1 ( carry[6] ) , .A2 ( A[6] ) , .ZN ( tmp_net25 ) ) ;
oaim22d1 ctmTdsLR_3_85 ( .A1 ( A[7] ) , .A2 ( tmp_net25 ) , .B1 ( A[7] ) , 
    .B2 ( tmp_net25 ) , .ZN ( SUM[7] ) ) ;
endmodule


module actuator_pwm_gen_1 ( clk_pwm , rst_pwm , duty_cycle_in , 
    update_pulsed , freeze_pwm , active_pwm , pwm_out , HFSNET_0 , ZCTSNET_0 ) ;
input  clk_pwm ;
input  rst_pwm ;
input  [7:0] duty_cycle_in ;
input  update_pulsed ;
input  freeze_pwm ;
input  active_pwm ;
output pwm_out ;
input  HFSNET_0 ;
input  ZCTSNET_0 ;

wire [6:0] duty_sync_reg ;
wire [7:0] pwm_counter ;
wire [7:0] pwm_duty ;

aor22d1 U7 ( .A1 ( n88 ) , .A2 ( pwm_counter[5] ) , .B1 ( N11 ) , 
    .B2 ( n61 ) , .Z ( n84 ) ) ;
aor22d1 U8 ( .A1 ( n88 ) , .A2 ( pwm_counter[4] ) , .B1 ( N10 ) , 
    .B2 ( n61 ) , .Z ( n83 ) ) ;
aor22d1 U9 ( .A1 ( n88 ) , .A2 ( pwm_counter[3] ) , .B1 ( N9 ) , .B2 ( n61 ) , 
    .Z ( n82 ) ) ;
aor22d1 U10 ( .A1 ( n88 ) , .A2 ( pwm_counter[2] ) , .B1 ( N8 ) , 
    .B2 ( n61 ) , .Z ( n81 ) ) ;
aor22d1 U11 ( .A1 ( n88 ) , .A2 ( pwm_counter[1] ) , .B1 ( N7 ) , 
    .B2 ( n61 ) , .Z ( n80 ) ) ;
aor22d1 U12 ( .A1 ( n88 ) , .A2 ( pwm_counter[0] ) , .B1 ( N6 ) , 
    .B2 ( n61 ) , .Z ( n79 ) ) ;
oaim22d1 U13 ( .A1 ( update_pulsed ) , .A2 ( n59 ) , .B1 ( update_pulsed ) , 
    .B2 ( duty_cycle_in[0] ) , .ZN ( n78 ) ) ;
oaim22d1 U14 ( .A1 ( update_pulsed ) , .A2 ( n58 ) , 
    .B1 ( duty_cycle_in[1] ) , .B2 ( update_pulsed ) , .ZN ( n77 ) ) ;
oaim22d1 U15 ( .A1 ( update_pulsed ) , .A2 ( n57 ) , 
    .B1 ( duty_cycle_in[2] ) , .B2 ( update_pulsed ) , .ZN ( n76 ) ) ;
oaim22d1 U16 ( .A1 ( update_pulsed ) , .A2 ( n56 ) , 
    .B1 ( duty_cycle_in[3] ) , .B2 ( update_pulsed ) , .ZN ( n75 ) ) ;
oaim22d1 U17 ( .A1 ( update_pulsed ) , .A2 ( n55 ) , 
    .B1 ( duty_cycle_in[4] ) , .B2 ( update_pulsed ) , .ZN ( n74 ) ) ;
oaim22d1 U18 ( .A1 ( update_pulsed ) , .A2 ( n54 ) , 
    .B1 ( duty_cycle_in[5] ) , .B2 ( update_pulsed ) , .ZN ( n73 ) ) ;
oaim22d1 U19 ( .A1 ( update_pulsed ) , .A2 ( n53 ) , 
    .B1 ( duty_cycle_in[6] ) , .B2 ( update_pulsed ) , .ZN ( n72 ) ) ;
oaim22d1 U21 ( .A1 ( update_pulsed ) , .A2 ( n52 ) , 
    .B1 ( duty_cycle_in[7] ) , .B2 ( update_pulsed ) , .ZN ( n71 ) ) ;
oaim22d1 U22 ( .A1 ( n58 ) , .A2 ( n87 ) , .B1 ( pwm_duty[1] ) , .B2 ( n87 ) , 
    .ZN ( n70 ) ) ;
oaim22d1 U24 ( .A1 ( n57 ) , .A2 ( n87 ) , .B1 ( pwm_duty[2] ) , .B2 ( n87 ) , 
    .ZN ( n69 ) ) ;
oaim22d1 U26 ( .A1 ( n56 ) , .A2 ( n87 ) , .B1 ( pwm_duty[3] ) , .B2 ( n87 ) , 
    .ZN ( n68 ) ) ;
oaim22d1 U28 ( .A1 ( n55 ) , .A2 ( n87 ) , .B1 ( pwm_duty[4] ) , .B2 ( n87 ) , 
    .ZN ( n67 ) ) ;
oaim22d1 U30 ( .A1 ( n54 ) , .A2 ( n87 ) , .B1 ( pwm_duty[5] ) , .B2 ( n87 ) , 
    .ZN ( n66 ) ) ;
oaim22d1 U32 ( .A1 ( n53 ) , .A2 ( n87 ) , .B1 ( pwm_duty[6] ) , .B2 ( n87 ) , 
    .ZN ( n65 ) ) ;
oaim22d1 U34 ( .A1 ( n52 ) , .A2 ( n87 ) , .B1 ( pwm_duty[7] ) , .B2 ( n87 ) , 
    .ZN ( n64 ) ) ;
oaim22d1 U36 ( .A1 ( n59 ) , .A2 ( n87 ) , .B1 ( pwm_duty[0] ) , .B2 ( n87 ) , 
    .ZN ( n63 ) ) ;
an02d0 U3 ( .A1 ( pwm_out_reg ) , .A2 ( n61 ) , .Z ( pwm_out ) ) ;
actuator_pwm_gen_1_DW01_inc_0_DW01_inc_3 add_431 ( .A ( pwm_counter ) ,
    .SUM ( { N13 , N12 , N11 , N10 , N9 , N8 , N7 , N6 } ) ) ;
dfcrq1 \duty_sync_reg_reg[6] ( .D ( n72 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[6] ) ) ;
dfcrq1 \duty_sync_reg_reg[5] ( .D ( n73 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[5] ) ) ;
dfcrq1 \duty_sync_reg_reg[4] ( .D ( n74 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[4] ) ) ;
dfcrq1 \duty_sync_reg_reg[3] ( .D ( n75 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[3] ) ) ;
dfcrq1 \duty_sync_reg_reg[2] ( .D ( n76 ) , .CP ( clk_pwm ) , 
    .CDN ( rst_pwm ) , .Q ( duty_sync_reg[2] ) ) ;
dfcrq1 \duty_sync_reg_reg[1] ( .D ( n77 ) , .CP ( clk_pwm ) , 
    .CDN ( rst_pwm ) , .Q ( duty_sync_reg[1] ) ) ;
dfcrq1 \duty_sync_reg_reg[0] ( .D ( n78 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[0] ) ) ;
dfcrq1 \pwm_duty_reg[7] ( .D ( n64 ) , .CP ( ZCTSNET_0 ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_duty[7] ) ) ;
dfcrq1 \pwm_duty_reg[6] ( .D ( n65 ) , .CP ( ZCTSNET_0 ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_duty[6] ) ) ;
dfcrq1 \pwm_duty_reg[5] ( .D ( n66 ) , .CP ( ZCTSNET_0 ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_duty[5] ) ) ;
dfcrq1 \pwm_duty_reg[4] ( .D ( n67 ) , .CP ( ZCTSNET_0 ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_duty[4] ) ) ;
dfcrq1 \pwm_duty_reg[3] ( .D ( n68 ) , .CP ( ZCTSNET_0 ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_duty[3] ) ) ;
dfcrq1 \pwm_counter_reg[5] ( .D ( n84 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[5] ) ) ;
dfcrq1 \pwm_duty_reg[1] ( .D ( n70 ) , .CP ( ZCTSNET_0 ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_duty[1] ) ) ;
dfcrq1 \pwm_duty_reg[2] ( .D ( n69 ) , .CP ( ZCTSNET_0 ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_duty[2] ) ) ;
dfcrq1 \pwm_counter_reg[4] ( .D ( n83 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[4] ) ) ;
dfcrq1 \pwm_duty_reg[0] ( .D ( n63 ) , .CP ( ZCTSNET_0 ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_duty[0] ) ) ;
dfcrq1 pwm_out_reg_reg ( .D ( N15 ) , .CP ( ZCTSNET_0 ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_out_reg ) ) ;
dfcrq1 \pwm_counter_reg[3] ( .D ( n82 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[3] ) ) ;
dfcrq1 \pwm_counter_reg[2] ( .D ( n81 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[2] ) ) ;
dfcrq1 \pwm_counter_reg[1] ( .D ( n80 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[1] ) ) ;
dfcrq1 \pwm_counter_reg[0] ( .D ( n79 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[0] ) ) ;
dfcrn2 \duty_sync_reg_reg[7] ( .D ( n71 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_0 ) , .QN ( n52 ) ) ;
decrq1 \pwm_counter_reg[6] ( .D ( N12 ) , .ENN ( n88 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[6] ) ) ;
decrq1 \pwm_counter_reg[7] ( .D ( N13 ) , .ENN ( n88 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[7] ) ) ;
inv0d0 ctmTdsLR_1_78 ( .I ( n61 ) , .ZN ( tmp_net23 ) ) ;
inv0d0 U5 ( .I ( n88 ) , .ZN ( n61 ) ) ;
oan211d1 ctmTdsLR_2_79 ( .C1 ( n47 ) , .C2 ( pwm_counter[7] ) , .B ( n19 ) , 
    .A ( tmp_net23 ) , .ZN ( N15 ) ) ;
nd12d0 U31 ( .A1 ( freeze_pwm ) , .A2 ( active_pwm ) , .ZN ( n88 ) ) ;
inv0d0 U33 ( .I ( pwm_duty[2] ) , .ZN ( n33 ) ) ;
inv0d0 U35 ( .I ( pwm_duty[4] ) , .ZN ( n44 ) ) ;
inv0d0 U37 ( .I ( pwm_duty[3] ) , .ZN ( n43 ) ) ;
inv0d0 U38 ( .I ( pwm_duty[6] ) , .ZN ( n46 ) ) ;
inv0d0 U39 ( .I ( pwm_duty[5] ) , .ZN ( n45 ) ) ;
inv0d0 U40 ( .I ( pwm_counter[6] ) , .ZN ( n48 ) ) ;
nd04d0 U41 ( .A1 ( n50 ) , .A2 ( n60 ) , .A3 ( n86 ) , .A4 ( n85 ) , 
    .ZN ( n87 ) ) ;
inv0d0 U42 ( .I ( pwm_counter[4] ) , .ZN ( n60 ) ) ;
nr03d0 U44 ( .A1 ( pwm_counter[5] ) , .A2 ( pwm_counter[7] ) , 
    .A3 ( pwm_counter[6] ) , .ZN ( n86 ) ) ;
nr04d0 U45 ( .A1 ( pwm_counter[2] ) , .A2 ( pwm_counter[1] ) , 
    .A3 ( pwm_counter[0] ) , .A4 ( n88 ) , .ZN ( n85 ) ) ;
inv0d0 U46 ( .I ( pwm_counter[2] ) , .ZN ( n51 ) ) ;
inv0d0 U47 ( .I ( pwm_counter[3] ) , .ZN ( n50 ) ) ;
inv0d0 U48 ( .I ( pwm_counter[5] ) , .ZN ( n49 ) ) ;
inv0d0 U49 ( .I ( pwm_duty[7] ) , .ZN ( n47 ) ) ;
inv0d0 U50 ( .I ( duty_sync_reg[0] ) , .ZN ( n59 ) ) ;
inv0d0 U51 ( .I ( duty_sync_reg[1] ) , .ZN ( n58 ) ) ;
inv0d0 U52 ( .I ( duty_sync_reg[2] ) , .ZN ( n57 ) ) ;
inv0d0 U53 ( .I ( duty_sync_reg[3] ) , .ZN ( n56 ) ) ;
inv0d0 U54 ( .I ( duty_sync_reg[4] ) , .ZN ( n55 ) ) ;
inv0d0 U55 ( .I ( duty_sync_reg[5] ) , .ZN ( n54 ) ) ;
inv0d0 U56 ( .I ( duty_sync_reg[6] ) , .ZN ( n53 ) ) ;
nd12d0 U57 ( .A1 ( pwm_counter[0] ) , .A2 ( pwm_duty[0] ) , .ZN ( n9 ) ) ;
aoim21d1 U58 ( .B1 ( n9 ) , .B2 ( pwm_counter[1] ) , .A ( pwm_duty[1] ) , 
    .ZN ( n8 ) ) ;
aoi221d1 U59 ( .B1 ( n33 ) , .B2 ( pwm_counter[2] ) , .C1 ( pwm_counter[1] ) , 
    .C2 ( n9 ) , .A ( n8 ) , .ZN ( n10 ) ) ;
aoi221d1 U60 ( .B1 ( n51 ) , .B2 ( pwm_duty[2] ) , .C1 ( pwm_duty[3] ) , 
    .C2 ( n50 ) , .A ( n10 ) , .ZN ( n11 ) ) ;
aoi221d1 U61 ( .B1 ( n43 ) , .B2 ( pwm_counter[3] ) , .C1 ( pwm_counter[4] ) , 
    .C2 ( n44 ) , .A ( n11 ) , .ZN ( n12 ) ) ;
aoi221d1 U62 ( .B1 ( pwm_duty[5] ) , .B2 ( n49 ) , .C1 ( pwm_duty[4] ) , 
    .C2 ( n60 ) , .A ( n12 ) , .ZN ( n14 ) ) ;
aoi221d1 U63 ( .B1 ( n46 ) , .B2 ( pwm_counter[6] ) , .C1 ( pwm_counter[5] ) , 
    .C2 ( n45 ) , .A ( n14 ) , .ZN ( n18 ) ) ;
nd02d0 U64 ( .A1 ( pwm_counter[7] ) , .A2 ( n47 ) , .ZN ( n15 ) ) ;
aon211d1 U65 ( .C1 ( n48 ) , .C2 ( pwm_duty[6] ) , .B ( n18 ) , .A ( n15 ) , 
    .ZN ( n19 ) ) ;
endmodule


module actuator_pwm_gen_2_DW01_inc_0_DW01_inc_4 ( A , SUM ) ;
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
aoim22d1 ctmTdsLR_1_22 ( .A1 ( A[6] ) , .A2 ( carry[6] ) , .B1 ( A[6] ) , 
    .B2 ( carry[6] ) , .Z ( SUM[6] ) ) ;
nd02d0 ctmTdsLR_2_23 ( .A1 ( carry[6] ) , .A2 ( A[6] ) , .ZN ( tmp_net3 ) ) ;
oaim22d1 ctmTdsLR_3_24 ( .A1 ( A[7] ) , .A2 ( tmp_net3 ) , .B1 ( A[7] ) , 
    .B2 ( tmp_net3 ) , .ZN ( SUM[7] ) ) ;
endmodule


module actuator_pwm_gen_2 ( clk_pwm , rst_pwm , duty_cycle_in , 
    update_pulsed , freeze_pwm , active_pwm , pwm_out , HFSNET_0 , HFSNET_1 , 
    ZCTSNET_0 ) ;
input  clk_pwm ;
input  rst_pwm ;
input  [7:0] duty_cycle_in ;
input  update_pulsed ;
input  freeze_pwm ;
input  active_pwm ;
output pwm_out ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  ZCTSNET_0 ;

wire [7:0] duty_sync_reg ;
wire [7:0] pwm_counter ;
wire [7:0] pwm_duty ;

aor22d1 U7 ( .A1 ( n88 ) , .A2 ( pwm_counter[5] ) , .B1 ( N11 ) , 
    .B2 ( n61 ) , .Z ( n84 ) ) ;
aor22d1 U8 ( .A1 ( n88 ) , .A2 ( pwm_counter[4] ) , .B1 ( N10 ) , 
    .B2 ( n61 ) , .Z ( n83 ) ) ;
aor22d1 U9 ( .A1 ( n88 ) , .A2 ( pwm_counter[3] ) , .B1 ( N9 ) , .B2 ( n61 ) , 
    .Z ( n82 ) ) ;
aor22d1 U10 ( .A1 ( n88 ) , .A2 ( pwm_counter[2] ) , .B1 ( N8 ) , 
    .B2 ( n61 ) , .Z ( n81 ) ) ;
aor22d1 U11 ( .A1 ( n88 ) , .A2 ( pwm_counter[1] ) , .B1 ( N7 ) , 
    .B2 ( n61 ) , .Z ( n80 ) ) ;
aor22d1 U12 ( .A1 ( n88 ) , .A2 ( pwm_counter[0] ) , .B1 ( N6 ) , 
    .B2 ( n61 ) , .Z ( n79 ) ) ;
oaim22d1 U13 ( .A1 ( update_pulsed ) , .A2 ( n59 ) , .B1 ( update_pulsed ) , 
    .B2 ( duty_cycle_in[0] ) , .ZN ( n78 ) ) ;
oaim22d1 U14 ( .A1 ( update_pulsed ) , .A2 ( n58 ) , 
    .B1 ( duty_cycle_in[1] ) , .B2 ( update_pulsed ) , .ZN ( n77 ) ) ;
oaim22d1 U15 ( .A1 ( update_pulsed ) , .A2 ( n57 ) , 
    .B1 ( duty_cycle_in[2] ) , .B2 ( update_pulsed ) , .ZN ( n76 ) ) ;
oaim22d1 U16 ( .A1 ( update_pulsed ) , .A2 ( n56 ) , 
    .B1 ( duty_cycle_in[3] ) , .B2 ( update_pulsed ) , .ZN ( n75 ) ) ;
oaim22d1 U17 ( .A1 ( update_pulsed ) , .A2 ( n55 ) , 
    .B1 ( duty_cycle_in[4] ) , .B2 ( update_pulsed ) , .ZN ( n74 ) ) ;
oaim22d1 U18 ( .A1 ( update_pulsed ) , .A2 ( n54 ) , 
    .B1 ( duty_cycle_in[5] ) , .B2 ( update_pulsed ) , .ZN ( n73 ) ) ;
oaim22d1 U19 ( .A1 ( update_pulsed ) , .A2 ( n53 ) , 
    .B1 ( duty_cycle_in[6] ) , .B2 ( update_pulsed ) , .ZN ( n72 ) ) ;
oaim22d1 U21 ( .A1 ( update_pulsed ) , .A2 ( n52 ) , 
    .B1 ( duty_cycle_in[7] ) , .B2 ( update_pulsed ) , .ZN ( n71 ) ) ;
oaim22d1 U22 ( .A1 ( n58 ) , .A2 ( n87 ) , .B1 ( pwm_duty[1] ) , .B2 ( n87 ) , 
    .ZN ( n70 ) ) ;
oaim22d1 U24 ( .A1 ( n57 ) , .A2 ( n87 ) , .B1 ( pwm_duty[2] ) , .B2 ( n87 ) , 
    .ZN ( n69 ) ) ;
oaim22d1 U26 ( .A1 ( n56 ) , .A2 ( n87 ) , .B1 ( pwm_duty[3] ) , .B2 ( n87 ) , 
    .ZN ( n68 ) ) ;
oaim22d1 U28 ( .A1 ( n55 ) , .A2 ( n87 ) , .B1 ( pwm_duty[4] ) , .B2 ( n87 ) , 
    .ZN ( n67 ) ) ;
oaim22d1 U30 ( .A1 ( n54 ) , .A2 ( n87 ) , .B1 ( pwm_duty[5] ) , .B2 ( n87 ) , 
    .ZN ( n66 ) ) ;
oaim22d1 U32 ( .A1 ( n53 ) , .A2 ( n87 ) , .B1 ( pwm_duty[6] ) , .B2 ( n87 ) , 
    .ZN ( n65 ) ) ;
oaim22d1 U34 ( .A1 ( n52 ) , .A2 ( n87 ) , .B1 ( pwm_duty[7] ) , .B2 ( n87 ) , 
    .ZN ( n64 ) ) ;
oaim22d1 U36 ( .A1 ( n59 ) , .A2 ( n87 ) , .B1 ( pwm_duty[0] ) , .B2 ( n87 ) , 
    .ZN ( n63 ) ) ;
an02d0 U3 ( .A1 ( pwm_out_reg ) , .A2 ( n61 ) , .Z ( pwm_out ) ) ;
actuator_pwm_gen_2_DW01_inc_0_DW01_inc_4 add_431 ( .A ( pwm_counter ) ,
    .SUM ( { N13 , N12 , N11 , N10 , N9 , N8 , N7 , N6 } ) ) ;
dfcrq1 \duty_sync_reg_reg[7] ( .D ( n71 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[7] ) ) ;
dfcrq1 \duty_sync_reg_reg[6] ( .D ( n72 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[6] ) ) ;
dfcrq1 \duty_sync_reg_reg[5] ( .D ( n73 ) , .CP ( clk_pwm ) , 
    .CDN ( rst_pwm ) , .Q ( duty_sync_reg[5] ) ) ;
dfcrq1 \duty_sync_reg_reg[4] ( .D ( n74 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[4] ) ) ;
dfcrq1 \duty_sync_reg_reg[3] ( .D ( n75 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[3] ) ) ;
dfcrq1 \duty_sync_reg_reg[2] ( .D ( n76 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[2] ) ) ;
dfcrq1 \duty_sync_reg_reg[1] ( .D ( n77 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[1] ) ) ;
dfcrq1 \duty_sync_reg_reg[0] ( .D ( n78 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[0] ) ) ;
dfcrq1 \pwm_duty_reg[7] ( .D ( n64 ) , .CP ( clk_pwm ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_duty[7] ) ) ;
dfcrq1 \pwm_duty_reg[6] ( .D ( n65 ) , .CP ( clk_pwm ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_duty[6] ) ) ;
dfcrq1 \pwm_duty_reg[5] ( .D ( n66 ) , .CP ( clk_pwm ) , .CDN ( rst_pwm ) , 
    .Q ( pwm_duty[5] ) ) ;
dfcrq1 \pwm_duty_reg[4] ( .D ( n67 ) , .CP ( clk_pwm ) , .CDN ( rst_pwm ) , 
    .Q ( pwm_duty[4] ) ) ;
dfcrq1 \pwm_duty_reg[3] ( .D ( n68 ) , .CP ( clk_pwm ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_duty[3] ) ) ;
dfcrq1 \pwm_counter_reg[5] ( .D ( n84 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[5] ) ) ;
dfcrq1 \pwm_duty_reg[1] ( .D ( n70 ) , .CP ( clk_pwm ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_duty[1] ) ) ;
dfcrq1 \pwm_duty_reg[2] ( .D ( n69 ) , .CP ( clk_pwm ) , .CDN ( rst_pwm ) , 
    .Q ( pwm_duty[2] ) ) ;
dfcrq1 \pwm_counter_reg[4] ( .D ( n83 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[4] ) ) ;
dfcrq1 \pwm_duty_reg[0] ( .D ( n63 ) , .CP ( clk_pwm ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_duty[0] ) ) ;
dfcrq1 pwm_out_reg_reg ( .D ( N15 ) , .CP ( ZCTSNET_0 ) , .CDN ( rst_pwm ) , 
    .Q ( pwm_out_reg ) ) ;
dfcrq1 \pwm_counter_reg[3] ( .D ( n82 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[3] ) ) ;
dfcrq1 \pwm_counter_reg[2] ( .D ( n81 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[2] ) ) ;
dfcrq1 \pwm_counter_reg[1] ( .D ( n80 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_1 ) , .Q ( pwm_counter[1] ) ) ;
dfcrq1 \pwm_counter_reg[0] ( .D ( n79 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( rst_pwm ) , .Q ( pwm_counter[0] ) ) ;
decrq1 \pwm_counter_reg[6] ( .D ( N12 ) , .ENN ( n88 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( rst_pwm ) , .Q ( pwm_counter[6] ) ) ;
decrq1 \pwm_counter_reg[7] ( .D ( N13 ) , .ENN ( n88 ) , .CP ( clk_pwm ) , 
    .CDN ( rst_pwm ) , .Q ( pwm_counter[7] ) ) ;
inv0d0 U4 ( .I ( n88 ) , .ZN ( n61 ) ) ;
inv0d0 ctmTdsLR_1_76 ( .I ( n61 ) , .ZN ( tmp_net22 ) ) ;
oan211d1 ctmTdsLR_2_77 ( .C1 ( n47 ) , .C2 ( pwm_counter[7] ) , .B ( n19 ) , 
    .A ( tmp_net22 ) , .ZN ( N15 ) ) ;
nd12d0 U29 ( .A1 ( freeze_pwm ) , .A2 ( active_pwm ) , .ZN ( n88 ) ) ;
inv0d0 U31 ( .I ( pwm_duty[2] ) , .ZN ( n33 ) ) ;
inv0d0 U33 ( .I ( pwm_duty[4] ) , .ZN ( n44 ) ) ;
inv0d0 U35 ( .I ( pwm_duty[3] ) , .ZN ( n43 ) ) ;
inv0d0 U37 ( .I ( pwm_duty[6] ) , .ZN ( n46 ) ) ;
inv0d0 U38 ( .I ( pwm_duty[5] ) , .ZN ( n45 ) ) ;
inv0d0 U39 ( .I ( pwm_counter[6] ) , .ZN ( n48 ) ) ;
nd04d0 U40 ( .A1 ( n50 ) , .A2 ( n60 ) , .A3 ( n86 ) , .A4 ( n85 ) , 
    .ZN ( n87 ) ) ;
inv0d0 U41 ( .I ( pwm_counter[4] ) , .ZN ( n60 ) ) ;
nr03d0 U42 ( .A1 ( pwm_counter[5] ) , .A2 ( pwm_counter[7] ) , 
    .A3 ( pwm_counter[6] ) , .ZN ( n86 ) ) ;
nr04d0 U44 ( .A1 ( pwm_counter[2] ) , .A2 ( pwm_counter[1] ) , 
    .A3 ( pwm_counter[0] ) , .A4 ( n88 ) , .ZN ( n85 ) ) ;
inv0d0 U45 ( .I ( pwm_counter[2] ) , .ZN ( n51 ) ) ;
inv0d0 U46 ( .I ( pwm_counter[3] ) , .ZN ( n50 ) ) ;
inv0d0 U47 ( .I ( pwm_counter[5] ) , .ZN ( n49 ) ) ;
inv0d0 U48 ( .I ( pwm_duty[7] ) , .ZN ( n47 ) ) ;
inv0d0 U49 ( .I ( duty_sync_reg[0] ) , .ZN ( n59 ) ) ;
inv0d0 U50 ( .I ( duty_sync_reg[1] ) , .ZN ( n58 ) ) ;
inv0d0 U51 ( .I ( duty_sync_reg[2] ) , .ZN ( n57 ) ) ;
inv0d0 U52 ( .I ( duty_sync_reg[3] ) , .ZN ( n56 ) ) ;
inv0d0 U53 ( .I ( duty_sync_reg[4] ) , .ZN ( n55 ) ) ;
inv0d0 U54 ( .I ( duty_sync_reg[5] ) , .ZN ( n54 ) ) ;
inv0d0 U55 ( .I ( duty_sync_reg[6] ) , .ZN ( n53 ) ) ;
inv0d0 U56 ( .I ( duty_sync_reg[7] ) , .ZN ( n52 ) ) ;
nd12d0 U58 ( .A1 ( pwm_counter[0] ) , .A2 ( pwm_duty[0] ) , .ZN ( n9 ) ) ;
aoim21d1 U59 ( .B1 ( n9 ) , .B2 ( pwm_counter[1] ) , .A ( pwm_duty[1] ) , 
    .ZN ( n8 ) ) ;
aoi221d1 U60 ( .B1 ( n33 ) , .B2 ( pwm_counter[2] ) , .C1 ( pwm_counter[1] ) , 
    .C2 ( n9 ) , .A ( n8 ) , .ZN ( n10 ) ) ;
aoi221d1 U61 ( .B1 ( n51 ) , .B2 ( pwm_duty[2] ) , .C1 ( pwm_duty[3] ) , 
    .C2 ( n50 ) , .A ( n10 ) , .ZN ( n11 ) ) ;
aoi221d1 U62 ( .B1 ( n43 ) , .B2 ( pwm_counter[3] ) , .C1 ( pwm_counter[4] ) , 
    .C2 ( n44 ) , .A ( n11 ) , .ZN ( n12 ) ) ;
aoi221d1 U63 ( .B1 ( pwm_duty[5] ) , .B2 ( n49 ) , .C1 ( pwm_duty[4] ) , 
    .C2 ( n60 ) , .A ( n12 ) , .ZN ( n14 ) ) ;
aoi221d1 U64 ( .B1 ( n45 ) , .B2 ( pwm_counter[5] ) , .C1 ( pwm_counter[6] ) , 
    .C2 ( n46 ) , .A ( n14 ) , .ZN ( n18 ) ) ;
nd02d0 U65 ( .A1 ( pwm_counter[7] ) , .A2 ( n47 ) , .ZN ( n15 ) ) ;
aon211d1 U66 ( .C1 ( n48 ) , .C2 ( pwm_duty[6] ) , .B ( n18 ) , .A ( n15 ) , 
    .ZN ( n19 ) ) ;
endmodule


module actuator_pwm_gen_3_DW01_inc_0_DW01_inc_5 ( A , SUM ) ;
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
aoim22d1 ctmTdsLR_1_19 ( .A1 ( A[6] ) , .A2 ( carry[6] ) , .B1 ( A[6] ) , 
    .B2 ( carry[6] ) , .Z ( SUM[6] ) ) ;
nd02d0 ctmTdsLR_2_20 ( .A1 ( carry[6] ) , .A2 ( A[6] ) , .ZN ( tmp_net2 ) ) ;
oaim22d1 ctmTdsLR_3_21 ( .A1 ( A[7] ) , .A2 ( tmp_net2 ) , .B1 ( A[7] ) , 
    .B2 ( tmp_net2 ) , .ZN ( SUM[7] ) ) ;
endmodule


module actuator_pwm_gen_3 ( clk_pwm , rst_pwm , duty_cycle_in , 
    update_pulsed , freeze_pwm , active_pwm , pwm_out ) ;
input  clk_pwm ;
input  rst_pwm ;
input  [7:0] duty_cycle_in ;
input  update_pulsed ;
input  freeze_pwm ;
input  active_pwm ;
output pwm_out ;

wire [7:0] duty_sync_reg ;
wire [7:0] pwm_counter ;
wire [7:0] pwm_duty ;

aor22d1 U7 ( .A1 ( n80 ) , .A2 ( pwm_counter[5] ) , .B1 ( N11 ) , 
    .B2 ( n57 ) , .Z ( n76 ) ) ;
aor22d1 U8 ( .A1 ( n80 ) , .A2 ( pwm_counter[4] ) , .B1 ( N10 ) , 
    .B2 ( n57 ) , .Z ( n75 ) ) ;
aor22d1 U9 ( .A1 ( n80 ) , .A2 ( pwm_counter[3] ) , .B1 ( N9 ) , .B2 ( n57 ) , 
    .Z ( n74 ) ) ;
aor22d1 U10 ( .A1 ( n80 ) , .A2 ( pwm_counter[2] ) , .B1 ( N8 ) , 
    .B2 ( n57 ) , .Z ( n73 ) ) ;
aor22d1 U11 ( .A1 ( n80 ) , .A2 ( pwm_counter[1] ) , .B1 ( N7 ) , 
    .B2 ( n57 ) , .Z ( n72 ) ) ;
aor22d1 U12 ( .A1 ( n80 ) , .A2 ( pwm_counter[0] ) , .B1 ( N6 ) , 
    .B2 ( n57 ) , .Z ( n71 ) ) ;
oaim22d1 U17 ( .A1 ( update_pulsed ) , .A2 ( n51 ) , 
    .B1 ( duty_cycle_in[4] ) , .B2 ( update_pulsed ) , .ZN ( n66 ) ) ;
oaim22d1 U18 ( .A1 ( update_pulsed ) , .A2 ( n50 ) , 
    .B1 ( duty_cycle_in[5] ) , .B2 ( update_pulsed ) , .ZN ( n65 ) ) ;
oaim22d1 U19 ( .A1 ( update_pulsed ) , .A2 ( n49 ) , 
    .B1 ( duty_cycle_in[6] ) , .B2 ( update_pulsed ) , .ZN ( n64 ) ) ;
oaim22d1 U21 ( .A1 ( update_pulsed ) , .A2 ( n48 ) , 
    .B1 ( duty_cycle_in[7] ) , .B2 ( update_pulsed ) , .ZN ( n63 ) ) ;
oaim22d1 U28 ( .A1 ( n51 ) , .A2 ( n79 ) , .B1 ( pwm_duty[4] ) , .B2 ( n79 ) , 
    .ZN ( n62 ) ) ;
oaim22d1 U30 ( .A1 ( n50 ) , .A2 ( n79 ) , .B1 ( pwm_duty[5] ) , .B2 ( n79 ) , 
    .ZN ( n61 ) ) ;
oaim22d1 U32 ( .A1 ( n49 ) , .A2 ( n79 ) , .B1 ( pwm_duty[6] ) , .B2 ( n79 ) , 
    .ZN ( n60 ) ) ;
oaim22d1 U34 ( .A1 ( n48 ) , .A2 ( n79 ) , .B1 ( pwm_duty[7] ) , .B2 ( n79 ) , 
    .ZN ( n59 ) ) ;
an02d0 U3 ( .A1 ( pwm_out_reg ) , .A2 ( n57 ) , .Z ( pwm_out ) ) ;
mx02d0 ctmTdsLR_1_69 ( .I0 ( duty_sync_reg[0] ) , .I1 ( duty_cycle_in[0] ) , 
    .S ( update_pulsed ) , .Z ( n70 ) ) ;
actuator_pwm_gen_3_DW01_inc_0_DW01_inc_5 add_431 ( .A ( pwm_counter ) ,
    .SUM ( { N13 , N12 , N11 , N10 , N9 , N8 , N7 , N6 } ) ) ;
dfcrq1 \duty_sync_reg_reg[7] ( .D ( n63 ) , .CP ( clk_pwm ) , 
    .CDN ( rst_pwm ) , .Q ( duty_sync_reg[7] ) ) ;
dfcrq1 \duty_sync_reg_reg[6] ( .D ( n64 ) , .CP ( clk_pwm ) , 
    .CDN ( rst_pwm ) , .Q ( duty_sync_reg[6] ) ) ;
dfcrq1 \duty_sync_reg_reg[5] ( .D ( n65 ) , .CP ( clk_pwm ) , 
    .CDN ( rst_pwm ) , .Q ( duty_sync_reg[5] ) ) ;
dfcrq1 \duty_sync_reg_reg[4] ( .D ( n66 ) , .CP ( clk_pwm ) , 
    .CDN ( rst_pwm ) , .Q ( duty_sync_reg[4] ) ) ;
dfcrq1 \duty_sync_reg_reg[3] ( .D ( n67 ) , .CP ( clk_pwm ) , 
    .CDN ( rst_pwm ) , .Q ( duty_sync_reg[3] ) ) ;
dfcrq1 \duty_sync_reg_reg[2] ( .D ( n68 ) , .CP ( clk_pwm ) , 
    .CDN ( rst_pwm ) , .Q ( duty_sync_reg[2] ) ) ;
dfcrq1 \duty_sync_reg_reg[1] ( .D ( n69 ) , .CP ( clk_pwm ) , 
    .CDN ( rst_pwm ) , .Q ( duty_sync_reg[1] ) ) ;
dfcrq1 \duty_sync_reg_reg[0] ( .D ( n70 ) , .CP ( clk_pwm ) , 
    .CDN ( rst_pwm ) , .Q ( duty_sync_reg[0] ) ) ;
dfcrq1 \pwm_duty_reg[7] ( .D ( n59 ) , .CP ( clk_pwm ) , .CDN ( rst_pwm ) , 
    .Q ( pwm_duty[7] ) ) ;
dfcrq1 \pwm_duty_reg[6] ( .D ( n60 ) , .CP ( clk_pwm ) , .CDN ( rst_pwm ) , 
    .Q ( pwm_duty[6] ) ) ;
dfcrq1 \pwm_duty_reg[5] ( .D ( n61 ) , .CP ( clk_pwm ) , .CDN ( rst_pwm ) , 
    .Q ( pwm_duty[5] ) ) ;
dfcrq1 \pwm_duty_reg[4] ( .D ( n62 ) , .CP ( clk_pwm ) , .CDN ( rst_pwm ) , 
    .Q ( pwm_duty[4] ) ) ;
dfcrq1 \pwm_counter_reg[5] ( .D ( n76 ) , .CP ( clk_pwm ) , .CDN ( rst_pwm ) , 
    .Q ( pwm_counter[5] ) ) ;
dfcrq1 \pwm_counter_reg[4] ( .D ( n75 ) , .CP ( clk_pwm ) , .CDN ( rst_pwm ) , 
    .Q ( pwm_counter[4] ) ) ;
dfcrq1 pwm_out_reg_reg ( .D ( N15 ) , .CP ( clk_pwm ) , .CDN ( rst_pwm ) , 
    .Q ( pwm_out_reg ) ) ;
dfcrq1 \pwm_counter_reg[3] ( .D ( n74 ) , .CP ( clk_pwm ) , .CDN ( rst_pwm ) , 
    .Q ( pwm_counter[3] ) ) ;
dfcrq1 \pwm_counter_reg[2] ( .D ( n73 ) , .CP ( clk_pwm ) , .CDN ( rst_pwm ) , 
    .Q ( pwm_counter[2] ) ) ;
dfcrq1 \pwm_counter_reg[1] ( .D ( n72 ) , .CP ( clk_pwm ) , .CDN ( rst_pwm ) , 
    .Q ( pwm_counter[1] ) ) ;
dfcrq1 \pwm_counter_reg[0] ( .D ( n71 ) , .CP ( clk_pwm ) , .CDN ( rst_pwm ) , 
    .Q ( pwm_counter[0] ) ) ;
decrq1 \pwm_duty_reg[3] ( .D ( duty_sync_reg[3] ) , .ENN ( n79 ) , 
    .CP ( clk_pwm ) , .CDN ( rst_pwm ) , .Q ( pwm_duty[3] ) ) ;
decrq1 \pwm_duty_reg[2] ( .D ( duty_sync_reg[2] ) , .ENN ( n79 ) , 
    .CP ( clk_pwm ) , .CDN ( rst_pwm ) , .Q ( pwm_duty[2] ) ) ;
decrq1 \pwm_duty_reg[1] ( .D ( duty_sync_reg[1] ) , .ENN ( n79 ) , 
    .CP ( clk_pwm ) , .CDN ( rst_pwm ) , .Q ( pwm_duty[1] ) ) ;
decrq1 \pwm_duty_reg[0] ( .D ( duty_sync_reg[0] ) , .ENN ( n79 ) , 
    .CP ( clk_pwm ) , .CDN ( rst_pwm ) , .Q ( pwm_duty[0] ) ) ;
decrq1 \pwm_counter_reg[6] ( .D ( N12 ) , .ENN ( n80 ) , .CP ( clk_pwm ) , 
    .CDN ( rst_pwm ) , .Q ( pwm_counter[6] ) ) ;
decrq1 \pwm_counter_reg[7] ( .D ( N13 ) , .ENN ( n80 ) , .CP ( clk_pwm ) , 
    .CDN ( rst_pwm ) , .Q ( pwm_counter[7] ) ) ;
inv0d0 ctmTdsLR_1_67 ( .I ( n57 ) , .ZN ( tmp_net20 ) ) ;
inv0d0 U5 ( .I ( n80 ) , .ZN ( n57 ) ) ;
oan211d1 ctmTdsLR_2_68 ( .C1 ( n43 ) , .C2 ( pwm_counter[7] ) , .B ( n19 ) , 
    .A ( tmp_net20 ) , .ZN ( N15 ) ) ;
mx02d0 ctmTdsLR_1_70 ( .I0 ( duty_sync_reg[1] ) , .I1 ( duty_cycle_in[1] ) , 
    .S ( update_pulsed ) , .Z ( n69 ) ) ;
mx02d0 ctmTdsLR_1_71 ( .I0 ( duty_sync_reg[2] ) , .I1 ( duty_cycle_in[2] ) , 
    .S ( update_pulsed ) , .Z ( n68 ) ) ;
mx02d0 ctmTdsLR_1_72 ( .I0 ( duty_sync_reg[3] ) , .I1 ( duty_cycle_in[3] ) , 
    .S ( update_pulsed ) , .Z ( n67 ) ) ;
nd12d0 U26 ( .A1 ( freeze_pwm ) , .A2 ( active_pwm ) , .ZN ( n80 ) ) ;
inv0d0 U27 ( .I ( pwm_duty[2] ) , .ZN ( n33 ) ) ;
inv0d0 U29 ( .I ( pwm_duty[4] ) , .ZN ( n36 ) ) ;
inv0d0 U31 ( .I ( pwm_duty[3] ) , .ZN ( n35 ) ) ;
inv0d0 U33 ( .I ( pwm_duty[6] ) , .ZN ( n42 ) ) ;
inv0d0 U35 ( .I ( pwm_duty[5] ) , .ZN ( n37 ) ) ;
inv0d0 U36 ( .I ( pwm_counter[6] ) , .ZN ( n44 ) ) ;
nd04d0 U37 ( .A1 ( n46 ) , .A2 ( n56 ) , .A3 ( n78 ) , .A4 ( n77 ) , 
    .ZN ( n79 ) ) ;
inv0d0 U38 ( .I ( pwm_counter[4] ) , .ZN ( n56 ) ) ;
nr03d0 U39 ( .A1 ( pwm_counter[5] ) , .A2 ( pwm_counter[7] ) , 
    .A3 ( pwm_counter[6] ) , .ZN ( n78 ) ) ;
nr04d0 U40 ( .A1 ( pwm_counter[2] ) , .A2 ( pwm_counter[1] ) , 
    .A3 ( pwm_counter[0] ) , .A4 ( n80 ) , .ZN ( n77 ) ) ;
inv0d0 U41 ( .I ( pwm_counter[2] ) , .ZN ( n47 ) ) ;
inv0d0 U42 ( .I ( pwm_counter[3] ) , .ZN ( n46 ) ) ;
inv0d0 U44 ( .I ( pwm_counter[5] ) , .ZN ( n45 ) ) ;
inv0d0 U45 ( .I ( pwm_duty[7] ) , .ZN ( n43 ) ) ;
inv0d0 U50 ( .I ( duty_sync_reg[4] ) , .ZN ( n51 ) ) ;
inv0d0 U51 ( .I ( duty_sync_reg[5] ) , .ZN ( n50 ) ) ;
inv0d0 U52 ( .I ( duty_sync_reg[6] ) , .ZN ( n49 ) ) ;
inv0d0 U53 ( .I ( duty_sync_reg[7] ) , .ZN ( n48 ) ) ;
nd12d0 U54 ( .A1 ( pwm_counter[0] ) , .A2 ( pwm_duty[0] ) , .ZN ( n9 ) ) ;
aoim21d1 U55 ( .B1 ( n9 ) , .B2 ( pwm_counter[1] ) , .A ( pwm_duty[1] ) , 
    .ZN ( n8 ) ) ;
aoi221d1 U56 ( .B1 ( n33 ) , .B2 ( pwm_counter[2] ) , .C1 ( pwm_counter[1] ) , 
    .C2 ( n9 ) , .A ( n8 ) , .ZN ( n10 ) ) ;
aoi221d1 U57 ( .B1 ( n47 ) , .B2 ( pwm_duty[2] ) , .C1 ( pwm_duty[3] ) , 
    .C2 ( n46 ) , .A ( n10 ) , .ZN ( n11 ) ) ;
aoi221d1 U58 ( .B1 ( n35 ) , .B2 ( pwm_counter[3] ) , .C1 ( pwm_counter[4] ) , 
    .C2 ( n36 ) , .A ( n11 ) , .ZN ( n12 ) ) ;
aoi221d1 U59 ( .B1 ( n45 ) , .B2 ( pwm_duty[5] ) , .C1 ( pwm_duty[4] ) , 
    .C2 ( n56 ) , .A ( n12 ) , .ZN ( n14 ) ) ;
aoi221d1 U60 ( .B1 ( n37 ) , .B2 ( pwm_counter[5] ) , .C1 ( pwm_counter[6] ) , 
    .C2 ( n42 ) , .A ( n14 ) , .ZN ( n18 ) ) ;
nd02d0 U61 ( .A1 ( pwm_counter[7] ) , .A2 ( n43 ) , .ZN ( n15 ) ) ;
aon211d1 U62 ( .C1 ( n44 ) , .C2 ( pwm_duty[6] ) , .B ( n18 ) , .A ( n15 ) , 
    .ZN ( n19 ) ) ;
endmodule


module actuator_pwm_gen_0_DW01_inc_0_DW01_inc_6 ( A , SUM ) ;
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
aoim22d1 ctmTdsLR_1_16 ( .A1 ( A[6] ) , .A2 ( carry[6] ) , .B1 ( A[6] ) , 
    .B2 ( carry[6] ) , .Z ( SUM[6] ) ) ;
nd02d0 ctmTdsLR_2_17 ( .A1 ( carry[6] ) , .A2 ( A[6] ) , .ZN ( tmp_net1 ) ) ;
oaim22d1 ctmTdsLR_3_18 ( .A1 ( A[7] ) , .A2 ( tmp_net1 ) , .B1 ( A[7] ) , 
    .B2 ( tmp_net1 ) , .ZN ( SUM[7] ) ) ;
endmodule


module actuator_pwm_gen_0 ( clk_pwm , rst_pwm , duty_cycle_in , 
    update_pulsed , freeze_pwm , active_pwm , pwm_out , HFSNET_0 ) ;
input  clk_pwm ;
input  rst_pwm ;
input  [7:0] duty_cycle_in ;
input  update_pulsed ;
input  freeze_pwm ;
input  active_pwm ;
output pwm_out ;
input  HFSNET_0 ;

wire [7:0] duty_sync_reg ;
wire [7:0] pwm_counter ;
wire [7:0] pwm_duty ;

aor22d1 U4 ( .A1 ( n4 ) , .A2 ( pwm_counter[7] ) , .B1 ( N13 ) , .B2 ( n63 ) , 
    .Z ( n18 ) ) ;
aor22d1 U6 ( .A1 ( n4 ) , .A2 ( pwm_counter[6] ) , .B1 ( N12 ) , .B2 ( n63 ) , 
    .Z ( n19 ) ) ;
aor22d1 U7 ( .A1 ( n4 ) , .A2 ( pwm_counter[5] ) , .B1 ( N11 ) , .B2 ( n63 ) , 
    .Z ( n20 ) ) ;
aor22d1 U8 ( .A1 ( n4 ) , .A2 ( pwm_counter[4] ) , .B1 ( N10 ) , .B2 ( n63 ) , 
    .Z ( n21 ) ) ;
aor22d1 U9 ( .A1 ( n4 ) , .A2 ( pwm_counter[3] ) , .B1 ( N9 ) , .B2 ( n63 ) , 
    .Z ( n22 ) ) ;
aor22d1 U10 ( .A1 ( n4 ) , .A2 ( pwm_counter[2] ) , .B1 ( N8 ) , .B2 ( n63 ) , 
    .Z ( n23 ) ) ;
aor22d1 U11 ( .A1 ( n4 ) , .A2 ( pwm_counter[1] ) , .B1 ( N7 ) , .B2 ( n63 ) , 
    .Z ( n24 ) ) ;
aor22d1 U12 ( .A1 ( n4 ) , .A2 ( pwm_counter[0] ) , .B1 ( N6 ) , .B2 ( n63 ) , 
    .Z ( n25 ) ) ;
oaim22d1 U13 ( .A1 ( update_pulsed ) , .A2 ( n61 ) , .B1 ( update_pulsed ) , 
    .B2 ( duty_cycle_in[0] ) , .ZN ( n26 ) ) ;
oaim22d1 U14 ( .A1 ( update_pulsed ) , .A2 ( n60 ) , 
    .B1 ( duty_cycle_in[1] ) , .B2 ( update_pulsed ) , .ZN ( n27 ) ) ;
oaim22d1 U15 ( .A1 ( update_pulsed ) , .A2 ( n59 ) , 
    .B1 ( duty_cycle_in[2] ) , .B2 ( update_pulsed ) , .ZN ( n28 ) ) ;
oaim22d1 U16 ( .A1 ( update_pulsed ) , .A2 ( n58 ) , 
    .B1 ( duty_cycle_in[3] ) , .B2 ( update_pulsed ) , .ZN ( n29 ) ) ;
oaim22d1 U17 ( .A1 ( update_pulsed ) , .A2 ( n57 ) , 
    .B1 ( duty_cycle_in[4] ) , .B2 ( update_pulsed ) , .ZN ( n30 ) ) ;
oaim22d1 U18 ( .A1 ( update_pulsed ) , .A2 ( n56 ) , 
    .B1 ( duty_cycle_in[5] ) , .B2 ( update_pulsed ) , .ZN ( n31 ) ) ;
oaim22d1 U19 ( .A1 ( update_pulsed ) , .A2 ( n55 ) , 
    .B1 ( duty_cycle_in[6] ) , .B2 ( update_pulsed ) , .ZN ( n32 ) ) ;
oaim22d1 U21 ( .A1 ( update_pulsed ) , .A2 ( n54 ) , 
    .B1 ( duty_cycle_in[7] ) , .B2 ( update_pulsed ) , .ZN ( n34 ) ) ;
oaim22d1 U22 ( .A1 ( n60 ) , .A2 ( n13 ) , .B1 ( pwm_duty[1] ) , .B2 ( n13 ) , 
    .ZN ( n35 ) ) ;
oaim22d1 U24 ( .A1 ( n59 ) , .A2 ( n13 ) , .B1 ( pwm_duty[2] ) , .B2 ( n13 ) , 
    .ZN ( n36 ) ) ;
oaim22d1 U26 ( .A1 ( n58 ) , .A2 ( n13 ) , .B1 ( pwm_duty[3] ) , .B2 ( n13 ) , 
    .ZN ( n37 ) ) ;
oaim22d1 U28 ( .A1 ( n57 ) , .A2 ( n13 ) , .B1 ( pwm_duty[4] ) , .B2 ( n13 ) , 
    .ZN ( n38 ) ) ;
oaim22d1 U30 ( .A1 ( n56 ) , .A2 ( n13 ) , .B1 ( pwm_duty[5] ) , .B2 ( n13 ) , 
    .ZN ( n39 ) ) ;
oaim22d1 U32 ( .A1 ( n55 ) , .A2 ( n13 ) , .B1 ( pwm_duty[6] ) , .B2 ( n13 ) , 
    .ZN ( n40 ) ) ;
oaim22d1 U34 ( .A1 ( n54 ) , .A2 ( n13 ) , .B1 ( pwm_duty[7] ) , .B2 ( n13 ) , 
    .ZN ( n41 ) ) ;
oaim22d1 U36 ( .A1 ( n61 ) , .A2 ( n13 ) , .B1 ( pwm_duty[0] ) , .B2 ( n13 ) , 
    .ZN ( n42 ) ) ;
an02d0 U3 ( .A1 ( pwm_out_reg ) , .A2 ( n63 ) , .Z ( pwm_out ) ) ;
actuator_pwm_gen_0_DW01_inc_0_DW01_inc_6 add_431 ( .A ( pwm_counter ) ,
    .SUM ( { N13 , N12 , N11 , N10 , N9 , N8 , N7 , N6 } ) ) ;
dfcrq1 \duty_sync_reg_reg[7] ( .D ( n34 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[7] ) ) ;
dfcrq1 \duty_sync_reg_reg[6] ( .D ( n32 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[6] ) ) ;
dfcrq1 \duty_sync_reg_reg[5] ( .D ( n31 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[5] ) ) ;
dfcrq1 \duty_sync_reg_reg[4] ( .D ( n30 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[4] ) ) ;
dfcrq1 \duty_sync_reg_reg[3] ( .D ( n29 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[3] ) ) ;
dfcrq1 \duty_sync_reg_reg[2] ( .D ( n28 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[2] ) ) ;
dfcrq1 \duty_sync_reg_reg[1] ( .D ( n27 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[1] ) ) ;
dfcrq1 \duty_sync_reg_reg[0] ( .D ( n26 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( duty_sync_reg[0] ) ) ;
dfcrq1 \pwm_duty_reg[7] ( .D ( n41 ) , .CP ( clk_pwm ) , .CDN ( rst_pwm ) , 
    .Q ( pwm_duty[7] ) ) ;
dfcrq1 \pwm_duty_reg[6] ( .D ( n40 ) , .CP ( clk_pwm ) , .CDN ( rst_pwm ) , 
    .Q ( pwm_duty[6] ) ) ;
dfcrq1 \pwm_duty_reg[5] ( .D ( n39 ) , .CP ( clk_pwm ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_duty[5] ) ) ;
dfcrq1 \pwm_duty_reg[4] ( .D ( n38 ) , .CP ( clk_pwm ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_duty[4] ) ) ;
dfcrq1 \pwm_duty_reg[3] ( .D ( n37 ) , .CP ( clk_pwm ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_duty[3] ) ) ;
dfcrq1 \pwm_counter_reg[7] ( .D ( n18 ) , .CP ( clk_pwm ) , .CDN ( rst_pwm ) , 
    .Q ( pwm_counter[7] ) ) ;
dfcrq1 \pwm_counter_reg[6] ( .D ( n19 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[6] ) ) ;
dfcrq1 \pwm_counter_reg[5] ( .D ( n20 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[5] ) ) ;
dfcrq1 \pwm_duty_reg[1] ( .D ( n35 ) , .CP ( clk_pwm ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_duty[1] ) ) ;
dfcrq1 \pwm_duty_reg[2] ( .D ( n36 ) , .CP ( clk_pwm ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_duty[2] ) ) ;
dfcrq1 \pwm_counter_reg[4] ( .D ( n21 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[4] ) ) ;
dfcrq1 \pwm_duty_reg[0] ( .D ( n42 ) , .CP ( clk_pwm ) , .CDN ( HFSNET_0 ) , 
    .Q ( pwm_duty[0] ) ) ;
dfcrq1 pwm_out_reg_reg ( .D ( N15 ) , .CP ( clk_pwm ) , .CDN ( rst_pwm ) , 
    .Q ( pwm_out_reg ) ) ;
dfcrq1 \pwm_counter_reg[3] ( .D ( n22 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[3] ) ) ;
dfcrq1 \pwm_counter_reg[2] ( .D ( n23 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[2] ) ) ;
dfcrq1 \pwm_counter_reg[1] ( .D ( n24 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[1] ) ) ;
dfcrq1 \pwm_counter_reg[0] ( .D ( n25 ) , .CP ( clk_pwm ) , 
    .CDN ( HFSNET_0 ) , .Q ( pwm_counter[0] ) ) ;
inv0d0 U5 ( .I ( n4 ) , .ZN ( n63 ) ) ;
inv0d0 ctmTdsLR_1_74 ( .I ( n63 ) , .ZN ( tmp_net21 ) ) ;
oan211d1 ctmTdsLR_2_75 ( .C1 ( n49 ) , .C2 ( pwm_counter[7] ) , .B ( n43 ) , 
    .A ( tmp_net21 ) , .ZN ( N15 ) ) ;
nd12d0 U33 ( .A1 ( freeze_pwm ) , .A2 ( active_pwm ) , .ZN ( n4 ) ) ;
inv0d0 U35 ( .I ( pwm_duty[2] ) , .ZN ( n44 ) ) ;
inv0d0 U37 ( .I ( pwm_duty[4] ) , .ZN ( n46 ) ) ;
inv0d0 U38 ( .I ( pwm_duty[3] ) , .ZN ( n45 ) ) ;
inv0d0 U39 ( .I ( pwm_duty[6] ) , .ZN ( n48 ) ) ;
inv0d0 U40 ( .I ( pwm_duty[5] ) , .ZN ( n47 ) ) ;
inv0d0 U41 ( .I ( pwm_counter[6] ) , .ZN ( n50 ) ) ;
nd04d0 U42 ( .A1 ( n52 ) , .A2 ( n62 ) , .A3 ( n16 ) , .A4 ( n17 ) , 
    .ZN ( n13 ) ) ;
inv0d0 U44 ( .I ( pwm_counter[4] ) , .ZN ( n62 ) ) ;
nr03d0 U45 ( .A1 ( pwm_counter[5] ) , .A2 ( pwm_counter[7] ) , 
    .A3 ( pwm_counter[6] ) , .ZN ( n16 ) ) ;
nr04d0 U46 ( .A1 ( pwm_counter[2] ) , .A2 ( pwm_counter[1] ) , 
    .A3 ( pwm_counter[0] ) , .A4 ( n4 ) , .ZN ( n17 ) ) ;
inv0d0 U47 ( .I ( pwm_counter[2] ) , .ZN ( n53 ) ) ;
inv0d0 U48 ( .I ( pwm_counter[3] ) , .ZN ( n52 ) ) ;
inv0d0 U49 ( .I ( pwm_counter[5] ) , .ZN ( n51 ) ) ;
inv0d0 U50 ( .I ( pwm_duty[7] ) , .ZN ( n49 ) ) ;
inv0d0 U51 ( .I ( duty_sync_reg[0] ) , .ZN ( n61 ) ) ;
inv0d0 U52 ( .I ( duty_sync_reg[1] ) , .ZN ( n60 ) ) ;
inv0d0 U53 ( .I ( duty_sync_reg[2] ) , .ZN ( n59 ) ) ;
inv0d0 U54 ( .I ( duty_sync_reg[3] ) , .ZN ( n58 ) ) ;
inv0d0 U55 ( .I ( duty_sync_reg[4] ) , .ZN ( n57 ) ) ;
inv0d0 U56 ( .I ( duty_sync_reg[5] ) , .ZN ( n56 ) ) ;
inv0d0 U57 ( .I ( duty_sync_reg[6] ) , .ZN ( n55 ) ) ;
inv0d0 U58 ( .I ( duty_sync_reg[7] ) , .ZN ( n54 ) ) ;
nd12d0 U60 ( .A1 ( pwm_counter[0] ) , .A2 ( pwm_duty[0] ) , .ZN ( n9 ) ) ;
aoim21d1 U61 ( .B1 ( n9 ) , .B2 ( pwm_counter[1] ) , .A ( pwm_duty[1] ) , 
    .ZN ( n8 ) ) ;
aoi221d1 U62 ( .B1 ( n44 ) , .B2 ( pwm_counter[2] ) , .C1 ( pwm_counter[1] ) , 
    .C2 ( n9 ) , .A ( n8 ) , .ZN ( n10 ) ) ;
aoi221d1 U63 ( .B1 ( n53 ) , .B2 ( pwm_duty[2] ) , .C1 ( pwm_duty[3] ) , 
    .C2 ( n52 ) , .A ( n10 ) , .ZN ( n11 ) ) ;
aoi221d1 U64 ( .B1 ( n45 ) , .B2 ( pwm_counter[3] ) , .C1 ( pwm_counter[4] ) , 
    .C2 ( n46 ) , .A ( n11 ) , .ZN ( n12 ) ) ;
aoi221d1 U65 ( .B1 ( pwm_duty[5] ) , .B2 ( n51 ) , .C1 ( pwm_duty[4] ) , 
    .C2 ( n62 ) , .A ( n12 ) , .ZN ( n14 ) ) ;
aoi221d1 U66 ( .B1 ( n47 ) , .B2 ( pwm_counter[5] ) , .C1 ( pwm_counter[6] ) , 
    .C2 ( n48 ) , .A ( n14 ) , .ZN ( n33 ) ) ;
nd02d0 U67 ( .A1 ( pwm_counter[7] ) , .A2 ( n49 ) , .ZN ( n15 ) ) ;
aon211d1 U68 ( .C1 ( n50 ) , .C2 ( pwm_duty[6] ) , .B ( n33 ) , .A ( n15 ) , 
    .ZN ( n43 ) ) ;
endmodule


module reconfigurable_signal_fixed_actuators ( clk , clk_pwm , rst_clk , 
    rst_pwm , mode , f_clk , data_valid , digital_data , freeze , pwm_out , 
    HFSNET_1 , HFSNET_2 , HFSNET_3 , ZCTSNET_0 , ctosc_gls_0 ) ;
input  clk ;
input  clk_pwm ;
input  rst_clk ;
input  rst_pwm ;
input  mode ;
input  [3:0] f_clk ;
input  data_valid ;
input  [31:0] digital_data ;
input  freeze ;
output [3:0] pwm_out ;
input  HFSNET_1 ;
input  HFSNET_2 ;
input  HFSNET_3 ;
input  ZCTSNET_0 ;
input  ctosc_gls_0 ;

wire [2:0] toggle_sync ;
wire [1:0] freeze_sync ;
wire [1:0] active_sync_0 ;
wire [1:0] active_sync_1 ;
wire [1:0] active_sync_2 ;
wire [1:0] active_sync_3 ;

xr02d2 U3 ( .A1 ( toggle_sync[2] ) , .A2 ( toggle_sync[1] ) , 
    .Z ( update_pulsed ) ) ;
aor22d1 U5 ( .A1 ( n1 ) , .A2 ( n87 ) , .B1 ( n3 ) , .B2 ( bank ) , 
    .Z ( n46 ) ) ;
xr02d1 U7 ( .A1 ( duty_update_toggle ) , .A2 ( n87 ) , .Z ( n48 ) ) ;
aor22d1 U9 ( .A1 ( \actuator_duty_cycles[3][0] ) , .A2 ( n16 ) , 
    .B1 ( digital_data[24] ) , .B2 ( n4 ) , .Z ( n50 ) ) ;
aor22d1 U10 ( .A1 ( \actuator_duty_cycles[3][1] ) , .A2 ( n16 ) , 
    .B1 ( digital_data[25] ) , .B2 ( n4 ) , .Z ( n51 ) ) ;
aor22d1 U11 ( .A1 ( \actuator_duty_cycles[3][2] ) , .A2 ( n16 ) , 
    .B1 ( digital_data[26] ) , .B2 ( n4 ) , .Z ( n52 ) ) ;
aor22d1 U12 ( .A1 ( \actuator_duty_cycles[3][3] ) , .A2 ( n16 ) , 
    .B1 ( digital_data[27] ) , .B2 ( n4 ) , .Z ( n53 ) ) ;
aor22d1 U13 ( .A1 ( \actuator_duty_cycles[3][4] ) , .A2 ( n16 ) , 
    .B1 ( digital_data[28] ) , .B2 ( n4 ) , .Z ( n54 ) ) ;
aor22d1 U14 ( .A1 ( \actuator_duty_cycles[3][5] ) , .A2 ( n16 ) , 
    .B1 ( digital_data[29] ) , .B2 ( n4 ) , .Z ( n55 ) ) ;
aor22d1 U15 ( .A1 ( \actuator_duty_cycles[3][6] ) , .A2 ( n16 ) , 
    .B1 ( digital_data[30] ) , .B2 ( n4 ) , .Z ( n56 ) ) ;
aor22d1 U16 ( .A1 ( \actuator_duty_cycles[3][7] ) , .A2 ( n16 ) , 
    .B1 ( digital_data[31] ) , .B2 ( n4 ) , .Z ( n57 ) ) ;
oai222d1 U18 ( .A1 ( n6 ) , .A2 ( n95 ) , .B1 ( n8 ) , .B2 ( n103 ) , 
    .C1 ( n30 ) , .C2 ( n4 ) , .ZN ( n58 ) ) ;
oai222d1 U19 ( .A1 ( n6 ) , .A2 ( n94 ) , .B1 ( n8 ) , .B2 ( n102 ) , 
    .C1 ( n31 ) , .C2 ( n4 ) , .ZN ( n59 ) ) ;
oai222d1 U20 ( .A1 ( n6 ) , .A2 ( n93 ) , .B1 ( n8 ) , .B2 ( n101 ) , 
    .C1 ( n32 ) , .C2 ( n4 ) , .ZN ( n60 ) ) ;
oai222d1 U21 ( .A1 ( n6 ) , .A2 ( n92 ) , .B1 ( n8 ) , .B2 ( n100 ) , 
    .C1 ( n33 ) , .C2 ( n4 ) , .ZN ( n61 ) ) ;
oai222d1 U22 ( .A1 ( n6 ) , .A2 ( n91 ) , .B1 ( n8 ) , .B2 ( n99 ) , 
    .C1 ( n34 ) , .C2 ( n4 ) , .ZN ( n62 ) ) ;
oai222d1 U23 ( .A1 ( n6 ) , .A2 ( n90 ) , .B1 ( n8 ) , .B2 ( n98 ) , 
    .C1 ( n35 ) , .C2 ( n4 ) , .ZN ( n63 ) ) ;
oai222d1 U24 ( .A1 ( n6 ) , .A2 ( n89 ) , .B1 ( n8 ) , .B2 ( n97 ) , 
    .C1 ( n36 ) , .C2 ( n4 ) , .ZN ( n64 ) ) ;
oai222d1 U25 ( .A1 ( n6 ) , .A2 ( n88 ) , .B1 ( n8 ) , .B2 ( n96 ) , 
    .C1 ( n37 ) , .C2 ( n4 ) , .ZN ( n65 ) ) ;
oai222d1 U29 ( .A1 ( n103 ) , .A2 ( n25 ) , .B1 ( n95 ) , .B2 ( n26 ) , 
    .C1 ( n38 ) , .C2 ( n17 ) , .ZN ( n66 ) ) ;
oai222d1 U32 ( .A1 ( n102 ) , .A2 ( n25 ) , .B1 ( n94 ) , .B2 ( n26 ) , 
    .C1 ( n39 ) , .C2 ( n17 ) , .ZN ( n67 ) ) ;
oai222d1 U35 ( .A1 ( n101 ) , .A2 ( n25 ) , .B1 ( n93 ) , .B2 ( n26 ) , 
    .C1 ( n40 ) , .C2 ( n17 ) , .ZN ( n68 ) ) ;
oai222d1 U38 ( .A1 ( n100 ) , .A2 ( n25 ) , .B1 ( n92 ) , .B2 ( n26 ) , 
    .C1 ( n41 ) , .C2 ( n17 ) , .ZN ( n69 ) ) ;
oai222d1 U41 ( .A1 ( n99 ) , .A2 ( n25 ) , .B1 ( n91 ) , .B2 ( n26 ) , 
    .C1 ( n42 ) , .C2 ( n17 ) , .ZN ( n70 ) ) ;
oai222d1 U44 ( .A1 ( n98 ) , .A2 ( n25 ) , .B1 ( n90 ) , .B2 ( n26 ) , 
    .C1 ( n43 ) , .C2 ( n17 ) , .ZN ( n71 ) ) ;
oai222d1 U47 ( .A1 ( n97 ) , .A2 ( n25 ) , .B1 ( n89 ) , .B2 ( n26 ) , 
    .C1 ( n44 ) , .C2 ( n17 ) , .ZN ( n72 ) ) ;
oai222d1 U50 ( .A1 ( n96 ) , .A2 ( n25 ) , .B1 ( n88 ) , .B2 ( n26 ) , 
    .C1 ( n45 ) , .C2 ( n17 ) , .ZN ( n73 ) ) ;
aor22d1 U57 ( .A1 ( \actuator_duty_cycles[0][0] ) , .A2 ( n28 ) , 
    .B1 ( digital_data[0] ) , .B2 ( n17 ) , .Z ( n74 ) ) ;
aor22d1 U58 ( .A1 ( \actuator_duty_cycles[0][1] ) , .A2 ( n28 ) , 
    .B1 ( digital_data[1] ) , .B2 ( n17 ) , .Z ( n75 ) ) ;
aor22d1 U59 ( .A1 ( \actuator_duty_cycles[0][2] ) , .A2 ( n28 ) , 
    .B1 ( digital_data[2] ) , .B2 ( n17 ) , .Z ( n76 ) ) ;
aor22d1 U60 ( .A1 ( \actuator_duty_cycles[0][3] ) , .A2 ( n28 ) , 
    .B1 ( digital_data[3] ) , .B2 ( n17 ) , .Z ( n77 ) ) ;
aor22d1 U61 ( .A1 ( \actuator_duty_cycles[0][4] ) , .A2 ( n28 ) , 
    .B1 ( digital_data[4] ) , .B2 ( n17 ) , .Z ( n78 ) ) ;
aor22d1 U62 ( .A1 ( \actuator_duty_cycles[0][5] ) , .A2 ( n28 ) , 
    .B1 ( digital_data[5] ) , .B2 ( n17 ) , .Z ( n79 ) ) ;
aor22d1 U63 ( .A1 ( \actuator_duty_cycles[0][6] ) , .A2 ( n28 ) , 
    .B1 ( digital_data[6] ) , .B2 ( n17 ) , .Z ( n80 ) ) ;
aor22d1 U64 ( .A1 ( \actuator_duty_cycles[0][7] ) , .A2 ( n28 ) , 
    .B1 ( digital_data[7] ) , .B2 ( n17 ) , .Z ( n81 ) ) ;
actuator_pwm_gen_0 \PWM_GEN[0].pwm_inst ( .clk_pwm ( ZCTSNET_1 ) , 
    .rst_pwm ( HFSNET_4 ) ,
    .duty_cycle_in ( { \actuator_duty_cycles[0][7] , 
        \actuator_duty_cycles[0][6] , \actuator_duty_cycles[0][5] , 
        \actuator_duty_cycles[0][4] , \actuator_duty_cycles[0][3] , 
        \actuator_duty_cycles[0][2] , \actuator_duty_cycles[0][1] , 
        \actuator_duty_cycles[0][0] } ) ,
    .update_pulsed ( HFSNET_0 ) , .freeze_pwm ( freeze_sync[1] ) , 
    .active_pwm ( active_sync_0[1] ) , .pwm_out ( pwm_out[0] ) , 
    .HFSNET_0 ( HFSNET_5 ) ) ;
actuator_pwm_gen_3 \PWM_GEN[1].pwm_inst ( .clk_pwm ( ctosc_gls_0 ) , 
    .rst_pwm ( HFSNET_7 ) ,
    .duty_cycle_in ( { n18 , n19 , n20 , n21 , n22 , n23 , n24 , n27 } ) ,
    .update_pulsed ( update_pulsed ) , .freeze_pwm ( freeze_sync[1] ) , 
    .active_pwm ( active_sync_1[1] ) , .pwm_out ( pwm_out[1] ) ) ;
actuator_pwm_gen_2 \PWM_GEN[2].pwm_inst ( .clk_pwm ( ZCTSNET_1 ) , 
    .rst_pwm ( HFSNET_4 ) ,
    .duty_cycle_in ( { n29 , n47 , n49 , n82 , n83 , n84 , n85 , n86 } ) ,
    .update_pulsed ( HFSNET_0 ) , .freeze_pwm ( freeze_sync[1] ) , 
    .active_pwm ( active_sync_2[1] ) , .pwm_out ( pwm_out[2] ) , 
    .HFSNET_0 ( HFSNET_5 ) , .HFSNET_1 ( HFSNET_7 ) , 
    .ZCTSNET_0 ( ctosc_gls_0 ) ) ;
actuator_pwm_gen_1 \PWM_GEN[3].pwm_inst ( .clk_pwm ( ZCTSNET_1 ) , 
    .rst_pwm ( HFSNET_4 ) ,
    .duty_cycle_in ( { \actuator_duty_cycles[3][7] , 
        \actuator_duty_cycles[3][6] , \actuator_duty_cycles[3][5] , 
        \actuator_duty_cycles[3][4] , \actuator_duty_cycles[3][3] , 
        \actuator_duty_cycles[3][2] , \actuator_duty_cycles[3][1] , 
        \actuator_duty_cycles[3][0] } ) ,
    .update_pulsed ( update_pulsed ) , .freeze_pwm ( freeze_sync[1] ) , 
    .active_pwm ( active_sync_3[1] ) , .pwm_out ( pwm_out[3] ) , 
    .HFSNET_0 ( HFSNET_8 ) , .ZCTSNET_0 ( ctosc_gls_0 ) ) ;
dfcrq1 \actuator_duty_cycles_reg[0][7] ( .D ( n81 ) , .CP ( clk ) , 
    .CDN ( HFSNET_2 ) , .Q ( \actuator_duty_cycles[0][7] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[0][6] ( .D ( n80 ) , .CP ( clk ) , 
    .CDN ( HFSNET_2 ) , .Q ( \actuator_duty_cycles[0][6] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[0][5] ( .D ( n79 ) , .CP ( clk ) , 
    .CDN ( HFSNET_2 ) , .Q ( \actuator_duty_cycles[0][5] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[0][4] ( .D ( n78 ) , .CP ( clk ) , 
    .CDN ( HFSNET_2 ) , .Q ( \actuator_duty_cycles[0][4] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[0][3] ( .D ( n77 ) , .CP ( clk ) , 
    .CDN ( HFSNET_2 ) , .Q ( \actuator_duty_cycles[0][3] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[0][2] ( .D ( n76 ) , .CP ( clk ) , 
    .CDN ( HFSNET_2 ) , .Q ( \actuator_duty_cycles[0][2] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[0][1] ( .D ( n75 ) , .CP ( clk ) , 
    .CDN ( HFSNET_2 ) , .Q ( \actuator_duty_cycles[0][1] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[3][7] ( .D ( n57 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( \actuator_duty_cycles[3][7] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[3][6] ( .D ( n56 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( \actuator_duty_cycles[3][6] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[3][5] ( .D ( n55 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( \actuator_duty_cycles[3][5] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[3][4] ( .D ( n54 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( \actuator_duty_cycles[3][4] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[3][3] ( .D ( n53 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( \actuator_duty_cycles[3][3] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[3][2] ( .D ( n52 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( \actuator_duty_cycles[3][2] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[3][1] ( .D ( n51 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( \actuator_duty_cycles[3][1] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[0][0] ( .D ( n74 ) , .CP ( clk ) , 
    .CDN ( HFSNET_2 ) , .Q ( \actuator_duty_cycles[0][0] ) ) ;
dfcrq1 \actuator_duty_cycles_reg[3][0] ( .D ( n50 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_3 ) , .Q ( \actuator_duty_cycles[3][0] ) ) ;
dfcrq1 duty_update_toggle_reg ( .D ( n48 ) , .CP ( clk ) , .CDN ( rst_clk ) , 
    .Q ( duty_update_toggle ) ) ;
dfcrq1 bank_reg ( .D ( n46 ) , .CP ( clk ) , .CDN ( rst_clk ) , .Q ( bank ) ) ;
dfcrn1 \actuator_duty_cycles_reg[1][7] ( .D ( n73 ) , .CP ( clk ) , 
    .CDN ( HFSNET_2 ) , .QN ( n45 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[1][6] ( .D ( n72 ) , .CP ( clk ) , 
    .CDN ( HFSNET_2 ) , .QN ( n44 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[1][5] ( .D ( n71 ) , .CP ( clk ) , 
    .CDN ( HFSNET_2 ) , .QN ( n43 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[1][4] ( .D ( n70 ) , .CP ( clk ) , 
    .CDN ( HFSNET_2 ) , .QN ( n42 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[1][3] ( .D ( n69 ) , .CP ( clk ) , 
    .CDN ( HFSNET_2 ) , .QN ( n41 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[1][2] ( .D ( n68 ) , .CP ( clk ) , 
    .CDN ( HFSNET_2 ) , .QN ( n40 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[1][1] ( .D ( n67 ) , .CP ( clk ) , 
    .CDN ( HFSNET_2 ) , .QN ( n39 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[1][0] ( .D ( n66 ) , .CP ( clk ) , 
    .CDN ( HFSNET_2 ) , .QN ( n38 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[2][7] ( .D ( n65 ) , .CP ( clk ) , 
    .CDN ( HFSNET_2 ) , .QN ( n37 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[2][6] ( .D ( n64 ) , .CP ( clk ) , 
    .CDN ( HFSNET_2 ) , .QN ( n36 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[2][5] ( .D ( n63 ) , .CP ( clk ) , 
    .CDN ( HFSNET_2 ) , .QN ( n35 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[2][4] ( .D ( n62 ) , .CP ( clk ) , 
    .CDN ( HFSNET_2 ) , .QN ( n34 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[2][3] ( .D ( n61 ) , .CP ( clk ) , 
    .CDN ( HFSNET_2 ) , .QN ( n33 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[2][2] ( .D ( n60 ) , .CP ( clk ) , 
    .CDN ( HFSNET_2 ) , .QN ( n32 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[2][1] ( .D ( n59 ) , .CP ( clk ) , 
    .CDN ( HFSNET_2 ) , .QN ( n31 ) ) ;
dfcrn1 \actuator_duty_cycles_reg[2][0] ( .D ( n58 ) , .CP ( clk ) , 
    .CDN ( HFSNET_2 ) , .QN ( n30 ) ) ;
dfcrq1 \toggle_sync_reg[2] ( .D ( toggle_sync[1] ) , .CP ( ZCTSNET_1 ) , 
    .CDN ( HFSNET_4 ) , .Q ( toggle_sync[2] ) ) ;
dfcrq1 \toggle_sync_reg[1] ( .D ( toggle_sync[0] ) , .CP ( ZCTSNET_1 ) , 
    .CDN ( HFSNET_4 ) , .Q ( toggle_sync[1] ) ) ;
dfcrq1 \active_sync_1_reg[1] ( .D ( active_sync_1[0] ) , .CP ( ZCTSNET_1 ) , 
    .CDN ( HFSNET_4 ) , .Q ( active_sync_1[1] ) ) ;
dfcrq1 \active_sync_2_reg[1] ( .D ( active_sync_2[0] ) , .CP ( ZCTSNET_1 ) , 
    .CDN ( HFSNET_4 ) , .Q ( active_sync_2[1] ) ) ;
dfcrq1 \active_sync_3_reg[1] ( .D ( active_sync_3[0] ) , .CP ( ZCTSNET_1 ) , 
    .CDN ( HFSNET_4 ) , .Q ( active_sync_3[1] ) ) ;
dfcrq1 \active_sync_0_reg[1] ( .D ( active_sync_0[0] ) , .CP ( ZCTSNET_1 ) , 
    .CDN ( HFSNET_4 ) , .Q ( active_sync_0[1] ) ) ;
dfcrq1 \freeze_sync_reg[1] ( .D ( freeze_sync[0] ) , .CP ( ZCTSNET_1 ) , 
    .CDN ( HFSNET_4 ) , .Q ( freeze_sync[1] ) ) ;
dfcrq1 \toggle_sync_reg[0] ( .D ( duty_update_toggle ) , .CP ( ZCTSNET_1 ) , 
    .CDN ( HFSNET_4 ) , .Q ( toggle_sync[0] ) ) ;
dfcrq1 \freeze_sync_reg[0] ( .D ( freeze ) , .CP ( ZCTSNET_1 ) , 
    .CDN ( HFSNET_4 ) , .Q ( freeze_sync[0] ) ) ;
dfcrq1 \active_sync_1_reg[0] ( .D ( \actuator_active_mask[1] ) , 
    .CP ( ZCTSNET_1 ) , .CDN ( HFSNET_4 ) , .Q ( active_sync_1[0] ) ) ;
dfcrq1 \active_sync_2_reg[0] ( .D ( n15 ) , .CP ( ZCTSNET_1 ) , 
    .CDN ( HFSNET_4 ) , .Q ( active_sync_2[0] ) ) ;
dfcrq1 \active_sync_3_reg[0] ( .D ( n15 ) , .CP ( ZCTSNET_1 ) , 
    .CDN ( HFSNET_4 ) , .Q ( active_sync_3[0] ) ) ;
dfcrq1 \active_sync_0_reg[0] ( .D ( \actuator_active_mask[1] ) , 
    .CP ( ZCTSNET_1 ) , .CDN ( HFSNET_4 ) , .Q ( active_sync_0[0] ) ) ;
buffd1 HFSBUF_5362_11 ( .I ( HFSNET_8 ) , .Z ( HFSNET_4 ) ) ;
nd02d0 U6 ( .A1 ( n17 ) , .A2 ( mode ) , .ZN ( n25 ) ) ;
buffd3 HFSBUF_4315_12 ( .I ( HFSNET_8 ) , .Z ( HFSNET_5 ) ) ;
nd02d0 U17 ( .A1 ( n4 ) , .A2 ( mode ) , .ZN ( n6 ) ) ;
inv0d0 U26 ( .I ( n4 ) , .ZN ( n16 ) ) ;
inv0d1 U27 ( .I ( n28 ) , .ZN ( n17 ) ) ;
nd02d0 U28 ( .A1 ( n17 ) , .A2 ( n1 ) , .ZN ( n26 ) ) ;
nd12d0 U30 ( .A1 ( \actuator_active_mask[1] ) , .A2 ( n4 ) , .ZN ( n8 ) ) ;
buffd7 ZCTSBUF_4176_88 ( .I ( clk_pwm ) , .Z ( ZCTSNET_1 ) ) ;
nr02d1 ctmTdsLR_1_522 ( .A1 ( n1 ) , .A2 ( n3 ) , .ZN ( n4 ) ) ;
nd02d0 U36 ( .A1 ( n87 ) , .A2 ( \actuator_active_mask[1] ) , .ZN ( n28 ) ) ;
inv0d0 U37 ( .I ( n1 ) , .ZN ( n15 ) ) ;
buffd3 HFSBUF_7350_14 ( .I ( HFSNET_8 ) , .Z ( HFSNET_7 ) ) ;
inv0d1 HFSINV_7515_15 ( .I ( rst_pwm ) , .ZN ( HFSNET_8 ) ) ;
inv0d0 U43 ( .I ( n3 ) , .ZN ( n87 ) ) ;
inv0d0 U46 ( .I ( n42 ) , .ZN ( n21 ) ) ;
inv0d0 U48 ( .I ( n34 ) , .ZN ( n82 ) ) ;
buffd1 HFSBUF_142_0 ( .I ( update_pulsed ) , .Z ( HFSNET_0 ) ) ;
inv0d0 U52 ( .I ( n39 ) , .ZN ( n24 ) ) ;
inv0d0 U53 ( .I ( n40 ) , .ZN ( n23 ) ) ;
inv0d0 U54 ( .I ( n41 ) , .ZN ( n22 ) ) ;
inv0d0 U55 ( .I ( n43 ) , .ZN ( n20 ) ) ;
inv0d0 U56 ( .I ( n44 ) , .ZN ( n19 ) ) ;
inv0d0 U65 ( .I ( n45 ) , .ZN ( n18 ) ) ;
inv0d0 U66 ( .I ( n31 ) , .ZN ( n85 ) ) ;
inv0d0 U67 ( .I ( n32 ) , .ZN ( n84 ) ) ;
inv0d0 U68 ( .I ( n33 ) , .ZN ( n83 ) ) ;
inv0d0 U69 ( .I ( n35 ) , .ZN ( n49 ) ) ;
inv0d0 U70 ( .I ( n36 ) , .ZN ( n47 ) ) ;
inv0d0 U71 ( .I ( n37 ) , .ZN ( n29 ) ) ;
inv0d0 U72 ( .I ( n38 ) , .ZN ( n27 ) ) ;
inv0d0 U73 ( .I ( n30 ) , .ZN ( n86 ) ) ;
nr02d0 U75 ( .A1 ( bank ) , .A2 ( mode ) , .ZN ( n1 ) ) ;
nd02d0 U76 ( .A1 ( bank ) , .A2 ( HFSNET_1 ) , 
    .ZN ( \actuator_active_mask[1] ) ) ;
nd12d0 U77 ( .A1 ( freeze ) , .A2 ( data_valid ) , .ZN ( n3 ) ) ;
inv0d0 U78 ( .I ( digital_data[16] ) , .ZN ( n95 ) ) ;
inv0d0 U79 ( .I ( digital_data[17] ) , .ZN ( n94 ) ) ;
inv0d0 U80 ( .I ( digital_data[18] ) , .ZN ( n93 ) ) ;
inv0d0 U81 ( .I ( digital_data[19] ) , .ZN ( n92 ) ) ;
inv0d0 U82 ( .I ( digital_data[20] ) , .ZN ( n91 ) ) ;
inv0d0 U83 ( .I ( digital_data[21] ) , .ZN ( n90 ) ) ;
inv0d0 U84 ( .I ( digital_data[22] ) , .ZN ( n89 ) ) ;
inv0d0 U85 ( .I ( digital_data[23] ) , .ZN ( n88 ) ) ;
inv0d0 U86 ( .I ( digital_data[8] ) , .ZN ( n103 ) ) ;
inv0d0 U87 ( .I ( digital_data[9] ) , .ZN ( n102 ) ) ;
inv0d0 U88 ( .I ( digital_data[10] ) , .ZN ( n101 ) ) ;
inv0d0 U89 ( .I ( digital_data[11] ) , .ZN ( n100 ) ) ;
inv0d0 U90 ( .I ( digital_data[12] ) , .ZN ( n99 ) ) ;
inv0d0 U91 ( .I ( digital_data[13] ) , .ZN ( n98 ) ) ;
inv0d0 U92 ( .I ( digital_data[14] ) , .ZN ( n97 ) ) ;
inv0d0 U93 ( .I ( digital_data[15] ) , .ZN ( n96 ) ) ;
endmodule


module addr_counter_WIDTH3_MAX_COUNT7_1 ( clk , rst , mode_en , tick_en , 
    sensor_sel , HFSNET_0 , HFSNET_1 ) ;
input  clk ;
input  rst ;
input  mode_en ;
input  tick_en ;
output [7:0] sensor_sel ;
input  HFSNET_0 ;
input  HFSNET_1 ;

wire [2:0] cnt ;

oan211d1 ctmTdsLR_1_526 ( .C1 ( tick_en ) , .C2 ( tmp_net28 ) , 
    .B ( tmp_net29 ) , .A ( mode_en ) , .ZN ( n29 ) ) ;
inv0d0 ctmTdsLR_2_527 ( .I ( cnt[0] ) , .ZN ( tmp_net28 ) ) ;
nd02d0 ctmTdsLR_3_528 ( .A1 ( tick_en ) , .A2 ( tmp_net28 ) , 
    .ZN ( tmp_net29 ) ) ;
nd03d1 ctmTdsLR_1_51 ( .A1 ( n45 ) , .A2 ( n27 ) , 
    .A3 ( \sll_260/ML_int[2][0] ) , .ZN ( tmp_net12 ) ) ;
oaim21d1 ctmTdsLR_2_52 ( .B1 ( n46 ) , .B2 ( sensor_sel[0] ) , 
    .A ( tmp_net12 ) , .ZN ( n39 ) ) ;
nd03d1 ctmTdsLR_1_53 ( .A1 ( n45 ) , .A2 ( \sll_260/ML_int[2][1] ) , 
    .A3 ( n27 ) , .ZN ( tmp_net13 ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( n32 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( n33 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( n34 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( n35 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( n36 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( n37 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( n38 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( n39 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[0] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n31 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[2] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n30 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n29 ) , .CP ( clk ) , .CDN ( HFSNET_1 ) , 
    .Q ( cnt[0] ) ) ;
aoim22d1 ctmTdsLR_1_32 ( .A1 ( n43 ) , .A2 ( cnt[2] ) , .B1 ( n43 ) , 
    .B2 ( cnt[2] ) , .Z ( n44 ) ) ;
nr02d0 U4 ( .A1 ( mode_en ) , .A2 ( n45 ) , .ZN ( n46 ) ) ;
an02d0 U5 ( .A1 ( tick_en ) , .A2 ( HFSNET_0 ) , .Z ( n45 ) ) ;
aoim22d1 ctmTdsLR_1_33 ( .A1 ( n41 ) , .A2 ( cnt[1] ) , .B1 ( n41 ) , 
    .B2 ( cnt[1] ) , .Z ( n42 ) ) ;
nr02d0 U7 ( .A1 ( cnt[0] ) , .A2 ( cnt[1] ) , .ZN ( \sll_260/ML_int[2][0] ) ) ;
nr02d0 U8 ( .A1 ( n26 ) , .A2 ( cnt[1] ) , .ZN ( \sll_260/ML_int[2][1] ) ) ;
nr02d0 U24 ( .A1 ( mode_en ) , .A2 ( n44 ) , .ZN ( n31 ) ) ;
nd03d0 U25 ( .A1 ( tick_en ) , .A2 ( cnt[0] ) , .A3 ( cnt[1] ) , .ZN ( n43 ) ) ;
nr02d0 U26 ( .A1 ( mode_en ) , .A2 ( n42 ) , .ZN ( n30 ) ) ;
nd02d0 U27 ( .A1 ( tick_en ) , .A2 ( cnt[0] ) , .ZN ( n41 ) ) ;
inv0d0 U29 ( .I ( cnt[2] ) , .ZN ( n27 ) ) ;
inv0d0 U30 ( .I ( cnt[0] ) , .ZN ( n26 ) ) ;
an02d0 U31 ( .A1 ( cnt[1] ) , .A2 ( cnt[0] ) , .Z ( n23 ) ) ;
an02d0 U32 ( .A1 ( cnt[1] ) , .A2 ( n26 ) , .Z ( n24 ) ) ;
oaim21d1 ctmTdsLR_2_54 ( .B1 ( n46 ) , .B2 ( sensor_sel[1] ) , 
    .A ( tmp_net13 ) , .ZN ( n38 ) ) ;
nd03d1 ctmTdsLR_1_55 ( .A1 ( n45 ) , .A2 ( n24 ) , .A3 ( n27 ) , 
    .ZN ( tmp_net14 ) ) ;
oaim21d1 ctmTdsLR_2_56 ( .B1 ( n46 ) , .B2 ( sensor_sel[2] ) , 
    .A ( tmp_net14 ) , .ZN ( n37 ) ) ;
nd03d1 ctmTdsLR_1_57 ( .A1 ( n45 ) , .A2 ( n27 ) , .A3 ( n23 ) , 
    .ZN ( tmp_net15 ) ) ;
oaim21d1 ctmTdsLR_2_58 ( .B1 ( n46 ) , .B2 ( sensor_sel[3] ) , 
    .A ( tmp_net15 ) , .ZN ( n36 ) ) ;
nd03d1 ctmTdsLR_1_59 ( .A1 ( n45 ) , .A2 ( \sll_260/ML_int[2][0] ) , 
    .A3 ( cnt[2] ) , .ZN ( tmp_net16 ) ) ;
oaim21d1 ctmTdsLR_2_60 ( .B1 ( n46 ) , .B2 ( sensor_sel[4] ) , 
    .A ( tmp_net16 ) , .ZN ( n35 ) ) ;
nd03d1 ctmTdsLR_1_61 ( .A1 ( n45 ) , .A2 ( \sll_260/ML_int[2][1] ) , 
    .A3 ( cnt[2] ) , .ZN ( tmp_net17 ) ) ;
oaim21d1 ctmTdsLR_2_62 ( .B1 ( n46 ) , .B2 ( sensor_sel[5] ) , 
    .A ( tmp_net17 ) , .ZN ( n34 ) ) ;
nd03d1 ctmTdsLR_1_63 ( .A1 ( n45 ) , .A2 ( n24 ) , .A3 ( cnt[2] ) , 
    .ZN ( tmp_net18 ) ) ;
oaim21d1 ctmTdsLR_2_64 ( .B1 ( n46 ) , .B2 ( sensor_sel[6] ) , 
    .A ( tmp_net18 ) , .ZN ( n33 ) ) ;
nd03d1 ctmTdsLR_1_65 ( .A1 ( n45 ) , .A2 ( n23 ) , .A3 ( cnt[2] ) , 
    .ZN ( tmp_net19 ) ) ;
oaim21d1 ctmTdsLR_2_66 ( .B1 ( n46 ) , .B2 ( sensor_sel[7] ) , 
    .A ( tmp_net19 ) , .ZN ( n32 ) ) ;
endmodule


module addr_counter_WIDTH3_MAX_COUNT7_0 ( clk , rst , mode_en , tick_en , 
    sensor_sel , HFSNET_0 , HFSNET_1 , ZCTSNET_0 ) ;
input  clk ;
input  rst ;
input  mode_en ;
input  tick_en ;
output [7:0] sensor_sel ;
input  HFSNET_0 ;
input  HFSNET_1 ;
input  ZCTSNET_0 ;

wire [2:0] cnt ;

oan211d1 ctmTdsLR_1_523 ( .C1 ( tick_en ) , .C2 ( tmp_net26 ) , 
    .B ( tmp_net27 ) , .A ( mode_en ) , .ZN ( n22 ) ) ;
inv0d0 ctmTdsLR_2_524 ( .I ( cnt[0] ) , .ZN ( tmp_net26 ) ) ;
nd02d0 ctmTdsLR_3_525 ( .A1 ( tick_en ) , .A2 ( tmp_net26 ) , 
    .ZN ( tmp_net27 ) ) ;
nd03d1 ctmTdsLR_1_35 ( .A1 ( n6 ) , .A2 ( n27 ) , 
    .A3 ( \sll_260/ML_int[2][0] ) , .ZN ( tmp_net4 ) ) ;
oaim21d1 ctmTdsLR_2_36 ( .B1 ( n5 ) , .B2 ( sensor_sel[0] ) , 
    .A ( tmp_net4 ) , .ZN ( n12 ) ) ;
nd03d1 ctmTdsLR_1_37 ( .A1 ( n6 ) , .A2 ( n27 ) , 
    .A3 ( \sll_260/ML_int[2][1] ) , .ZN ( tmp_net5 ) ) ;
dfcrq1 \sensor_sel_reg[7] ( .D ( n19 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[7] ) ) ;
dfcrq1 \sensor_sel_reg[6] ( .D ( n18 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_1 ) , .Q ( sensor_sel[6] ) ) ;
dfcrq1 \sensor_sel_reg[5] ( .D ( n17 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[5] ) ) ;
dfcrq1 \sensor_sel_reg[4] ( .D ( n16 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_1 ) , .Q ( sensor_sel[4] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( n15 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( n14 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_1 ) , .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( n13 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( n12 ) , .CP ( ZCTSNET_0 ) , 
    .CDN ( HFSNET_1 ) , .Q ( sensor_sel[0] ) ) ;
dfcrq1 \cnt_reg[2] ( .D ( n20 ) , .CP ( ZCTSNET_0 ) , .CDN ( HFSNET_1 ) , 
    .Q ( cnt[2] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n21 ) , .CP ( ZCTSNET_0 ) , .CDN ( HFSNET_1 ) , 
    .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n22 ) , .CP ( ZCTSNET_0 ) , .CDN ( HFSNET_1 ) , 
    .Q ( cnt[0] ) ) ;
aoim22d1 ctmTdsLR_1_29 ( .A1 ( n8 ) , .A2 ( cnt[2] ) , .B1 ( n8 ) , 
    .B2 ( cnt[2] ) , .Z ( n7 ) ) ;
nr02d0 U4 ( .A1 ( mode_en ) , .A2 ( n6 ) , .ZN ( n5 ) ) ;
an02d0 U5 ( .A1 ( tick_en ) , .A2 ( HFSNET_0 ) , .Z ( n6 ) ) ;
aoim22d1 ctmTdsLR_1_30 ( .A1 ( n10 ) , .A2 ( cnt[1] ) , .B1 ( n10 ) , 
    .B2 ( cnt[1] ) , .Z ( n9 ) ) ;
nr02d0 U7 ( .A1 ( cnt[0] ) , .A2 ( cnt[1] ) , .ZN ( \sll_260/ML_int[2][0] ) ) ;
nr02d0 U8 ( .A1 ( n26 ) , .A2 ( cnt[1] ) , .ZN ( \sll_260/ML_int[2][1] ) ) ;
nr02d0 U24 ( .A1 ( mode_en ) , .A2 ( n7 ) , .ZN ( n20 ) ) ;
nd03d0 U25 ( .A1 ( tick_en ) , .A2 ( cnt[0] ) , .A3 ( cnt[1] ) , .ZN ( n8 ) ) ;
nr02d0 U26 ( .A1 ( mode_en ) , .A2 ( n9 ) , .ZN ( n21 ) ) ;
nd02d0 U27 ( .A1 ( tick_en ) , .A2 ( cnt[0] ) , .ZN ( n10 ) ) ;
inv0d0 U29 ( .I ( cnt[2] ) , .ZN ( n27 ) ) ;
inv0d0 U30 ( .I ( cnt[0] ) , .ZN ( n26 ) ) ;
an02d0 U31 ( .A1 ( cnt[1] ) , .A2 ( cnt[0] ) , .Z ( n23 ) ) ;
an02d0 U32 ( .A1 ( cnt[1] ) , .A2 ( n26 ) , .Z ( n24 ) ) ;
oaim21d1 ctmTdsLR_2_38 ( .B1 ( n5 ) , .B2 ( sensor_sel[1] ) , 
    .A ( tmp_net5 ) , .ZN ( n13 ) ) ;
nd03d1 ctmTdsLR_1_39 ( .A1 ( n6 ) , .A2 ( n24 ) , .A3 ( n27 ) , 
    .ZN ( tmp_net6 ) ) ;
oaim21d1 ctmTdsLR_2_40 ( .B1 ( n5 ) , .B2 ( sensor_sel[2] ) , 
    .A ( tmp_net6 ) , .ZN ( n14 ) ) ;
nd03d1 ctmTdsLR_1_41 ( .A1 ( n6 ) , .A2 ( n27 ) , .A3 ( n23 ) , 
    .ZN ( tmp_net7 ) ) ;
oaim21d1 ctmTdsLR_2_42 ( .B1 ( n5 ) , .B2 ( sensor_sel[3] ) , 
    .A ( tmp_net7 ) , .ZN ( n15 ) ) ;
nd03d1 ctmTdsLR_1_43 ( .A1 ( n6 ) , .A2 ( \sll_260/ML_int[2][0] ) , 
    .A3 ( cnt[2] ) , .ZN ( tmp_net8 ) ) ;
oaim21d1 ctmTdsLR_2_44 ( .B1 ( n5 ) , .B2 ( sensor_sel[4] ) , 
    .A ( tmp_net8 ) , .ZN ( n16 ) ) ;
nd03d1 ctmTdsLR_1_45 ( .A1 ( n6 ) , .A2 ( \sll_260/ML_int[2][1] ) , 
    .A3 ( cnt[2] ) , .ZN ( tmp_net9 ) ) ;
oaim21d1 ctmTdsLR_2_46 ( .B1 ( n5 ) , .B2 ( sensor_sel[5] ) , 
    .A ( tmp_net9 ) , .ZN ( n17 ) ) ;
nd03d1 ctmTdsLR_1_47 ( .A1 ( n6 ) , .A2 ( n24 ) , .A3 ( cnt[2] ) , 
    .ZN ( tmp_net10 ) ) ;
oaim21d1 ctmTdsLR_2_48 ( .B1 ( n5 ) , .B2 ( sensor_sel[6] ) , 
    .A ( tmp_net10 ) , .ZN ( n18 ) ) ;
nd03d1 ctmTdsLR_1_49 ( .A1 ( n6 ) , .A2 ( n23 ) , .A3 ( cnt[2] ) , 
    .ZN ( tmp_net11 ) ) ;
oaim21d1 ctmTdsLR_2_50 ( .B1 ( n5 ) , .B2 ( sensor_sel[7] ) , 
    .A ( tmp_net11 ) , .ZN ( n19 ) ) ;
endmodule


module addr_counter_WIDTH2_MAX_COUNT3_1 ( clk , rst , mode_en , tick_en , 
    sensor_sel , HFSNET_0 ) ;
input  clk ;
input  rst ;
input  mode_en ;
input  tick_en ;
output [3:0] sensor_sel ;
input  HFSNET_0 ;

wire [1:0] cnt ;

oai31d1 U15 ( .B1 ( n32 ) , .B2 ( cnt[1] ) , .B3 ( cnt[0] ) , .A ( n31 ) , 
    .ZN ( n24 ) ) ;
aor21d1 U16 ( .B1 ( n30 ) , .B2 ( sensor_sel[1] ) , .A ( n29 ) , .Z ( n23 ) ) ;
oai31d1 U17 ( .B1 ( n32 ) , .B2 ( n4 ) , .B3 ( cnt[0] ) , .A ( n28 ) , 
    .ZN ( n22 ) ) ;
oai31d1 U18 ( .B1 ( n4 ) , .B2 ( n32 ) , .B3 ( n3 ) , .A ( n27 ) , 
    .ZN ( n21 ) ) ;
aor31d1 U19 ( .B1 ( n26 ) , .B2 ( mode_en ) , .B3 ( cnt[1] ) , .A ( n29 ) , 
    .Z ( n20 ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( n23 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( n21 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( n22 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( n24 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[0] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n20 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n6 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[0] ) ) ;
aoim22d1 ctmTdsLR_1_28 ( .A1 ( n3 ) , .A2 ( tick_en ) , .B1 ( n3 ) , 
    .B2 ( tick_en ) , .Z ( n25 ) ) ;
nr02d0 U5 ( .A1 ( HFSNET_0 ) , .A2 ( tick_en ) , .ZN ( n30 ) ) ;
nd02d0 U6 ( .A1 ( tick_en ) , .A2 ( mode_en ) , .ZN ( n32 ) ) ;
nr02d0 U7 ( .A1 ( HFSNET_0 ) , .A2 ( n25 ) , .ZN ( n6 ) ) ;
nd02d0 U9 ( .A1 ( sensor_sel[0] ) , .A2 ( n30 ) , .ZN ( n31 ) ) ;
nd02d1 U10 ( .A1 ( sensor_sel[2] ) , .A2 ( n30 ) , .ZN ( n28 ) ) ;
nd02d1 U11 ( .A1 ( sensor_sel[3] ) , .A2 ( n30 ) , .ZN ( n27 ) ) ;
nd02d0 U12 ( .A1 ( cnt[0] ) , .A2 ( tick_en ) , .ZN ( n26 ) ) ;
nr03d0 U13 ( .A1 ( HFSNET_0 ) , .A2 ( cnt[1] ) , .A3 ( n26 ) , .ZN ( n29 ) ) ;
inv0d0 U14 ( .I ( cnt[0] ) , .ZN ( n3 ) ) ;
inv0d0 U21 ( .I ( cnt[1] ) , .ZN ( n4 ) ) ;
endmodule


module addr_counter_WIDTH2_MAX_COUNT3_2 ( clk , rst , mode_en , tick_en , 
    sensor_sel , HFSNET_0 ) ;
input  clk ;
input  rst ;
input  mode_en ;
input  tick_en ;
output [3:0] sensor_sel ;
input  HFSNET_0 ;

wire [1:0] cnt ;

oai31d1 U15 ( .B1 ( n32 ) , .B2 ( cnt[1] ) , .B3 ( cnt[0] ) , .A ( n31 ) , 
    .ZN ( n24 ) ) ;
aor21d1 U16 ( .B1 ( n30 ) , .B2 ( sensor_sel[1] ) , .A ( n29 ) , .Z ( n23 ) ) ;
oai31d1 U17 ( .B1 ( n32 ) , .B2 ( n4 ) , .B3 ( cnt[0] ) , .A ( n28 ) , 
    .ZN ( n22 ) ) ;
oai31d1 U18 ( .B1 ( n4 ) , .B2 ( n32 ) , .B3 ( n3 ) , .A ( n27 ) , 
    .ZN ( n21 ) ) ;
aor31d1 U19 ( .B1 ( mode_en ) , .B2 ( n26 ) , .B3 ( cnt[1] ) , .A ( n29 ) , 
    .Z ( n20 ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( n23 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( n21 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( n22 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( n24 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[0] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n20 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n6 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[0] ) ) ;
aoim22d1 ctmTdsLR_1_27 ( .A1 ( n3 ) , .A2 ( tick_en ) , .B1 ( n3 ) , 
    .B2 ( tick_en ) , .Z ( n25 ) ) ;
nr02d0 U5 ( .A1 ( HFSNET_0 ) , .A2 ( tick_en ) , .ZN ( n30 ) ) ;
nd02d0 U6 ( .A1 ( tick_en ) , .A2 ( mode_en ) , .ZN ( n32 ) ) ;
nr02d0 U7 ( .A1 ( HFSNET_0 ) , .A2 ( n25 ) , .ZN ( n6 ) ) ;
nd02d0 U9 ( .A1 ( sensor_sel[0] ) , .A2 ( n30 ) , .ZN ( n31 ) ) ;
nd02d0 U10 ( .A1 ( sensor_sel[2] ) , .A2 ( n30 ) , .ZN ( n28 ) ) ;
nd02d0 U11 ( .A1 ( sensor_sel[3] ) , .A2 ( n30 ) , .ZN ( n27 ) ) ;
nd02d0 U12 ( .A1 ( cnt[0] ) , .A2 ( tick_en ) , .ZN ( n26 ) ) ;
nr03d0 U13 ( .A1 ( HFSNET_0 ) , .A2 ( cnt[1] ) , .A3 ( n26 ) , .ZN ( n29 ) ) ;
inv0d0 U14 ( .I ( cnt[0] ) , .ZN ( n3 ) ) ;
inv0d0 U21 ( .I ( cnt[1] ) , .ZN ( n4 ) ) ;
endmodule


module addr_counter_WIDTH2_MAX_COUNT3_3 ( clk , rst , mode_en , tick_en , 
    sensor_sel , HFSNET_0 ) ;
input  clk ;
input  rst ;
input  mode_en ;
input  tick_en ;
output [3:0] sensor_sel ;
input  HFSNET_0 ;

wire [1:0] cnt ;

oai31d1 U15 ( .B1 ( n34 ) , .B2 ( cnt[1] ) , .B3 ( cnt[0] ) , .A ( n33 ) , 
    .ZN ( n26 ) ) ;
aor21d1 U16 ( .B1 ( n32 ) , .B2 ( sensor_sel[1] ) , .A ( n31 ) , .Z ( n25 ) ) ;
oai31d1 U17 ( .B1 ( n34 ) , .B2 ( n5 ) , .B3 ( cnt[0] ) , .A ( n30 ) , 
    .ZN ( n24 ) ) ;
oai31d1 U18 ( .B1 ( n5 ) , .B2 ( n34 ) , .B3 ( n4 ) , .A ( n29 ) , 
    .ZN ( n23 ) ) ;
aor31d1 U19 ( .B1 ( n28 ) , .B2 ( mode_en ) , .B3 ( cnt[1] ) , .A ( n31 ) , 
    .Z ( n22 ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( n25 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( n23 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( n24 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( n26 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[0] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n22 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n21 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[0] ) ) ;
aoim22d1 ctmTdsLR_1_26 ( .A1 ( n4 ) , .A2 ( tick_en ) , .B1 ( n4 ) , 
    .B2 ( tick_en ) , .Z ( n27 ) ) ;
nr02d0 U6 ( .A1 ( HFSNET_0 ) , .A2 ( tick_en ) , .ZN ( n32 ) ) ;
nd02d0 U7 ( .A1 ( tick_en ) , .A2 ( mode_en ) , .ZN ( n34 ) ) ;
nr02d0 U8 ( .A1 ( HFSNET_0 ) , .A2 ( n27 ) , .ZN ( n21 ) ) ;
nd02d0 U10 ( .A1 ( sensor_sel[0] ) , .A2 ( n32 ) , .ZN ( n33 ) ) ;
nd02d1 U11 ( .A1 ( sensor_sel[2] ) , .A2 ( n32 ) , .ZN ( n30 ) ) ;
nd02d1 U12 ( .A1 ( sensor_sel[3] ) , .A2 ( n32 ) , .ZN ( n29 ) ) ;
nd02d0 U13 ( .A1 ( cnt[0] ) , .A2 ( tick_en ) , .ZN ( n28 ) ) ;
nr03d0 U14 ( .A1 ( HFSNET_0 ) , .A2 ( cnt[1] ) , .A3 ( n28 ) , .ZN ( n31 ) ) ;
inv0d0 U21 ( .I ( cnt[0] ) , .ZN ( n4 ) ) ;
inv0d0 U22 ( .I ( cnt[1] ) , .ZN ( n5 ) ) ;
endmodule


module addr_counter_WIDTH2_MAX_COUNT3_0 ( clk , rst , mode_en , tick_en , 
    sensor_sel , HFSNET_0 ) ;
input  clk ;
input  rst ;
input  mode_en ;
input  tick_en ;
output [3:0] sensor_sel ;
input  HFSNET_0 ;

wire [1:0] cnt ;

oai31d1 U15 ( .B1 ( n7 ) , .B2 ( cnt[1] ) , .B3 ( cnt[0] ) , .A ( n8 ) , 
    .ZN ( n15 ) ) ;
aor21d1 U16 ( .B1 ( n9 ) , .B2 ( sensor_sel[1] ) , .A ( n10 ) , .Z ( n16 ) ) ;
oai31d1 U17 ( .B1 ( n7 ) , .B2 ( n5 ) , .B3 ( cnt[0] ) , .A ( n11 ) , 
    .ZN ( n17 ) ) ;
oai31d1 U18 ( .B1 ( n5 ) , .B2 ( n7 ) , .B3 ( n4 ) , .A ( n12 ) , 
    .ZN ( n18 ) ) ;
aor31d1 U19 ( .B1 ( n13 ) , .B2 ( mode_en ) , .B3 ( cnt[1] ) , .A ( n10 ) , 
    .Z ( n19 ) ) ;
dfcrq1 \sensor_sel_reg[1] ( .D ( n16 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[1] ) ) ;
dfcrq1 \sensor_sel_reg[3] ( .D ( n18 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[3] ) ) ;
dfcrq1 \sensor_sel_reg[2] ( .D ( n17 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[2] ) ) ;
dfcrq1 \sensor_sel_reg[0] ( .D ( n15 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( sensor_sel[0] ) ) ;
dfcrq1 \cnt_reg[1] ( .D ( n19 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[1] ) ) ;
dfcrq1 \cnt_reg[0] ( .D ( n20 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( cnt[0] ) ) ;
aoim22d1 ctmTdsLR_1_25 ( .A1 ( n4 ) , .A2 ( tick_en ) , .B1 ( n4 ) , 
    .B2 ( tick_en ) , .Z ( n14 ) ) ;
nr02d0 U6 ( .A1 ( HFSNET_0 ) , .A2 ( tick_en ) , .ZN ( n9 ) ) ;
nd02d0 U7 ( .A1 ( tick_en ) , .A2 ( mode_en ) , .ZN ( n7 ) ) ;
nr02d0 U8 ( .A1 ( HFSNET_0 ) , .A2 ( n14 ) , .ZN ( n20 ) ) ;
nd02d0 U10 ( .A1 ( sensor_sel[0] ) , .A2 ( n9 ) , .ZN ( n8 ) ) ;
nd02d1 U11 ( .A1 ( sensor_sel[2] ) , .A2 ( n9 ) , .ZN ( n11 ) ) ;
nd02d1 U12 ( .A1 ( sensor_sel[3] ) , .A2 ( n9 ) , .ZN ( n12 ) ) ;
nd02d0 U13 ( .A1 ( cnt[0] ) , .A2 ( tick_en ) , .ZN ( n13 ) ) ;
nr03d0 U14 ( .A1 ( HFSNET_0 ) , .A2 ( cnt[1] ) , .A3 ( n13 ) , .ZN ( n10 ) ) ;
inv0d0 U21 ( .I ( cnt[0] ) , .ZN ( n4 ) ) ;
inv0d0 U22 ( .I ( cnt[1] ) , .ZN ( n5 ) ) ;
endmodule


module reconfigurable_sensor_system_16 ( clk , rst , mode , lane_tick_en , 
    sensor_sel , HFSNET_3 , HFSNET_4 , ZCTSNET_0 ) ;
input  clk ;
input  rst ;
input  mode ;
input  [3:0] lane_tick_en ;
output [15:0] sensor_sel ;
input  HFSNET_3 ;
input  HFSNET_4 ;
input  ZCTSNET_0 ;

aor22d1 U2 ( .A1 ( \G1[0].sel_local[3] ) , .A2 ( mode ) , 
    .B1 ( \G0[2].sel_local[1] ) , .B2 ( HFSNET_1 ) , .Z ( sensor_sel[9] ) ) ;
aor22d1 U3 ( .A1 ( \G1[0].sel_local[1] ) , .A2 ( mode ) , 
    .B1 ( \G0[2].sel_local[0] ) , .B2 ( HFSNET_1 ) , .Z ( sensor_sel[8] ) ) ;
aor22d1 U4 ( .A1 ( \G1[1].sel_local[6] ) , .A2 ( mode ) , 
    .B1 ( \G0[1].sel_local[3] ) , .B2 ( HFSNET_1 ) , .Z ( sensor_sel[7] ) ) ;
aor22d1 U5 ( .A1 ( \G1[1].sel_local[4] ) , .A2 ( mode ) , 
    .B1 ( \G0[1].sel_local[2] ) , .B2 ( HFSNET_1 ) , .Z ( sensor_sel[6] ) ) ;
aor22d1 U6 ( .A1 ( \G1[1].sel_local[2] ) , .A2 ( mode ) , 
    .B1 ( \G0[1].sel_local[1] ) , .B2 ( HFSNET_1 ) , .Z ( sensor_sel[5] ) ) ;
aor22d1 U7 ( .A1 ( \G1[1].sel_local[0] ) , .A2 ( mode ) , 
    .B1 ( \G0[1].sel_local[0] ) , .B2 ( HFSNET_1 ) , .Z ( sensor_sel[4] ) ) ;
aor22d1 U8 ( .A1 ( \G1[0].sel_local[6] ) , .A2 ( mode ) , 
    .B1 ( \G0[0].sel_local[3] ) , .B2 ( HFSNET_1 ) , .Z ( sensor_sel[3] ) ) ;
aor22d1 U9 ( .A1 ( \G1[0].sel_local[4] ) , .A2 ( mode ) , 
    .B1 ( \G0[0].sel_local[2] ) , .B2 ( HFSNET_1 ) , .Z ( sensor_sel[2] ) ) ;
aor22d1 U10 ( .A1 ( \G1[0].sel_local[2] ) , .A2 ( mode ) , 
    .B1 ( \G0[0].sel_local[1] ) , .B2 ( HFSNET_1 ) , .Z ( sensor_sel[1] ) ) ;
aor22d1 U11 ( .A1 ( \G1[1].sel_local[7] ) , .A2 ( mode ) , 
    .B1 ( \G0[3].sel_local[3] ) , .B2 ( HFSNET_1 ) , .Z ( sensor_sel[15] ) ) ;
aor22d1 U12 ( .A1 ( \G1[1].sel_local[5] ) , .A2 ( mode ) , 
    .B1 ( \G0[3].sel_local[2] ) , .B2 ( HFSNET_1 ) , .Z ( sensor_sel[14] ) ) ;
aor22d1 U13 ( .A1 ( \G1[1].sel_local[3] ) , .A2 ( mode ) , 
    .B1 ( \G0[3].sel_local[1] ) , .B2 ( HFSNET_1 ) , .Z ( sensor_sel[13] ) ) ;
aor22d1 U14 ( .A1 ( \G1[1].sel_local[1] ) , .A2 ( mode ) , 
    .B1 ( \G0[3].sel_local[0] ) , .B2 ( HFSNET_1 ) , .Z ( sensor_sel[12] ) ) ;
aor22d1 U15 ( .A1 ( \G1[0].sel_local[7] ) , .A2 ( mode ) , 
    .B1 ( \G0[2].sel_local[3] ) , .B2 ( HFSNET_1 ) , .Z ( sensor_sel[11] ) ) ;
aor22d1 U16 ( .A1 ( \G1[0].sel_local[5] ) , .A2 ( mode ) , 
    .B1 ( \G0[2].sel_local[2] ) , .B2 ( HFSNET_1 ) , .Z ( sensor_sel[10] ) ) ;
aor22d1 U17 ( .A1 ( \G1[0].sel_local[0] ) , .A2 ( mode ) , 
    .B1 ( \G0[0].sel_local[0] ) , .B2 ( HFSNET_1 ) , .Z ( sensor_sel[0] ) ) ;
addr_counter_WIDTH2_MAX_COUNT3_0 \G0[0].U0 ( .clk ( ZCTSNET_0 ) , 
    .rst ( HFSNET_4 ) , .mode_en ( HFSNET_1 ) , .tick_en ( lane_tick_en[0] ) ,
    .sensor_sel ( { \G0[0].sel_local[3] , \G0[0].sel_local[2] , 
        \G0[0].sel_local[1] , \G0[0].sel_local[0] } ) ,
    .HFSNET_0 ( mode ) ) ;
addr_counter_WIDTH2_MAX_COUNT3_3 \G0[1].U0 ( .clk ( clk ) , .rst ( rst ) , 
    .mode_en ( HFSNET_1 ) , .tick_en ( lane_tick_en[1] ) ,
    .sensor_sel ( { \G0[1].sel_local[3] , \G0[1].sel_local[2] , 
        \G0[1].sel_local[1] , \G0[1].sel_local[0] } ) ,
    .HFSNET_0 ( mode ) ) ;
addr_counter_WIDTH2_MAX_COUNT3_2 \G0[2].U0 ( .clk ( clk ) , .rst ( rst ) , 
    .mode_en ( HFSNET_1 ) , .tick_en ( lane_tick_en[2] ) ,
    .sensor_sel ( { \G0[2].sel_local[3] , \G0[2].sel_local[2] , 
        \G0[2].sel_local[1] , \G0[2].sel_local[0] } ) ,
    .HFSNET_0 ( mode ) ) ;
addr_counter_WIDTH2_MAX_COUNT3_1 \G0[3].U0 ( .clk ( clk ) , .rst ( rst ) , 
    .mode_en ( HFSNET_1 ) , .tick_en ( lane_tick_en[3] ) ,
    .sensor_sel ( { \G0[3].sel_local[3] , \G0[3].sel_local[2] , 
        \G0[3].sel_local[1] , \G0[3].sel_local[0] } ) ,
    .HFSNET_0 ( mode ) ) ;
addr_counter_WIDTH3_MAX_COUNT7_0 \G1[0].U1 ( .clk ( clk ) , .rst ( rst ) , 
    .mode_en ( HFSNET_1 ) , .tick_en ( lane_tick_en[0] ) ,
    .sensor_sel ( { \G1[0].sel_local[7] , \G1[0].sel_local[6] , 
        \G1[0].sel_local[5] , \G1[0].sel_local[4] , \G1[0].sel_local[3] , 
        \G1[0].sel_local[2] , \G1[0].sel_local[1] , \G1[0].sel_local[0] } ) ,
    .HFSNET_0 ( mode ) , .HFSNET_1 ( HFSNET_4 ) , .ZCTSNET_0 ( ZCTSNET_0 ) ) ;
addr_counter_WIDTH3_MAX_COUNT7_1 \G1[1].U1 ( .clk ( clk ) , .rst ( rst ) , 
    .mode_en ( HFSNET_1 ) , .tick_en ( lane_tick_en[1] ) ,
    .sensor_sel ( { \G1[1].sel_local[7] , \G1[1].sel_local[6] , 
        \G1[1].sel_local[5] , \G1[1].sel_local[4] , \G1[1].sel_local[3] , 
        \G1[1].sel_local[2] , \G1[1].sel_local[1] , \G1[1].sel_local[0] } ) ,
    .HFSNET_0 ( mode ) , .HFSNET_1 ( HFSNET_3 ) ) ;
inv0d1 HFSINV_2533_5 ( .I ( mode ) , .ZN ( HFSNET_1 ) ) ;
endmodule


module controller ( clk , rst , cfg_wr , lane_sel , f_sel , mode_wr , 
    mode_in , mode_out , freeze , lane_tick_en , f_out , n71 ) ;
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
output [3:0] f_out ;
output n71 ;

wire [3:0] clk_div_cnt ;

oaim22d1 U3 ( .A1 ( mode_wr ) , .A2 ( mode_out ) , .B1 ( mode_wr ) , 
    .B2 ( mode_in ) , .ZN ( n39 ) ) ;
oai22d1 U6 ( .A1 ( n31 ) , .A2 ( n61 ) , .B1 ( n3 ) , .B2 ( n68 ) , 
    .ZN ( n42 ) ) ;
oai22d1 U7 ( .A1 ( n32 ) , .A2 ( n61 ) , .B1 ( n3 ) , .B2 ( n67 ) , 
    .ZN ( n43 ) ) ;
oai22d1 U10 ( .A1 ( n33 ) , .A2 ( n62 ) , .B1 ( n68 ) , .B2 ( n9 ) , 
    .ZN ( n44 ) ) ;
oai22d1 U11 ( .A1 ( n34 ) , .A2 ( n62 ) , .B1 ( n67 ) , .B2 ( n9 ) , 
    .ZN ( n45 ) ) ;
oai22d1 U15 ( .A1 ( n35 ) , .A2 ( n63 ) , .B1 ( n68 ) , .B2 ( n11 ) , 
    .ZN ( n46 ) ) ;
oai22d1 U16 ( .A1 ( n36 ) , .A2 ( n63 ) , .B1 ( n67 ) , .B2 ( n11 ) , 
    .ZN ( n47 ) ) ;
oai22d1 U20 ( .A1 ( n37 ) , .A2 ( n64 ) , .B1 ( n68 ) , .B2 ( n13 ) , 
    .ZN ( n48 ) ) ;
oai22d1 U22 ( .A1 ( n38 ) , .A2 ( n64 ) , .B1 ( n67 ) , .B2 ( n13 ) , 
    .ZN ( n49 ) ) ;
oai211d1 U28 ( .C1 ( n37 ) , .C2 ( n54 ) , .A ( n38 ) , .B ( n53 ) , 
    .ZN ( n14 ) ) ;
oai211d1 U32 ( .C1 ( n35 ) , .C2 ( n54 ) , .A ( n36 ) , .B ( n53 ) , 
    .ZN ( n20 ) ) ;
oai211d1 U35 ( .C1 ( n33 ) , .C2 ( n54 ) , .A ( n34 ) , .B ( n53 ) , 
    .ZN ( n23 ) ) ;
oai211d1 U40 ( .C1 ( n31 ) , .C2 ( n54 ) , .A ( n32 ) , .B ( n53 ) , 
    .ZN ( n25 ) ) ;
or02d0 ctmTdsLR_1_82 ( .A1 ( freeze ) , .A2 ( n71 ) , .Z ( n56 ) ) ;
xr02d1 U49 ( .A1 ( n55 ) , .A2 ( n29 ) , .Z ( N33 ) ) ;
xr02d1 U52 ( .A1 ( n53 ) , .A2 ( n54 ) , .Z ( N32 ) ) ;
aoim22d1 ctmTdsLR_1_73 ( .A1 ( clk_div_cnt[3] ) , .A2 ( n28 ) , 
    .B1 ( clk_div_cnt[3] ) , .B2 ( n28 ) , .Z ( N34 ) ) ;
inv0d0 HFSINV_3005_3 ( .I ( n71 ) , .ZN ( mode_out ) ) ;
dfcrq1 \clk_div_cnt_reg[3] ( .D ( N34 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( clk_div_cnt[3] ) ) ;
dfcrq1 \clk_div_cnt_reg[2] ( .D ( N33 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( clk_div_cnt[2] ) ) ;
dfcrq1 \clk_div_cnt_reg[1] ( .D ( N32 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( clk_div_cnt[1] ) ) ;
dfcrq1 \clk_div_cnt_reg[0] ( .D ( n53 ) , .CP ( clk ) , .CDN ( rst ) , 
    .Q ( clk_div_cnt[0] ) ) ;
dfcrq1 mode_out_reg ( .D ( n39 ) , .CP ( clk ) , .CDN ( rst ) , .Q ( n71 ) ) ;
dfcrn1 \sel_reg_3_reg[1] ( .D ( n49 ) , .CP ( clk ) , .CDN ( rst ) , 
    .QN ( n38 ) ) ;
dfcrn1 \sel_reg_2_reg[1] ( .D ( n47 ) , .CP ( clk ) , .CDN ( rst ) , 
    .QN ( n36 ) ) ;
dfcrn1 \sel_reg_1_reg[1] ( .D ( n45 ) , .CP ( clk ) , .CDN ( rst ) , 
    .QN ( n34 ) ) ;
dfcrn1 \sel_reg_0_reg[1] ( .D ( n43 ) , .CP ( clk ) , .CDN ( rst ) , 
    .QN ( n32 ) ) ;
dfcrn1 \sel_reg_3_reg[0] ( .D ( n48 ) , .CP ( clk ) , .CDN ( rst ) , 
    .QN ( n37 ) ) ;
dfcrn1 \sel_reg_2_reg[0] ( .D ( n46 ) , .CP ( clk ) , .CDN ( rst ) , 
    .QN ( n35 ) ) ;
dfcrn1 \sel_reg_1_reg[0] ( .D ( n44 ) , .CP ( clk ) , .CDN ( rst ) , 
    .QN ( n33 ) ) ;
dfcrn1 \sel_reg_0_reg[0] ( .D ( n42 ) , .CP ( clk ) , .CDN ( rst ) , 
    .QN ( n31 ) ) ;
inv0d0 U9 ( .I ( n9 ) , .ZN ( n62 ) ) ;
inv0d0 U12 ( .I ( n11 ) , .ZN ( n63 ) ) ;
inv0d0 U13 ( .I ( n13 ) , .ZN ( n64 ) ) ;
inv0d0 U14 ( .I ( n3 ) , .ZN ( n61 ) ) ;
nr03d0 U30 ( .A1 ( clk_div_cnt[1] ) , .A2 ( clk_div_cnt[2] ) , 
    .A3 ( clk_div_cnt[0] ) , .ZN ( n18 ) ) ;
aoi31d1 U31 ( .B1 ( n23 ) , .B2 ( n15 ) , .B3 ( n24 ) , .A ( freeze ) , 
    .ZN ( lane_tick_en[1] ) ) ;
nd02d0 U33 ( .A1 ( n18 ) , .A2 ( n33 ) , .ZN ( n24 ) ) ;
aoi31d1 U34 ( .B1 ( n25 ) , .B2 ( n15 ) , .B3 ( n26 ) , .A ( freeze ) , 
    .ZN ( lane_tick_en[0] ) ) ;
nd02d0 U36 ( .A1 ( n18 ) , .A2 ( n31 ) , .ZN ( n26 ) ) ;
nd03d0 U37 ( .A1 ( cfg_wr ) , .A2 ( n65 ) , .A3 ( lane_sel[0] ) , .ZN ( n9 ) ) ;
nd03d0 U38 ( .A1 ( cfg_wr ) , .A2 ( n66 ) , .A3 ( lane_sel[1] ) , 
    .ZN ( n11 ) ) ;
nd03d0 U39 ( .A1 ( lane_sel[0] ) , .A2 ( cfg_wr ) , .A3 ( lane_sel[1] ) , 
    .ZN ( n13 ) ) ;
nd03d0 U43 ( .A1 ( n66 ) , .A2 ( n65 ) , .A3 ( cfg_wr ) , .ZN ( n3 ) ) ;
nd12d0 U46 ( .A1 ( clk_div_cnt[3] ) , .A2 ( n18 ) , .ZN ( n15 ) ) ;
inv0d0 U48 ( .I ( clk_div_cnt[0] ) , .ZN ( n53 ) ) ;
inv0d0 U50 ( .I ( clk_div_cnt[1] ) , .ZN ( n54 ) ) ;
nd02d0 U51 ( .A1 ( clk_div_cnt[1] ) , .A2 ( clk_div_cnt[0] ) , .ZN ( n29 ) ) ;
aoi31d1 U53 ( .B1 ( n20 ) , .B2 ( n15 ) , .B3 ( n21 ) , .A ( n56 ) , 
    .ZN ( lane_tick_en[2] ) ) ;
nd02d0 U54 ( .A1 ( n18 ) , .A2 ( n35 ) , .ZN ( n21 ) ) ;
aoi31d1 U55 ( .B1 ( n14 ) , .B2 ( n15 ) , .B3 ( n16 ) , .A ( n56 ) , 
    .ZN ( lane_tick_en[3] ) ) ;
nd02d0 U56 ( .A1 ( n18 ) , .A2 ( n37 ) , .ZN ( n16 ) ) ;
inv0d0 U61 ( .I ( f_sel[0] ) , .ZN ( n68 ) ) ;
inv0d0 U62 ( .I ( f_sel[1] ) , .ZN ( n67 ) ) ;
nr02d0 U63 ( .A1 ( n29 ) , .A2 ( n55 ) , .ZN ( n28 ) ) ;
inv0d0 U64 ( .I ( lane_sel[0] ) , .ZN ( n66 ) ) ;
inv0d0 U65 ( .I ( lane_sel[1] ) , .ZN ( n65 ) ) ;
inv0d0 U66 ( .I ( clk_div_cnt[2] ) , .ZN ( n55 ) ) ;
endmodule


module asic ( clk , clk_pwm , rst , cfg_wr , lane_sel , f_sel , mode_wr , 
    mode_in , data_valid , digital_data , freeze , sensor_sel , pwm_out ) ;
input  clk ;
input  clk_pwm ;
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

wire [3:0] lane_tick_en_w ;

dfprb1 rst_clk_sync1_reg ( .D ( 1'b0 ) , .CP ( ZCTSNET_1 ) , .SDN ( n4 ) , 
    .Q ( rst_clk_sync1 ) ) ;
dfprb1 rst_clk_sync2_reg ( .D ( rst_clk_sync1 ) , .CP ( ZCTSNET_1 ) , 
    .SDN ( n4 ) , .Q ( rst_clk_sync2 ) ) ;
dfprb1 rst_pwm_sync1_reg ( .D ( 1'b0 ) , .CP ( ctosc_gls_0 ) , .SDN ( n4 ) , 
    .Q ( rst_pwm_sync1 ) ) ;
dfprb1 rst_pwm_sync2_reg ( .D ( rst_pwm_sync1 ) , .CP ( ctosc_gls_0 ) , 
    .SDN ( n4 ) , .Q ( rst_pwm_sync2 ) ) ;
controller u_ctrl ( .clk ( ZCTSNET_1 ) , .rst ( HFSNET_3 ) , 
    .cfg_wr ( cfg_wr ) , .lane_sel ( lane_sel ) , .f_sel ( f_sel ) , 
    .mode_wr ( mode_wr ) , .mode_in ( mode_in ) , .mode_out ( mode_out_w ) , 
    .freeze ( freeze ) , .lane_tick_en ( lane_tick_en_w ) , 
    .n71 ( HFSNET_0 ) ) ;
reconfigurable_sensor_system_16 u_sensor ( .clk ( ZCTSNET_0 ) , 
    .rst ( HFSNET_1 ) , .mode ( HFSNET_0 ) , 
    .lane_tick_en ( lane_tick_en_w ) , .sensor_sel ( sensor_sel ) , 
    .HFSNET_3 ( HFSNET_4 ) , .HFSNET_4 ( HFSNET_3 ) , 
    .ZCTSNET_0 ( ZCTSNET_1 ) ) ;
reconfigurable_signal_fixed_actuators u_actuators ( .clk ( ZCTSNET_0 ) , 
    .clk_pwm ( clk_pwm ) , .rst_clk ( HFSNET_1 ) , 
    .rst_pwm ( rst_pwm_sync2 ) , .mode ( mode_out_w ) , 
    .data_valid ( data_valid ) , .digital_data ( digital_data ) , 
    .freeze ( freeze ) , .pwm_out ( pwm_out ) , .HFSNET_1 ( HFSNET_0 ) , 
    .HFSNET_2 ( HFSNET_4 ) , .HFSNET_3 ( HFSNET_3 ) , 
    .ZCTSNET_0 ( ZCTSNET_1 ) , .ctosc_gls_0 ( ctosc_gls_0 ) ) ;
buffd3 HFSBUF_2880_7 ( .I ( HFSNET_4 ) , .Z ( HFSNET_1 ) ) ;
buffda ZCTSBUF_1958_86 ( .I ( clk ) , .Z ( ZCTSNET_0 ) ) ;
inv0d0 U6 ( .I ( rst ) , .ZN ( n4 ) ) ;
buffd3 HFSBUF_4069_9 ( .I ( HFSNET_4 ) , .Z ( HFSNET_3 ) ) ;
inv0d2 HFSINV_4579_10 ( .I ( rst_clk_sync2 ) , .ZN ( HFSNET_4 ) ) ;
buffd7 ZCTSBUF_2870_87 ( .I ( clk ) , .Z ( ZCTSNET_1 ) ) ;
buffd7 ctosc_gls_inst_393 ( .I ( clk_pwm ) , .Z ( ctosc_gls_0 ) ) ;
endmodule


