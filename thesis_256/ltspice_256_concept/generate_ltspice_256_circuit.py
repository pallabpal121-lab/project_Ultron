from pathlib import Path
import shutil


ROOT = Path(__file__).resolve().parent
SCHEM = ROOT / "schematics"
SRC_SYMBOLS = ROOT.parent / "02_ltspice" / "symbols_and_models"


def add_text(lines, x, y, text, directive=False):
    bang = "!" if directive else ";"
    lines.append(f"TEXT {x} {y} Left 2 {bang}{text}")


def add_flag(lines, x, y, name):
    lines.append(f"FLAG {x} {y} {name}")


def add_wire(lines, x1, y1, x2, y2):
    lines.append(f"WIRE {x1} {y1} {x2} {y2}")


def add_voltage(lines, x, y, inst, value, node):
    lines.append(f"SYMBOL voltage {x} {y} R0")
    lines.append("WINDOW 123 0 0 Left 0")
    lines.append("WINDOW 39 0 0 Left 0")
    lines.append(f"SYMATTR InstName {inst}")
    lines.append(f"SYMATTR Value {value}")
    add_flag(lines, x, y + 16, node)
    add_flag(lines, x, y + 96, "0")


def add_switch(lines, x, y, inst, node_a, node_b, ctrl, model):
    lines.append(f"SYMBOL sw {x} {y} R0")
    lines.append(f"SYMATTR InstName {inst}")
    lines.append(f"SYMATTR Value {model}")
    add_flag(lines, x, y + 16, node_a)
    add_flag(lines, x, y + 96, node_b)
    add_flag(lines, x - 48, y + 80, ctrl)
    add_flag(lines, x - 48, y + 32, "0")


def add_res(lines, x, y, inst, value, top, bottom="0"):
    lines.append(f"SYMBOL res {x} {y} R0")
    lines.append(f"SYMATTR InstName {inst}")
    lines.append(f"SYMATTR Value {value}")
    add_flag(lines, x + 16, y, top)
    add_flag(lines, x + 16, y + 96, bottom)


def add_cap(lines, x, y, inst, value, top, bottom="0"):
    lines.append(f"SYMBOL cap {x} {y} R0")
    lines.append(f"SYMATTR InstName {inst}")
    lines.append(f"SYMATTR Value {value}")
    add_flag(lines, x + 16, y, top)
    add_flag(lines, x + 16, y + 64, bottom)


def add_bvoltage(lines, x, y, inst, value, top, bottom="0"):
    lines.append(f"SYMBOL bvoltage {x} {y} R0")
    lines.append(f"SYMATTR InstName {inst}")
    lines.append(f"SYMATTR Value {value}")
    add_flag(lines, x, y + 16, top)
    add_flag(lines, x, y + 96, bottom)


def add_adc(lines, x, y, inst, in_node, code_node):
    lines.append(f"SYMBOL flash_adc_12bit {x} {y} R0")
    lines.append(f"SYMATTR InstName {inst}")
    add_flag(lines, x - 96, y, in_node)
    add_flag(lines, x, y + 176, "0")
    add_flag(lines, x + 128, y, code_node)
    for idx, bit in enumerate(range(11, -1, -1)):
        pin_y = y + [-144, -120, -96, -72, -48, -24, 24, 48, 72, 96, 120, 144][idx]
        add_flag(lines, x + 128, pin_y, f"{code_node}_B{bit}")


def sensor_source_value(sensor_idx):
    if sensor_idx < 128:
        file_idx = sensor_idx % 8 + 1
        return f'PWL file="..\\..\\03_sensor_data\\pressure\\p{file_idx}.txt"'
    file_idx = (sensor_idx - 128) % 8 + 1
    return f'PWL file="..\\..\\03_sensor_data\\temperature\\t{file_idx}.txt"'


def build_select_inc():
    lines = [
        "* 256-sensor standalone select/mode controls for LTspice.",
        "* These are control sources only; the circuit primitives are drawn in asic_256_analog_circuit.asc.",
        "",
        ".func imod(x, y) { x - y*floor(x/y) }",
        ".func scan_count(m) { if(m < 0.5, imod(floor(time/1u),16), if(m < 1.5, imod(floor(time/1u),32), if(m < 2.5, imod(floor(time/1u),64), imod(floor(time/1u),128)))) }",
        ".func selidx(l,m,c) { if(m < 0.5, l*16 + c, if(m < 1.5, if(l < 8, (l + 8*imod(c,2))*16 + floor(c/2), -1), if(m < 2.5, if(l < 4, (l + 4*imod(c,4))*16 + floor(c/4), -1), if(l < 2, (l + 2*imod(c,8))*16 + floor(c/8), -1)))) }",
        ".func hit(s,l,m,c) { if(abs(selidx(l,m,c)-s) < 0.5, 1, 0) }",
        "",
        "BM0_ON M0_ON 0 V={if(V(MODE) < 0.5,5,0)}",
        "BM1_ON M1_ON 0 V={if(V(MODE) > 0.5, if(V(MODE) < 1.5,5,0),0)}",
        "BM2_ON M2_ON 0 V={if(V(MODE) > 1.5, if(V(MODE) < 2.5,5,0),0)}",
        "BM3_ON M3_ON 0 V={if(V(MODE) > 2.5,5,0)}",
        "",
    ]

    for s in range(256):
        terms = "+".join(
            f"hit({s},{lane},V(MODE),scan_count(V(MODE)))"
            for lane in range(16)
        )
        lines.append(f"BSEL{s:03d} SEL{s:03d} 0 V={{if(({terms}) > 0.5,5,0)}}")

    lines.extend(
        [
            "",
            ".save V(MODE) V(L00_MUX) V(L00_AFE_IN) V(L00_AFE_OUT) V(L00_CODE)",
            ".save V(L01_AFE_IN) V(L08_AFE_IN) V(L15_AFE_IN)",
            ".save V(SEL000) V(SEL015) V(SEL128) V(SEL255)",
        ]
    )
    return "\n".join(lines) + "\n"


def build_schematic():
    lines = ["Version 4.1", "SHEET 1 6200 4050"]

    add_text(lines, -220, -200, "Standalone 256-sensor analog circuit, not a 16-sensor child-module hierarchy")
    add_text(lines, -220, -160, "Visible primitives: 256 sensor voltage sources, 256 mux switches, mode-routing switches, AFE gain sources, ADCs")
    add_text(lines, -220, -104, ".include asic_256_select_controls.inc", True)
    add_text(lines, -220, -64, ".include flash_adc_12bit.sub", True)
    add_text(lines, -220, -24, ".model SW_MUX SW(Ron=10 Roff=1G Vt=2.5 Vh=0.1)", True)
    add_text(lines, -220, 16, ".model SW_MODE SW(Ron=1 Roff=1G Vt=2.5 Vh=0.1)", True)
    add_text(lines, -220, 56, ".tran 0 200u 0 100n uic", True)
    add_text(lines, -220, 96, ".options plotwinsize=0", True)

    add_voltage(
        lines,
        -80,
        200,
        "VMODE",
        "PWL(0 0 49.999u 0 50u 1 99.999u 1 100u 2 149.999u 2 150u 3 200u 3)",
        "MODE",
    )
    add_text(lines, 40, 224, "MODE source: 0, 1, 2, 3 selects the four 256-sensor organizations")

    base_x = -120
    base_y = 520
    dx = 170
    dy = 190
    add_text(lines, base_x, base_y - 80, "Sensor array and first-stage muxes: 16 lanes x 16 sensors/lane = 256 sensor inputs")

    for lane in range(16):
        y = base_y + lane * dy
        add_text(lines, base_x - 165, y + 48, f"Lane L{lane:02d}")
        add_flag(lines, base_x - 80, y + 96, f"L{lane:02d}_MUX")
        for local in range(16):
            sensor = lane * 16 + local
            x = base_x + local * dx
            source_node = f"S{sensor:03d}"
            add_voltage(lines, x, y, f"VS{sensor:03d}", sensor_source_value(sensor), source_node)
            add_switch(lines, x + 72, y, f"SS{sensor:03d}", source_node, f"L{lane:02d}_MUX", f"SEL{sensor:03d}", "SW_MUX")
            add_wire(lines, x, y + 16, x + 72, y + 16)
            if local in (0, 15):
                add_text(lines, x - 8, y - 28, f"S{sensor:03d}")

    route_x = 3000
    route_y = 520
    add_text(lines, route_x, route_y - 80, "Mode-controlled routing matrix from lane mux outputs to active AFE lanes")
    mode_maps = {
        0: [(j, j) for j in range(16)],
        1: [(j + 8 * b, j) for j in range(8) for b in range(2)],
        2: [(j + 4 * b, j) for j in range(4) for b in range(4)],
        3: [(j + 2 * b, j) for j in range(2) for b in range(8)],
    }
    for mode in range(4):
        add_text(lines, route_x + mode * 310, route_y - 32, f"Mode {mode}")
        for idx, (mux_lane, afe_lane) in enumerate(mode_maps[mode]):
            x = route_x + mode * 310
            y = route_y + idx * 112
            add_switch(
                lines,
                x,
                y,
                f"SM{mode}_{idx:02d}",
                f"L{mux_lane:02d}_MUX",
                f"L{afe_lane:02d}_AFE_IN",
                f"M{mode}_ON",
                "SW_MODE",
            )
            if idx < 4:
                add_text(lines, x + 32, y + 32, f"L{mux_lane:02d}->AFE{afe_lane:02d}")

    afe_x = 4450
    afe_y = 520
    add_text(lines, afe_x, afe_y - 80, "AFE and ADC lanes. Inactive AFE inputs are held by input/load resistors.")
    for lane in range(16):
        y = afe_y + lane * 190
        add_text(lines, afe_x - 120, y + 40, f"AFE L{lane:02d}")
        add_res(lines, afe_x, y, f"RIN{lane:02d}", "1Meg", f"L{lane:02d}_AFE_IN")
        add_cap(lines, afe_x + 70, y + 16, f"CIN{lane:02d}", "10p", f"L{lane:02d}_AFE_IN")
        add_bvoltage(lines, afe_x + 170, y, f"BAFE{lane:02d}", f"V=limit(2*V(L{lane:02d}_AFE_IN),0,5)", f"L{lane:02d}_AFE_OUT")
        add_res(lines, afe_x + 245, y, f"RLOAD{lane:02d}", "100k", f"L{lane:02d}_AFE_OUT")
        add_adc(lines, afe_x + 520, y + 48, f"XADC{lane:02d}", f"L{lane:02d}_AFE_OUT", f"L{lane:02d}_CODE")
        if lane in (0, 1, 8, 15):
            add_text(lines, afe_x + 704, y + 72, f"Probe V(L{lane:02d}_AFE_IN), V(L{lane:02d}_AFE_OUT), V(L{lane:02d}_CODE)")

    add_text(lines, -220, 3700, "Mode mapping summary")
    add_text(lines, -220, 3740, "Mode 0: 16 active AFE lanes, each lane scans its own 16 sensors")
    add_text(lines, -220, 3780, "Mode 1: 8 active AFE lanes, each receives two 16-sensor groups")
    add_text(lines, -220, 3820, "Mode 2: 4 active AFE lanes, each receives four 16-sensor groups")
    add_text(lines, -220, 3860, "Mode 3: 2 active AFE lanes, each receives eight 16-sensor groups")
    return "\n".join(lines) + "\n"


def ensure_symbols():
    SCHEM.mkdir(parents=True, exist_ok=True)
    for name in ["sw.asy", "flash_adc_12bit.asy", "flash_adc_12bit.sub"]:
        src = SRC_SYMBOLS / name
        dst = SCHEM / name
        if src.exists():
            shutil.copy2(src, dst)

    bvoltage = SCHEM / "bvoltage.asy"
    bvoltage.write_text(
        "\n".join(
            [
                "Version 4",
                "SymbolType CELL",
                "CIRCLE Normal -32 16 32 80",
                "LINE Normal 0 16 0 96",
                "TEXT 0 48 Center 2 B",
                "WINDOW 0 40 16 Left 2",
                "WINDOW 3 40 88 Left 2",
                "SYMATTR Prefix B",
                "SYMATTR Value V=0",
                "PIN 0 16 NONE 8",
                "PINATTR PinName +",
                "PINATTR SpiceOrder 1",
                "PIN 0 96 NONE 8",
                "PINATTR PinName -",
                "PINATTR SpiceOrder 2",
            ]
        )
        + "\n",
        encoding="ascii",
    )


def main():
    ensure_symbols()
    (SCHEM / "asic_256_select_controls.inc").write_text(build_select_inc(), encoding="ascii")
    (SCHEM / "asic_256_analog_circuit.asc").write_text(build_schematic(), encoding="ascii")
    print(SCHEM / "asic_256_analog_circuit.asc")


if __name__ == "__main__":
    main()
