import matplotlib.pyplot as plt
import matplotlib.patches as patches
import numpy as np
from vcdvcd import VCDVCD

vcd = VCDVCD('/home/pallab-pal/eda/design/thesis_256/digital/reports/256_update/final/256_wave.vcd')

signal_names = vcd.get_signals()
clk_sig = next(s for s in signal_names if s.endswith('.clk'))
rst_sig = next(s for s in signal_names if s.endswith('.rst'))
freeze_sig = next(s for s in signal_names if s.endswith('.freeze'))
mode_sig = next(s for s in signal_names if s.endswith('.mode_in[1:0]'))
sel_sig = next(s for s in signal_names if s.endswith('.sensor_sel[255:0]'))

def get_tv(sig_name):
    tv = vcd[sig_name].tv
    times = [t / 1e9 for t, v in tv] # convert to milliseconds
    vals = [v for t, v in tv]
    return times, vals

clk_t, clk_v = get_tv(clk_sig)
rst_t, rst_v = get_tv(rst_sig)
freeze_t, freeze_v = get_tv(freeze_sig)
mode_t, mode_v = get_tv(mode_sig)
sel_t, sel_v = get_tv(sel_sig)

# We want to capture the freeze event and the mode sweeps.
# freeze happens around 48.35 ms to 49.60 ms.
start_time = 47.0 # ms
end_time = 65.0   # ms

def get_points(times, vals, start_t, end_t, is_bus=False):
    pts_t = []
    pts_v = []
    current_val = vals[0] if vals else '0'
    for t, v in zip(times, vals):
        if t > start_t and not pts_t:
            pts_t.append(start_t)
            pts_v.append(current_val)
        if t >= start_t and t <= end_t:
            if not is_bus:
                pts_t.append(t)
                pts_v.append(current_val)
            pts_t.append(t)
            pts_v.append(v)
        current_val = v
    if not pts_t:
        pts_t.append(start_t)
        pts_v.append(current_val)
    pts_t.append(end_t)
    pts_v.append(current_val)
    return pts_t, pts_v

ct, cv = get_points(clk_t, [int(v) for v in clk_v], start_time, end_time)
rt, rv = get_points(rst_t, [int(v) for v in rst_v], start_time, end_time)
ft, fv = get_points(freeze_t, [int(v) for v in freeze_v], start_time, end_time)
mt, mv = get_points(mode_t, mode_v, start_time, end_time, is_bus=True)
st, sv = get_points(sel_t, sel_v, start_time, end_time, is_bus=True)

fig, axs = plt.subplots(5, 1, figsize=(14, 8), sharex=True)
fig.subplots_adjust(hspace=0)

signals = [
    ('clk', ct, cv, False),
    ('rst', rt, rv, False),
    ('freeze', ft, fv, False),
    ('mode_in[1:0]', mt, mv, True),
    ('sensor_sel[255:0]', st, sv, True)
]

for i, (name, t, v, is_bus) in enumerate(signals):
    ax = axs[i]
    if not is_bus:
        ax.step(t, v, where='post', color='blue', linewidth=1.5)
        ax.set_ylim(-0.2, 1.2)
        ax.set_yticks([0, 1])
    else:
        ax.plot([start_time, end_time], [0.8, 0.8], color='blue', linewidth=1.5)
        ax.plot([start_time, end_time], [0.2, 0.2], color='blue', linewidth=1.5)
        
        prev_t = t[0]
        prev_v = v[0]
        
        for idx in range(1, len(t)):
            curr_t = t[idx]
            curr_v = v[idx]
            if curr_v != prev_v and curr_t < end_time:
                ax.plot([curr_t, curr_t], [0.2, 0.8], color='blue', linewidth=1.5)
                
                if curr_t - prev_t > (end_time - start_time)*0.03: # if segment is large enough
                    text_v = "M" + str(int(prev_v, 2)) if 'mode' in name else ""
                    if text_v:
                        ax.text((prev_t + curr_t)/2, 0.5, text_v, ha='center', va='center', fontsize=10, fontweight='bold')
            prev_t = curr_t
            prev_v = curr_v
        
        if end_time - prev_t > (end_time - start_time)*0.03:
            text_v = "M" + str(int(prev_v, 2)) if 'mode' in name else ""
            if text_v:
                ax.text((prev_t + end_time)/2, 0.5, text_v, ha='center', va='center', fontsize=10, fontweight='bold')
                
        # For sensor_sel, add generic "Scanning..." text since it's too dense
        if 'sensor' in name:
            # fill dense regions with shaded color
            for idx in range(1, len(t)):
                curr_t = t[idx]
                curr_v = v[idx]
                if curr_v != prev_v and curr_t < end_time:
                    ax.axvspan(prev_t, curr_t, color='blue', alpha=0.1)
                prev_v = curr_v
                prev_t = curr_t
            ax.text((start_time + end_time)/2, 0.5, "Rapid 256-bit Scan Activity", ha='center', va='center', fontsize=12, fontweight='bold', color='darkblue', bbox=dict(facecolor='white', alpha=0.8, edgecolor='none'))

        ax.set_ylim(0, 1)
        ax.set_yticks([])

    ax.set_ylabel(name, rotation=0, ha='right', va='center', labelpad=15, fontsize=12, fontweight='bold')
    ax.spines['top'].set_visible(False)
    ax.spines['right'].set_visible(False)
    ax.spines['bottom'].set_visible(i == 4)
    if i < 4:
        ax.tick_params(axis='x', length=0)

axs[-1].set_xlabel("Simulation Time (ms)", fontsize=12)
axs[0].set_title("Vivado 256-Sensor Switching Activity: Mode Update and Freeze Assertion", pad=20, fontsize=14, fontweight='bold')

plt.tight_layout()
plt.savefig('/home/pallab-pal/eda/design/Thesis_Build/90_Latex_Source_And_Build/06_generated_reports/plots/switching_activity_256_waveform.png', dpi=300)
print("256-Sensor Waveform successfully generated.")
