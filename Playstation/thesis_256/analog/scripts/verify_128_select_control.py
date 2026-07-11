from pathlib import Path
import csv
import bisect
import re


HERE = Path(__file__).resolve().parent
CONTROL_DIR = HERE.parent.parent / "mixed_signal" / "mixed_signal_flow" / "generated" / "control_128_mode"
REPORT = HERE.parent / "simulations" / "select_control_128_report.txt"
CSV_REPORT = HERE.parent / "simulations" / "select_control_128_verification.csv"
MODE_CSV_REPORT = HERE.parent / "simulations" / "mode_control_128_verification.csv"
NETLIST_CANDIDATES = [
    HERE.parent / "schematics" / "asic_128_generated_base.net",
    HERE.parent / "schematics" / "asic_128_pressure_half.net",
    HERE.parent / "schematics" / "asic_128_temperature_half.net",
    HERE.parent / "simulations" / "asic_128_generated_base.net",
    HERE.parent / "simulations" / "asic_128_pressure_half.net",
    HERE.parent / "simulations" / "asic_128_temperature_half.net",
]

SENSOR_COUNT = 128
BASE_SLOT_S = 1e-6
MODE_GROUP_SIZES = [16, 32, 64, 128]
MODE_START_S = [0.0, 16e-6, 48e-6, 112e-6]
MODE_END_S = [16e-6, 48e-6, 112e-6, 240e-6]

EXPECTED_MODE_CONTROLS = {
    "VM0": ("M0", [0, 1.8, 0, 1.8]),
    "VM1": ("M1", [0, 0, 1.8, 1.8]),
    "VMODE": ("MODE", [0, 1, 2, 3]),
    "VCTRL0": ("NOR_M1_M0", [1.8, 0, 0, 0]),
    "VCTRL1": ("NOT_M1", [1.8, 1.8, 0, 0]),
    "VCTRL2": ("NAND_M1_M0", [1.8, 1.8, 1.8, 0]),
    "VCTRL3": ("NOT_M135", [0, 1.8, 1.8, 1.8]),
    "VCTRL4": ("NOT_M134", [0, 0, 1.8, 1.8]),
    "VCTRL5": ("NOT_M133", [0, 1.8, 1.8, 1.8]),
    "VCTRL6": ("NOT_M132", [0, 0, 0, 1.8]),
    "VCTRL7": ("NOT_M131", [0, 1.8, 1.8, 1.8]),
    "VCTRL8": ("NOT_M130", [0, 0, 1.8, 1.8]),
    "VCTRL9": ("NOT_M129", [0, 1.8, 1.8, 1.8]),
}


def parse_pwl(path):
    points = []
    for raw in path.read_text(encoding="ascii").splitlines():
        raw = raw.strip()
        if not raw or raw.startswith("*"):
            continue
        time_s, value = raw.split()[:2]
        points.append((float(time_s), float(value)))
    if not points:
        raise ValueError(f"{path} has no PWL points")
    points.sort()
    return points


def value_at(points, t_s):
    times = [point[0] for point in points]
    idx = bisect.bisect_right(times, t_s) - 1
    if idx < 0:
        return points[0][1]
    if idx >= len(points) - 1:
        return points[-1][1]
    t0, v0 = points[idx]
    t1, v1 = points[idx + 1]
    if t1 == t0:
        return v1
    ratio = (t_s - t0) / (t1 - t0)
    return v0 + ratio * (v1 - v0)


def parse_spice_time(token):
    multipliers = {
        "f": 1e-15,
        "p": 1e-12,
        "n": 1e-9,
        "u": 1e-6,
        "m": 1e-3,
        "k": 1e3,
        "meg": 1e6,
        "g": 1e9,
        "t": 1e12,
    }
    match = re.fullmatch(r"([-+]?\d+(?:\.\d+)?(?:e[-+]?\d+)?)([A-Za-z]*)", token)
    if not match:
        raise ValueError(f"Bad SPICE time token: {token}")
    return float(match.group(1)) * multipliers.get(match.group(2).lower(), 1.0)


def parse_pwl_expr(expr):
    match = re.search(r"PWL\((.*)\)", expr)
    if not match:
        raise ValueError(f"No PWL expression found: {expr}")
    tokens = match.group(1).split()
    if len(tokens) % 2:
        raise ValueError(f"Odd token count in PWL expression: {expr}")
    return [
        (parse_spice_time(tokens[idx]), float(tokens[idx + 1]))
        for idx in range(0, len(tokens), 2)
    ]


def mode_controls_from_netlist():
    netlist = next((path for path in NETLIST_CANDIDATES if path.exists()), None)
    if netlist is None:
        raise FileNotFoundError(
            "Netlist not found. Checked: "
            + ", ".join(str(path) for path in NETLIST_CANDIDATES)
        )
    controls = {}
    for raw in netlist.read_text(encoding="ascii", errors="ignore").splitlines():
        parts = raw.split(maxsplit=3)
        if len(parts) == 4 and parts[0] in EXPECTED_MODE_CONTROLS:
            controls[parts[0]] = parse_pwl_expr(parts[3])
    missing = sorted(set(EXPECTED_MODE_CONTROLS) - set(controls))
    if missing:
        raise ValueError(f"Missing mode control sources in netlist: {', '.join(missing)}")
    return controls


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


def expected_active(slot, group_size, mode):
    return [
        sensor
        for sensor in range(SENSOR_COUNT)
        if sensor % group_size == slot and is_lane_active(sensor // 16, mode)
    ]


def sensor_names(values):
    return " ".join(f"s{value}" for value in values)


def main():
    missing = [
        CONTROL_DIR / f"sel{sensor:03d}.txt"
        for sensor in range(SENSOR_COUNT)
        if not (CONTROL_DIR / f"sel{sensor:03d}.txt").exists()
    ]
    if missing:
        raise FileNotFoundError(f"Missing {len(missing)} select files; first missing: {missing[0]}")

    pwls = [parse_pwl(CONTROL_DIR / f"sel{sensor:03d}.txt") for sensor in range(SENSOR_COUNT)]
    rows = []
    failures = []

    for mode, group_size in enumerate(MODE_GROUP_SIZES):
        start_s = MODE_START_S[mode]
        slot_count = group_size
        for slot in range(slot_count):
            sample_s = start_s + (slot + 0.5) * BASE_SLOT_S
            expected = expected_active(slot, group_size, mode)
            actual = [
                sensor
                for sensor, points in enumerate(pwls)
                if value_at(points, sample_s) >= 1.2
            ]
            passed = actual == expected
            if not passed:
                failures.append((mode, slot, expected, actual))
            rows.append(
                {
                    "mode": mode,
                    "slot": slot,
                    "sample_time_us": f"{sample_s * 1e6:.3f}",
                    "expected_count": len(expected),
                    "actual_count": len(actual),
                    "expected": sensor_names(expected),
                    "actual": sensor_names(actual),
                    "result": "PASS" if passed else "FAIL",
                }
            )

    mode_controls = mode_controls_from_netlist()
    mode_samples = [
        MODE_START_S[mode] + (MODE_END_S[mode] - MODE_START_S[mode]) / 2
        for mode in range(4)
    ]
    mode_rows = []
    mode_failures = []
    for source_name, (node, expected_values) in EXPECTED_MODE_CONTROLS.items():
        points = mode_controls[source_name]
        for mode, sample_s in enumerate(mode_samples):
            expected = expected_values[mode]
            actual = value_at(points, sample_s)
            passed = abs(actual - expected) < 0.05
            if not passed:
                mode_failures.append((source_name, node, mode, expected, actual))
            mode_rows.append(
                {
                    "source": source_name,
                    "node": node,
                    "mode": mode,
                    "sample_time_us": f"{sample_s * 1e6:.3f}",
                    "expected_v": f"{expected:.3f}",
                    "actual_v": f"{actual:.3f}",
                    "result": "PASS" if passed else "FAIL",
                }
            )

    with CSV_REPORT.open("w", newline="", encoding="ascii") as handle:
        writer = csv.DictWriter(handle, fieldnames=list(rows[0].keys()))
        writer.writeheader()
        writer.writerows(rows)

    with MODE_CSV_REPORT.open("w", newline="", encoding="ascii") as handle:
        writer = csv.DictWriter(handle, fieldnames=list(mode_rows[0].keys()))
        writer.writeheader()
        writer.writerows(mode_rows)

    lines = []
    lines.append("128-sensor select-control verification")
    lines.append("")
    lines.append("Expected concept:")
    lines.append("Mode 0: t1=s0,s16,s32,s48,s64,s80,s96,s112; repeats after 16 slots")
    lines.append("Mode 1: t1=s0,s32,s64,s96; repeats after 32 slots")
    lines.append("Mode 2: t1=s0,s64; repeats after 64 slots")
    lines.append("Mode 3: t1=s0; repeats after 128 slots")
    lines.append("")
    lines.append("Mode windows with base slot t=1us:")
    lines.append("Mode 0: 0us to 16us")
    lines.append("Mode 1: 16us to 48us")
    lines.append("Mode 2: 48us to 112us")
    lines.append("Mode 3: 112us to 240us")
    lines.append("")
    lines.append(f"Checked slots: {len(rows)}")
    lines.append(f"Failures: {len(failures)}")
    lines.append(f"Checked mode-control samples: {len(mode_rows)}")
    lines.append(f"Mode-control failures: {len(mode_failures)}")
    lines.append("")
    if failures or mode_failures:
        lines.append("First failures:")
        for mode, slot, expected, actual in failures[:10]:
            lines.append(
                f"mode {mode}, slot {slot}: expected [{sensor_names(expected)}], actual [{sensor_names(actual)}]"
            )
        for source_name, node, mode, expected, actual in mode_failures[:10]:
            lines.append(
                f"{source_name} ({node}), mode {mode}: expected {expected} V, actual {actual:.3f} V"
            )
    else:
        lines.append("PASS: every sampled select slot and mode-control signal matches the expected values.")
    lines.append("")
    lines.append("Detailed CSV:")
    lines.append(str(CSV_REPORT))
    lines.append(str(MODE_CSV_REPORT))
    lines.append("")
    lines.append("First slots:")
    for row in rows[:8]:
        lines.append(
            f"mode {row['mode']} slot {row['slot']} @ {row['sample_time_us']}us: {row['actual']}"
        )
    lines.append("")
    lines.append("Mode-control samples:")
    for row in mode_rows:
        if row["source"] in {"VM0", "VM1", "VMODE", "VCTRL0", "VCTRL1", "VCTRL2"}:
            lines.append(
                f"{row['source']} {row['node']} mode {row['mode']} @ {row['sample_time_us']}us: {row['actual_v']} V {row['result']}"
            )

    REPORT.write_text("\n".join(lines) + "\n", encoding="ascii")

    print(lines[0])
    print(f"Checked slots: {len(rows)}")
    print(f"Failures: {len(failures)}")
    print(f"Checked mode-control samples: {len(mode_rows)}")
    print(f"Mode-control failures: {len(mode_failures)}")
    print("PASS" if not failures and not mode_failures else "FAIL")
    print(REPORT)
    print(CSV_REPORT)
    print(MODE_CSV_REPORT)


if __name__ == "__main__":
    main()
