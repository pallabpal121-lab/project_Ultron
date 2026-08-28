# Practical MEMS & Temperature Sensor Models for 256-Sensor ASIC

This folder contains the **physical MEMS transducers, on-chip CMOS temperature sensors, Verilog-A behavioral multi-physics compact models, SPICE subcircuits, 256-element array generators, and fabrication documentation** for practical fabrication and co-integration with the 256-Sensor ASIC.

---

## 📁 Directory Structure

```text
sensors/
├── README.md                                  # This documentation
│
├── mems_pressure/                             # Physical MEMS Pressure Sensors
│   ├── mems_piezoresistive_bridge.sub         # SPICE 4-arm Wheatstone bridge model with TCR/TCS/nonlinearity
│   ├── mems_capacitive_pressure.sub           # SPICE capacitive diaphragm model with C2V readout
│   ├── pressure_sensor_parameters.yaml        # Geometry, material constants (SOI, Young's modulus, piezocoeffs)
│   └── tb_mems_pressure.cir                   # Standalone SPICE characterization testbench
│
├── mems_temperature/                          # CMOS & Integrated Temperature Sensors
│   ├── ptat_bjt_temp_sensor.sub               # Standard CMOS substrate PNP PTAT core (1:8 area ratio)
│   ├── polysilicon_rtd_sensor.sub             # Polysilicon/Platinum RTD model with Callendar-Van Dusen equation
│   ├── temperature_sensor_parameters.yaml     # Thermal coefficients, bias currents, sensitivity specs
│   └── tb_mems_temperature.cir                # Standalone SPICE temperature sweep testbench
│
├── verilog_a/                                 # Multi-Physics Verilog-A Compact Models
│   ├── mems_pressure_sensor.va                # Verilog-A model for Cadence Spectre / AMS Designer / HSPICE
│   └── mems_temperature_sensor.va             # Verilog-A PTAT model for real-time AMS co-simulation
│
├── array_generator/                           # 256-Sensor Full Array Generation
│   ├── generate_256_sensor_array.py           # Python generator with Monte Carlo process/mismatch variations
│   ├── sensor_array_256.cir                   # Generated top-level 256-sensor SPICE netlist (128 P + 128 T)
│   └── sensor_array_256_map.csv               # Spatial coordinates, nominal R0, sensitivity, and pin map
│
├── testbenches/                               # Validation & Characterization Suite
│   ├── run_sensor_characterization.py         # Automated characterization runner & plot generator
│   ├── sensor_characteristics.png             # Output response curves vs Pressure/Temperature & ADC codes
│   └── sensor_characterization_report.txt     # Detailed numeric verification report
│
├── flexible_eskin/                            # Multimodal Flexible E-Skin Touch Models
│   ├── eskin_dual_modal_taxel.sub             # SPICE dual-modal taxel model (PDMS + RTD)
│   ├── eskin_dual_modal_taxel.va              # Verilog-A dual-modal model
│   └── ESKIN_FABRICATION_AND_INTEGRATION_GUIDE.md # Flexible Polyimide/PDMS fabrication guide
│
├── verified_ip_repos/                         # Cloned Silicon-Verified Open-Source Sensor Repos
│   ├── openfasoc_temp_sensor_tapeouts/        # Silicon-verified Sky130/GF180/Intel16 temperature sensor tapeouts
│   ├── sky130_bandgap_ptat_sensor/            # Silicon-verified Sky130 PTAT & Bandgap Reference IP (Xschem & Magic)
│   └── sky130_ptat_reference/                 # Sky130 PTAT temperature core reference & simulation decks
│
└── fabrication/                               # Fabrication & Co-Integration Guide
    ├── FABRICATION_AND_PACKAGING_GUIDE.md     # Bulk SOI DRIE process flow, CMOS-MEMS 2.5D SiP vs monolithic
    └── sensor_interface_specs.yaml            # Pin electrical specifications matching the ASIC AFE inputs
```

---

## 🚀 How to Run & Use

### 1. Run Sensor Verification & Characterization
```bash
python3 sensors/testbenches/run_sensor_characterization.py
```
This validates that:
- **Pressure Sensors (0 - 500 kPa)** output 0.100V to 0.748V, which after AFE gain (2.0x) maps to 0.200V to 1.496V (455 to 3404 LSB in the 12-bit ADC).
- **Temperature Sensors (-40°C to +125°C)** output 0.035V to 0.147V, which after AFE gain (5.0x) maps to 0.175V to 0.735V (397 to 1675 LSB in the 12-bit ADC).

### 2. Regenerate 256-Sensor Array Netlist with Manufacturing Variations
```bash
python3 sensors/array_generator/generate_256_sensor_array.py
```

### 3. Inspect Silicon-Verified Tapeout IP
- Check `sensors/verified_ip_repos/sky130_bandgap_ptat_sensor/schematic/avsdbgp_3V3.sch` and `layout/avsdbgp_3V3.mag` for layout-verified Sky130 PTAT/temperature core designs.
- Check `sensors/verified_ip_repos/openfasoc_temp_sensor_tapeouts/` for tapeout GDS files from Efabless MPW runs.

