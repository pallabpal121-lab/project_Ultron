module counter (i_clk,
    i_reset,
    o_out);
 input i_clk;
 input i_reset;
 output [31:0] o_out;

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
 wire net1;
 wire net2;
 wire net3;
 wire net4;
 wire net5;
 wire net6;
 wire net7;
 wire net8;
 wire net9;
 wire net10;
 wire net11;
 wire net12;
 wire net13;
 wire net14;
 wire net15;
 wire net16;
 wire net17;
 wire net18;
 wire net19;
 wire net20;
 wire net21;
 wire net22;
 wire net23;
 wire net24;
 wire net25;
 wire net26;
 wire net27;
 wire net28;
 wire net29;
 wire net30;
 wire net31;
 wire net32;
 wire net33;
 wire net34;
 wire net35;
 wire net36;
 wire net37;
 wire net38;
 wire clknet_0_i_clk;
 wire clknet_3_0__leaf_i_clk;
 wire clknet_3_1__leaf_i_clk;
 wire clknet_3_2__leaf_i_clk;
 wire clknet_3_3__leaf_i_clk;
 wire clknet_3_4__leaf_i_clk;
 wire clknet_3_5__leaf_i_clk;
 wire clknet_3_6__leaf_i_clk;
 wire clknet_3_7__leaf_i_clk;

 sg13g2_inv_1 _108_ (.Y(_000_),
    .A(net2));
 sg13g2_inv_1 _109_ (.Y(_107_),
    .A(net28));
 sg13g2_inv_1 _110_ (.Y(_064_),
    .A(net3));
 sg13g2_inv_1 _111_ (.Y(_065_),
    .A(net8));
 sg13g2_inv_1 _112_ (.Y(_032_),
    .A(net34));
 sg13g2_xor2_1 _113_ (.B(net13),
    .A(net2),
    .X(_011_));
 sg13g2_nand3_1 _114_ (.B(net13),
    .C(net24),
    .A(net2),
    .Y(_066_));
 sg13g2_a21o_1 _115_ (.A2(net13),
    .A1(net2),
    .B1(net24),
    .X(_067_));
 sg13g2_and2_1 _116_ (.A(_066_),
    .B(_067_),
    .X(_022_));
 sg13g2_nand4_1 _117_ (.B(net13),
    .C(net24),
    .A(net2),
    .Y(_068_),
    .D(net27));
 sg13g2_xnor2_1 _118_ (.Y(_025_),
    .A(net27),
    .B(_066_));
 sg13g2_nor2_1 _119_ (.A(_107_),
    .B(_068_),
    .Y(_069_));
 sg13g2_xnor2_1 _120_ (.Y(_026_),
    .A(net28),
    .B(_068_));
 sg13g2_and2_1 _121_ (.A(net29),
    .B(_069_),
    .X(_070_));
 sg13g2_xor2_1 _122_ (.B(_069_),
    .A(net29),
    .X(_027_));
 sg13g2_xor2_1 _123_ (.B(_070_),
    .A(net30),
    .X(_028_));
 sg13g2_nand4_1 _124_ (.B(net29),
    .C(net30),
    .A(net28),
    .Y(_071_),
    .D(net31));
 sg13g2_nor2_1 _125_ (.A(_068_),
    .B(_071_),
    .Y(_072_));
 sg13g2_a21oi_1 _126_ (.A1(net30),
    .A2(_070_),
    .Y(_073_),
    .B1(net31));
 sg13g2_nor2_1 _127_ (.A(_072_),
    .B(_073_),
    .Y(_029_));
 sg13g2_xor2_1 _128_ (.B(_072_),
    .A(net32),
    .X(_030_));
 sg13g2_nand2_1 _129_ (.Y(_074_),
    .A(net32),
    .B(net33));
 sg13g2_nor3_1 _130_ (.A(_068_),
    .B(_071_),
    .C(_074_),
    .Y(_075_));
 sg13g2_a21oi_1 _131_ (.A1(net32),
    .A2(_072_),
    .Y(_076_),
    .B1(net33));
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
 sg13g2_and2_1 _135_ (.A(net4),
    .B(_077_),
    .X(_078_));
 sg13g2_xor2_1 _136_ (.B(_077_),
    .A(net4),
    .X(_002_));
 sg13g2_xor2_1 _137_ (.B(_078_),
    .A(net5),
    .X(_003_));
 sg13g2_a21oi_1 _138_ (.A1(net5),
    .A2(_078_),
    .Y(_079_),
    .B1(net6));
 sg13g2_nand3_1 _139_ (.B(net6),
    .C(_078_),
    .A(net5),
    .Y(_080_));
 sg13g2_nor2b_1 _140_ (.A(_079_),
    .B_N(_080_),
    .Y(_004_));
 sg13g2_nand4_1 _141_ (.B(net6),
    .C(net7),
    .A(net5),
    .Y(_081_),
    .D(_078_));
 sg13g2_xnor2_1 _142_ (.Y(_005_),
    .A(net7),
    .B(_080_));
 sg13g2_and4_1 _143_ (.A(net5),
    .B(net6),
    .C(net7),
    .D(net8),
    .X(_082_));
 sg13g2_and2_1 _144_ (.A(_078_),
    .B(_082_),
    .X(_083_));
 sg13g2_nand3_1 _145_ (.B(_077_),
    .C(_082_),
    .A(net4),
    .Y(_084_));
 sg13g2_a21oi_1 _146_ (.A1(_065_),
    .A2(_081_),
    .Y(_006_),
    .B1(_083_));
 sg13g2_xnor2_1 _147_ (.Y(_007_),
    .A(net9),
    .B(_084_));
 sg13g2_and2_1 _148_ (.A(net9),
    .B(net10),
    .X(_085_));
 sg13g2_nand2_1 _149_ (.Y(_086_),
    .A(_083_),
    .B(_085_));
 sg13g2_a21oi_1 _150_ (.A1(net9),
    .A2(_083_),
    .Y(_087_),
    .B1(net10));
 sg13g2_a21oi_1 _151_ (.A1(_083_),
    .A2(_085_),
    .Y(_008_),
    .B1(_087_));
 sg13g2_nand3_1 _152_ (.B(_083_),
    .C(_085_),
    .A(net11),
    .Y(_088_));
 sg13g2_xnor2_1 _153_ (.Y(_009_),
    .A(net11),
    .B(_086_));
 sg13g2_nand3_1 _154_ (.B(net12),
    .C(_085_),
    .A(net11),
    .Y(_089_));
 sg13g2_nor2_1 _155_ (.A(_084_),
    .B(_089_),
    .Y(_090_));
 sg13g2_xnor2_1 _156_ (.Y(_010_),
    .A(net12),
    .B(_088_));
 sg13g2_xor2_1 _157_ (.B(_090_),
    .A(net14),
    .X(_012_));
 sg13g2_a21oi_1 _158_ (.A1(net14),
    .A2(_090_),
    .Y(_091_),
    .B1(net15));
 sg13g2_nand2_1 _159_ (.Y(_092_),
    .A(net14),
    .B(net15));
 sg13g2_nor3_1 _160_ (.A(_084_),
    .B(_089_),
    .C(_092_),
    .Y(_093_));
 sg13g2_nor2_1 _161_ (.A(_091_),
    .B(_093_),
    .Y(_013_));
 sg13g2_xor2_1 _162_ (.B(_093_),
    .A(net16),
    .X(_014_));
 sg13g2_nand4_1 _163_ (.B(net15),
    .C(net16),
    .A(net14),
    .Y(_094_),
    .D(net17));
 sg13g2_or2_1 _164_ (.X(_095_),
    .B(_094_),
    .A(_089_));
 sg13g2_nor2_1 _165_ (.A(_084_),
    .B(_095_),
    .Y(_096_));
 sg13g2_a21oi_1 _166_ (.A1(net16),
    .A2(_093_),
    .Y(_097_),
    .B1(net17));
 sg13g2_nor2_1 _167_ (.A(_096_),
    .B(_097_),
    .Y(_015_));
 sg13g2_xor2_1 _168_ (.B(_096_),
    .A(net18),
    .X(_016_));
 sg13g2_nand2_1 _169_ (.Y(_098_),
    .A(net18),
    .B(net19));
 sg13g2_nor3_1 _170_ (.A(_084_),
    .B(_095_),
    .C(_098_),
    .Y(_099_));
 sg13g2_a21oi_1 _171_ (.A1(net18),
    .A2(_096_),
    .Y(_100_),
    .B1(net19));
 sg13g2_nor2_1 _172_ (.A(_099_),
    .B(_100_),
    .Y(_017_));
 sg13g2_xor2_1 _173_ (.B(_099_),
    .A(net20),
    .X(_018_));
 sg13g2_a21oi_1 _174_ (.A1(net20),
    .A2(_099_),
    .Y(_101_),
    .B1(net21));
 sg13g2_nand2_1 _175_ (.Y(_102_),
    .A(net20),
    .B(net21));
 sg13g2_nor4_1 _176_ (.A(_084_),
    .B(_095_),
    .C(_098_),
    .D(_102_),
    .Y(_103_));
 sg13g2_nor2_1 _177_ (.A(_101_),
    .B(_103_),
    .Y(_019_));
 sg13g2_xor2_1 _178_ (.B(_103_),
    .A(net22),
    .X(_020_));
 sg13g2_a21oi_1 _179_ (.A1(net22),
    .A2(_103_),
    .Y(_104_),
    .B1(net23));
 sg13g2_nand3_1 _180_ (.B(net23),
    .C(_103_),
    .A(net22),
    .Y(_105_));
 sg13g2_nor2b_1 _181_ (.A(_104_),
    .B_N(_105_),
    .Y(_021_));
 sg13g2_nand4_1 _182_ (.B(net23),
    .C(net25),
    .A(net22),
    .Y(_106_),
    .D(_103_));
 sg13g2_xnor2_1 _183_ (.Y(_023_),
    .A(net25),
    .B(_105_));
 sg13g2_xnor2_1 _184_ (.Y(_024_),
    .A(net26),
    .B(_106_));
 sg13g2_inv_1 _185_ (.Y(_033_),
    .A(net34));
 sg13g2_inv_1 _186_ (.Y(_034_),
    .A(net34));
 sg13g2_inv_1 _187_ (.Y(_035_),
    .A(net34));
 sg13g2_inv_1 _188_ (.Y(_036_),
    .A(net34));
 sg13g2_inv_1 _189_ (.Y(_037_),
    .A(net34));
 sg13g2_inv_1 _190_ (.Y(_038_),
    .A(net35));
 sg13g2_inv_1 _191_ (.Y(_039_),
    .A(net35));
 sg13g2_inv_1 _192_ (.Y(_040_),
    .A(net35));
 sg13g2_inv_1 _193_ (.Y(_041_),
    .A(net35));
 sg13g2_inv_1 _194_ (.Y(_042_),
    .A(net34));
 sg13g2_inv_1 _195_ (.Y(_043_),
    .A(net36));
 sg13g2_inv_1 _196_ (.Y(_044_),
    .A(net38));
 sg13g2_inv_1 _197_ (.Y(_045_),
    .A(net36));
 sg13g2_inv_1 _198_ (.Y(_046_),
    .A(net36));
 sg13g2_inv_1 _199_ (.Y(_047_),
    .A(net37));
 sg13g2_inv_1 _200_ (.Y(_048_),
    .A(net37));
 sg13g2_inv_1 _201_ (.Y(_049_),
    .A(net37));
 sg13g2_inv_1 _202_ (.Y(_050_),
    .A(net36));
 sg13g2_inv_1 _203_ (.Y(_051_),
    .A(net36));
 sg13g2_inv_1 _204_ (.Y(_052_),
    .A(net36));
 sg13g2_inv_1 _205_ (.Y(_053_),
    .A(net36));
 sg13g2_inv_1 _206_ (.Y(_054_),
    .A(net36));
 sg13g2_inv_1 _207_ (.Y(_055_),
    .A(net37));
 sg13g2_inv_1 _208_ (.Y(_056_),
    .A(net37));
 sg13g2_inv_1 _209_ (.Y(_057_),
    .A(net37));
 sg13g2_inv_1 _210_ (.Y(_058_),
    .A(net37));
 sg13g2_inv_1 _211_ (.Y(_059_),
    .A(net35));
 sg13g2_inv_1 _212_ (.Y(_060_),
    .A(net35));
 sg13g2_inv_1 _213_ (.Y(_061_),
    .A(net35));
 sg13g2_inv_1 _214_ (.Y(_062_),
    .A(net35));
 sg13g2_inv_1 _215_ (.Y(_063_),
    .A(net34));
 sg13g2_dfrbpq_1 _216_ (.RESET_B(_044_),
    .D(_008_),
    .Q(net10),
    .CLK(clknet_3_6__leaf_i_clk));
 sg13g2_dfrbpq_1 _217_ (.RESET_B(_045_),
    .D(_009_),
    .Q(net11),
    .CLK(clknet_3_6__leaf_i_clk));
 sg13g2_dfrbpq_1 _218_ (.RESET_B(_046_),
    .D(_010_),
    .Q(net12),
    .CLK(clknet_3_6__leaf_i_clk));
 sg13g2_dfrbpq_1 _219_ (.RESET_B(_047_),
    .D(_012_),
    .Q(net14),
    .CLK(clknet_3_4__leaf_i_clk));
 sg13g2_dfrbpq_1 _220_ (.RESET_B(_048_),
    .D(_013_),
    .Q(net15),
    .CLK(clknet_3_4__leaf_i_clk));
 sg13g2_dfrbpq_1 _221_ (.RESET_B(_049_),
    .D(_014_),
    .Q(net16),
    .CLK(clknet_3_4__leaf_i_clk));
 sg13g2_dfrbpq_1 _222_ (.RESET_B(_050_),
    .D(_015_),
    .Q(net17),
    .CLK(clknet_3_4__leaf_i_clk));
 sg13g2_dfrbpq_1 _223_ (.RESET_B(_051_),
    .D(_016_),
    .Q(net18),
    .CLK(clknet_3_7__leaf_i_clk));
 sg13g2_dfrbpq_1 _224_ (.RESET_B(_052_),
    .D(_017_),
    .Q(net19),
    .CLK(clknet_3_7__leaf_i_clk));
 sg13g2_dfrbpq_1 _225_ (.RESET_B(_053_),
    .D(_018_),
    .Q(net20),
    .CLK(clknet_3_7__leaf_i_clk));
 sg13g2_dfrbpq_1 _226_ (.RESET_B(_054_),
    .D(_019_),
    .Q(net21),
    .CLK(clknet_3_5__leaf_i_clk));
 sg13g2_dfrbpq_1 _227_ (.RESET_B(_055_),
    .D(_020_),
    .Q(net22),
    .CLK(clknet_3_5__leaf_i_clk));
 sg13g2_dfrbpq_1 _228_ (.RESET_B(_056_),
    .D(_021_),
    .Q(net23),
    .CLK(clknet_3_5__leaf_i_clk));
 sg13g2_dfrbpq_1 _229_ (.RESET_B(_057_),
    .D(_023_),
    .Q(net25),
    .CLK(clknet_3_5__leaf_i_clk));
 sg13g2_dfrbpq_1 _230_ (.RESET_B(_058_),
    .D(_024_),
    .Q(net26),
    .CLK(clknet_3_7__leaf_i_clk));
 sg13g2_dfrbpq_1 _231_ (.RESET_B(_059_),
    .D(_000_),
    .Q(net2),
    .CLK(clknet_3_0__leaf_i_clk));
 sg13g2_dfrbpq_1 _232_ (.RESET_B(_060_),
    .D(_011_),
    .Q(net13),
    .CLK(clknet_3_0__leaf_i_clk));
 sg13g2_dfrbpq_1 _233_ (.RESET_B(_061_),
    .D(_022_),
    .Q(net24),
    .CLK(clknet_3_0__leaf_i_clk));
 sg13g2_dfrbpq_1 _234_ (.RESET_B(_062_),
    .D(_025_),
    .Q(net27),
    .CLK(clknet_3_0__leaf_i_clk));
 sg13g2_dfrbpq_1 _235_ (.RESET_B(_063_),
    .D(_026_),
    .Q(net28),
    .CLK(clknet_3_3__leaf_i_clk));
 sg13g2_dfrbpq_1 _236_ (.RESET_B(_032_),
    .D(_027_),
    .Q(net29),
    .CLK(clknet_3_2__leaf_i_clk));
 sg13g2_dfrbpq_1 _237_ (.RESET_B(_033_),
    .D(_028_),
    .Q(net30),
    .CLK(clknet_3_2__leaf_i_clk));
 sg13g2_dfrbpq_1 _238_ (.RESET_B(_034_),
    .D(_029_),
    .Q(net31),
    .CLK(clknet_3_2__leaf_i_clk));
 sg13g2_dfrbpq_1 _239_ (.RESET_B(_035_),
    .D(_030_),
    .Q(net32),
    .CLK(clknet_3_2__leaf_i_clk));
 sg13g2_dfrbpq_1 _240_ (.RESET_B(_036_),
    .D(_031_),
    .Q(net33),
    .CLK(clknet_3_3__leaf_i_clk));
 sg13g2_dfrbpq_1 _241_ (.RESET_B(_037_),
    .D(_001_),
    .Q(net3),
    .CLK(clknet_3_3__leaf_i_clk));
 sg13g2_dfrbpq_1 _242_ (.RESET_B(_038_),
    .D(_002_),
    .Q(net4),
    .CLK(clknet_3_1__leaf_i_clk));
 sg13g2_dfrbpq_1 _243_ (.RESET_B(_039_),
    .D(_003_),
    .Q(net5),
    .CLK(clknet_3_1__leaf_i_clk));
 sg13g2_dfrbpq_1 _244_ (.RESET_B(_040_),
    .D(_004_),
    .Q(net6),
    .CLK(clknet_3_1__leaf_i_clk));
 sg13g2_dfrbpq_1 _245_ (.RESET_B(_041_),
    .D(_005_),
    .Q(net7),
    .CLK(clknet_3_1__leaf_i_clk));
 sg13g2_dfrbpq_1 _246_ (.RESET_B(_042_),
    .D(_006_),
    .Q(net8),
    .CLK(clknet_3_3__leaf_i_clk));
 sg13g2_dfrbpq_1 _247_ (.RESET_B(_043_),
    .D(_007_),
    .Q(net9),
    .CLK(clknet_3_6__leaf_i_clk));
 sg13g2_buf_16 clkbuf_0_i_clk (.X(clknet_0_i_clk),
    .A(i_clk));
 sg13g2_buf_16 clkbuf_3_0__f_i_clk (.X(clknet_3_0__leaf_i_clk),
    .A(clknet_0_i_clk));
 sg13g2_buf_16 clkbuf_3_1__f_i_clk (.X(clknet_3_1__leaf_i_clk),
    .A(clknet_0_i_clk));
 sg13g2_buf_16 clkbuf_3_2__f_i_clk (.X(clknet_3_2__leaf_i_clk),
    .A(clknet_0_i_clk));
 sg13g2_buf_16 clkbuf_3_3__f_i_clk (.X(clknet_3_3__leaf_i_clk),
    .A(clknet_0_i_clk));
 sg13g2_buf_16 clkbuf_3_4__f_i_clk (.X(clknet_3_4__leaf_i_clk),
    .A(clknet_0_i_clk));
 sg13g2_buf_16 clkbuf_3_5__f_i_clk (.X(clknet_3_5__leaf_i_clk),
    .A(clknet_0_i_clk));
 sg13g2_buf_16 clkbuf_3_6__f_i_clk (.X(clknet_3_6__leaf_i_clk),
    .A(clknet_0_i_clk));
 sg13g2_buf_16 clkbuf_3_7__f_i_clk (.X(clknet_3_7__leaf_i_clk),
    .A(clknet_0_i_clk));
 sg13g2_buf_1 fanout34 (.A(net38),
    .X(net34));
 sg13g2_buf_1 fanout35 (.A(net38),
    .X(net35));
 sg13g2_buf_1 fanout36 (.A(net37),
    .X(net36));
 sg13g2_buf_1 fanout37 (.A(net38),
    .X(net37));
 sg13g2_buf_1 fanout38 (.A(net1),
    .X(net38));
 sg13g2_buf_1 input1 (.A(i_reset),
    .X(net1));
 sg13g2_buf_1 output10 (.A(net10),
    .X(o_out[17]));
 sg13g2_buf_1 output11 (.A(net11),
    .X(o_out[18]));
 sg13g2_buf_1 output12 (.A(net12),
    .X(o_out[19]));
 sg13g2_buf_1 output13 (.A(net13),
    .X(o_out[1]));
 sg13g2_buf_1 output14 (.A(net14),
    .X(o_out[20]));
 sg13g2_buf_1 output15 (.A(net15),
    .X(o_out[21]));
 sg13g2_buf_1 output16 (.A(net16),
    .X(o_out[22]));
 sg13g2_buf_1 output17 (.A(net17),
    .X(o_out[23]));
 sg13g2_buf_1 output18 (.A(net18),
    .X(o_out[24]));
 sg13g2_buf_1 output19 (.A(net19),
    .X(o_out[25]));
 sg13g2_buf_1 output2 (.A(net2),
    .X(o_out[0]));
 sg13g2_buf_1 output20 (.A(net20),
    .X(o_out[26]));
 sg13g2_buf_1 output21 (.A(net21),
    .X(o_out[27]));
 sg13g2_buf_1 output22 (.A(net22),
    .X(o_out[28]));
 sg13g2_buf_1 output23 (.A(net23),
    .X(o_out[29]));
 sg13g2_buf_1 output24 (.A(net24),
    .X(o_out[2]));
 sg13g2_buf_1 output25 (.A(net25),
    .X(o_out[30]));
 sg13g2_buf_1 output26 (.A(net26),
    .X(o_out[31]));
 sg13g2_buf_1 output27 (.A(net27),
    .X(o_out[3]));
 sg13g2_buf_1 output28 (.A(net28),
    .X(o_out[4]));
 sg13g2_buf_1 output29 (.A(net29),
    .X(o_out[5]));
 sg13g2_buf_1 output3 (.A(net3),
    .X(o_out[10]));
 sg13g2_buf_1 output30 (.A(net30),
    .X(o_out[6]));
 sg13g2_buf_1 output31 (.A(net31),
    .X(o_out[7]));
 sg13g2_buf_1 output32 (.A(net32),
    .X(o_out[8]));
 sg13g2_buf_1 output33 (.A(net33),
    .X(o_out[9]));
 sg13g2_buf_1 output4 (.A(net4),
    .X(o_out[11]));
 sg13g2_buf_1 output5 (.A(net5),
    .X(o_out[12]));
 sg13g2_buf_1 output6 (.A(net6),
    .X(o_out[13]));
 sg13g2_buf_1 output7 (.A(net7),
    .X(o_out[14]));
 sg13g2_buf_1 output8 (.A(net8),
    .X(o_out[15]));
 sg13g2_buf_1 output9 (.A(net9),
    .X(o_out[16]));
endmodule
