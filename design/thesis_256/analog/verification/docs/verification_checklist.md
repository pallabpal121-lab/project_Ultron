# Verification Sign-Off Checklist
**Location**: `verification/docs/`

This checklist details the sign-off requirements for the 256-sensor AFE design.

---

## 1. Mux & Selector Checks
- [ ] **One-Hot Selection**: Guarantee no switch overlap. Max active select count <= 1 per channel.
- [ ] **Mode Configuration**: Verify $16/8/4/2$ channel group activation scaling.
- [ ] **Signal Tracking**: Verify $V_{\text{mux\_out}} \approx V_{\text{selected\_sensor}}$ within $50\text{mV}$.

---

## 2. Analog Front-End Stage Checks
- [ ] **AFE Tracking Gain**: 
  - Pressure channel gain: $1.82 \pm 5\%$
  - Temperature channel gain: $5.30 \pm 5\%$
- [ ] **AFE Settling Time**: Output settles to within $1\%$ of final value in $\le 2.0\mu\text{s}$.
- [ ] **Clipping & Saturation**: Output stays within $0.02\text{V} - 1.78\text{V}$ (safe margin below rails).
- [ ] **Loop Stability**: Check for absence of unstable ring oscillation or thermal drift.

---

## 3. Quantization & Interface Checks
- [ ] **ADC Output Quantization**: Digital code output matches ideal $V_{\text{in}}$ equation.
- [ ] **ADC Code Tolerance**: Peak quantization error $\le 4.0$ LSB.
- [ ] **Monotonicity**: Codes increase/decrease monotonically with signal input.

---

## 4. Power & Environmental Sweeps
- [ ] **Average Power Budget**: Total analog power $\le 6.0\text{mW}$ under Mode 0 nominal.
- [ ] **Peak Power Budget**: Instantaneous current spikes $\le 8.0\text{mW}$ equivalent.
- [ ] **Mode-Wise Scaling**: Power consumption scales down with reduced channel count.
- [ ] **PVT Corners Sweep**: Circuit operates within specifications over Vcc and temperature.
- [ ] **Monte Carlo Mismatch**: Behavioral yield remains $\ge 90\%$ under random offset variance.
