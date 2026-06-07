#!/usr/bin/env python3
"""Standalone waveform plotting script for the 16-sensor mixed-signal ASIC.

Reads adc_samples.csv and pwm_output.csv from the generated reports directory
and produces publication-quality matplotlib figures.

Usage:
    python plot_waveforms.py                          # Plot from default paths
    python plot_waveforms.py --adc path/to/adc.csv    # Custom ADC file
    python plot_waveforms.py --pwm path/to/pwm.csv    # Custom PWM file
    python plot_waveforms.py --output path/to/dir      # Custom output directory
"""
from __future__ import annotations

import argparse
import csv
import sys
from pathlib import Path

try:
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt
    import matplotlib.ticker as ticker
    import matplotlib.patches as mpatches
except ImportError:
    print("ERROR: matplotlib is required. Install with: pip install matplotlib")
    sys.exit(1)


# Default paths
SCRIPT_DIR = Path(__file__).resolve().parent
REPORT_DIR = SCRIPT_DIR.parent.parent / "06_generated_reports"
FLOW_REPORT_DIR = SCRIPT_DIR.parent / "generated" / "reports"


def find_csv(name: str, explicit_path: str | None = None) -> Path:
    """Find a CSV file, checking explicit path first, then default locations."""
    if explicit_path:
        p = Path(explicit_path)
        if p.exists():
            return p
        raise FileNotFoundError(f"Specified file not found: {p}")

    for search_dir in [REPORT_DIR, FLOW_REPORT_DIR]:
        p = search_dir / name
        if p.exists():
            return p

    raise FileNotFoundError(
        f"Cannot find {name}. Searched:\n  {REPORT_DIR}\n  {FLOW_REPORT_DIR}\n"
        f"Use --adc or --pwm to specify the path explicitly."
    )


def load_adc_data(path: Path) -> dict:
    """Load and parse ADC samples CSV."""
    rows = list(csv.DictReader(path.open("r", encoding="utf-8")))
    return {
        "time_us": [float(r["time_s"]) * 1e6 for r in rows],
        "p_u2": [int(r["pressure_u2_code"]) for r in rows],
        "p_u1": [int(r["pressure_u1_code"]) for r in rows],
        "t_u2": [int(r["temperature_u2_code"]) for r in rows],
        "t_u1": [int(r["temperature_u1_code"]) for r in rows],
        "packed": [r["packed_hex"] for r in rows],
        "n_samples": len(rows),
    }


def load_pwm_data(path: Path) -> dict:
    """Load and parse PWM output CSV."""
    rows = list(csv.DictReader(path.open("r", encoding="utf-8")))
    return {
        "time_us": [float(r["time_s"]) * 1e6 for r in rows],
        "sample_idx": [int(r["sample_index"]) for r in rows],
        "mode": [int(r["mode"]) for r in rows],
        "digital_data": [r["digital_data_hex"] for r in rows],
        "sensor_sel": [r["sensor_sel_hex"] for r in rows],
        "pwm_out": [r["pwm_out"] for r in rows],
        "n_rows": len(rows),
    }


def plot_adc_overview(adc: dict, output_dir: Path) -> None:
    """Four-channel op-amp output waveform overview with mode annotation."""
    fig, axes = plt.subplots(2, 1, figsize=(14, 8), sharex=True)
    fig.suptitle("16-Sensor ASIC — Op-amp Output Voltage vs. Time", fontsize=15, fontweight="bold")

    mode_switch_us = 100.0
    scale = 1.8 / 4095.0

    v_p2 = [x * scale for x in adc["p_u2"]]
    v_p1 = [x * scale for x in adc["p_u1"]]
    v_t2 = [x * scale for x in adc["t_u2"]]
    v_t1 = [x * scale for x in adc["t_u1"]]

    # Pressure channels
    ax = axes[0]
    ax.plot(adc["time_us"], v_p2, label="Pressure U2 (main)", color="#1976D2", linewidth=1.0, alpha=0.9)
    ax.plot(adc["time_us"], v_p1, label="Pressure U1 (secondary)", color="#FB8C00", linewidth=1.0, alpha=0.9)
    ax.axvline(x=mode_switch_us, color="#E53935", linestyle="--", linewidth=1.5, alpha=0.8)
    ax.axvspan(0, mode_switch_us, alpha=0.05, color="blue", label="Mode 0 (4×4)")
    ax.axvspan(mode_switch_us, adc["time_us"][-1], alpha=0.05, color="orange", label="Mode 1 (2×8)")
    ax.set_ylabel("Op-amp Output Voltage (V)", fontsize=11)
    ax.set_title("Pressure Op-amp Output Channels", fontsize=12)
    ax.legend(loc="upper right", fontsize=9)
    ax.grid(True, alpha=0.25)
    ax.set_ylim(-0.05, 1.95)

    # Temperature channels
    ax = axes[1]
    ax.plot(adc["time_us"], v_t2, label="Temperature U2 (main)", color="#388E3C", linewidth=1.0, alpha=0.9)
    ax.plot(adc["time_us"], v_t1, label="Temperature U1 (secondary)", color="#7B1FA2", linewidth=1.0, alpha=0.9)
    ax.axvline(x=mode_switch_us, color="#E53935", linestyle="--", linewidth=1.5, alpha=0.8)
    ax.axvspan(0, mode_switch_us, alpha=0.05, color="blue")
    ax.axvspan(mode_switch_us, adc["time_us"][-1], alpha=0.05, color="orange")
    ax.set_xlabel("Time (µs)", fontsize=11)
    ax.set_ylabel("Op-amp Output Voltage (V)", fontsize=11)
    ax.set_title("Temperature Op-amp Output Channels", fontsize=12)
    ax.legend(loc="upper right", fontsize=9)
    ax.grid(True, alpha=0.25)
    ax.set_ylim(-0.05, 1.95)

    plt.tight_layout()
    out_path = output_dir / "adc_overview.png"
    fig.savefig(out_path, dpi=200, bbox_inches="tight")
    plt.close(fig)
    print(f"  [1/5] {out_path}")


def plot_mode_comparison(adc: dict, output_dir: Path) -> None:
    """Bar chart comparing mean op-amp output voltage between Mode 0 and Mode 1."""
    fig, ax = plt.subplots(figsize=(10, 5))
    fig.suptitle("Mean Op-amp Output Voltage by Channel and Mode", fontsize=14, fontweight="bold")

    mid = min(100, adc["n_samples"])
    channels = ["Pressure U2", "Pressure U1", "Temperature U2", "Temperature U1"]
    keys = ["p_u2", "p_u1", "t_u2", "t_u1"]
    scale = 1.8 / 4095.0

    m0_means = [(sum(adc[k][:mid]) / mid) * scale for k in keys]
    m1_len = max(1, adc["n_samples"] - mid)
    m1_means = [(sum(adc[k][mid:]) / m1_len) * scale for k in keys]

    x = range(len(channels))
    w = 0.35
    bars_m0 = ax.bar([i - w/2 for i in x], m0_means, w, label="Mode 0 (4×4)", color="#42A5F5", edgecolor="#1565C0")
    bars_m1 = ax.bar([i + w/2 for i in x], m1_means, w, label="Mode 1 (2×8)", color="#EF5350", edgecolor="#C62828")

    ax.set_xticks(list(x))
    ax.set_xticklabels(channels, fontsize=10)
    ax.set_ylabel("Mean Op-amp Output Voltage (V)", fontsize=11)
    ax.legend(fontsize=10)
    ax.grid(True, alpha=0.2, axis="y")

    # Add value labels on bars
    for bar in bars_m0:
        ax.text(bar.get_x() + bar.get_width()/2, bar.get_height() + 0.02,
                f"{bar.get_height():.3f} V", ha="center", va="bottom", fontsize=8)
    for bar in bars_m1:
        ax.text(bar.get_x() + bar.get_width()/2, bar.get_height() + 0.02,
                f"{bar.get_height():.3f} V", ha="center", va="bottom", fontsize=8)

    plt.tight_layout()
    out_path = output_dir / "mode_comparison.png"
    fig.savefig(out_path, dpi=200, bbox_inches="tight")
    plt.close(fig)
    print(f"  [2/5] {out_path}")


def plot_u1_isolation(adc: dict, output_dir: Path) -> None:
    """Focused plot of U1 channels during mode 1 to verify isolation."""
    mid = min(100, adc["n_samples"])
    scale = 1.8 / 4095.0
    time_m1 = adc["time_us"][mid:]
    p_u1_m1 = [x * scale for x in adc["p_u1"][mid:]]
    t_u1_m1 = [x * scale for x in adc["t_u1"][mid:]]

    fig, ax = plt.subplots(figsize=(12, 4))
    fig.suptitle("U1 Channel Isolation Check (Mode 1 — Should Be ≈ 0 V)", fontsize=13, fontweight="bold")

    ax.plot(time_m1, p_u1_m1, label="Pressure U1", color="#FF9800", linewidth=1.2, marker=".", markersize=3)
    ax.plot(time_m1, t_u1_m1, label="Temperature U1", color="#9C27B0", linewidth=1.2, marker=".", markersize=3)
    ax.axhline(y=0, color="gray", linestyle="-", alpha=0.5)
    
    threshold_v = 50.0 * scale
    ax.axhline(y=threshold_v, color="red", linestyle=":", alpha=0.5, label=f"Threshold ({threshold_v:.3f} V)")
    ax.set_xlabel("Time (µs)", fontsize=11)
    ax.set_ylabel("Op-amp Output Voltage (V)", fontsize=11)
    ax.legend(fontsize=9)
    ax.grid(True, alpha=0.3)

    max_v = max(max(p_u1_m1) if p_u1_m1 else 0, max(t_u1_m1) if t_u1_m1 else 0)
    ax.set_ylim(-0.01, max(0.05, max_v + 0.02))

    plt.tight_layout()
    out_path = output_dir / "u1_isolation_check.png"
    fig.savefig(out_path, dpi=200, bbox_inches="tight")
    plt.close(fig)
    print(f"  [3/5] {out_path}")


def plot_pwm_waveforms(pwm: dict, output_dir: Path) -> None:
    """Per-channel PWM step waveforms."""
    fig, axes = plt.subplots(4, 1, figsize=(14, 8), sharex=True)
    fig.suptitle("PWM Output Waveforms", fontsize=14, fontweight="bold")

    colors = ["#1976D2", "#FB8C00", "#388E3C", "#7B1FA2"]
    channel_names = ["PWM[0] — Pressure U2", "PWM[1] — Pressure U1",
                     "PWM[2] — Temperature U2", "PWM[3] — Temperature U1"]

    mode_switch_us = pwm["time_us"][len(pwm["time_us"])//2] if pwm["time_us"] else 100.0

    for ch in range(4):
        ch_data = [int(bits[3 - ch]) for bits in pwm["pwm_out"]]
        axes[ch].fill_between(pwm["time_us"], ch_data, step="post", alpha=0.3, color=colors[ch])
        axes[ch].step(pwm["time_us"], ch_data, where="post", color=colors[ch], linewidth=1.0)
        axes[ch].axvline(x=mode_switch_us, color="#E53935", linestyle="--", alpha=0.5)
        axes[ch].set_ylabel(channel_names[ch], fontsize=9)
        axes[ch].set_ylim(-0.1, 1.4)
        axes[ch].set_yticks([0, 1])
        axes[ch].set_yticklabels(["OFF", "ON"], fontsize=8)
        axes[ch].grid(True, alpha=0.2)

    axes[3].set_xlabel("Time (µs)", fontsize=11)
    plt.tight_layout()
    out_path = output_dir / "pwm_waveforms.png"
    fig.savefig(out_path, dpi=200, bbox_inches="tight")
    plt.close(fig)
    print(f"  [4/5] {out_path}")


def plot_pwm_duty_vs_adc(adc: dict, pwm: dict, output_dir: Path) -> None:
    """Scatter plot: Op-amp output voltage vs PWM activity for each channel."""
    fig, axes = plt.subplots(2, 2, figsize=(12, 8))
    fig.suptitle("Op-amp Output Voltage vs. PWM Activity", fontsize=14, fontweight="bold")

    keys = ["p_u2", "p_u1", "t_u2", "t_u1"]
    titles = ["Pressure U2 → PWM[0]", "Pressure U1 → PWM[1]",
              "Temperature U2 → PWM[2]", "Temperature U1 → PWM[3]"]
    colors_on = ["#1976D2", "#FB8C00", "#388E3C", "#7B1FA2"]
    colors_off = ["#BBDEFB", "#FFE0B2", "#C8E6C9", "#E1BEE7"]
    scale = 1.8 / 4095.0

    n = min(adc["n_samples"], pwm["n_rows"])

    for idx, (key, title) in enumerate(zip(keys, titles)):
        ax = axes[idx // 2][idx % 2]
        v_vals = [x * scale for x in adc[key][:n]]
        pwm_bits = [int(pwm["pwm_out"][i][3 - idx]) for i in range(n)]

        on_v = [v_vals[i] for i in range(n) if pwm_bits[i] == 1]
        off_v = [v_vals[i] for i in range(n) if pwm_bits[i] == 0]
        on_time = [adc["time_us"][i] for i in range(n) if pwm_bits[i] == 1]
        off_time = [adc["time_us"][i] for i in range(n) if pwm_bits[i] == 0]

        ax.scatter(off_time, off_v, c=colors_off[idx], s=15, alpha=0.7, label="PWM OFF", edgecolors="none")
        ax.scatter(on_time, on_v, c=colors_on[idx], s=15, alpha=0.8, label="PWM ON", edgecolors="none")
        ax.set_title(title, fontsize=10)
        ax.set_xlabel("Time (µs)", fontsize=9)
        ax.set_ylabel("Op-amp Output Voltage (V)", fontsize=9)
        ax.legend(fontsize=8)
        ax.grid(True, alpha=0.2)

    plt.tight_layout()
    out_path = output_dir / "pwm_vs_adc_scatter.png"
    fig.savefig(out_path, dpi=200, bbox_inches="tight")
    plt.close(fig)
    print(f"  [5/5] {out_path}")


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Generate publication-quality plots from ASIC ADC and PWM data."
    )
    parser.add_argument("--adc", type=str, default=None, help="Path to adc_samples.csv")
    parser.add_argument("--pwm", type=str, default=None, help="Path to pwm_output.csv")
    parser.add_argument("--output", type=str, default=None, help="Output directory for plots")
    args = parser.parse_args()

    # Resolve paths
    adc_path = find_csv("adc_samples.csv", args.adc)
    print(f"ADC data: {adc_path}")

    output_dir = Path(args.output) if args.output else adc_path.parent / "plots"
    output_dir.mkdir(parents=True, exist_ok=True)
    print(f"Output:   {output_dir}\n")

    adc = load_adc_data(adc_path)
    print(f"Loaded {adc['n_samples']} ADC samples")

    pwm = None
    try:
        pwm_path = find_csv("pwm_output.csv", args.pwm)
        pwm = load_pwm_data(pwm_path)
        print(f"Loaded {pwm['n_rows']} PWM rows")
    except FileNotFoundError:
        print("PWM data not found — skipping PWM plots")

    print(f"\nGenerating plots...")
    plot_adc_overview(adc, output_dir)
    plot_mode_comparison(adc, output_dir)
    plot_u1_isolation(adc, output_dir)

    if pwm:
        plot_pwm_waveforms(pwm, output_dir)
        plot_pwm_duty_vs_adc(adc, pwm, output_dir)

    print(f"\nDone! All plots saved to: {output_dir}")


if __name__ == "__main__":
    main()
