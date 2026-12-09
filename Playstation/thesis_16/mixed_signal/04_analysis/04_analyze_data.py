#!/usr/bin/env python3
"""Comprehensive data analysis for the 16-sensor mixed-signal ASIC.

Analyzes adc_samples.csv and pwm_output.csv to produce:
- Per-mode ADC statistics (min/max/mean/std/dynamic range)
- Mode transition detection and settling time analysis
- PWM correlation analysis (ADC-to-PWM threshold detection)
- Signal quality metrics (SNR, monotonicity, stability)
- Markdown analysis report with embedded figures

Usage:
    python3 analyze_data.py                              # Analyze from default paths
    python3 analyze_data.py --adc path/adc.csv           # Custom ADC file
    python3 analyze_data.py --pwm path/pwm.csv           # Custom PWM file
    python3 analyze_data.py --output path/to/output_dir  # Custom output directory
"""

import argparse
import csv
import math
import sys
from pathlib import Path
from collections import Counter
from datetime import datetime
from typing import Dict, List, Optional

try:
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt
    import matplotlib.ticker as ticker
    HAS_MATPLOTLIB = True
except ImportError:
    HAS_MATPLOTLIB = False
    print("WARNING: matplotlib not available. Plots will be skipped.")


# ====================================================================
# Data loading
# ====================================================================

REPORT_DIR = Path(__file__).resolve().parent
MIXED_SIGNAL_DIR = REPORT_DIR.parent
ADC_DIR = MIXED_SIGNAL_DIR / "02_adc_interface"
PWM_DIR = MIXED_SIGNAL_DIR / "03_pwm_closed_loop"


def find_csv(name, explicit, search_dirs):
    # type: (str, Optional[str], List[Path]) -> Path
    if explicit:
        p = Path(explicit)
        if p.exists():
            return p
        raise FileNotFoundError("Not found: {}".format(p))
    for d in search_dirs:
        p = d / name
        if p.exists():
            return p
    raise FileNotFoundError("Cannot find {}. Searched: {}".format(name, search_dirs))


def load_adc(path: Path) -> List[Dict]:
    with path.open("r", encoding="utf-8") as f:
        return list(csv.DictReader(f))


def load_pwm(path):
    with path.open("r", encoding="utf-8") as f:
        return list(csv.DictReader(f))


# ====================================================================
# 4a. ADC statistics per mode
# ====================================================================

def compute_statistics(values: List[int]) -> Dict:
    """Compute min, max, mean, std dev, and dynamic range for integer ADC codes."""
    if not values:
        return {"min": 0, "max": 0, "mean": 0.0, "std": 0.0, "range": 0, "n": 0}
    n = len(values)
    mean = sum(values) / n
    variance = sum((v - mean) ** 2 for v in values) / n
    std = math.sqrt(variance)
    return {
        "min": min(values),
        "max": max(values),
        "mean": round(mean, 2),
        "std": round(std, 2),
        "range": max(values) - min(values),
        "n": n,
    }


def adc_statistics_per_mode(adc_rows: List[Dict]) -> Dict:
    """Split ADC data at mode switch and compute per-channel statistics."""
    # Detect mode switch: find first sample where U1 channels drop below CMOS isolation floor (<= 64 LSB / < 52 mV)
    iso_floor = 64
    mode_switch_idx = len(adc_rows)
    for i, row in enumerate(adc_rows):
        if i > 5 and int(row["pressure_u1_code"]) <= iso_floor and int(row["temperature_u1_code"]) <= iso_floor:
            # Check if it stays below floor for at least 3 consecutive samples
            if all(int(adc_rows[j]["pressure_u1_code"]) <= iso_floor and int(adc_rows[j]["temperature_u1_code"]) <= iso_floor for j in range(i, min(i + 3, len(adc_rows)))):
                mode_switch_idx = i
                break

    channels = ["pressure_u2_code", "pressure_u1_code", "temperature_u2_code", "temperature_u1_code"]
    result = {"mode_switch_sample": mode_switch_idx, "mode_switch_time_us": mode_switch_idx * 1.0}

    for ch in channels:
        m0_vals = [int(adc_rows[i][ch]) for i in range(mode_switch_idx)]
        m1_vals = [int(adc_rows[i][ch]) for i in range(mode_switch_idx, len(adc_rows))]
        result[f"{ch}_mode0"] = compute_statistics(m0_vals)
        result[f"{ch}_mode1"] = compute_statistics(m1_vals)
        result[f"{ch}_all"] = compute_statistics(m0_vals + m1_vals)

    return result


# ====================================================================
# 4b. Mode transition analysis
# ====================================================================

def mode_transition_analysis(adc_rows: List[Dict]) -> Dict:
    """Detect mode transition and measure settling time."""
    n = len(adc_rows)
    transition_sample = None
    p_u1_codes = [int(r["pressure_u1_code"]) for r in adc_rows]
    t_u1_codes = [int(r["temperature_u1_code"]) for r in adc_rows]

    # Find first sample where both U1 channels are isolated (<= 64 LSB / < 52 mV)
    iso_floor = 64
    for i in range(1, n):
        if p_u1_codes[i] <= iso_floor and t_u1_codes[i] <= iso_floor:
            if i + 2 < n and p_u1_codes[i + 1] <= iso_floor and t_u1_codes[i + 1] <= iso_floor and p_u1_codes[i + 2] <= iso_floor and t_u1_codes[i + 2] <= iso_floor:
                transition_sample = i
                break

    if transition_sample is None:
        return {"detected": False, "message": "No mode transition detected"}

    # Pre-transition U1 average (last 10 samples of mode 0)
    pre_start = max(0, transition_sample - 10)
    pre_p_u1_avg = sum(p_u1_codes[pre_start:transition_sample]) / max(1, transition_sample - pre_start)
    pre_t_u1_avg = sum(t_u1_codes[pre_start:transition_sample]) / max(1, transition_sample - pre_start)

    # Settling: how many samples until U2 channels stabilize after transition
    p_u2_codes = [int(r["pressure_u2_code"]) for r in adc_rows]
    t_u2_codes = [int(r["temperature_u2_code"]) for r in adc_rows]

    # Check settling of P_U2 after mode switch (variance drops below threshold)
    settling_window = 10
    settling_sample = None
    for i in range(transition_sample, min(n - settling_window, n)):
        window = p_u2_codes[i:i + settling_window]
        window_var = sum((v - sum(window)/len(window))**2 for v in window) / len(window)
        if window_var < 50000:  # Relatively stable
            settling_sample = i
            break

    settling_time_us = (settling_sample - transition_sample) if settling_sample else None

    return {
        "detected": True,
        "transition_sample": transition_sample,
        "transition_time_us": float(adc_rows[transition_sample]["time_s"]) * 1e6,
        "pre_transition_p_u1_avg": round(pre_p_u1_avg, 1),
        "pre_transition_t_u1_avg": round(pre_t_u1_avg, 1),
        "post_transition_p_u1": p_u1_codes[transition_sample],
        "post_transition_t_u1": t_u1_codes[transition_sample],
        "settling_time_samples": settling_time_us,
        "settling_time_us": settling_time_us,
        "u1_isolation_verified": all(p_u1_codes[i] <= iso_floor and t_u1_codes[i] <= iso_floor for i in range(transition_sample + 2, n)),
    }


# ====================================================================
# 4c. PWM correlation analysis
# ====================================================================

def pwm_correlation_analysis(adc_rows: List[Dict], pwm_rows: List[Dict]) -> Dict:
    """Correlate PWM on/off with ADC code values."""
    n = min(len(adc_rows), len(pwm_rows))

    channels = [
        ("pressure_u2_code", 0),
        ("pressure_u1_code", 1),
        ("temperature_u2_code", 2),
        ("temperature_u1_code", 3),
    ]

    results = {}
    for ch_name, pwm_bit_idx in channels:
        on_codes = []
        off_codes = []
        for i in range(n):
            code = int(adc_rows[i][ch_name])
            pwm_bits = pwm_rows[i]["pwm_out"].zfill(4)
            bit_val = int(pwm_bits[3 - pwm_bit_idx])
            if bit_val == 1:
                on_codes.append(code)
            else:
                off_codes.append(code)

        # Estimate threshold: midpoint between max-off and min-on
        if on_codes and off_codes:
            threshold = (max(off_codes) + min(on_codes)) / 2
        elif on_codes:
            threshold = min(on_codes) - 1
        elif off_codes:
            threshold = max(off_codes) + 1
        else:
            threshold = 0

        results[ch_name] = {
            "pwm_on_count": len(on_codes),
            "pwm_off_count": len(off_codes),
            "on_code_stats": compute_statistics(on_codes),
            "off_code_stats": compute_statistics(off_codes),
            "estimated_threshold": round(threshold, 1),
            "duty_cycle_pct": round(100 * len(on_codes) / max(1, n), 1),
        }

    # PWM pattern frequency analysis
    patterns = Counter(r["pwm_out"] for r in pwm_rows[:n])
    results["pattern_distribution"] = dict(patterns.most_common(10))

    return results


# ====================================================================
# 4d. Signal quality metrics
# ====================================================================

def signal_quality_metrics(adc_rows: List[Dict]) -> Dict:
    """Compute SNR, monotonicity, and stability metrics."""
    results = {}

    channels = ["pressure_u2_code", "pressure_u1_code", "temperature_u2_code", "temperature_u1_code"]

    for ch in channels:
        codes = [int(r[ch]) for r in adc_rows]
        n = len(codes)

        # SNR estimate: ratio of signal power to noise power
        # Use difference between consecutive samples as noise estimate
        if n > 1:
            diffs = [codes[i] - codes[i-1] for i in range(1, n)]
            signal_power = sum(c**2 for c in codes) / n
            noise_power = sum(d**2 for d in diffs) / (2 * len(diffs))  # Factor 2 for diff noise
            snr_db = 10 * math.log10(signal_power / max(noise_power, 1e-10)) if noise_power > 0 else float("inf")
        else:
            snr_db = 0.0

        # Monotonicity check: count direction changes in first half (pressure decay)
        direction_changes = 0
        if n > 2:
            prev_dir = 0
            for i in range(1, n):
                curr_dir = codes[i] - codes[i-1]
                if curr_dir != 0:
                    if prev_dir != 0 and (curr_dir > 0) != (prev_dir > 0):
                        direction_changes += 1
                    prev_dir = curr_dir

        # Stability: std dev of last 20 samples
        tail = codes[-20:] if n >= 20 else codes
        tail_stats = compute_statistics(tail)

        results[ch] = {
            "snr_db": round(snr_db, 2),
            "direction_changes": direction_changes,
            "monotonicity_score": round(1.0 - direction_changes / max(1, n - 2), 4),
            "tail_stability_std": tail_stats["std"],
            "tail_stability_mean": tail_stats["mean"],
            "code_utilization_pct": round(100 * (max(codes) - min(codes)) / 4095, 2),
        }

    return results


# ====================================================================
# 4e. Visualization
# ====================================================================

def generate_analysis_plots(adc_rows: List[Dict], pwm_rows: List[Dict],
                            stats: Dict, transition: Dict,
                            pwm_corr: Dict, quality: Dict,
                            output_dir: Path) -> List[str]:
    """Generate analysis-specific plots. Returns list of generated file paths."""
    if not HAS_MATPLOTLIB:
        return []

    generated = []
    plot_dir = output_dir / "plots"
    plot_dir.mkdir(parents=True, exist_ok=True)

    # --- Annotated time series ---
    time_us = [float(r["time_s"]) * 1e6 for r in adc_rows]
    p_u2 = [int(r["pressure_u2_code"]) for r in adc_rows]
    p_u1 = [int(r["pressure_u1_code"]) for r in adc_rows]
    t_u2 = [int(r["temperature_u2_code"]) for r in adc_rows]
    t_u1 = [int(r["temperature_u1_code"]) for r in adc_rows]

    fig, axes = plt.subplots(2, 2, figsize=(16, 10))
    fig.suptitle("ADC Channel Analysis — Annotated", fontsize=14, fontweight="bold")

    ms_us = transition.get("transition_time_us", 100.0)

    for ax, data, name, color in [
        (axes[0][0], p_u2, "Pressure U2", "#1976D2"),
        (axes[0][1], p_u1, "Pressure U1", "#FB8C00"),
        (axes[1][0], t_u2, "Temperature U2", "#388E3C"),
        (axes[1][1], t_u1, "Temperature U1", "#7B1FA2"),
    ]:
        ax.plot(time_us, data, color=color, linewidth=0.8, alpha=0.9)
        ax.axvline(x=ms_us, color="red", linestyle="--", linewidth=1.2, alpha=0.7)
        ax.set_title(name, fontsize=11)
        ax.set_xlabel("Time (µs)", fontsize=9)
        ax.set_ylabel("ADC Code", fontsize=9)
        ax.grid(True, alpha=0.2)

        # Annotate mean lines
        ch_key = name.lower().replace(" ", "_") + "_code"
        m0_stats = stats.get(f"{ch_key}_mode0", {})
        m1_stats = stats.get(f"{ch_key}_mode1", {})
        if m0_stats.get("mean"):
            ax.axhline(y=m0_stats["mean"], color=color, linestyle=":", alpha=0.5, linewidth=0.8)
            ax.text(ms_us * 0.5, m0_stats["mean"] + 50, f"M0 µ={m0_stats['mean']:.0f}", fontsize=7, color=color)
        if m1_stats.get("mean"):
            ax.axhline(y=m1_stats["mean"], color=color, linestyle=":", alpha=0.5, linewidth=0.8)

    plt.tight_layout()
    path = plot_dir / "adc_annotated_analysis.png"
    fig.savefig(path, dpi=200, bbox_inches="tight")
    plt.close(fig)
    generated.append(str(path))

    # --- Correlation scatter ---
    if pwm_rows:
        n = min(len(adc_rows), len(pwm_rows))
        fig, ax = plt.subplots(figsize=(10, 6))
        fig.suptitle("Pressure U2 ADC Code vs PWM[0] State", fontsize=13, fontweight="bold")

        on_x, on_y, off_x, off_y = [], [], [], []
        for i in range(n):
            code = int(adc_rows[i]["pressure_u2_code"])
            bits = pwm_rows[i]["pwm_out"].zfill(4)
            t = float(adc_rows[i]["time_s"]) * 1e6
            if int(bits[3]) == 1:
                on_x.append(t)
                on_y.append(code)
            else:
                off_x.append(t)
                off_y.append(code)

        ax.scatter(off_x, off_y, c="#BBDEFB", s=20, label="PWM OFF", alpha=0.7, edgecolors="none")
        ax.scatter(on_x, on_y, c="#1565C0", s=20, label="PWM ON", alpha=0.8, edgecolors="none")

        # Draw estimated threshold
        thresh = pwm_corr.get("pressure_u2_code", {}).get("estimated_threshold", 0)
        if thresh > 0:
            ax.axhline(y=thresh, color="red", linestyle="--", alpha=0.7, label=f"Threshold ~= {thresh:.0f}")

        ax.set_xlabel("Time (µs)", fontsize=11)
        ax.set_ylabel("ADC Code", fontsize=11)
        ax.legend(fontsize=10)
        ax.grid(True, alpha=0.2)
        plt.tight_layout()
        path = plot_dir / "pwm_threshold_analysis.png"
        fig.savefig(path, dpi=200, bbox_inches="tight")
        plt.close(fig)
        generated.append(str(path))

    # --- Heat map: PWM activity over time ---
    if pwm_rows:
        fig, ax = plt.subplots(figsize=(14, 3))
        fig.suptitle("PWM Activity Heat Map", fontsize=13, fontweight="bold")

        n = len(pwm_rows)
        heat = [[0]*n for _ in range(4)]
        for i in range(n):
            bits = pwm_rows[i]["pwm_out"].zfill(4)
            for ch in range(4):
                heat[ch][i] = int(bits[3 - ch])

        ax.imshow(heat, aspect="auto", cmap="YlOrRd", interpolation="nearest",
                  extent=[0, n, -0.5, 3.5])
        ax.set_yticks([0, 1, 2, 3])
        ax.set_yticklabels(["PWM[0]", "PWM[1]", "PWM[2]", "PWM[3]"])
        ax.set_xlabel("Sample Index")
        ax.set_title("Yellow=OFF, Red=ON")
        plt.tight_layout()
        path = plot_dir / "pwm_activity_heatmap.png"
        fig.savefig(path, dpi=200, bbox_inches="tight")
        plt.close(fig)
        generated.append(str(path))

    print(f"  Generated {len(generated)} analysis plots in {plot_dir}")
    return generated


# ====================================================================
# 4f. Report generation
# ====================================================================

def generate_report(stats: Dict, transition: Dict, pwm_corr: Dict,
                    quality: Dict, plot_paths: List[str],
                    output_dir: Path) -> Path:
    """Generate a Markdown analysis report."""
    report_path = output_dir / "analysis_report.md"

    with report_path.open("w", encoding="utf-8", newline="\n") as f:
        f.write("# 16-Sensor Mixed-Signal ASIC — Data Analysis Report\n\n")
        f.write(f"Generated: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n\n")
        f.write("> Scope: File-based decoupled VCS control -> HSPICE AFE -> quantized ADC -> VCS PWM replay.\n")
        f.write("> Not a simultaneous electrical AMS simulation; 1.8V/3.3V interface assumes external level shifting.\n\n")
        f.write("---\n\n")

        # Section: Mode switch
        f.write("## Mode Transition Detection\n\n")
        if transition.get("detected"):
            f.write(f"| Parameter | Value |\n")
            f.write(f"|-----------|-------|\n")
            f.write(f"| Transition sample | {transition['transition_sample']} |\n")
            f.write(f"| Transition time | {transition['transition_time_us']:.1f} µs |\n")
            f.write(f"| Pre-transition P_U1 avg | {transition['pre_transition_p_u1_avg']} |\n")
            f.write(f"| Pre-transition T_U1 avg | {transition['pre_transition_t_u1_avg']} |\n")
            f.write(f"| Post-transition P_U1 | {transition['post_transition_p_u1']} |\n")
            f.write(f"| Post-transition T_U1 | {transition['post_transition_t_u1']} |\n")
            f.write(f"| Settling time | {transition.get('settling_time_us', 'N/A')} µs |\n")
            f.write(f"| U1 isolation verified | {'[OK] Yes' if transition.get('u1_isolation_verified') else '[!!] No'} |\n")
        else:
            f.write("No mode transition detected in the data.\n")
        f.write("\n---\n\n")

        # Section: ADC Statistics
        f.write("## ADC Statistics Per Mode\n\n")
        channels = ["pressure_u2_code", "pressure_u1_code", "temperature_u2_code", "temperature_u1_code"]
        ch_labels = ["Pressure U2", "Pressure U1", "Temperature U2", "Temperature U1"]

        f.write("### Mode 0 (4×4 Configuration)\n\n")
        f.write("| Channel | N | Min | Max | Mean | Std Dev | Dynamic Range |\n")
        f.write("|---------|---|-----|-----|------|---------|---------------|\n")
        for ch, label in zip(channels, ch_labels):
            s = stats.get(f"{ch}_mode0", {})
            f.write(f"| {label} | {s.get('n',0)} | {s.get('min',0)} | {s.get('max',0)} | "
                    f"{s.get('mean',0)} | {s.get('std',0)} | {s.get('range',0)} |\n")

        f.write("\n### Mode 1 (2×8 Configuration)\n\n")
        f.write("| Channel | N | Min | Max | Mean | Std Dev | Dynamic Range |\n")
        f.write("|---------|---|-----|-----|------|---------|---------------|\n")
        for ch, label in zip(channels, ch_labels):
            s = stats.get(f"{ch}_mode1", {})
            f.write(f"| {label} | {s.get('n',0)} | {s.get('min',0)} | {s.get('max',0)} | "
                    f"{s.get('mean',0)} | {s.get('std',0)} | {s.get('range',0)} |\n")

        f.write("\n---\n\n")

        # Section: PWM Correlation
        f.write("## PWM Correlation Analysis\n\n")
        f.write("| Channel | PWM ON Count | PWM OFF Count | Duty % | Est. Threshold | "
                "ON Mean Code | OFF Mean Code |\n")
        f.write("|---------|--------------|---------------|--------|----------------|"
                "--------------|---------------|\n")
        for ch, label in zip(channels, ch_labels):
            pc = pwm_corr.get(ch, {})
            on_s = pc.get("on_code_stats", {})
            off_s = pc.get("off_code_stats", {})
            f.write(f"| {label} | {pc.get('pwm_on_count', 0)} | {pc.get('pwm_off_count', 0)} | "
                    f"{pc.get('duty_cycle_pct', 0)}% | {pc.get('estimated_threshold', 0)} | "
                    f"{on_s.get('mean', 0)} | {off_s.get('mean', 0)} |\n")

        f.write("\n### PWM Pattern Distribution (Top 10)\n\n")
        f.write("| Pattern | Count |\n")
        f.write("|---------|-------|\n")
        for pattern, count in pwm_corr.get("pattern_distribution", {}).items():
            f.write(f"| `{pattern}` | {count} |\n")

        f.write("\n---\n\n")

        # Section: Signal Quality
        f.write("## Signal Quality Metrics\n\n")
        f.write("| Channel | SNR (dB) | Direction Changes | Monotonicity | Tail Stability (σ) | Code Utilization |\n")
        f.write("|---------|----------|-------------------|--------------|---------------------|------------------|\n")
        for ch, label in zip(channels, ch_labels):
            q = quality.get(ch, {})
            f.write(f"| {label} | {q.get('snr_db', 0)} | {q.get('direction_changes', 0)} | "
                    f"{q.get('monotonicity_score', 0):.2%} | {q.get('tail_stability_std', 0)} | "
                    f"{q.get('code_utilization_pct', 0)}% |\n")

        f.write("\n---\n\n")

        # Section: Key Findings
        f.write("## Key Findings\n\n")

        # U1 isolation
        if transition.get("u1_isolation_verified"):
            f.write("- [OK] **U1 isolation in Mode 1**: Both pressure and temperature U1 channels "
                    "drop to the CMOS isolation floor (<= 64 LSB / < 52 mV) and remain isolated throughout Mode 1.\n")
        else:
            f.write("- [!!] **U1 isolation**: U1 channels may not be fully isolated in Mode 1.\n")

        # Dynamic range
        for ch, label in zip(channels, ch_labels):
            all_stats = stats.get(f"{ch}_all", {})
            util = quality.get(ch, {}).get("code_utilization_pct", 0)
            f.write(f"- **{label}**: Range {all_stats.get('min',0)}–{all_stats.get('max',0)}, "
                    f"utilization {util}%\n")

        f.write("\n")

    print(f"  Report saved: {report_path}")
    return report_path


# ====================================================================
# Main
# ====================================================================

def main() -> None:
    parser = argparse.ArgumentParser(description="Analyze ASIC ADC and PWM output data.")
    parser.add_argument("--adc", type=str, default=None, help="Path to adc_samples.csv")
    parser.add_argument("--pwm", type=str, default=None, help="Path to pwm_output.csv")
    parser.add_argument("--output", type=str, default=None, help="Output directory for report/plots")
    parser.add_argument("--allow-missing-pwm", action="store_true", help="Allow analysis without pwm_output.csv")
    args = parser.parse_args()

    # Find files
    adc_path = find_csv("adc_samples.csv", args.adc, [ADC_DIR, REPORT_DIR])
    print("ADC data:  {}".format(adc_path))

    pwm_path = None
    pwm_rows = []
    try:
        pwm_path = find_csv("pwm_output.csv", args.pwm, [PWM_DIR, REPORT_DIR])
        print("PWM data:  {}".format(pwm_path))
        pwm_rows = load_pwm(pwm_path)
    except FileNotFoundError:
        if not args.allow_missing_pwm:
            raise
        print("PWM data:  Not found (PWM analysis will be limited)")

    output_dir = Path(args.output) if args.output else REPORT_DIR
    output_dir.mkdir(parents=True, exist_ok=True)
    print(f"Output:    {output_dir}\n")

    adc_rows = load_adc(adc_path)
    if not adc_rows:
        raise RuntimeError("ADC dataset is empty: {}".format(adc_path))
    if not args.allow_missing_pwm and not pwm_rows:
        raise RuntimeError("PWM output dataset is empty: {}".format(pwm_path))
    print(f"Loaded {len(adc_rows)} ADC samples, {len(pwm_rows)} PWM rows\n")

    # 4a: ADC statistics per mode
    print("[4a] Computing ADC statistics per mode...")
    stats = adc_statistics_per_mode(adc_rows)
    print(f"     Mode switch detected at sample {stats['mode_switch_sample']} "
          f"({stats['mode_switch_time_us']:.1f} us)")

    # 4b: Mode transition analysis
    print("[4b] Analyzing mode transition...")
    transition = mode_transition_analysis(adc_rows)
    if transition.get("detected"):
        print(f"     Transition at sample {transition['transition_sample']}, "
              f"settling in {transition.get('settling_time_us', '?')} us")
        print(f"     U1 isolation: {'[OK] Verified' if transition.get('u1_isolation_verified') else '[!!] Not verified'}")

    # 4c: PWM correlation
    print("[4c] PWM correlation analysis...")
    pwm_corr = pwm_correlation_analysis(adc_rows, pwm_rows) if pwm_rows else {}
    if pwm_corr:
        for ch in ["pressure_u2_code", "pressure_u1_code"]:
            pc = pwm_corr.get(ch, {})
            print(f"     {ch}: threshold ~= {pc.get('estimated_threshold', 0):.0f}, "
                  f"duty {pc.get('duty_cycle_pct', 0)}%")

    # 4d: Signal quality
    print("[4d] Computing signal quality metrics...")
    quality = signal_quality_metrics(adc_rows)
    for ch in ["pressure_u2_code", "temperature_u2_code"]:
        q = quality.get(ch, {})
        print(f"     {ch}: SNR={q.get('snr_db', 0)} dB, "
              f"utilization={q.get('code_utilization_pct', 0)}%")

    # 4e: Plots
    print("[4e] Generating analysis plots...")
    plot_paths = generate_analysis_plots(adc_rows, pwm_rows, stats, transition,
                                          pwm_corr, quality, output_dir)

    # 4f: Report
    print("[4f] Generating analysis report...")
    report = generate_report(stats, transition, pwm_corr, quality, plot_paths, output_dir)

    print(f"\n{'='*60}")
    print(f"Analysis complete. Report: {report}")
    print(f"{'='*60}")
    if not transition.get("detected") or not transition.get("u1_isolation_verified"):
        raise RuntimeError("Mixed-signal Mode 1 U1 isolation verification failed or no transition detected.")


if __name__ == "__main__":
    main()
