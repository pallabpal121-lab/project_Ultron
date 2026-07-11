from pathlib import Path
import re
import shutil


HERE = Path(__file__).resolve().parent
SRC = HERE.parent / "schematics" / "reference_original_128_half_draft.asc"
OUT = HERE.parent / "schematics" / "asic_128_generated_base.asc"
ADC_ASY_SRC = (
    HERE.parent.parent.parent
    / "thesis_16"
    / "analog"
    / "ltspice"
    / "symbols_and_models"
    / "flash_adc_12bit.asy"
)
ADC_ASY_DST = HERE.parent / "schematics" / "flash_adc_12bit.asy"
SELECT_CONTROL_DIR = HERE.parent.parent / "mixed_signal" / "mixed_signal_flow" / "generated" / "control_128_mode"

BASE_NUM_LANES = 8
SENSORS_PER_LANE = 16
BASE_SLOT_S = 1e-6
MODE_SLOT_COUNTS = [16, 32, 64, 128]
MODE_STARTS_S = [0.0]
for _slot_count in MODE_SLOT_COUNTS[:-1]:
    MODE_STARTS_S.append(MODE_STARTS_S[-1] + _slot_count * BASE_SLOT_S)
TOTAL_TIME_S = sum(slot_count * BASE_SLOT_S for slot_count in MODE_SLOT_COUNTS)
TRAN_STOP_S = 250e-6
EDGE_S = 1e-9


R_VALUES = {
    "R1": "1Meg", "R2": "10k", "R3": "10k", "R4": "100k",
    "R5": "1Meg", "R6": "100k", "R7": "10k", "R8": "10k",
    "R9": "10k", "R10": "10k", "R11": "1Meg", "R12": "100k",
    "R13": "1Meg", "R14": "100k", "R15": "10k", "R16": "10k",
    "R17": "10k", "R18": "10k", "R19": "100k", "R20": "1Meg",
    "R21": "1Meg", "R22": "100k", "R23": "10k", "R24": "10k",
    "R25": "10k", "R26": "10k", "R27": "100k", "R28": "1Meg",
    "R29": "1Meg", "R30": "100k", "R31": "10k", "R32": "10k",
}


MODE_CONTROL_BY_DEVICE = {
    "M129": "NOR_M1_M0",
    "M130": "NOT_M1",
    "M131": "NOR_M1_M0",
    "M132": "NAND_M1_M0",
    "M133": "NOR_M1_M0",
    "M134": "NOT_M1",
    "M135": "NOR_M1_M0",
    "M136_not_M135": "NOT_M135",
    "M137_not_M134": "NOT_M134",
    "M138_not_M133": "NOT_M133",
    "M139_not_M132": "NOT_M132",
    "M140_not_M131": "NOT_M131",
    "M141_not_M130": "NOT_M130",
    "M142_not_M129": "NOT_M129",
}


def add_text(lines, x, y, text, directive=False):
    lines.append(f"TEXT {x} {y} Left 2 {'!' if directive else ';'}{text}")


def prepare_adc_symbol():
    if ADC_ASY_SRC.exists():
        shutil.copy2(ADC_ASY_SRC, ADC_ASY_DST)
    if not ADC_ASY_DST.exists():
        return
    lines = ADC_ASY_DST.read_text(encoding="ascii", errors="ignore").splitlines()
    patched = []
    skip_next_gnd_pin_name = False
    for line in lines:
        if line.startswith("SYMATTR ModelFile "):
            patched.append("SYMATTR ModelFile ..\\models\\flash_adc_12bit.sub")
            continue
        if line == "PIN 0 176 BOTTOM 8":
            skip_next_gnd_pin_name = True
            patched.append(line)
            continue
        if skip_next_gnd_pin_name and line == "PINATTR PinName GND":
            skip_next_gnd_pin_name = False
            continue
        if skip_next_gnd_pin_name and line.startswith("PINATTR "):
            skip_next_gnd_pin_name = False
        if line.startswith("WINDOW 3 "):
            patched.append("WINDOW 3 0 0 Invisible 0")
        else:
            patched.append(line)
    ADC_ASY_DST.write_text("\n".join(patched) + "\n", encoding="ascii")


def select_slot(sensor_idx, mode):
    slot_count = SENSORS_PER_LANE * (2 ** mode)
    slot = sensor_idx % slot_count
    return slot, slot_count


def format_time(value):
    return f"{value:.12e}"


def pwl_from_mode_values(values):
    points = [(0.0, values[0])]
    for mode in range(1, len(values)):
        start = MODE_STARTS_S[mode]
        points.append((start - EDGE_S, values[mode - 1]))
        points.append((start, values[mode]))
    final_end = MODE_STARTS_S[-1] + MODE_SLOT_COUNTS[-1] * BASE_SLOT_S
    points.append((final_end - EDGE_S, values[-1]))
    points.append((TRAN_STOP_S, values[-1]))
    return "PWL(" + " ".join(f"{spice_time(t)} {v:g}" for t, v in points) + ")"


def spice_time(value):
    if value == 0:
        return "0"
    return f"{value * 1e6:.9g}u"


def is_lane_active(lane_idx, mode):
    if mode == 0:
        return True
    elif mode == 1:
        return lane_idx % 2 == 0
    elif mode == 2:
        return lane_idx % 4 == 0
    elif mode == 3:
        return lane_idx == 0
    return False


def build_select_control_files():
    SELECT_CONTROL_DIR.mkdir(parents=True, exist_ok=True)
    for sensor_idx in range(BASE_NUM_LANES * SENSORS_PER_LANE):
        events = []
        for mode in range(4):
            lane_idx = sensor_idx // SENSORS_PER_LANE
            if not is_lane_active(lane_idx, mode):
                continue
            slot_idx, slot_count = select_slot(sensor_idx, mode)
            mode_start = MODE_STARTS_S[mode]
            slot_w = BASE_SLOT_S
            edge = min(EDGE_S, slot_w / 20)
            t1 = mode_start + slot_idx * slot_w
            t2 = mode_start + (slot_idx + 1) * slot_w
            if t1 <= 0:
                events.append((0.0, 1.8))
            else:
                events.append((t1 - edge, 0.0))
                events.append((t1, 1.8))
            events.append((t2 - edge, 1.8))
            events.append((t2, 0.0))

        events.sort(key=lambda item: item[0])
        if not events or events[0][0] > 0:
            events.insert(0, (0.0, 0.0))
        if events[-1][0] < TRAN_STOP_S:
            events.append((TRAN_STOP_S, 0.0))

        lines = [f"{format_time(t)} {value:.1f}" for t, value in events]
        (SELECT_CONTROL_DIR / f"sel{sensor_idx:03d}.txt").write_text("\n".join(lines) + "\n", encoding="ascii")


def nmos_pin_points(x, y, rot):
    if rot == "R90":
        return {
            "D": (x, y + 48),
            "G": (x - 80, y),
            "S": (x - 96, y + 48),
        }
    if rot == "R270":
        return {
            "D": (x, y - 48),
            "G": (x + 80, y),
            "S": (x + 96, y - 48),
        }
    if rot == "R180":
        return {
            "D": (x - 48, y),
            "G": (x, y - 80),
            "S": (x - 48, y - 96),
        }
    return {
        "D": (x + 48, y),
        "G": (x, y + 80),
        "S": (x + 48, y + 96),
    }


def add_voltage_source(lines, x, y, inst, value, node):
    lines.append(f"SYMBOL voltage {x} {y} R0")
    lines.append("WINDOW 3 0 0 Invisible 0")
    lines.append("WINDOW 123 0 0 Left 0")
    lines.append("WINDOW 39 0 0 Left 0")
    lines.append(f"SYMATTR InstName {inst}")
    lines.append(f"SYMATTR Value {value}")
    lines.append(f"FLAG {x} {y + 16} {node}")
    lines.append(f"FLAG {x} {y + 96} 0")


def add_connected_voltage_source(lines, x, pin_x, pin_y, inst, value, node):
    lines.append(f"FLAG {pin_x} {pin_y} {node}")


def adc_pin_flags(lines, x, y, lane):
    lines.append(f"FLAG {x - 96} {y} AFE_L{lane:02d}_OUT")
    lines.append(f"FLAG {x} {y + 176} 0")
    lines.append(f"WIRE {x + 128} {y} {x + 240} {y}")
    lines.append(f"FLAG {x + 240} {y} ADC_L{lane:02d}_CODE")
    bit_offsets = [
        ("B11", -144), ("B10", -120), ("B9", -96), ("B8", -72),
        ("B7", -48), ("B6", -24), ("B5", 24), ("B4", 48),
        ("B3", 72), ("B2", 96), ("B1", 120), ("B0", 144),
    ]
    for bit, yoff in bit_offsets:
        lines.append(f"WIRE {x + 128} {y + yoff} {x + 240} {y + yoff}")
        lines.append(f"FLAG {x + 240} {y + yoff} ADC_L{lane:02d}_{bit}")


def build_completed_asc():
    raw_lines = SRC.read_text(encoding="ascii", errors="ignore").splitlines()
    out_lines = []
    extra_lines = []
    pending_res_value = None
    pending_voltage_value = None
    current_nmos = None
    nmos_symbols = {}
    adc_symbols = []

    for line in raw_lines:
        flash_match = re.match(r"SYMBOL .*flash_adc_12bit\s+(-?\d+)\s+(-?\d+)\s+(\S+)", line)
        if flash_match:
            x, y, rot = flash_match.groups()
            x_i, y_i = int(x), int(y)
            adc_symbols.append((x_i, y_i, rot))
            out_lines.append(f"SYMBOL flash_adc_12bit {x_i} {y_i} {rot}")
            continue

        nmos_match = re.match(r"SYMBOL nmos\s+(-?\d+)\s+(-?\d+)\s+(\S+)", line)
        if nmos_match:
            x, y, rot = nmos_match.groups()
            current_nmos = (int(x), int(y), rot)
            out_lines.append(line)
            out_lines.append("WINDOW 3 0 0 Invisible 0")
            continue

        inst_match = re.match(r"SYMATTR InstName (.+)", line)
        if inst_match:
            inst = inst_match.group(1)
            out_lines.append(line)
            if current_nmos:
                nmos_symbols[inst] = current_nmos
                if re.fullmatch(r"M\d+", inst):
                    mnum = int(inst[1:])
                    if 1 <= mnum <= 128:
                        out_lines.append("SYMATTR Value NMOS128")
                    elif mnum >= 129:
                        out_lines.append("SYMATTR Value NMOS128")
                elif inst in MODE_CONTROL_BY_DEVICE:
                    out_lines.append("SYMATTR Value NMOS128")
                current_nmos = None
            if inst in R_VALUES:
                pending_res_value = R_VALUES[inst]
            elif re.fullmatch(r"V[1-8]", inst):
                pending_voltage_value = "1.8"
            continue

        if line.startswith("SYMATTR Value "):
            # Replace the custom logic-model names on M129..M135 with the real NMOS model.
            if line.strip().startswith("SYMATTR Value NMOS_"):
                continue
            if pending_res_value or pending_voltage_value:
                continue

        out_lines.append(line)

        next_is_attr_boundary = line.startswith("SYMBOL ") or line.startswith("TEXT ") or line.startswith("FLAG ")
        if next_is_attr_boundary:
            pending_res_value = None
            pending_voltage_value = None

        if pending_res_value and line.startswith("SYMATTR InstName"):
            out_lines.append(f"SYMATTR Value {pending_res_value}")
            pending_res_value = None
        if pending_voltage_value and line.startswith("SYMATTR InstName"):
            out_lines.append(f"SYMATTR Value {pending_voltage_value}")
            pending_voltage_value = None

    # The pending insertion logic above is conservative; make a second pass to add missing values
    # after InstName lines that still do not have a Value before the next SYMBOL.
    patched = []
    idx = 0
    while idx < len(out_lines):
        patched.append(out_lines[idx])
        inst_match = re.match(r"SYMATTR InstName (R\d+|V\d+)$", out_lines[idx])
        if inst_match:
            inst = inst_match.group(1)
            value = R_VALUES.get(inst)
            if value is None and re.fullmatch(r"V[1-8]", inst):
                value = "1.8"
            if value:
                lookahead = out_lines[idx + 1: idx + 5]
                if not any(item.startswith("SYMATTR Value ") for item in lookahead):
                    patched.append(f"SYMATTR Value {value}")
        idx += 1
    out_lines = patched

    # Input and select labels for the 128 open NMOS pins.
    sensor_connections = []
    for inst, (x, y, rot) in sorted(
        nmos_symbols.items(),
        key=lambda item: int(item[0][1:].split("_")[0]) if item[0].startswith("M") and item[0][1].isdigit() else 999,
    ):
        if not re.fullmatch(r"M\d+", inst):
            continue
        mnum = int(inst[1:])
        pins = nmos_pin_points(x, y, rot)
        if 1 <= mnum <= 128:
            sensor_idx = mnum - 1
            sensor_connections.append((sensor_idx, pins["G"], pins["S"]))
            gx, gy = pins["G"]
            if sensor_idx % 16 == 0:
                dx, dy = pins["D"]
                extra_lines.append(f"FLAG {dx} {dy} MUX_L{sensor_idx // 16:02d}")
        elif inst in MODE_CONTROL_BY_DEVICE:
            gx, gy = pins["G"]
            extra_lines.append(f"FLAG {gx} {gy} {MODE_CONTROL_BY_DEVICE[inst]}")

    for inst, (x, y, rot) in nmos_symbols.items():
        if inst in MODE_CONTROL_BY_DEVICE and not re.fullmatch(r"M\d+", inst):
            gx, gy = nmos_pin_points(x, y, rot)["G"]
            extra_lines.append(f"FLAG {gx} {gy} {MODE_CONTROL_BY_DEVICE[inst]}")

    # ADC input and code labels sorted by vertical position.
    for lane, (x, y, _rot) in enumerate(sorted(adc_symbols, key=lambda item: item[1])):
        adc_pin_flags(extra_lines, x, y, lane)

    # Visible input and select sources, following the backup 8-sensor reference style.
    for sensor_idx, (gx, gy), (sx, sy) in sensor_connections:
        file_idx = sensor_idx % 8 + 1
        add_connected_voltage_source(
            extra_lines,
            -656,
            sx,
            sy,
            f"VIN{sensor_idx:03d}",
            f'PWL file="..\\\\stimulus\\\\sensor_data\\\\pressure_128\\\\p{sensor_idx:03d}.txt"',
            f"IN{sensor_idx:03d}",
        )
        add_connected_voltage_source(
            extra_lines,
            -488,
            gx,
            gy,
            f"VSEL{sensor_idx:03d}",
            f'PWL file="..\\\\..\\\\mixed_signal\\\\mixed_signal_flow\\\\generated\\\\control_128_mode\\\\sel{sensor_idx:03d}.txt"',
            f"SEL{sensor_idx:03d}",
        )

    mode_sources = [
        ("VM0", "M0", pwl_from_mode_values([0, 1.8, 0, 1.8])),
        ("VM1", "M1", pwl_from_mode_values([0, 0, 1.8, 1.8])),
        ("VMODE", "MODE", pwl_from_mode_values([0, 1, 2, 3])),
        ("VCTRL0", "NOR_M1_M0", pwl_from_mode_values([1.8, 0, 0, 0])),
        ("VCTRL1", "NOT_M1", pwl_from_mode_values([1.8, 1.8, 0, 0])),
        ("VCTRL2", "NAND_M1_M0", pwl_from_mode_values([1.8, 1.8, 1.8, 0])),
        ("VCTRL3", "NOT_M135", pwl_from_mode_values([0, 1.8, 1.8, 1.8])),
        ("VCTRL4", "NOT_M134", pwl_from_mode_values([0, 0, 1.8, 1.8])),
        ("VCTRL5", "NOT_M133", pwl_from_mode_values([0, 1.8, 1.8, 1.8])),
        ("VCTRL6", "NOT_M132", pwl_from_mode_values([0, 0, 0, 1.8])),
        ("VCTRL7", "NOT_M131", pwl_from_mode_values([0, 1.8, 1.8, 1.8])),
        ("VCTRL8", "NOT_M130", pwl_from_mode_values([0, 0, 1.8, 1.8])),
        ("VCTRL9", "NOT_M129", pwl_from_mode_values([0, 1.8, 1.8, 1.8])),
    ]
    for idx, (inst, node, value) in enumerate(mode_sources):
        add_voltage_source(extra_lines, -1680 + (idx % 4) * 200, -960 + (idx // 4) * 160, inst, value, node)

    add_text(extra_lines, -1680, -1040, "MODE CONTROL SOURCES")
    add_text(extra_lines, -1840, -1160, ".model NMOS128 NMOS(Vto=0.5 KP=2m Lambda=0.02 Is=1e-20 Js=1e-20)", directive=True)
    add_text(extra_lines, -1840, -1120, f".tran {spice_time(TRAN_STOP_S)}", directive=True)

    return "\n".join(out_lines + extra_lines) + "\n"


def main():
    prepare_adc_symbol()
    build_select_control_files()
    OUT.write_text(build_completed_asc(), encoding="ascii")
    print(OUT)


if __name__ == "__main__":
    main()
