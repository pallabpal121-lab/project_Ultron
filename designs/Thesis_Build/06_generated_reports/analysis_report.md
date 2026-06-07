# 16-Sensor Mixed-Signal ASIC — Data Analysis Report

Generated: 2026-05-23 11:55:32

---

## Mode Transition Detection

| Parameter | Value |
|-----------|-------|
| Transition sample | 102 |
| Transition time | 102.0 µs |
| Pre-transition P_U1 avg | 938.9 |
| Pre-transition T_U1 avg | 1935.2 |
| Post-transition P_U1 | 0 |
| Post-transition T_U1 | 0 |
| Settling time | 18 µs |
| U1 isolation verified | [OK] Yes |

---

## ADC Statistics Per Mode

### Mode 0 (4×4 Configuration)

| Channel | N | Min | Max | Mean | Std Dev | Dynamic Range |
|---------|---|-----|-----|------|---------|---------------|
| Pressure U2 | 102 | 15 | 3343 | 1194.83 | 1004.7 | 3328 |
| Pressure U1 | 102 | 0 | 2363 | 641.11 | 681.64 | 2363 |
| Temperature U2 | 102 | 43 | 2074 | 1850.56 | 327.0 | 2031 |
| Temperature U1 | 102 | 25 | 2439 | 2136.08 | 326.02 | 2414 |

### Mode 1 (2×8 Configuration)

| Channel | N | Min | Max | Mean | Std Dev | Dynamic Range |
|---------|---|-----|-----|------|---------|---------------|
| Pressure U2 | 98 | 53 | 2329 | 1198.73 | 721.37 | 2276 |
| Pressure U1 | 98 | 0 | 0 | 0.0 | 0.0 | 0 |
| Temperature U2 | 98 | 1697 | 2193 | 1931.82 | 139.19 | 496 |
| Temperature U1 | 98 | 0 | 0 | 0.0 | 0.0 | 0 |

---

## PWM Correlation Analysis

| Channel | PWM ON Count | PWM OFF Count | Duty % | Est. Threshold | ON Mean Code | OFF Mean Code |
|---------|--------------|---------------|--------|----------------|--------------|---------------|
| Pressure U2 | 69 | 131 | 34.5% | 1825.5 | 2052.59 | 745.95 |
| Pressure U1 | 51 | 149 | 25.5% | 1181.5 | 403.76 | 300.68 |
| Temperature U2 | 53 | 147 | 26.5% | 1434.5 | 1818.34 | 1916.35 |
| Temperature U1 | 62 | 138 | 31.0% | 1227.0 | 2164.65 | 606.32 |

### PWM Pattern Distribution (Top 10)

| Pattern | Count |
|---------|-------|
| `0000` | 96 |
| `0011` | 34 |
| `1101` | 22 |
| `1100` | 21 |
| `1111` | 10 |
| `1000` | 7 |
| `0010` | 7 |
| `1001` | 2 |
| `0001` | 1 |

---

## Signal Quality Metrics

| Channel | SNR (dB) | Direction Changes | Monotonicity | Tail Stability (σ) | Code Utilization |
|---------|----------|-------------------|--------------|---------------------|------------------|
| Pressure U2 | 22.59 | 18 | 90.91% | 479.71 | 81.27% |
| Pressure U1 | 16.53 | 36 | 81.82% | 0.0 | 57.7% |
| Temperature U2 | 35.38 | 50 | 74.75% | 29.01 | 52.5% |
| Temperature U1 | 19.11 | 81 | 59.09% | 0.0 | 59.56% |

---

## Key Findings

- [OK] **U1 isolation in Mode 1**: Both pressure and temperature U1 channels drop to 0 and remain at 0 throughout Mode 1, confirming correct switch isolation.
- **Pressure U2**: Range 15–3343, utilization 81.27%
- **Pressure U1**: Range 0–2363, utilization 57.7%
- **Temperature U2**: Range 43–2193, utilization 52.5%
- **Temperature U1**: Range 0–2439, utilization 59.56%

