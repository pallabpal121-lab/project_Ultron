# 16-Sensor Mixed-Signal ASIC — Data Analysis Report

Generated: 2026-12-09 15:39:47

> Scope: File-based decoupled VCS control -> HSPICE AFE -> quantized ADC -> VCS PWM replay.
> Not a simultaneous electrical AMS simulation; 1.8V/3.3V interface assumes external level shifting.

---

## Mode Transition Detection

| Parameter | Value |
|-----------|-------|
| Transition sample | 101 |
| Transition time | 101.0 µs |
| Pre-transition P_U1 avg | 498.3 |
| Pre-transition T_U1 avg | 2472.8 |
| Post-transition P_U1 | 15 |
| Post-transition T_U1 | 33 |
| Settling time | 15 µs |
| U1 isolation verified | [OK] Yes |

---

## ADC Statistics Per Mode

### Mode 0 (4×4 Configuration)

| Channel | N | Min | Max | Mean | Std Dev | Dynamic Range |
|---------|---|-----|-----|------|---------|---------------|
| Pressure U2 | 101 | 14 | 3237 | 746.41 | 879.68 | 3223 |
| Pressure U1 | 101 | 13 | 875 | 222.5 | 266.53 | 862 |
| Temperature U2 | 101 | 27 | 2616 | 2193.61 | 312.14 | 2589 |
| Temperature U1 | 101 | 28 | 2972 | 2479.47 | 320.18 | 2944 |

### Mode 1 (2×8 Configuration)

| Channel | N | Min | Max | Mean | Std Dev | Dynamic Range |
|---------|---|-----|-----|------|---------|---------------|
| Pressure U2 | 99 | 10 | 2004 | 352.9 | 473.73 | 1994 |
| Pressure U1 | 99 | 14 | 15 | 14.01 | 0.1 | 1 |
| Temperature U2 | 99 | 1371 | 2821 | 2040.04 | 371.43 | 1450 |
| Temperature U1 | 99 | 25 | 33 | 25.08 | 0.8 | 8 |

---

## PWM Correlation Analysis

| Channel | PWM ON Count | PWM OFF Count | Duty % | Est. Threshold | ON Mean Code | OFF Mean Code |
|---------|--------------|---------------|--------|----------------|--------------|---------------|
| Pressure U2 | 13 | 187 | 6.5% | 1627.0 | 1458.69 | 488.56 |
| Pressure U1 | 3 | 197 | 1.5% | 581.0 | 400.0 | 115.02 |
| Temperature U2 | 45 | 155 | 22.5% | 2319.5 | 2239.69 | 2082.15 |
| Temperature U1 | 53 | 147 | 26.5% | 2510.5 | 2473.19 | 828.78 |

### PWM Pattern Distribution (Top 10)

| Pattern | Count |
|---------|-------|
| `0000` | 147 |
| `1100` | 30 |
| `1101` | 12 |
| `1000` | 7 |
| `1110` | 3 |
| `1001` | 1 |

---

## Signal Quality Metrics

| Channel | SNR (dB) | Direction Changes | Monotonicity | Tail Stability (σ) | Code Utilization |
|---------|----------|-------------------|--------------|---------------------|------------------|
| Pressure U2 | 5.2 | 106 | 46.46% | 315.48 | 78.8% |
| Pressure U1 | 6.08 | 51 | 74.24% | 0.0 | 21.05% |
| Temperature U2 | 17.23 | 131 | 33.84% | 364.59 | 68.23% |
| Temperature U1 | 17.66 | 65 | 67.17% | 0.0 | 71.97% |

---

## Key Findings

- [OK] **U1 isolation in Mode 1**: Both pressure and temperature U1 channels drop to the CMOS isolation floor (<= 64 LSB / < 52 mV) and remain isolated throughout Mode 1.
- **Pressure U2**: Range 10–3237, utilization 78.8%
- **Pressure U1**: Range 13–875, utilization 21.05%
- **Temperature U2**: Range 27–2821, utilization 68.23%
- **Temperature U1**: Range 25–2972, utilization 71.97%

