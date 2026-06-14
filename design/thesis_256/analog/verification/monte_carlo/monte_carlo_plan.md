# Monte Carlo & Mismatch Verification Plan
**Location**: `verification/monte_carlo/`

This plan defines the mismatch and random variation analysis methodology for the 256-sensor AFE system.

---

## 1. Industry Standard Mismatch Analysis
In physical silicon fabrication, adjacent transistors suffer from microscopic mismatch (due to variations in gate oxide thickness, channel doping, and geometry):
* **Op-Amp Input Offset ($V_{\text{os}}$)**: Caused by threshold voltage mismatch in the input differential pair. It directly introduces input-referred offsets, leading to dc gain errors.
* **Switch Resistance ($R_{\text{on}}$)**: Switch size mismatch varies channel resistance, introducing tracking error in the mux tree.
* **ADC Reference ($V_{\text{ref}}$)**: Resistor ladder matching variation shifts comparators, introducing Integral Non-Linearity (INL) and Differential Non-Linearity (DNL) errors.

---

## 2. Behavioral Monte Carlo Sweeps
To evaluate how these mismatch factors affect system accuracy without full transistor PDKs, we perform a behavioral Monte Carlo analysis:
* We draw randomized offsets, switch resistances, and reference voltages from standard Gaussian distributions.
* We execute a batch of simulations (default $N=10$ runs) with these randomized netlist parameters.
* We measure AFE tracking error and ADC LSB output error for each run.
* We compute the **behavioral yield estimate**: the percentage of runs that satisfy the golden specifications.

---

## 3. Swept Mismatch Distributions
We model parameter variation using the following randomized distributions:

| Variable | Nominal | Distribution | Std Dev ($\sigma$) | Description |
|---|---|---|---|---|
| **Op-Amp $V_{\text{os}}$** | 0 V | Gaussian | 5 mV | Input-referred random offset |
| **Switch $R_{\text{on}}$** | 10 $\Omega$ | Gaussian | 2 $\Omega$ | Mux tree switch mismatch |
| **ADC $V_{\text{ref}}$** | 1.8 V | Gaussian | 10 mV | Reference supply load mismatch |
| **Op-Amp $A_{\text{vol}}$** | 1000 | Gaussian | 100 | Open-loop gain variations |

---

## 4. Run Execution Script
The behavioral mismatch sweep is executed by:
`verification/scripts/run_behavioral_monte_carlo.py`
