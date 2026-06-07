module counter (i_clk,
    i_reset,
    o_out,
    VPWR,
    VGND);
 input i_clk;
 input i_reset;
 output [31:0] o_out;
 inout VPWR;
 inout VGND;

 wire _000_;
 wire _001_;
 wire _002_;
 wire _003_;
 wire _004_;
 wire _005_;
 wire _006_;
 wire _007_;
 wire _008_;
 wire _009_;
 wire _010_;
 wire _011_;
 wire _012_;
 wire _013_;
 wire _014_;
 wire _015_;
 wire _016_;
 wire _017_;
 wire _018_;
 wire _019_;
 wire _020_;
 wire _021_;
 wire _022_;
 wire _023_;
 wire _024_;
 wire _025_;
 wire _026_;
 wire _027_;
 wire _028_;
 wire _029_;
 wire _030_;
 wire _031_;
 wire _032_;
 wire _033_;
 wire _034_;
 wire _035_;
 wire _036_;
 wire _037_;
 wire _038_;
 wire _039_;
 wire _040_;
 wire _041_;
 wire _042_;
 wire _043_;
 wire _044_;
 wire _045_;
 wire _046_;
 wire _047_;
 wire _048_;
 wire _049_;
 wire _050_;
 wire _051_;
 wire _052_;
 wire _053_;
 wire _054_;
 wire _055_;
 wire _056_;
 wire _057_;
 wire _058_;
 wire _059_;
 wire _060_;
 wire _061_;
 wire _062_;
 wire _063_;
 wire _064_;
 wire _065_;
 wire _066_;
 wire _067_;
 wire _068_;
 wire _069_;
 wire _070_;
 wire _071_;
 wire _072_;
 wire _073_;
 wire _074_;
 wire _075_;
 wire _076_;
 wire _077_;
 wire _078_;
 wire _079_;
 wire _080_;
 wire _081_;
 wire _082_;
 wire _083_;
 wire _084_;
 wire _085_;
 wire _086_;
 wire _087_;
 wire _088_;
 wire _089_;
 wire _090_;
 wire _091_;
 wire _092_;
 wire _093_;
 wire _094_;
 wire _095_;
 wire _096_;
 wire _097_;
 wire _098_;
 wire _099_;
 wire _100_;
 wire _101_;
 wire _102_;
 wire _103_;
 wire _104_;
 wire _105_;
 wire _106_;
 wire _107_;

 sg13g2_inv_1 _108_ (.Y(_000_),
    .A(o_out[0]));
 sg13g2_inv_1 _109_ (.Y(_107_),
    .A(o_out[4]));
 sg13g2_inv_1 _110_ (.Y(_064_),
    .A(o_out[10]));
 sg13g2_inv_1 _111_ (.Y(_065_),
    .A(o_out[15]));
 sg13g2_inv_1 _112_ (.Y(_032_),
    .A(i_reset));
 sg13g2_xor2_1 _113_ (.B(o_out[1]),
    .A(o_out[0]),
    .X(_011_));
 sg13g2_nand3_1 _114_ (.B(o_out[1]),
    .C(o_out[2]),
    .A(o_out[0]),
    .Y(_066_));
 sg13g2_a21o_1 _115_ (.A2(o_out[1]),
    .A1(o_out[0]),
    .B1(o_out[2]),
    .X(_067_));
 sg13g2_and2_1 _116_ (.A(_066_),
    .B(_067_),
    .X(_022_));
 sg13g2_nand4_1 _117_ (.B(o_out[1]),
    .C(o_out[2]),
    .A(o_out[0]),
    .Y(_068_),
    .D(o_out[3]));
 sg13g2_xnor2_1 _118_ (.Y(_025_),
    .A(o_out[3]),
    .B(_066_));
 sg13g2_nor2_1 _119_ (.A(_107_),
    .B(_068_),
    .Y(_069_));
 sg13g2_xnor2_1 _120_ (.Y(_026_),
    .A(o_out[4]),
    .B(_068_));
 sg13g2_and2_1 _121_ (.A(o_out[5]),
    .B(_069_),
    .X(_070_));
 sg13g2_xor2_1 _122_ (.B(_069_),
    .A(o_out[5]),
    .X(_027_));
 sg13g2_xor2_1 _123_ (.B(_070_),
    .A(o_out[6]),
    .X(_028_));
 sg13g2_nand4_1 _124_ (.B(o_out[5]),
    .C(o_out[6]),
    .A(o_out[4]),
    .Y(_071_),
    .D(o_out[7]));
 sg13g2_nor2_1 _125_ (.A(_068_),
    .B(_071_),
    .Y(_072_));
 sg13g2_a21oi_1 _126_ (.A1(o_out[6]),
    .A2(_070_),
    .Y(_073_),
    .B1(o_out[7]));
 sg13g2_nor2_1 _127_ (.A(_072_),
    .B(_073_),
    .Y(_029_));
 sg13g2_xor2_1 _128_ (.B(_072_),
    .A(o_out[8]),
    .X(_030_));
 sg13g2_nand2_1 _129_ (.Y(_074_),
    .A(o_out[8]),
    .B(o_out[9]));
 sg13g2_nor3_1 _130_ (.A(_068_),
    .B(_071_),
    .C(_074_),
    .Y(_075_));
 sg13g2_a21oi_1 _131_ (.A1(o_out[8]),
    .A2(_072_),
    .Y(_076_),
    .B1(o_out[9]));
 sg13g2_nor2_1 _132_ (.A(_075_),
    .B(_076_),
    .Y(_031_));
 sg13g2_nor4_1 _133_ (.A(_064_),
    .B(_068_),
    .C(_071_),
    .D(_074_),
    .Y(_077_));
 sg13g2_xnor2_1 _134_ (.Y(_001_),
    .A(_064_),
    .B(_075_));
 sg13g2_and2_1 _135_ (.A(o_out[11]),
    .B(_077_),
    .X(_078_));
 sg13g2_xor2_1 _136_ (.B(_077_),
    .A(o_out[11]),
    .X(_002_));
 sg13g2_xor2_1 _137_ (.B(_078_),
    .A(o_out[12]),
    .X(_003_));
 sg13g2_a21oi_1 _138_ (.A1(o_out[12]),
    .A2(_078_),
    .Y(_079_),
    .B1(o_out[13]));
 sg13g2_nand3_1 _139_ (.B(o_out[13]),
    .C(_078_),
    .A(o_out[12]),
    .Y(_080_));
 sg13g2_nor2b_1 _140_ (.A(_079_),
    .B_N(_080_),
    .Y(_004_));
 sg13g2_nand4_1 _141_ (.B(o_out[13]),
    .C(o_out[14]),
    .A(o_out[12]),
    .Y(_081_),
    .D(_078_));
 sg13g2_xnor2_1 _142_ (.Y(_005_),
    .A(o_out[14]),
    .B(_080_));
 sg13g2_and4_1 _143_ (.A(o_out[12]),
    .B(o_out[13]),
    .C(o_out[14]),
    .D(o_out[15]),
    .X(_082_));
 sg13g2_and2_1 _144_ (.A(_078_),
    .B(_082_),
    .X(_083_));
 sg13g2_nand3_1 _145_ (.B(_077_),
    .C(_082_),
    .A(o_out[11]),
    .Y(_084_));
 sg13g2_a21oi_1 _146_ (.A1(_065_),
    .A2(_081_),
    .Y(_006_),
    .B1(_083_));
 sg13g2_xnor2_1 _147_ (.Y(_007_),
    .A(o_out[16]),
    .B(_084_));
 sg13g2_and2_1 _148_ (.A(o_out[16]),
    .B(o_out[17]),
    .X(_085_));
 sg13g2_nand2_1 _149_ (.Y(_086_),
    .A(_083_),
    .B(_085_));
 sg13g2_a21oi_1 _150_ (.A1(o_out[16]),
    .A2(_083_),
    .Y(_087_),
    .B1(o_out[17]));
 sg13g2_a21oi_1 _151_ (.A1(_083_),
    .A2(_085_),
    .Y(_008_),
    .B1(_087_));
 sg13g2_nand3_1 _152_ (.B(_083_),
    .C(_085_),
    .A(o_out[18]),
    .Y(_088_));
 sg13g2_xnor2_1 _153_ (.Y(_009_),
    .A(o_out[18]),
    .B(_086_));
 sg13g2_nand3_1 _154_ (.B(o_out[19]),
    .C(_085_),
    .A(o_out[18]),
    .Y(_089_));
 sg13g2_nor2_1 _155_ (.A(_084_),
    .B(_089_),
    .Y(_090_));
 sg13g2_xnor2_1 _156_ (.Y(_010_),
    .A(o_out[19]),
    .B(_088_));
 sg13g2_xor2_1 _157_ (.B(_090_),
    .A(o_out[20]),
    .X(_012_));
 sg13g2_a21oi_1 _158_ (.A1(o_out[20]),
    .A2(_090_),
    .Y(_091_),
    .B1(o_out[21]));
 sg13g2_nand2_1 _159_ (.Y(_092_),
    .A(o_out[20]),
    .B(o_out[21]));
 sg13g2_nor3_1 _160_ (.A(_084_),
    .B(_089_),
    .C(_092_),
    .Y(_093_));
 sg13g2_nor2_1 _161_ (.A(_091_),
    .B(_093_),
    .Y(_013_));
 sg13g2_xor2_1 _162_ (.B(_093_),
    .A(o_out[22]),
    .X(_014_));
 sg13g2_nand4_1 _163_ (.B(o_out[21]),
    .C(o_out[22]),
    .A(o_out[20]),
    .Y(_094_),
    .D(o_out[23]));
 sg13g2_or2_1 _164_ (.X(_095_),
    .B(_094_),
    .A(_089_));
 sg13g2_nor2_1 _165_ (.A(_084_),
    .B(_095_),
    .Y(_096_));
 sg13g2_a21oi_1 _166_ (.A1(o_out[22]),
    .A2(_093_),
    .Y(_097_),
    .B1(o_out[23]));
 sg13g2_nor2_1 _167_ (.A(_096_),
    .B(_097_),
    .Y(_015_));
 sg13g2_xor2_1 _168_ (.B(_096_),
    .A(o_out[24]),
    .X(_016_));
 sg13g2_nand2_1 _169_ (.Y(_098_),
    .A(o_out[24]),
    .B(o_out[25]));
 sg13g2_nor3_1 _170_ (.A(_084_),
    .B(_095_),
    .C(_098_),
    .Y(_099_));
 sg13g2_a21oi_1 _171_ (.A1(o_out[24]),
    .A2(_096_),
    .Y(_100_),
    .B1(o_out[25]));
 sg13g2_nor2_1 _172_ (.A(_099_),
    .B(_100_),
    .Y(_017_));
 sg13g2_xor2_1 _173_ (.B(_099_),
    .A(o_out[26]),
    .X(_018_));
 sg13g2_a21oi_1 _174_ (.A1(o_out[26]),
    .A2(_099_),
    .Y(_101_),
    .B1(o_out[27]));
 sg13g2_nand2_1 _175_ (.Y(_102_),
    .A(o_out[26]),
    .B(o_out[27]));
 sg13g2_nor4_1 _176_ (.A(_084_),
    .B(_095_),
    .C(_098_),
    .D(_102_),
    .Y(_103_));
 sg13g2_nor2_1 _177_ (.A(_101_),
    .B(_103_),
    .Y(_019_));
 sg13g2_xor2_1 _178_ (.B(_103_),
    .A(o_out[28]),
    .X(_020_));
 sg13g2_a21oi_1 _179_ (.A1(o_out[28]),
    .A2(_103_),
    .Y(_104_),
    .B1(o_out[29]));
 sg13g2_nand3_1 _180_ (.B(o_out[29]),
    .C(_103_),
    .A(o_out[28]),
    .Y(_105_));
 sg13g2_nor2b_1 _181_ (.A(_104_),
    .B_N(_105_),
    .Y(_021_));
 sg13g2_nand4_1 _182_ (.B(o_out[29]),
    .C(o_out[30]),
    .A(o_out[28]),
    .Y(_106_),
    .D(_103_));
 sg13g2_xnor2_1 _183_ (.Y(_023_),
    .A(o_out[30]),
    .B(_105_));
 sg13g2_xnor2_1 _184_ (.Y(_024_),
    .A(o_out[31]),
    .B(_106_));
 sg13g2_inv_1 _185_ (.Y(_033_),
    .A(i_reset));
 sg13g2_inv_1 _186_ (.Y(_034_),
    .A(i_reset));
 sg13g2_inv_1 _187_ (.Y(_035_),
    .A(i_reset));
 sg13g2_inv_1 _188_ (.Y(_036_),
    .A(i_reset));
 sg13g2_inv_1 _189_ (.Y(_037_),
    .A(i_reset));
 sg13g2_inv_1 _190_ (.Y(_038_),
    .A(i_reset));
 sg13g2_inv_1 _191_ (.Y(_039_),
    .A(i_reset));
 sg13g2_inv_1 _192_ (.Y(_040_),
    .A(i_reset));
 sg13g2_inv_1 _193_ (.Y(_041_),
    .A(i_reset));
 sg13g2_inv_1 _194_ (.Y(_042_),
    .A(i_reset));
 sg13g2_inv_1 _195_ (.Y(_043_),
    .A(i_reset));
 sg13g2_inv_1 _196_ (.Y(_044_),
    .A(i_reset));
 sg13g2_inv_1 _197_ (.Y(_045_),
    .A(i_reset));
 sg13g2_inv_1 _198_ (.Y(_046_),
    .A(i_reset));
 sg13g2_inv_1 _199_ (.Y(_047_),
    .A(i_reset));
 sg13g2_inv_1 _200_ (.Y(_048_),
    .A(i_reset));
 sg13g2_inv_1 _201_ (.Y(_049_),
    .A(i_reset));
 sg13g2_inv_1 _202_ (.Y(_050_),
    .A(i_reset));
 sg13g2_inv_1 _203_ (.Y(_051_),
    .A(i_reset));
 sg13g2_inv_1 _204_ (.Y(_052_),
    .A(i_reset));
 sg13g2_inv_1 _205_ (.Y(_053_),
    .A(i_reset));
 sg13g2_inv_1 _206_ (.Y(_054_),
    .A(i_reset));
 sg13g2_inv_1 _207_ (.Y(_055_),
    .A(i_reset));
 sg13g2_inv_1 _208_ (.Y(_056_),
    .A(i_reset));
 sg13g2_inv_1 _209_ (.Y(_057_),
    .A(i_reset));
 sg13g2_inv_1 _210_ (.Y(_058_),
    .A(i_reset));
 sg13g2_inv_1 _211_ (.Y(_059_),
    .A(i_reset));
 sg13g2_inv_1 _212_ (.Y(_060_),
    .A(i_reset));
 sg13g2_inv_1 _213_ (.Y(_061_),
    .A(i_reset));
 sg13g2_inv_1 _214_ (.Y(_062_),
    .A(i_reset));
 sg13g2_inv_1 _215_ (.Y(_063_),
    .A(i_reset));
 sg13g2_dfrbpq_1 _216_ (.RESET_B(_044_),
    .D(_008_),
    .Q(o_out[17]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _217_ (.RESET_B(_045_),
    .D(_009_),
    .Q(o_out[18]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _218_ (.RESET_B(_046_),
    .D(_010_),
    .Q(o_out[19]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _219_ (.RESET_B(_047_),
    .D(_012_),
    .Q(o_out[20]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _220_ (.RESET_B(_048_),
    .D(_013_),
    .Q(o_out[21]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _221_ (.RESET_B(_049_),
    .D(_014_),
    .Q(o_out[22]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _222_ (.RESET_B(_050_),
    .D(_015_),
    .Q(o_out[23]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _223_ (.RESET_B(_051_),
    .D(_016_),
    .Q(o_out[24]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _224_ (.RESET_B(_052_),
    .D(_017_),
    .Q(o_out[25]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _225_ (.RESET_B(_053_),
    .D(_018_),
    .Q(o_out[26]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _226_ (.RESET_B(_054_),
    .D(_019_),
    .Q(o_out[27]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _227_ (.RESET_B(_055_),
    .D(_020_),
    .Q(o_out[28]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _228_ (.RESET_B(_056_),
    .D(_021_),
    .Q(o_out[29]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _229_ (.RESET_B(_057_),
    .D(_023_),
    .Q(o_out[30]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _230_ (.RESET_B(_058_),
    .D(_024_),
    .Q(o_out[31]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _231_ (.RESET_B(_059_),
    .D(_000_),
    .Q(o_out[0]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _232_ (.RESET_B(_060_),
    .D(_011_),
    .Q(o_out[1]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _233_ (.RESET_B(_061_),
    .D(_022_),
    .Q(o_out[2]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _234_ (.RESET_B(_062_),
    .D(_025_),
    .Q(o_out[3]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _235_ (.RESET_B(_063_),
    .D(_026_),
    .Q(o_out[4]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _236_ (.RESET_B(_032_),
    .D(_027_),
    .Q(o_out[5]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _237_ (.RESET_B(_033_),
    .D(_028_),
    .Q(o_out[6]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _238_ (.RESET_B(_034_),
    .D(_029_),
    .Q(o_out[7]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _239_ (.RESET_B(_035_),
    .D(_030_),
    .Q(o_out[8]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _240_ (.RESET_B(_036_),
    .D(_031_),
    .Q(o_out[9]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _241_ (.RESET_B(_037_),
    .D(_001_),
    .Q(o_out[10]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _242_ (.RESET_B(_038_),
    .D(_002_),
    .Q(o_out[11]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _243_ (.RESET_B(_039_),
    .D(_003_),
    .Q(o_out[12]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _244_ (.RESET_B(_040_),
    .D(_004_),
    .Q(o_out[13]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _245_ (.RESET_B(_041_),
    .D(_005_),
    .Q(o_out[14]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _246_ (.RESET_B(_042_),
    .D(_006_),
    .Q(o_out[15]),
    .CLK(i_clk));
 sg13g2_dfrbpq_1 _247_ (.RESET_B(_043_),
    .D(_007_),
    .Q(o_out[16]),
    .CLK(i_clk));
endmodule
