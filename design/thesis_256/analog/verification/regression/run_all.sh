#!/usr/bin/env bash
# ===========================================================================
#              ANALOG & MIXED-SIGNAL REGRESSION CONTROLLER
# ===========================================================================
set -e # Stop on error

# Resolve script path
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"

echo "==========================================================================="
# 1. Regenerate Schematics & Netlists
echo "[STEP 1/5] Regenerating base and variant schematics..."
cd "$PROJECT_ROOT/analog/scripts"
python3 build_128_base_schematic.py
python3 generate_128_pressure_temperature_schematics.py

# 2. Run Standalone Analog Simulations
echo "[STEP 2/5] Running standalone pressure and temperature simulations (LTspice under Wine)..."
LTSPICE_EXE="/home/pallab-pal/.wine/drive_c/Program Files/LTC/LTspiceXVII/XVIIx64.exe"
if [ ! -f "$LTSPICE_EXE" ]; then
    echo "Error: LTspice executable not found at: $LTSPICE_EXE"
    exit 1
fi

cd "$PROJECT_ROOT/analog/schematics"
wine "$LTSPICE_EXE" -Run -b asic_128_pressure_half.asc
wine "$LTSPICE_EXE" -Run -b asic_128_temperature_half.asc

# Move generated simulation artifacts to the simulations folder
mv asic_128_pressure_half.raw asic_128_pressure_half.log asic_128_pressure_half.net asic_128_pressure_half.op.raw \
   asic_128_temperature_half.raw asic_128_temperature_half.log asic_128_temperature_half.net asic_128_temperature_half.op.raw \
   "$PROJECT_ROOT/analog/simulations/" || true

# 3. Synchronize files for Docker Mixed-Signal Cosimulation
echo "[STEP 3/5] Syncing mixed-signal simulation scripts to the Docker mount..."
mkdir -p "$PROJECT_ROOT/../thesis_256_mixed_sim/analog/sensor_data"
cp -r "$PROJECT_ROOT/analog/stimulus/sensor_data"/* "$PROJECT_ROOT/../thesis_256_mixed_sim/analog/sensor_data/"
cp -r "$PROJECT_ROOT/mixed_signal/simulation_archive"/* "$PROJECT_ROOT/../thesis_256_mixed_sim/"

# 4. Generate Mixed Netlist & Compile Cosim in Docker
echo "[STEP 4/5] Regenerating mixed netlist & compiling cosim library inside container..."
CONTAINER="iic-osic-tools_xvnc_uid_1000"

# Check if container is running, start if not
if [ "$(docker inspect -f '{{.State.Running}}' $CONTAINER 2>/dev/null)" != "true" ]; then
    echo "Starting stopped container $CONTAINER..."
    docker start $CONTAINER
fi

docker exec -w /foss/designs/thesis_256_mixed_sim $CONTAINER bash -l -c "python3 gen_final_256.py && python3 preprocess.py asic_combined_mixed_256.cir asic_combined_mixed_256_inlined.cir && python3 build_cosim.py"

# Run the 256-sensor Mixed-Signal Simulation
echo "Executing ngspice co-simulation in container (approx 10-15s)..."
docker exec -w /foss/designs/thesis_256_mixed_sim $CONTAINER bash -l -c "ngspice -b asic_combined_mixed_256_inlined.cir"

# Copy generated raw results back from designs directory to mixed_signal archive for local persistence
cp "$PROJECT_ROOT/../thesis_256_mixed_sim/asic_combined_mixed_256.raw" "$PROJECT_ROOT/mixed_signal/simulation_archive/"

# 5. Run Python Spec Verification Checkers
echo "[STEP 5/5] Executing Python spec checkers..."
cd "$PROJECT_ROOT/analog/verification/scripts"
python3 run_analog_regression.py

echo "==========================================================================="
echo "                  REGRESSION COMPLETED SUCCESSFULLY"
echo "==========================================================================="
