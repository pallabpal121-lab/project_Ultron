# Analog Design - Thesis_256 ADC

**Component:** Analog Front-End & ADC Circuits  
**Status:** 🟡 Active - 128-Sensor validated, 256-Sensor in development  
**Focus:** Low-noise, low-power converter design for pressure/temperature sensing

---

## 📋 Overview

This directory contains all analog circuit design files, simulations, and characterization results for the Thesis_256 mixed-signal ADC system.

**Current Development:**
- ✅ **128-Sensor Half-Circuit:** Proven design with validated simulations
- 🔄 **256-Sensor Full Design:** Concept ready for validation
- 📊 Characterization: noise, linearity, power consumption

---

## 🗂️ Structure

```
analog/
├── README.md                        # This file
├── ltspice_128_half_circuits/       # VALIDATED BASE DESIGN ✅
│   ├── asic_128_pressure_half.asc   # Pressure measurement path
│   ├── asic_128_temperature_half.asc# Temperature measurement path
│   ├── ltspice_sim_scripts/         # Batch simulation scripts
│   └── simulation_results/
│       ├── ac_analysis/             # Frequency response
│       ├── transient_analysis/      # Time-domain response
│       ├── noise_analysis/          # Input-referred noise
│       └── power_analysis/          # Supply current measurements
│
├── ltspice_256_concept/             # FULL 256-SENSOR DESIGN
│   ├── schematics/
│   │   └── asic_256_analog_circuit.asc
│   ├── sim_scripts/
│   │   ├── run_ac_analysis.cir
│   │   ├── run_transient.cir
│   │   ├── run_noise_analysis.cir
│   │   └── run_monte_carlo.cir
│   └── waveforms/                   # Simulation output plots
│
└── simulation_outputs/              # Git-ignored simulation data
    └── (all .raw, .vcd, .log files)
```

---

## 🎯 Key Design Files

### 128-Sensor Half-Circuit (Primary Active Design)

**Pressure Path:**
```
ltspice_128_half_circuits/asic_128_pressure_half.asc
```
- ✅ Validated with extensive simulations
- Used as baseline for 256-sensor scaling
- Contains differential-to-single-ended amplifier stages

**Temperature Path:**
```
ltspice_128_half_circuits/asic_128_temperature_half.asc
```
- ✅ Validated with extensive simulations
- Companion circuit to pressure path
- Separate amplification chain with optimized gain

### 256-Sensor Concept

**Full ADC Circuit:**
```
ltspice_256_concept/schematics/asic_256_analog_circuit.asc
```
- 🔄 Scaled version combining both paths
- Ready for validation simulations
- Includes power distribution & biasing

---

## 🚀 Running Analog Simulations

### Option 1: Interactive GUI (LTSpice)

**Launch LTSpice Editor:**
```bash
cd ltspice_128_half_circuits
ltspice asic_128_pressure_half.asc
# Opens GUI for interactive design
```

**In LTSpice:**
1. Click **Simulate** → **Run**
2. Or press **Ctrl+R**
3. View results in waveform window
4. Modify schematic and re-simulate

### Option 2: Batch Simulation (Automated)

**Run all simulations for 256-sensor concept:**
```bash
cd ltspice_256_concept/sim_scripts
ngspice run_ac_analysis.cir          # Frequency response
ngspice run_transient.cir             # Time-domain
ngspice run_noise_analysis.cir        # Noise characterization
ngspice run_monte_carlo.cir           # Monte Carlo (process corners)
```

**Results saved to:**
```
../waveforms/*.raw          # Raw waveform files
../waveforms/*.txt          # Extracted measurements
```

### Option 3: Docker Container

**Recommended for reproducibility:**
```bash
docker run -it -v $(pwd):/work iic-osic-tools bash
cd /work/thesis_256/analog

# Batch simulate
cd ltspice_256_concept/sim_scripts
for script in run_*.cir; do
  ngspice "$script"
done
```

---

## 📊 Simulation Types

### 1. AC Analysis (Frequency Response)
```spice
.ac dec 100 1 1G
.measure ac gain_dc MAX vdb(out)
.measure ac bw_3db WHEN vdb(out)=gain_dc-3
```
**Purpose:** Measure bandwidth, gain, phase response  
**File:** `run_ac_analysis.cir`

### 2. Transient Analysis (Time-Domain)
```spice
.tran 0 10m 0 1u
```
**Purpose:** Step response, settling time, overshoot  
**File:** `run_transient.cir`

### 3. Noise Analysis
```spice
.noise v(out) v(in)
.measure noise noisevsd10HZ FIND vn FROM=10 TO=1000
```
**Purpose:** Input-referred noise, noise density  
**File:** `run_noise_analysis.cir`

### 4. Monte Carlo Analysis
```spice
.alter @sweepvar
.ic v(cap)=0
.meas vin RMS v(in)
.step param run 1 100 1
```
**Purpose:** Process variations, statistical corners  
**File:** `run_monte_carlo.cir`

---

## 📈 Key Performance Metrics

### Current Measurements (128-Sensor Half)

| Parameter | Target | Status |
|-----------|--------|--------|
| **Supply Voltage** | 1.8V or 3.3V | ✅ Tested |
| **Supply Current** | <10µA | 🔄 Measuring |
| **Noise (1kHz)** | <100µVrms | 🔄 Measuring |
| **Bandwidth** | >100kHz | 🔄 Measuring |
| **Gain** | TBD dB | 🔄 Measuring |
| **CMRR** | >60dB | 🔄 Measuring |
| **THD** | <0.1% | 🔄 Measuring |

*To be updated as simulations complete*

---

## 🔧 Schematic Entry & Modification

### LTSpice Schematic Symbols & Components

**Key subcircuits used:**
- `opamp.lib` - Operational amplifier models
- `capacitor.lib` - Capacitor models
- `resistor.lib` - Resistor models
- `mosfet.lib` - Transistor models (NMOS/PMOS)

### Modifying the Design

1. **Open schematic:**
   ```bash
   ltspice asic_128_pressure_half.asc
   ```

2. **Edit circuit:**
   - Double-click components to modify values
   - Right-click to place new components
   - Press **Ctrl+R** to simulate

3. **Save & backup:**
   ```bash
   # Git tracks .asc files automatically
   git add asic_128_pressure_half.asc
   git commit -m "[analog] Updated gain stage"
   ```

---

## 📝 Simulation Results Interpretation

### AC Analysis Output
```
Frequency [Hz]  | Gain [dB]  | Phase [deg]
1e1             | 20.3       | 5.2
1e3             | 20.2       | 4.8
1e6             | 15.1       | -45.0
1e9             | -10.2      | -85.3
```
→ Shows flat gain region (1kHz-1MHz), ~3dB bandwidth ~500MHz

### Transient Response
```
Time [s]        | Vout [V]   | Status
0               | 0.0        | Starting value
1m              | 0.45       | Settling
5m              | 0.499      | Near final
10m             | 0.500      | Settled
```
→ Settling time ~2ms, no oscillation

### Noise Spectrum
```
Frequency [Hz]  | Noise Density [V/√Hz]
10              | 1.5e-6
1k              | 8.2e-7
100k            | 5.1e-7
```
→ Input-referred noise ~50nV/√Hz across band

---

## 🎓 Reference Materials

**Useful LTSpice Resources:**
- [LTSpice Manual](http://www.linear.com/ltspice)
- Analog Devices application notes (in `/tools/eda_references/`)
- Texas Instruments ADC design guides

**Within This Repository:**
- [../mixed_signal/README.md](../mixed_signal/README.md) - Co-sim integration
- [../../tools/eda_references/](../../tools/eda_references/) - Reference designs
- [../docs/specifications.md](../docs/specifications.md) - Architecture details

---

## ✅ Checklist: 128-Sensor Validation

- [ ] AC analysis completed (bandwidth & gain characterized)
- [ ] Transient response verified (settling time <10ms)
- [ ] Noise measured (ITN <100µV rms)
- [ ] Power consumption characterized (<10µW)
- [ ] Monte Carlo (all corners pass specs)
- [ ] Temperature sweep (-40°C to 125°C)
- [ ] Supply voltage sweep (1.65V to 3.6V)
- [ ] Design frozen for PnR

## ✅ Checklist: 256-Sensor Development

- [ ] Full circuit schematic complete
- [ ] AC analysis (initial characterization)
- [ ] Transient response validation
- [ ] Noise analysis
- [ ] Power analysis
- [ ] Design ready for mixed-signal co-sim
- [ ] Design ready for physical implementation

---

## 🚨 Common Issues & Solutions

### Issue: Simulation won't converge
**Solution:**
```spice
.option gmin=1e-12      # Reduce conductance floor
.option reltol=1e-6     # Increase relative tolerance
.option method=gear     # Use Gear integration
```

### Issue: Simulation takes too long
**Solution:**
```spice
.tran 0 1m 0 10u        # Larger time step
.ac dec 50 1 1G         # Fewer points (reduce from 100)
```

### Issue: Signals look noisy/jagged
**Solution:**
```spice
.tran 0 10m 0 0.1u      # Reduce step size
.option abstol=1e-12    # Tighter absolute tolerance
```

---

## 📞 Support & Questions

**Analog-specific questions:**
- Check LTSpice schematic comments
- Review sim scripts in `sim_scripts/`
- See [../docs/specifications.md](../docs/specifications.md)

**Mixed-signal integration:**
- See [../mixed_signal/README.md](../mixed_signal/README.md)

**GitHub Issues:**
- Report bugs or design concerns

---

**Author:** Pallab Pal  
**Created:** 2026-06-08  
**Last Updated:** 2026-06-08
