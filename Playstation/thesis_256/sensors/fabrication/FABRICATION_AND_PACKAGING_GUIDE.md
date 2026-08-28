# Practical MEMS & Temperature Sensor Fabrication and Co-Integration Guide

This document outlines the **physical microfabrication processes, CMOS co-integration strategies, packaging, and sensor pad interfaces** for the 256-sensor system (128 pressure + 128 temperature sensors).

---

## 1. Microfabrication Architecture Options

### Option A: 2.5D / Hybrid System-in-Package (SiP) Integration (Recommended for Thesis/Foundry Prototyping)
In this architecture, the **MEMS Pressure Sensor Die** is fabricated using a dedicated MEMS process line, and the **CMOS ASIC Readout Chip** is fabricated in a standard CMOS foundry node (e.g., TSMC 180nm/65nm or SkyWater 130nm). Both dies are mounted side-by-side or stacked in a single hermetic/gel-filled package.

```
       +--------------------------------------------------------+
       |                   System-in-Package                    |
       |                                                        |
       |  +--------------------+        +--------------------+  |
       |  |  MEMS Sensor Die   |  Bond  |   CMOS ASIC Die    |  |
Pressure  |  (128 Diaphragms)  |  Wires |  (AFE, ADC, RTL)   |  |
 =======> | [Piezoresistors]   |=======>| [256 Mux Inputs]   |  |
       |  |  (Bulk SOI DRIE)   |        | [On-Chip PTAT Temp]|  |
       |  +--------------------+        +--------------------+  |
       +--------------------------------------------------------+
```

* **Advantages**:
  - Zero risk of damaging delicate CMOS sub-micron transistors during high-temperature MEMS annealing ($>900^\circ\text{C}$).
  - Independent optimization of MEMS diaphragm thickness ($5\,\mu\text{m}$) and CMOS transistor threshold voltages.
  - Lowest fabrication cost and shortest turnaround time via standard multi-project wafer (MPW) services (e.g., MEMSCAP PiezoMUMPs, TSMC MEMS, or Europractice).

---

### Option B: Monolithic Post-CMOS Integration
In this architecture, the MEMS transducers are micromachined directly on top of or into the backside of the fabricated CMOS wafer.

* **Backside DRIE Etch**: Deep Reactive Ion Etching (Bosch process) etched from the backside of the wafer up to the buried oxide (BOX) layer to form the pressure diaphragms.
* **Temperature Constraint**: Post-CMOS processing temperature must remain strictly below $400^\circ\text{C}$ to prevent degradation of aluminum/copper backend interconnects.

---

## 2. MEMS Piezoresistive Pressure Sensor Fabrication Process Flow

The 128 pressure sensors are microfabricated on a 4-inch or 8-inch **Silicon-on-Insulator (SOI)** wafer:

```
Step 1: SOI Wafer (Device Si 5 um / Buried Oxide BOX 1 um / Handle Si 400 um)
+-------------------------------------------------------------+  <- Device Layer (5 um)
===============================================================  <- BOX Layer (1 um)
###############################################################  <- Handle Wafer (400 um)

Step 2: Boron Ion Implantation (Piezoresistor Definition)
  - Dose: 5e14 to 1e15 ions/cm^2 at 40 keV
  - Drive-in Anneal: 950°C for 30 min (Sheet resistance R_sq = 50-100 Ohm/sq)
+--[ p+ ]-------------------[ p+ ]----------------------------+

Step 3: Ohmic Contact & Metallization
  - Sputter Ti/TiN (50 nm) barrier + Al-0.5%Cu (800 nm)
  - Dry etch metal lines to form Wheatstone bridge interconnects

Step 4: Passivation Layer Deposition
  - PECVD Si3N4 (500 nm) + SiO2 (300 nm) for moisture and ionic barrier

Step 5: Backside Cavity Formation (DRIE Bosch Process)
  - Backside photolithography aligning to frontside fiducials
  - DRIE etch through 400 um handle wafer, stopping automatically on BOX
+--[ p+ ]-------------------[ p+ ]----------------------------+
===============================================================
####|                   Cavity (200 um x 200 um)              |####

Step 6: Oxide Release & Anodic / Glass Wafer Bonding
  - Wet etch exposed BOX in buffered HF (BHF)
  - Anodic bond Pyrex 7740 glass wafer at 400°C / 800V in vacuum (1e-3 mbar)
    to create sealed reference pressure cavities.
```

---

## 3. On-Chip CMOS Temperature Sensor Realization

The 128 temperature sensors do **not** require MEMS cavity release; they are fabricated directly within the active CMOS layer:

1. **Substrate Vertical PNP BJTs**:
   - Emitter: $p^+$ diffusion in N-well ($5\,\mu\text{m} \times 5\,\mu\text{m}$).
   - Base: N-well connected to VDD/bias.
   - Collector: p-substrate (common ground).
   - Emitter Area Ratio: $1:8$ layout matrix with common-centroid centroid cross-coupling to eliminate spatial thermal/mask gradients.
2. **Polysilicon RTD (Alternative / Redundant)**:
   - High-resistivity un-silicided $n^+$ polysilicon serpentine resistor ($R_0 = 4\,\text{k}\Omega$, width $1.2\,\mu\text{m}$, total length $96\,\mu\text{m}$).

---

## 4. Sensor Interface & Packaging Rules

| Parameter | Value | Design Rule / Guideline |
| :--- | :--- | :--- |
| **Bond Pad Pitch** | $80\,\mu\text{m}$ | Minimum inline pitch for gold/aluminum ultrasonic wirebonding. |
| **Bond Pad Size** | $70\,\mu\text{m} \times 70\,\mu\text{m}$ | Metal-top layer with passivation opening of $60\,\mu\text{m} \times 60\,\mu\text{m}$. |
| **ESD Protection** | Dual-diode $+ 2\,\text{kV}$ HBM | Clamp diodes to $AVDD/AGND$ on every sensor input pin before the transmission-gate mux. |
| **Package Type** | Ceramic QFN-128 / PGA-256 or Custom Die Carrier | Exposed top lid with silicone gel coating (Dow Corning Sylgard 184) for pressure transmission while protecting bond wires from moisture. |
| **Reference Vacuum** | $< 10^{-2}\,\text{mbar}$ | Hermetic anodic glass-to-silicon wafer bonding for absolute pressure sensing. |
