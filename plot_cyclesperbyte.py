import re
import matplotlib.pyplot as plt


def read_and_plot_cyclesperbyte(name, filename, ax, color, y_offset=0.1, x_offset=1.0):
    """
    Read the contents of filename, then
    plot cycles per byte vs plaintext size
    Call this multiple times with the same ax to plot different experiments
    """

    cycles = []
    sizes = []

    with open(filename, 'r') as raw:
        for line in raw.read().strip().splitlines():
            s = re.search(r"Size: (\d+) bytes", line)
            c = re.search(r"perf_cycles: ([\d]+)", line) # for perf
            b = re.search(r": ([\d]+) cycles", line) # for bench
            if s:
                sizes.append(int(s.group(1)))
            if c:
                cycles.append(int(c.group(1)))
            elif b:
                cycles.append(int(b.group(1)))
    
    cycles_per_byte = [c / s for s, c in zip(sizes, cycles)]

    ax.plot(
        sizes,
        cycles_per_byte,
        color=color,
        marker="o",
        linewidth=3,
        markersize=7,
    )

    # Inline label with dynamic vertical and horizontal (multiplicative for log-scale) adjustments
    ax.text(
        sizes[-6] * x_offset,
        cycles_per_byte[-6] + y_offset,
        name,
        fontsize=13,
        color=color,
    )

MODE = "bench" # "bench" or "perf"
PRIME = "350" # "1305" or "350"
data_dir = f"Data/{MODE}/"
data_type = ".txt"
save_dir = "Plots/"
save_type = ".svg"

fig, ax = plt.subplots(figsize=(10, 6))

# PLOT CYCLES/BYTE
if PRIME == "1305":
    read_and_plot_cyclesperbyte("Baseline", data_dir + "aead1305baseline" + data_type, ax, color="#1f77b4")
    # read_and_plot_cyclesperbyte("AEAD 1305 inlined", data_dir + "aead1305inlined" + data_type, ax, color="#1f77b4")
    read_and_plot_cyclesperbyte("No-alias + precompute", data_dir + "aead1305aliasing" + data_type, ax, color="#1f77b4")
    # read_and_plot_cyclesperbyte("AEAD 1305 basic opt", data_dir + "aead1305basicopt" + data_type, ax, color="#1f77b4")
    read_and_plot_cyclesperbyte("Streaming MAC", data_dir + "aead1305advancedopt" + data_type, ax, color="#1f77b4")
    read_and_plot_cyclesperbyte("OpenSSL", data_dir + "aead1305openssl" + data_type, ax, color="#ac0d8f")
    # read_and_plot_cyclesperbyte("AEAD 1305 intrinsics", data_dir + "aead1305intrinsics" + data_type, ax, color="#04811B")
    read_and_plot_cyclesperbyte("AVX2", data_dir + "aead1305optintrinsics" + data_type, ax, color="#04811B")
    # read_and_plot_cyclesperbyte("AEAD 1305 4blocks", data_dir + "aead13054blocks" + data_type, ax, color="#04811B")
    
    # AVX 512 is targeted here with a negative Y offset to push it further down
    read_and_plot_cyclesperbyte("AVX 512", data_dir + "aead1305avx512" + data_type, ax, color="#04811B", y_offset=-0.5)
    
    read_and_plot_cyclesperbyte("ILP", data_dir + "aead1305best" + data_type, ax, color="#04811B")
elif PRIME == "350":
    read_and_plot_cyclesperbyte("", data_dir + "aead350baseline" + data_type, ax, color="#1f77b4")
    # read_and_plot_cyclesperbyte("AEAD 350 inlined", data_dir + "aead350inlined" + data_type, ax, color="#f37a24")
    
    # Shifted horizontally to the left using x_offset=0.45
    read_and_plot_cyclesperbyte("Baseline / Cache / Precompute / No-alias", data_dir + "aead350cache" + data_type, ax, color="#1f77b4", x_offset=0.1, y_offset=1)
    
    read_and_plot_cyclesperbyte("", data_dir + "aead350precompute" + data_type, ax, color="#1f77b4")
    read_and_plot_cyclesperbyte("", data_dir + "aead350aliasing" + data_type, ax, color="#1f77b4")
    read_and_plot_cyclesperbyte("Unroll", data_dir + "aead350unroll" + data_type, ax, color="#1f77b4")
    read_and_plot_cyclesperbyte("AVX2", data_dir + "aead350intrinsics" + data_type, ax, color="#04811B")
    read_and_plot_cyclesperbyte("", data_dir + "aead350ilp" + data_type, ax, color="#04811B")
    read_and_plot_cyclesperbyte("ILP / AVX512", data_dir + "aead350avx512" + data_type, ax, color="#04811B")
else: #baselines
    read_and_plot_cyclesperbyte("AEAD 1305 baseline", data_dir + "aead1305baseline" + data_type, ax, color="#1f77b4")
    read_and_plot_cyclesperbyte("AEAD 1305 OpenSSL", data_dir + "aead1305openssl" + data_type, ax, color="#ac0d8f")
    read_and_plot_cyclesperbyte("AEAD 350 baseline", data_dir + "aead350baseline" + data_type, ax, color="#f37a24")


# Cache sizes in bytes
l1_size = 48 * 2**10
l2_size = 1280 * 2**10
l3_size = 8192 * 2**10

top = ax.get_ylim()[1]

plt.axvline(l1_size, color="#767676", linewidth=1.5, linestyle="--")
ax.text(
    l1_size + 0.0 * l1_size,
    top * 1.0,
    "L1 cache",
    fontsize=13,
    weight="bold",
    color="#767676",
)

plt.axvline(l2_size, color="#767676", linewidth=1.5, linestyle="--")
ax.text(
    l2_size + 0.0 * l2_size,
    top * 1.0,
    "L2 cache",
    fontsize=13,
    weight="bold",
    color="#767676",
)

plt.axvline(l3_size, color="#767676", linewidth=1.5, linestyle="--")
ax.text(
    l3_size + 0.0 * l3_size,
    top * 1.0,
    "L3 cache",
    fontsize=13,
    weight="bold",
    color="#767676",
)


# Plot options
ax.set_facecolor("#e6e6e6")
ax.grid(axis="y", color="white", linewidth=1.5)
ax.grid(axis="x", color="white", linewidth=1.5)
ax.set_axisbelow(True)

ax.set_xlabel("plaintext size [bytes]", fontsize=14)
ax.set_ylabel("Normalized Runtime [cycles/byte]", fontsize=14, rotation=0, labelpad=20, horizontalalignment="left")
ax.yaxis.set_label_coords(0.0, 1.01)

plt.xscale("log", base=2)

ax.tick_params(axis="both", labelsize=12)
ax.spines["top"].set_visible(False)
ax.spines["right"].set_visible(False)

plt.tight_layout()
plt.savefig(save_dir + f"AEAD{PRIME}_{MODE}_cycles" + save_type, dpi=300)
plt.show()