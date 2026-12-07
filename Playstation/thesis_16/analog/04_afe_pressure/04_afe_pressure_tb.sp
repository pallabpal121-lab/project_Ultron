* ==============================================================================
* Multi-Modal Electronic Skin (E-Skin) Pressure AFE Testbench (Gain = 2.0x)
* SCL 180nm CMOS Devices (nhv / phv / res2t)
* Pressure Sensors: 0.0V to 1.5V -> AFE Output: 0.0V to 3.0V
* High-Impedance Feedback Network (500k / 500k / 10Meg) to Prevent OTA Overload
* ==============================================================================

.lib '/home/user17/Synopsys/SCLPDK_V3.0_KIT/scl180/pdk/cdns/sclpdk_v3/HOTCODE/models/ts18scl/v2.0/hspice/ts18sl_scl.lib' tt_hv
.lib '/home/user17/Synopsys/SCLPDK_V3.0_KIT/scl180/pdk/cdns/sclpdk_v3/HOTCODE/models/ts18scl/v2.0/hspice/ts18sl_scl.lib' res2t_typ

.param VDD_VAL = 3.3
.param VSS_VAL = 0.0

Vdda vdda 0 DC=VDD_VAL
Vssa vssa 0 DC=VSS_VAL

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

* Pressure sensor inputs (nominal operating points + transient ramp verification)
Vs_p2 s_p2 0 PWL(0u 0.400 50u 0.800 100u 1.200 150u 1.450)
Vs_p1 s_p1 0 PWL(0u 0.500 50u 1.200 100u 0.900 150u 0.300)

* Op-Amp U2 Conditioning Stage (Gain = 1 + 500k/500k = 2.0x)
X_opamp_p2 n_p2_neg s_p2 vout_p2 vdda vssa scl180_opamp
R_in_p2    n_p2_neg vssa 500k
R_fb_p2    n_p2_neg vout_p2 500k
R_pd_p2    vout_p2  vssa 10Meg

* Op-Amp U1 Conditioning Stage (Gain = 1 + 500k/500k = 2.0x)
X_opamp_p1 n_p1_neg s_p1 vout_p1 vdda vssa scl180_opamp
R_in_p1    n_p1_neg vssa 500k
R_fb_p1    n_p1_neg vout_p1 500k
R_pd_p1    vout_p1  vssa 10Meg

* 12-Bit ADC code conversion (VREF = 3.3V)
E_adc_p2 adc_code_p2 0 VOL='min(4095.0, max(0.0, v(vout_p2)/3.3 * 4096.0))'
E_adc_p1 adc_code_p1 0 VOL='min(4095.0, max(0.0, v(vout_p1)/3.3 * 4096.0))'
R_adc_p2 adc_code_p2 0 1G
R_adc_p1 adc_code_p1 0 1G

.tran 0.2u 150u

.measure tran vout_p2_mid find v(vout_p2) at=50u
.measure tran vout_p1_mid find v(vout_p1) at=50u
.measure tran gain_p2_mid param='vout_p2_mid / 0.800'
.measure tran gain_p1_mid param='vout_p1_mid / 1.200'
.measure tran adc_p2_mid  find v(adc_code_p2) at=50u
.measure tran adc_p1_mid  find v(adc_code_p1) at=50u
.measure tran vout_p2_max max v(vout_p2)

.temp 25
.end
