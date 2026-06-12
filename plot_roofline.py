import os
import numpy as np
import matplotlib.pyplot as plt
import re

# ============================================================
# Roofline
# ============================================================

def plot_roofline(ax, bandwidth, peak, x_min, x_max, label, linestyle="-"):
    """
    Plot one roofline:
        P = min(bandwidth * I, peak)
    """
    I_knee = peak / bandwidth

    # Memory-bound part
    mem_start = x_min
    mem_end = min(I_knee, x_max)

    if mem_end > mem_start:
        x_mem = np.logspace(np.log2(mem_start), np.log2(mem_end), 200, base=2)
        y_mem = bandwidth * x_mem
        ax.plot(
            x_mem, y_mem,
            color="black",
            linestyle=linestyle,
            linewidth=2,
        )

    # Compute-bound part
    comp_start = max(I_knee, x_min)
    comp_end = x_max

    if comp_end > comp_start:
        x_comp = np.logspace(np.log2(comp_start), np.log2(comp_end), 200, base=2)
        y_comp = np.full_like(x_comp, peak)
        ax.plot(
            x_comp, y_comp,
            color="black",
            linestyle=linestyle,
            linewidth=2
        )
        ax.text(
            0.4 * x_max,
            1.1 * peak,
            label,
            fontsize=13,
            color="#2A2A2A",
        )

    return I_knee

# bandwidth must be in bytes/cycle
bw = 51.2                 # GB / s
freq = 2.4                # Gcycle / sec
bandwidth = bw / freq     # bytes / cycle
peak_scalar = 4.          # ops / cycle
peak_vector_2 = 16.       # ops / cycle
peak_vector_512 = 32.     # ops / cycle

x_min_exp = -4
x_min = 2**x_min_exp
x_max_exp = 5
x_max = 2**x_max_exp

fig, ax = plt.subplots(figsize=(10, 6))

# Plot rooflines
I_scalar_knee = plot_roofline(
    ax=ax,
    bandwidth=bandwidth,
    peak=peak_scalar,
    x_min=x_min,
    x_max=x_max,
    label="Scalar roof",
    linestyle="-"
)

I_vector_knee_2 = plot_roofline(
    ax=ax,
    bandwidth=bandwidth,
    peak=peak_vector_2,
    x_min=x_min,
    x_max=x_max,
    label="AVX2 roof",
    linestyle="--"
)

I_vector_knee_512 = plot_roofline(
    ax=ax,
    bandwidth=bandwidth,
    peak=peak_vector_512,
    x_min=x_min,
    x_max=x_max,
    label="AVX512 roof",
    linestyle="--"
)

# ============================================================
# Points
# ============================================================

def annotate_point(ax, x, y, text, dx=8, dy=-8, ha="left", va="top", fontsize=9):
    """
    Generic point annotation.
    Default placement: bottom-right of point.
    """
    ax.annotate(
        text,
        xy=(x, y),
        xytext=(dx, dy),
        textcoords="offset points",
        ha=ha,
        va=va,
        fontsize=fontsize
    )

def read_data(fname):
    """
    Reads perf data from fname and returns (intensity, performance) to plot
    """
    perf_dir = "Data/perf/"
    bench_dir = "Data/bench/"
    data_type = ".txt"

    # regex for data
    size_re = r"Size: ([\d]+) bytes"

    loads_re = r"L1 loads: ([\d]+)"
    miss_re = r"L1 miss pct: ([\d.]+)"

    cycles_re = r": ([\d]+) cycles"
    ops_re = r" IOPs: (\d+)"

    # perf
    with open(perf_dir+fname+data_type, "r") as raw:
        # Gets the last values (largest size)
        for line in raw.read().strip().splitlines():
            s = re.search(size_re, line)
            l = re.search(loads_re, line)
            m = re.search(miss_re, line)
            if s:
                size = int(s.group(1))
            if l:
                l1_loads = int(l.group(1))
            if m:
                l1_miss_pct = float(m.group(1))
    # bench
    with open(bench_dir+fname+data_type, "r") as raw:
        # Gets the last values (largest size)
        for line in raw.read().strip().splitlines():
            s = re.search(size_re, line)
            c = re.search(cycles_re, line)
            o = re.search(ops_re, line)
            if s:
                size = int(s.group(1))
            if c:
                cycles = int(c.group(1))
            if o:
                ops = int(o.group(1))
    
    cache_line_size = 64 # bytes
    bytes = cache_line_size * l1_loads * l1_miss_pct / 100
    intensity = ops / bytes
    performance = ops / cycles
    print(f"{fname}, {intensity}, {performance}")
    return (intensity, performance)

save_dir = "Plots/"
os.makedirs(save_dir, exist_ok=True)

# Add points here
# 1305
baseline = read_data("aead1305baseline")
points = [
    {
        "x": baseline[0],
        "y": baseline[1],
        "name": "AEAD 1305 baseline",
        "marker": "^",
        "color": "#1f77b4",
        "mec": "black"
    }
]
# inlined = read_data("aead1305inlined")
# points.append(
#     {
#         "x": inlined[0],
#         "y": inlined[1],
#         "name": "AEAD 1305 inlined",
#         "marker": "^",
#         "color": "#1f77b4",
#         "mec": "black"
#     }
# )
# basicopt = read_data("aead1305basicopt")
# points.append(
#     {
#         "x": basicopt[0],
#         "y": basicopt[1],
#         "name": "1305 basic opt",
#         "marker": "^",
#         "color": "#1f77b4",
#         "mec": "black"
#     }
# )
aliasing = read_data("aead1305aliasing")
points.append(
    {
        "x": aliasing[0],
        "y": aliasing[1],
        "name": "1305 no-alias + precompute",
        "marker": "^",
        "color": "#1f77b4",
        "mec": "black"
    }
)
advancedopt = read_data("aead1305advancedopt")
points.append(
    {
        "x": advancedopt[0],
        "y": advancedopt[1],
        "name": "1305 streaming MAC",
        "marker": "^",
        "color": "#1f77b4",
        "mec": "black"
    }
)
# intrinsics = read_data("aead1305intrinsics")
# points.append(
#     {
#         "x": intrinsics[0],
#         "y": intrinsics[1],
#         "name": "1305 intrinsics",
#         "marker": "^",
#         "color": "#04811B",
#         "mec": "black"
#     }
# )
optintrinsics = read_data("aead1305optintrinsics")
points.append(
    {
        "x": optintrinsics[0],
        "y": optintrinsics[1],
        "name": "AEAD 1305 AVX2 chacha",
        "marker": "^",
        "color": "#04811B",
        "mec": "black"
    }
)
best = read_data("aead1305best")
points.append(
    {
        "x": best[0],
        "y": best[1],
        "name": "AEAD 1305 best poly",
        "marker": "^",
        "color": "#04811B",
        "mec": "black"
    }
)
optintrinsics = read_data("aead1305avx512")
points.append(
    {
        "x": optintrinsics[0],
        "y": optintrinsics[1],
        "name": "AEAD 1305 AVX512 chacha",
        "marker": "^",
        "color": "#04811B",
        "mec": "black"
    }
)
openssl = read_data("aead1305openssl")
points.append(
    {
        "x": openssl[0],
        "y": openssl[1],
        "name": "OpenSSL AEAD 1305",
        "marker": "x",
        "color": "#db2f46",
        "mec": "black"
    }
)
# 350
baseline = read_data("aead350baseline")
points.append(
    {
        "x": baseline[0],
        "y": baseline[1],
        "name": "AEAD 350 baseline",
        "marker": "s",
        "color": "#f37a24",
        "mec": "black"
    }
)
# inlined = read_data("aead350inlined")
# points.append(
#     {
#         "x": inlined[0],
#         "y": inlined[1],
#         "name": "AEAD 350 inlined",
#         "marker": "s",
#         "color": "#f37a24",
#         "mec": "black"
#     }
# )
# basicopt = read_data("aead350basicopt")
# points.append(
#     {
#         "x": basicopt[0],
#         "y": basicopt[1],
#         "name": "350 basic opt",
#         "marker": "s",
#         "color": "#f37a24",
#         "mec": "black"
#     }
# )
cache = read_data("aead350cache")
points.append(
    {
        "x": cache[0],
        "y": cache[1],
        "name": "350 cache",
        "marker": "s",
        "color": "#f37a24",
        "mec": "black"
    }
)
precomp = read_data("aead350precompute")
points.append(
    {
        "x": precomp[0],
        "y": precomp[1],
        "name": "350 precompute",
        "marker": "s",
        "color": "#f37a24",
        "mec": "black"
    }
)
noalias = read_data("aead350aliasing")
points.append(
    {
        "x": noalias[0],
        "y": noalias[1],
        "name": "350 no-alias",
        "marker": "s",
        "color": "#f37a24",
        "mec": "black"
    }
)
unroll = read_data("aead350unroll")
points.append(
    {
        "x": unroll[0],
        "y": unroll[1],
        "name": "350 unroll",
        "marker": "s",
        "color": "#f37a24",
        "mec": "black"
    }
)
unroll = read_data("aead350intrinsics")
points.append(
    {
        "x": unroll[0],
        "y": unroll[1],
        "name": "350 AVX2 chacha",
        "marker": "s",
        "color": "#f32e24",
        "mec": "black"
    }
)
unroll = read_data("aead350ilp")
points.append(
    {
        "x": unroll[0],
        "y": unroll[1],
        "name": "350 ilp",
        "marker": "s",
        "color": "#f32e24",
        "mec": "black"
    }
)
unroll = read_data("aead350avx512")
points.append(
    {
        "x": unroll[0],
        "y": unroll[1],
        "name": "350 AVX512 chacha",
        "marker": "s",
        "color": "#f32e24",
        "mec": "black"
    }
)

# Plot knee points and label them top-left as (x, y)
if x_min <= I_scalar_knee <= x_max:
    ax.plot(I_scalar_knee, peak_scalar, marker="o", color="black", markersize=4)
    annotate_point(
        ax,
        I_scalar_knee,
        peak_scalar,
        f"({I_scalar_knee:.3g}, {peak_scalar:.3g})",
        dx=-5, dy=5, ha="right", va="bottom"
    )

if x_min <= I_vector_knee_2 <= x_max:
    ax.plot(I_vector_knee_2, peak_vector_2, marker="o", color="black", markersize=4)
    annotate_point(
        ax,
        I_vector_knee_2,
        peak_vector_2,
        f"({I_vector_knee_2:.3g}, {peak_vector_2:.3g})",
        dx=-5, dy=5, ha="right", va="bottom"
    )

if x_min <= I_vector_knee_512 <= x_max:
    ax.plot(I_vector_knee_512, peak_vector_512, marker="o", color="black", markersize=4)
    annotate_point(
        ax,
        I_vector_knee_512,
        peak_vector_512,
        f"({I_vector_knee_512:.3g}, {peak_vector_512:.3g})",
        dx=-5, dy=5, ha="right", va="bottom"
    )

# Plot normal points
for pt in points:
    x = pt["x"]
    y = pt["y"]

    point_name = pt.get("name", None)

    ax.plot(
        x, y,
        marker=pt.get("marker", "o"),
        linestyle="None",
        color=pt.get("color", "black"),
        # markeredgecolor=pt.get("mec", pt.get("color", "black")),
        markersize=pt.get("size", 6),

        # Name of the dot appears in the legend
        # label=point_name, moved this next to the point
    )

    # Coordinates appear next to the point, bottom-right
    # coord_label = f"({x:.3g}, {y:.3g})"

    annotate_point(
        ax,
        x, y,
        point_name,
        dx=pt.get("dx", 5),
        dy=pt.get("dy", -5),
        ha=pt.get("ha", "left"),
        va=pt.get("va", "top")
    )

# ============================================================
# Plot options
# ============================================================

# Log scales
ax.set_xscale("log", base=2)
ax.set_yscale("log", base=2)

# Labels
ax.set_xlabel("Operational intensity [ops/byte]", fontsize=14)
ax.set_ylabel("Performance [ops/cycle]", fontsize=14, rotation=0, labelpad=20, horizontalalignment="left")
ax.yaxis.set_label_coords(0.0, 1.02)

# Limits
ax.set_xlim(x_min, x_max)
y_min = bandwidth * x_min / 2
y_max = max(peak_scalar, peak_vector_512) * 1.5
ax.set_ylim(y_min, y_max)

# Ticks
x_ticks = [2**i for i in range(x_min_exp, x_max_exp+1)]
ax.set_xticks(x_ticks)
# This needs to be changed every time if we change the limits
# x_tick_labels = [
#     r"$1/64$", r"$1/32$", r"$1/16$", r"$1/8$", r"$1/4$",
#     r"$1/2$", r"$1$", r"$2$", r"$4$", r"$8$", r"$16$"
# ]
# ax.set_xticklabels(x_tick_labels)

y_ticks = [0.125, 0.25, 0.5, 1, 2, 4, 8, 16, 32, 64]
ax.set_yticks(y_ticks)
ax.set_yticklabels([str(y) for y in y_ticks])

# Grid and legend
ax.set_facecolor("#e6e6e6")
ax.grid(axis="y", color="white", linewidth=1.5)
ax.grid(axis="x", color="white", linewidth=1.5)
ax.set_axisbelow(True)

plt.tight_layout()
plt.savefig(os.path.join(save_dir, "roofline.svg"), dpi=300, bbox_inches="tight")
plt.show()