* ==============================================================================
* SCL 180nm CMOS Op-Amp Multi-Temperature Characterization (-40C to +125C)
* ==============================================================================

.lib '/home/user17/Synopsys/SCLPDK_V3.0_KIT/scl180/pdk/cdns/sclpdk_v3/HOTCODE/models/ts18scl/v2.0/hspice/ts18sl_scl.lib' tt_hv
.lib '/home/user17/Synopsys/SCLPDK_V3.0_KIT/scl180/pdk/cdns/sclpdk_v3/HOTCODE/models/ts18scl/v2.0/hspice/ts18sl_scl.lib' res2t_typ

.param VDD_VAL = 3.3
.param VCM_VAL = 1.65

Vdd vdd 0 DC=VDD_VAL
Vss vss 0 DC=0.0

Ibias nbias vss DC=20u
Mbias nbias nbias vdd vdd phv w=20u l=0.5u
Mtail ntail nbias vdd vdd phv w=40u l=0.5u

M1 nout1 inp ntail vdd phv w=30u l=0.5u
M2 nout2 inm ntail vdd phv w=30u l=0.5u
M3 nout1 nout1 vss vss nhv w=10u l=0.5u
M4 nout2 nout1 vss vss nhv w=10u l=0.5u

M5 vout nout2 vss vss nhv w=30u l=0.5u
M6 vout nbias vdd vdd phv w=60u l=0.5u

Cc nout2 ncc 1.2p
Rz ncc   vout 1.5k
Cload vout vss 2.0p

L_fb vout inp 1G
C_fb inp  vss 1G

Vinm inm 0 DC=VCM_VAL AC=1.0

.ac dec 20 1 100Meg sweep temp -40 125 55

.measure ac dc_gain_db max vdb(vout)
.measure ac gbw_hz when vdb(vout)=0
.measure ac phase_at_gbw find vp(vout) when vdb(vout)=0
.measure ac phase_margin param='180 + phase_at_gbw'
.measure ac supply_current_ua avg i(Vdd)

.end
