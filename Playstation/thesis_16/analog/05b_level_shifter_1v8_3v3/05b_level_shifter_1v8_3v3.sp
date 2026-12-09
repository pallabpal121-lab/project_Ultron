* ==============================================================================
* SCL 180nm Custom Boundary 1.8 V <-> 3.3 V Level Shifter Characterization
* Legal PDK Devices: 1.8V thin-oxide (n18, p18) + 3.3V thick-oxide (nhv, phv)
* Bridges digital/ asic (VDD=1.8V) and analog/ AFE (VDDA=3.3V) without requiring
* missing MV cells in tsl18fs120.
* Corners: TT (1.80V/3.30V, 25C), SS (1.62V/3.00V, 125C), FF (1.98V/3.60V, -40C)
* ==============================================================================

.lib "$SCL180_PDK/pdk/cdns/sclpdk_v3/HOTCODE/models/ts18scl/v2.0/hspice/ts18sl_scl.lib" tt_18
.lib "$SCL180_PDK/pdk/cdns/sclpdk_v3/HOTCODE/models/ts18scl/v2.0/hspice/ts18sl_scl.lib" tt_hv

.param VDDL_VAL = 1.8
.param VDDH_VAL = 3.3
.param TRF      = 0.2n
.param TPER     = 40n

Vddl_l2h vddl_l2h 0 DC=VDDL_VAL
Vddh_l2h vddh_l2h 0 DC=VDDH_VAL
Vddl_h2l vddl_h2l 0 DC=VDDL_VAL
Vss      vss      0 DC=0.0

* ------------------------------------------------------------------------------
* 1. L2H DCVS Level Shifter (1.8 V -> 3.3 V): sensor_sel / mode_ctrl path
*    All thin-oxide n18/p18 devices stay strictly within 1.8 V VDDL domain;
*    thick-oxide nhv/phv devices bridge up to 3.3 V VDDA safely.
* ------------------------------------------------------------------------------
Vin_l2h in_1v8 vss PULSE(0 VDDL_VAL 15n TRF TRF 20n TPER)
M_l2h_pinv in_1v8_b in_1v8 vddl_l2h vddl_l2h p18 w=1.2u l=0.18u
M_l2h_ninv in_1v8_b in_1v8 vss      vss      n18 w=0.5u l=0.18u

M_l2h_n1 nl in_1v8   vss      vss      nhv w=2.0u l=0.35u
M_l2h_n2 nr in_1v8_b vss      vss      nhv w=2.0u l=0.35u
M_l2h_p1 nl nr       vddh_l2h vddh_l2h phv w=0.8u l=0.35u
M_l2h_p2 nr nl       vddh_l2h vddh_l2h phv w=0.8u l=0.35u

M_l2h_op out_3v3 nl vddh_l2h vddh_l2h phv w=2.4u l=0.35u
M_l2h_on out_3v3 nl vss      vss      nhv w=1.0u l=0.35u
Cload_l2h out_3v3 vss 50f

* ------------------------------------------------------------------------------
* 2. H2L Level Shifter (3.3 V -> 1.8 V): digital_data / data_valid return path
*    3.3V-tolerant thick-oxide (nhv/phv) input inverter powered at VDDL (1.8 V),
*    followed by standard 1.8V restoring inverter (n18/p18).
* ------------------------------------------------------------------------------
Vin_h2l in_3v3 vss PULSE(0 VDDH_VAL 15n TRF TRF 20n TPER)
M_h2l_p1 mid_1v8 in_3v3 vddl_h2l vddl_h2l phv w=2.4u l=0.35u
M_h2l_n1 mid_1v8 in_3v3 vss      vss      nhv w=1.0u l=0.35u
M_h2l_p2 out_1v8 mid_1v8 vddl_h2l vddl_h2l p18 w=1.2u l=0.18u
M_h2l_n2 out_1v8 mid_1v8 vss      vss      n18 w=0.5u l=0.18u
Cload_h2l out_1v8 vss 50f

.tran 20p 100n
.temp 25

.measure tran l2h_tplh  trig v(in_1v8)  val='0.5*VDDL_VAL' rise=2 targ v(out_3v3) val='0.5*VDDH_VAL' rise=2
.measure tran l2h_tphl  trig v(in_1v8)  val='0.5*VDDL_VAL' fall=2 targ v(out_3v3) val='0.5*VDDH_VAL' fall=2
.measure tran l2h_trise trig v(out_3v3) val='0.1*VDDH_VAL' rise=2 targ v(out_3v3) val='0.9*VDDH_VAL' rise=2
.measure tran l2h_tfall trig v(out_3v3) val='0.9*VDDH_VAL' fall=2 targ v(out_3v3) val='0.1*VDDH_VAL' fall=2
.measure tran l2h_voh   find v(out_3v3) at=65n
.measure tran l2h_vol   find v(out_3v3) at=85n
.measure tran l2h_iddh  avg i(Vddh_l2h) from=50n to=90n
.measure tran l2h_iddl  avg i(Vddl_l2h) from=50n to=90n
.measure tran l2h_pwr_w param='-VDDH_VAL*l2h_iddh - VDDL_VAL*l2h_iddl'

.measure tran h2l_tplh  trig v(in_3v3)  val='0.5*VDDH_VAL' rise=2 targ v(out_1v8) val='0.5*VDDL_VAL' rise=2
.measure tran h2l_tphl  trig v(in_3v3)  val='0.5*VDDH_VAL' fall=2 targ v(out_1v8) val='0.5*VDDL_VAL' fall=2
.measure tran h2l_trise trig v(out_1v8) val='0.1*VDDL_VAL' rise=2 targ v(out_1v8) val='0.9*VDDL_VAL' rise=2
.measure tran h2l_tfall trig v(out_1v8) val='0.9*VDDL_VAL' fall=2 targ v(out_1v8) val='0.1*VDDL_VAL' fall=2
.measure tran h2l_voh   find v(out_1v8) at=65n
.measure tran h2l_vol   find v(out_1v8) at=85n
.measure tran h2l_iddl  avg i(Vddl_h2l) from=50n to=90n
.measure tran h2l_pwr_w param='-VDDL_VAL*h2l_iddl'

* Corner 2: Slow-Slow, Low Voltage (1.62V / 3.00V), Hot (+125C)
.alter SS_1V62_3V00_125C
.del lib "$SCL180_PDK/pdk/cdns/sclpdk_v3/HOTCODE/models/ts18scl/v2.0/hspice/ts18sl_scl.lib" tt_18
.del lib "$SCL180_PDK/pdk/cdns/sclpdk_v3/HOTCODE/models/ts18scl/v2.0/hspice/ts18sl_scl.lib" tt_hv
.lib "$SCL180_PDK/pdk/cdns/sclpdk_v3/HOTCODE/models/ts18scl/v2.0/hspice/ts18sl_scl.lib" ss_18
.lib "$SCL180_PDK/pdk/cdns/sclpdk_v3/HOTCODE/models/ts18scl/v2.0/hspice/ts18sl_scl.lib" ss_hv
.param VDDL_VAL = 1.62
.param VDDH_VAL = 3.00
.temp 125

* Corner 3: Fast-Fast, High Voltage (1.98V / 3.60V), Cold (-40C)
.alter FF_1V98_3V60_M40C
.del lib "$SCL180_PDK/pdk/cdns/sclpdk_v3/HOTCODE/models/ts18scl/v2.0/hspice/ts18sl_scl.lib" ss_18
.del lib "$SCL180_PDK/pdk/cdns/sclpdk_v3/HOTCODE/models/ts18scl/v2.0/hspice/ts18sl_scl.lib" ss_hv
.lib "$SCL180_PDK/pdk/cdns/sclpdk_v3/HOTCODE/models/ts18scl/v2.0/hspice/ts18sl_scl.lib" ff_18
.lib "$SCL180_PDK/pdk/cdns/sclpdk_v3/HOTCODE/models/ts18scl/v2.0/hspice/ts18sl_scl.lib" ff_hv
.param VDDL_VAL = 1.98
.param VDDH_VAL = 3.60
.temp -40

.end
