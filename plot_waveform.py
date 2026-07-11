import matplotlib.pyplot as plt
import matplotlib.patches as patches
from vcdvcd import VCDVCD

vcd = VCDVCD('/home/pallab-pal/eda/reports/switching_activity_evidence/switching_activity_observation.vcd')

# We want to extract clk, rst_n, freeze, mode_in, and sensor_sel[15:0]
# To find the exact signal names:
signal_names = vcd.get_signals()
# Find matches
clk_sig = next(s for s in signal_names if s.endswith('.clk'))
rst_sig = next(s for s in signal_names if s.endswith('.rst'))
freeze_sig = next(s for s in signal_names if s.endswith('.freeze'))
mode_sig = next(s for s in signal_names if s.endswith('.mode_in'))
sel_sig = next(s for s in signal_names if s.endswith('.sensor_sel[15:0]'))

def get_tv(sig_name):
    tv = vcd[sig_name].tv
    times = [t for t, v in tv]
    vals = [v for t, v in tv]
    return times, vals

clk_t, clk_v = get_tv(clk_sig)
rst_t, rst_v = get_tv(rst_sig)
freeze_t, freeze_v = get_tv(freeze_sig)
mode_t, mode_v = get_tv(mode_sig)
sel_t, sel_v = get_tv(sel_sig)

# We want to plot a timeframe where we see normal scan -> freeze -> update -> unfreeze.
# The user ran Test 9. Let's find the time when freeze goes high.
freeze_high_idx = freeze_v.index('1') if '1' in freeze_v else -1
if freeze_high_idx != -1:
    freeze_time = freeze_t[freeze_high_idx]
    start_time = max(0, freeze_time - 150)
    end_time = freeze_time + 500
else:
    start_time = 0
    end_time = 1000

def get_points(times, vals, start_t, end_t, is_bus=False):
    pts_t = []
    pts_v = []
    current_val = vals[0]
    for t, v in zip(times, vals):
        if t > start_t and not pts_t:
            pts_t.append(start_t)
            pts_v.append(current_val)
        if t >= start_t and t <= end_t:
            if not is_bus:
                pts_t.append(t)
                pts_v.append(current_val) # step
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

fig, axs = plt.subplots(5, 1, figsize=(10, 6), sharex=True)
fig.subplots_adjust(hspace=0)

signals = [
    ('clk', ct, cv, False),
    ('rst_n', rt, rv, False),
    ('freeze', ft, fv, False),
    ('mode_in', mt, mv, True),
    ('sensor_sel[15:0]', st, sv, True)
]

for i, (name, t, v, is_bus) in enumerate(signals):
    ax = axs[i]
    if not is_bus:
        ax.step(t, v, where='post', color='black', linewidth=1.5)
        ax.set_ylim(-0.2, 1.2)
        ax.set_yticks([0, 1])
    else:
        # draw a bus
        # we will draw horizontal lines at 0.2 and 0.8, and draw cross lines where value changes
        ax.plot([start_time, end_time], [0.8, 0.8], color='black', linewidth=1.5)
        ax.plot([start_time, end_time], [0.2, 0.2], color='black', linewidth=1.5)
        
        # draw transitions
        prev_t = t[0]
        prev_v = v[0]
        
        for idx in range(1, len(t)):
            curr_t = t[idx]
            curr_v = v[idx]
            if curr_v != prev_v and curr_t < end_time:
                ax.plot([curr_t-1, curr_t+1], [0.2, 0.8], color='black', linewidth=1.5)
                ax.plot([curr_t-1, curr_t+1], [0.8, 0.2], color='black', linewidth=1.5)
                
                # add text in middle
                if curr_t - prev_t > 20:
                    text_v = "0x" + hex(int(prev_v, 2))[2:].zfill(len(prev_v)//4) if all(c in '01' for c in prev_v) else prev_v
                    ax.text((prev_t + curr_t)/2, 0.5, text_v, ha='center', va='center', fontsize=9)
            prev_t = curr_t
            prev_v = curr_v
        
        if end_time - prev_t > 20:
            text_v = "0x" + hex(int(prev_v, 2))[2:].zfill(len(prev_v)//4) if all(c in '01' for c in prev_v) else prev_v
            ax.text((prev_t + end_time)/2, 0.5, text_v, ha='center', va='center', fontsize=9)
            
        ax.set_ylim(0, 1)
        ax.set_yticks([])

    ax.set_ylabel(name, rotation=0, ha='right', va='center', labelpad=15, fontsize=11, fontweight='bold')
    ax.spines['top'].set_visible(False)
    ax.spines['right'].set_visible(False)
    ax.spines['bottom'].set_visible(i == 4)
    if i < 4:
        ax.tick_params(axis='x', length=0)

axs[-1].set_xlabel("Simulation Time (ps)")
axs[0].set_title("Qualitative Observation: Scanning, Freeze, and Mode Update", pad=15)

plt.tight_layout()
plt.savefig('/home/pallab-pal/eda/documents/submission_materials/06_generated_reports/plots/switching_activity_waveform.png', dpi=300)
print("Waveform successfully generated.")
