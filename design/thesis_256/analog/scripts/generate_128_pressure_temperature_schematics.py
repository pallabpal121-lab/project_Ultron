from pathlib import Path
import csv
import re

import build_128_base_schematic as base


HERE = Path(__file__).resolve().parent
DATA_ROOT = Path(r"C:\Users\palla\Downloads\Pallab_Data\Pallab_Data")

PRESSURE_ASC = HERE.parent / "schematics" / "asic_128_pressure_half.asc"
TEMPERATURE_ASC = HERE.parent / "schematics" / "asic_128_temperature_half.asc"

PRESSURE_PWL_DIR = HERE.parent / "stimulus" / "sensor_data" / "pressure_128"
TEMPERATURE_PWL_DIR = HERE.parent / "stimulus" / "sensor_data" / "temperature_128"
PRESSURE_SOURCE_INCLUDE = PRESSURE_PWL_DIR / "pressure_128_sources.cir"
TEMPERATURE_SOURCE_INCLUDE = TEMPERATURE_PWL_DIR / "temperature_128_sources.cir"
SELECT_SOURCE_INCLUDE = base.SELECT_CONTROL_DIR / "select_128_sources.cir"

NUM_SENSORS = base.BASE_NUM_LANES * base.SENSORS_PER_LANE
CSV_VOLTAGE_COLUMN = "TempVoltage(V)"
AFE_FEEDBACK_RESISTORS = ["R3", "R8", "R10", "R16", "R18", "R24", "R26", "R32"]
PRESSURE_FEEDBACK_VALUE = "8.2k"
TEMPERATURE_FEEDBACK_VALUE = "43k"


def sorted_numeric_csvs(folder):
    return sorted(folder.glob("*.csv"), key=lambda path: int(path.stem))


def pressure_sources():
    return sorted_numeric_csvs(DATA_ROOT / "varying_pressure")


def temperature_sources():
    temp_root = DATA_ROOT / "varying_temperature"
    return sorted_numeric_csvs(temp_root / "1") + sorted_numeric_csvs(temp_root / "2")


def read_voltage_csv(path):
    values = []
    with path.open("r", encoding="utf-8-sig", newline="") as handle:
        reader = csv.DictReader(handle)
        if CSV_VOLTAGE_COLUMN not in (reader.fieldnames or []):
            raise ValueError(f"{path} does not contain {CSV_VOLTAGE_COLUMN}")
        for row in reader:
            raw = (row.get(CSV_VOLTAGE_COLUMN) or "").strip()
            if raw:
                values.append(float(raw))
    if not values:
        raise ValueError(f"{path} has no voltage samples")
    return values


def write_normalized_pwl(path, values):
    path.parent.mkdir(parents=True, exist_ok=True)
    if len(values) == 1:
        points = [(0.0, values[0]), (base.TRAN_STOP_S, values[0])]
    else:
        dt = base.TRAN_STOP_S / (len(values) - 1)
        points = [(idx * dt, value) for idx, value in enumerate(values)]
    with path.open("w", encoding="ascii", newline="\n") as handle:
        for time_s, value in points:
            handle.write(f"{time_s:.12e} {value:.6f}\n")


def build_pwl_set(kind, sources, out_dir, prefix):
    if not sources:
        raise FileNotFoundError(f"No {kind} CSV files found under {DATA_ROOT}")

    rows = [
        "sensor_index,source_csv,pwl_file,min_v,max_v,points",
    ]
    for sensor_idx in range(NUM_SENSORS):
        source = sources[sensor_idx % len(sources)]
        values = read_voltage_csv(source)
        target = out_dir / f"{prefix}{sensor_idx:03d}.txt"
        write_normalized_pwl(target, values)
        rows.append(
            ",".join(
                [
                    str(sensor_idx),
                    str(source),
                    str(target),
                    f"{min(values):.6f}",
                    f"{max(values):.6f}",
                    str(len(values)),
                ]
            )
        )

    report = out_dir / f"{kind}_128_sensor_mapping.csv"
    report.write_text("\n".join(rows) + "\n", encoding="utf-8")


import os

def rel_for_ltspice(path):
    return os.path.relpath(path, HERE.parent / "schematics").replace("/", "\\")


def write_sensor_source_include(out_path, pwl_dir, prefix):
    lines = [
        "* Hidden LTspice stimulus sources generated from Pallab_Data CSV files.",
        "* The schematic uses matching INxxx net labels at each sensor NMOS source.",
    ]
    rel_path_prefix = rel_for_ltspice(pwl_dir)
    for sensor_idx in range(NUM_SENSORS):
        lines.append(
            f'VIN{sensor_idx:03d} IN{sensor_idx:03d} 0 '
            f'PWL file="{rel_path_prefix}\\{prefix}{sensor_idx:03d}.txt"'
        )
    out_path.write_text("\n".join(lines) + "\n", encoding="ascii")



def write_select_source_include():
    lines = [
        "* Hidden LTspice select-gate sources for the 128-sensor control pattern.",
        "* The schematic uses matching SELxxx net labels at each sensor NMOS gate.",
    ]
    rel_path_prefix = rel_for_ltspice(base.SELECT_CONTROL_DIR)
    for sensor_idx in range(NUM_SENSORS):
        lines.append(
            f'VSEL{sensor_idx:03d} SEL{sensor_idx:03d} 0 '
            f'PWL file="{rel_path_prefix}\\sel{sensor_idx:03d}.txt"'
        )
    SELECT_SOURCE_INCLUDE.write_text("\n".join(lines) + "\n", encoding="ascii")



def replace_vin_sources(asc_text, pwl_dir, prefix):
    lines = asc_text.splitlines()
    patched = []
    active_vin = None
    for line in lines:
        inst_match = re.match(r"SYMATTR InstName VIN(\d{3})$", line)
        if inst_match:
            active_vin = int(inst_match.group(1))
            patched.append(line)
            continue

        if active_vin is not None and line.startswith("SYMATTR Value PWL file="):
            pwl_path = pwl_dir / f"{prefix}{active_vin:03d}.txt"
            patched.append(f'SYMATTR Value PWL file="{rel_for_ltspice(pwl_path)}"')
            active_vin = None
            continue

        if active_vin is not None and line.startswith("SYMBOL "):
            active_vin = None
        patched.append(line)

    return "\n".join(patched) + "\n"


def append_source_includes(asc_text, sensor_include):
    lines = asc_text.splitlines()
    lines.append(
        "TEXT -1840 -1360 Left 2 ;VIN/VSEL stimulus sources are hidden in included netlist files."
    )
    lines.append(f"TEXT -1840 -1320 Left 2 !.include {rel_for_ltspice(sensor_include)}")
    lines.append(f"TEXT -1840 -1280 Left 2 !.include {rel_for_ltspice(SELECT_SOURCE_INCLUDE)}")
    lines.append("TEXT -1840 -1240 Left 2 !.include ..\\models\\standard.mos")
    lines.append("TEXT -1840 -1200 Left 2 !.include ..\\models\\UniversalOpAmp1.lib")
    lines.append("TEXT -1840 -1160 Left 2 !.include ..\\models\\flash_adc_12bit.sub")
    return "\n".join(lines) + "\n"


def write_variant(out_path, pwl_dir, prefix, feedback_value, sensor_include):
    old_values = base.R_VALUES.copy()
    try:
        for resistor in AFE_FEEDBACK_RESISTORS:
            base.R_VALUES[resistor] = feedback_value
        asc_text = base.build_completed_asc()
    finally:
        base.R_VALUES.clear()
        base.R_VALUES.update(old_values)
    out_path.write_text(append_source_includes(asc_text, sensor_include), encoding="ascii")


def main():
    base.prepare_adc_symbol()
    try:
        base.build_select_control_files()
    except Exception as e:
        print(f"Warning: Could not rebuild select control files: {e}")

    try:
        build_pwl_set("pressure", pressure_sources(), PRESSURE_PWL_DIR, "p")
    except Exception as e:
        print(f"Warning: Could not rebuild pressure PWL files: {e}")
    
    try:
        build_pwl_set("temperature", temperature_sources(), TEMPERATURE_PWL_DIR, "t")
    except Exception as e:
        print(f"Warning: Could not rebuild temperature PWL files: {e}")

    write_sensor_source_include(PRESSURE_SOURCE_INCLUDE, PRESSURE_PWL_DIR, "p")
    write_sensor_source_include(TEMPERATURE_SOURCE_INCLUDE, TEMPERATURE_PWL_DIR, "t")
    write_select_source_include()

    write_variant(
        PRESSURE_ASC,
        PRESSURE_PWL_DIR,
        "p",
        PRESSURE_FEEDBACK_VALUE,
        PRESSURE_SOURCE_INCLUDE,
    )
    write_variant(
        TEMPERATURE_ASC,
        TEMPERATURE_PWL_DIR,
        "t",
        TEMPERATURE_FEEDBACK_VALUE,
        TEMPERATURE_SOURCE_INCLUDE,
    )

    print(PRESSURE_ASC)
    print(TEMPERATURE_ASC)



if __name__ == "__main__":
    main()
