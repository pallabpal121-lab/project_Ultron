* Standalone 256-sensor scan/AFE concept equations.
* This is not a 16-sensor child-module instantiation.
* It models the 256 design as 16 scan lanes over one 256-sensor array.

.func clamp(x, lo, hi) { if(x < lo, lo, if(x > hi, hi, x)) }
.func imod(x, y) { x - y*floor(x/y) }
.func scan_count(m) { if(m < 0.5, imod(floor(time/1u),16), if(m < 1.5, imod(floor(time/1u),32), if(m < 2.5, imod(floor(time/1u),64), imod(floor(time/1u),128)))) }
.func selidx(l,m,c) { if(m < 0.5, l*16 + c, if(m < 1.5, if(l < 8, (l + 8*imod(c,2))*16 + floor(c/2), -1), if(m < 2.5, if(l < 4, (l + 4*imod(c,4))*16 + floor(c/4), -1), if(l < 2, (l + 2*imod(c,8))*16 + floor(c/8), -1)))) }
.func active(l,m) { if(m < 0.5, 1, if(m < 1.5, if(l < 8,1,0), if(m < 2.5, if(l < 4,1,0), if(l < 2,1,0)))) }
.func sensorv(idx) { if(idx < 0, 0, clamp(0.15 + 0.010*idx + 0.040*sin(6.28318530718*(2000 + idx)*time), 0, 4.8)) }
.func adc12(v) { clamp(floor(v/5*4096),0,4095) }

V_MODE MODE 0 PWL(0 0 49.999u 0 50u 1 99.999u 1 100u 2 149.999u 2 150u 3 200u 3)

B_L00_IDX L00_IDX 0 V={selidx(0,V(MODE),scan_count(V(MODE)))}
B_L00_AFE L00_AFE 0 V={sensorv(V(L00_IDX))}
B_L00_CODE L00_CODE 0 V={active(0,V(MODE))*adc12(V(L00_AFE))}
B_L01_IDX L01_IDX 0 V={selidx(1,V(MODE),scan_count(V(MODE)))}
B_L01_AFE L01_AFE 0 V={sensorv(V(L01_IDX))}
B_L01_CODE L01_CODE 0 V={active(1,V(MODE))*adc12(V(L01_AFE))}
B_L02_IDX L02_IDX 0 V={selidx(2,V(MODE),scan_count(V(MODE)))}
B_L02_AFE L02_AFE 0 V={sensorv(V(L02_IDX))}
B_L02_CODE L02_CODE 0 V={active(2,V(MODE))*adc12(V(L02_AFE))}
B_L03_IDX L03_IDX 0 V={selidx(3,V(MODE),scan_count(V(MODE)))}
B_L03_AFE L03_AFE 0 V={sensorv(V(L03_IDX))}
B_L03_CODE L03_CODE 0 V={active(3,V(MODE))*adc12(V(L03_AFE))}
B_L04_IDX L04_IDX 0 V={selidx(4,V(MODE),scan_count(V(MODE)))}
B_L04_AFE L04_AFE 0 V={sensorv(V(L04_IDX))}
B_L04_CODE L04_CODE 0 V={active(4,V(MODE))*adc12(V(L04_AFE))}
B_L05_IDX L05_IDX 0 V={selidx(5,V(MODE),scan_count(V(MODE)))}
B_L05_AFE L05_AFE 0 V={sensorv(V(L05_IDX))}
B_L05_CODE L05_CODE 0 V={active(5,V(MODE))*adc12(V(L05_AFE))}
B_L06_IDX L06_IDX 0 V={selidx(6,V(MODE),scan_count(V(MODE)))}
B_L06_AFE L06_AFE 0 V={sensorv(V(L06_IDX))}
B_L06_CODE L06_CODE 0 V={active(6,V(MODE))*adc12(V(L06_AFE))}
B_L07_IDX L07_IDX 0 V={selidx(7,V(MODE),scan_count(V(MODE)))}
B_L07_AFE L07_AFE 0 V={sensorv(V(L07_IDX))}
B_L07_CODE L07_CODE 0 V={active(7,V(MODE))*adc12(V(L07_AFE))}
B_L08_IDX L08_IDX 0 V={selidx(8,V(MODE),scan_count(V(MODE)))}
B_L08_AFE L08_AFE 0 V={sensorv(V(L08_IDX))}
B_L08_CODE L08_CODE 0 V={active(8,V(MODE))*adc12(V(L08_AFE))}
B_L09_IDX L09_IDX 0 V={selidx(9,V(MODE),scan_count(V(MODE)))}
B_L09_AFE L09_AFE 0 V={sensorv(V(L09_IDX))}
B_L09_CODE L09_CODE 0 V={active(9,V(MODE))*adc12(V(L09_AFE))}
B_L10_IDX L10_IDX 0 V={selidx(10,V(MODE),scan_count(V(MODE)))}
B_L10_AFE L10_AFE 0 V={sensorv(V(L10_IDX))}
B_L10_CODE L10_CODE 0 V={active(10,V(MODE))*adc12(V(L10_AFE))}
B_L11_IDX L11_IDX 0 V={selidx(11,V(MODE),scan_count(V(MODE)))}
B_L11_AFE L11_AFE 0 V={sensorv(V(L11_IDX))}
B_L11_CODE L11_CODE 0 V={active(11,V(MODE))*adc12(V(L11_AFE))}
B_L12_IDX L12_IDX 0 V={selidx(12,V(MODE),scan_count(V(MODE)))}
B_L12_AFE L12_AFE 0 V={sensorv(V(L12_IDX))}
B_L12_CODE L12_CODE 0 V={active(12,V(MODE))*adc12(V(L12_AFE))}
B_L13_IDX L13_IDX 0 V={selidx(13,V(MODE),scan_count(V(MODE)))}
B_L13_AFE L13_AFE 0 V={sensorv(V(L13_IDX))}
B_L13_CODE L13_CODE 0 V={active(13,V(MODE))*adc12(V(L13_AFE))}
B_L14_IDX L14_IDX 0 V={selidx(14,V(MODE),scan_count(V(MODE)))}
B_L14_AFE L14_AFE 0 V={sensorv(V(L14_IDX))}
B_L14_CODE L14_CODE 0 V={active(14,V(MODE))*adc12(V(L14_AFE))}
B_L15_IDX L15_IDX 0 V={selidx(15,V(MODE),scan_count(V(MODE)))}
B_L15_AFE L15_AFE 0 V={sensorv(V(L15_IDX))}
B_L15_CODE L15_CODE 0 V={active(15,V(MODE))*adc12(V(L15_AFE))}
