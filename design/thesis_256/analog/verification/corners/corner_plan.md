# Corner & PVT Verification Plan
**Location**: `verification/corners/`

This plan defines the Process, Voltage, and Temperature (PVT) sweep parameters for the 256-sensor AFE system.

---

## 1. Industry Standard Corner Verification
In commercial IC design, analog circuits are simulated across foundry-provided Process Design Kit (PDK) transistor model corners:
* **Process Corners**: Fast-Fast (FF), Slow-Slow (SS), Typical-Typical (TT), Fast-Slow (FS), and Slow-Fast (SF) representing variations in NMOS and PMOS speed.
* **Supply Voltage Corners**: Typically $\pm 10\%$ of nominal voltage (e.g., $1.62 \text{V}$ and $1.98 \text{V}$ for a $1.8 \text{V}$ supply).
* **Temperature Corners**: Typical ranges of $-40^\circ\text{C}$ (Cold), $27^\circ\text{C}$ (Typical), and $125^\circ\text{C}$ (Hot).

---

## 2. Limitations of Current Models
Since this project utilizes behavioral macromodels (like `level1` operational amplifiers and SPICE `SW` switch models) rather than physical SkyWater 130nm transistor-level PDKs, physical transistor corner files are not simulated. 

---

## 3. Proposed Behavioral Corners
To perform realistic corner validation, we sweep behavioral model parameters in Python and execute simulations for the following corners:

| Corner Name | Supply ($V_{\text{dd}}$) | Switch $R_{\text{on}}$ | Op-Amp $A_{\text{vol}}$ | Op-Amp GBW | Op-Amp $V_{\text{os}}$ | Sensor Scaling |
|---|---|---|---|---|---|---|
| **Typical (TT)** | 1.8 V | 10 $\Omega$ | 1000 | 10 MHz | 0 mV | Nominal |
| **Slow Speed (SS)** | 1.62 V | 100 $\Omega$ | 500 | 2 MHz | 10 mV | Nominal |
| **Fast Speed (FF)** | 1.98 V | 2 $\Omega$ | 2000 | 20 MHz | -10 mV | Nominal |
| **Offset Worst (OS)** | 1.8 V | 10 $\Omega$ | 1000 | 10 MHz | 20 mV | Nominal |
| **Low Gain (LG)** | 1.62 V | 50 $\Omega$ | 250 | 5 MHz | 5 mV | Nominal |

---

## 4. Run Execution Script
The swept corner run is managed by:
`verification/scripts/run_behavioral_corners.py`

This script generates modified `.cir` netlists with updated corner parameters, executes simulations inside the Docker container, runs the verification checks, and outputs a yield/status table.
