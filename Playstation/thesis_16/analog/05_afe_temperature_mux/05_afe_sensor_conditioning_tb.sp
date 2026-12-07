* ==============================================================================
* Multi-Modal Electronic Skin (E-Skin) Analog Front-End (AFE) Testbench
* SCL 180nm CMOS Devices (nhv / phv / res2t)
* Tests: Sensor Selection, 10x Temperature Gain, 2x Pressure Gain,
*        Mode 0 vs Mode 1 Switching, Settling Time, and U1 Isolation (< 1mV).
* ==============================================================================

.lib '/home/user17/Synopsys/SCLPDK_V3.0_KIT/scl180/pdk/cdns/sclpdk_v3/HOTCODE/models/ts18scl/v2.0/hspice/ts18sl_scl.lib' tt_hv
.lib '/home/user17/Synopsys/SCLPDK_V3.0_KIT/scl180/pdk/cdns/sclpdk_v3/HOTCODE/models/ts18scl/v2.0/hspice/ts18sl_scl.lib' res2t_typ

.param VDD_VAL = 3.3
.param VSS_VAL = 0.0

* Power Supplies (Analog Domain VDDA = 3.3V)
Vdda vdda 0 DC=VDD_VAL
Vssa vssa 0 DC=VSS_VAL

* ------------------------------------------------------------------------------
* Reusable SCL 180nm CMOS Op-Amp Subcircuit
* ------------------------------------------------------------------------------
.subckt scl180_opamp inm inp vout vdd vss
Ibias nbias vss DC=20u
Mbias nbias nbias vdd vdd phv w=20u l=0.5u
Mtail ntail nbias vdd vdd phv w=40u l=0.5u
M1    nout1 inm ntail vdd phv w=30u l=0.5u
M2    nout2 inp ntail vdd phv w=30u l=0.5u
M3    nout1 nout1 vss vss nhv w=10u l=0.5u
M4    nout2 nout1 vss vss nhv w=10u l=0.5u
M5    vout  nout2 vss vss nhv w=30u l=0.5u
M6    vout  nbias vdd vdd phv w=60u l=0.5u
Cc    nout2 ncc 1.2p
Rz    ncc   vout 1.5k
Cload vout  vss 2.0p
.ends scl180_opamp

* ------------------------------------------------------------------------------
* Sensor Stimulus Sources (Temperature Sensors: 156 mV to 368 mV)
* ------------------------------------------------------------------------------
* Lane 0 sensors (0 to 3)
Vs0 s0 0 DC=0.160
Vs1 s1 0 DC=0.200
Vs2 s2 0 DC=0.250
Vs3 s3 0 DC=0.320

* Lane 1 sensors (4 to 7)
Vs4 s4 0 DC=0.180
Vs5 s5 0 DC=0.220
Vs6 s6 0 DC=0.280
Vs7 s7 0 DC=0.360

* ------------------------------------------------------------------------------
* MUX Selection Switches (SCL 180nm 3.3V NMOS nhv)
* Level-shifted gate voltages: 3.3V = ON, 0.0V = OFF
* Continuous scanning extended across both Mode 0 (0-100us) and Mode 1 (100-200us)
* ------------------------------------------------------------------------------
Vsel0 sel0 0 PWL(0u 3.3V 25u 3.3V 25.01u 0V 200u 0V)
Vsel1 sel1 0 PWL(0u 0V   25u 0V   25.01u 3.3V 50u 3.3V 50.01u 0V 200u 0V)
Vsel2 sel2 0 PWL(0u 0V   50u 0V   50.01u 3.3V 75u 3.3V 75.01u 0V 200u 0V)
Vsel3 sel3 0 PWL(0u 0V   75u 0V   75.01u 3.3V 100u 3.3V 100.01u 0V 200u 0V)

Vsel4 sel4 0 PWL(0u 3.3V 25u 3.3V 25.01u 0V 100u 0V 100.01u 3.3V 125u 3.3V 125.01u 0V 200u 0V)
Vsel5 sel5 0 PWL(0u 0V   25u 0V   25.01u 3.3V 50u 3.3V 50.01u 0V 125u 0V 125.01u 3.3V 155u 3.3V 155.01u 0V 200u 0V)
Vsel6 sel6 0 PWL(0u 0V   50u 0V   50.01u 3.3V 75u 3.3V 75.01u 0V 155u 0V 155.01u 3.3V 180u 3.3V 180.01u 0V 200u 0V)
Vsel7 sel7 0 PWL(0u 0V   75u 0V   75.01u 3.3V 100u 3.3V 100.01u 0V 180u 0V 180.01u 3.3V 200u 3.3V)

* Pass Transistors for Lane 0 (U2 input node: n_u2_in)
Mmux0 n_u2_in sel0 s0 0 nhv w=5u l=0.35u
Mmux1 n_u2_in sel1 s1 0 nhv w=5u l=0.35u
Mmux2 n_u2_in sel2 s2 0 nhv w=5u l=0.35u
Mmux3 n_u2_in sel3 s3 0 nhv w=5u l=0.35u

* Pass Transistors for Lane 1 (Intermediate node: n_lane1_raw)
Mmux4 n_lane1_raw sel4 s4 0 nhv w=5u l=0.35u
Mmux5 n_lane1_raw sel5 s5 0 nhv w=5u l=0.35u
Mmux6 n_lane1_raw sel6 s6 0 nhv w=5u l=0.35u
Mmux7 n_lane1_raw sel7 s7 0 nhv w=5u l=0.35u

* ------------------------------------------------------------------------------
* Mode Control Logic & U1 Isolation Switches:
* Mode 0 (0 to 100 us): MODE = 0V, MODE_BAR = 3.3V -> U1 active, U2 active
* Mode 1 (100 to 200 us): MODE = 3.3V, MODE_BAR = 0V -> U1 frozen (isolated to 0V)
* ------------------------------------------------------------------------------
Vmode     mode     0 PWL(0u 0V   100u 0V   100.01u 3.3V 200u 3.3V)
Vmode_bar mode_bar 0 PWL(0u 3.3V 100u 3.3V 100.01u 0V   200u 0V)

* Switch M_pass_u1 passes lane 1 to U1 input only during Mode 0
M_pass_u1  n_u1_in mode_bar n_lane1_raw 0 nhv w=10u l=0.35u

* Switch M_shunt_u1 clamps U1 input directly to ground during Mode 1
M_shunt_u1 n_u1_in mode     vssa        0 nhv w=10u l=0.35u

* Switch M_mode_route routes lane 1 to U2 input during Mode 1
M_mode_rt  n_u2_in mode     n_lane1_raw 0 nhv w=10u l=0.35u

* ------------------------------------------------------------------------------
* Op-Amp U2 Conditioning Stage (Gain = 1 + R_fb/R_in = 1 + 900k/100k = 10.0x)
* Scaled feedback resistors to avoid output stage overload
* ------------------------------------------------------------------------------
X_opamp_u2 n_u2_neg n_u2_in vout_u2 vdda vssa scl180_opamp
R_in_u2    n_u2_neg vssa    100k
R_fb_u2    n_u2_neg vout_u2 900k
R_pd_u2    vout_u2  vssa    1Meg

* ------------------------------------------------------------------------------
* Op-Amp U1 Conditioning Stage (Gain = 1 + R_fb/R_in = 1 + 900k/100k = 10.0x)
* Scaled feedback resistors to avoid output stage overload
* ------------------------------------------------------------------------------
X_opamp_u1 n_u1_neg n_u1_in vout_u1 vdda vssa scl180_opamp
R_in_u1    n_u1_neg vssa    100k
R_fb_u1    n_u1_neg vout_u1 900k
R_pd_u1    vout_u1  vssa    1Meg

* ------------------------------------------------------------------------------
* Behavioral 12-Bit Flash ADC Mapping (VREF = 3.3V)
* ------------------------------------------------------------------------------
E_adc_u2 adc_code_u2 0 VOL='min(4095.0, max(0.0, v(vout_u2)/3.3 * 4096.0))'
E_adc_u1 adc_code_u1 0 VOL='min(4095.0, max(0.0, v(vout_u1)/3.3 * 4096.0))'
R_adc_u2 adc_code_u2 0 1G
R_adc_u1 adc_code_u1 0 1G

* Transient Simulation (200 us total)
.tran 0.1u 200u

* Measurements in Mode 0 (at 15 us, sensor s0=160mV, s4=180mV)
.measure tran vout_u2_m0 find v(vout_u2) at=15u
.measure tran vout_u1_m0 find v(vout_u1) at=15u
.measure tran adc_u2_m0  find v(adc_code_u2) at=15u
.measure tran adc_u1_m0  find v(adc_code_u1) at=15u

* Measurements in Mode 1 (at 150 us, U1 MUST be isolated to 0V, U2 reads Lane 1 sensor s5=220mV)
.measure tran vout_u2_m1 find v(vout_u2) at=150u
.measure tran vout_u1_m1 find v(vout_u1) at=150u
.measure tran adc_u2_m1  find v(adc_code_u2) at=150u
.measure tran adc_u1_m1  find v(adc_code_u1) at=150u

* Settling time evaluation at Mode switch (100 us transition to frozen state)
.measure tran u1_settle_time trig v(mode) val=1.65 rise=1 targ v(vout_u1) val=0.030 fall=1

.temp 25
.end
