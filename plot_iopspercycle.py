import re
import matplotlib.pyplot as plt


def read_and_plot_iopspercycle(name, filename, ax, color, y_offset=0):
    """
    Read benchmark output and plot IOPs/cycle vs plaintext size.

    Expected lines:
        Size: 256 bytes
        AEAD 350 inlined: 3114 cycles
        AEAD 350 inlined IOPs: 13161
    """

    sizes = []
    iops_per_cycle = []

    with open(filename, "r") as raw:
        for line in raw.read().strip().splitlines():
            s = re.search(r"Size: (\d+) bytes", line)
            ipc = re.search(r"perf_ipc: ([\d.]+)", line)
            b = re.search(r": ([\d]+) cycles", line) # for bench
            op = re.search(r" IOPs: (\d+)", line)
        
            if s:
                sizes.append(int(s.group(1)))
            if b:
                cycles = int(b.group(1))
            if ipc:
                iops_per_cycle.append(float(ipc.group(1)))
            elif op:
                iops_per_cycle.append(int(op.group(1)) / cycles)


    ax.plot(
        sizes,
        iops_per_cycle,
        color=color,
        marker="o",
        linewidth=3,
        markersize=7,
    )

    # Inline label
    if name:  # Only plot if name is not empty
            label_idx = -6 if len(sizes) >= 6 else -1
            
            # Calculate final Y position including your tweak
            final_y = iops_per_cycle[label_idx] + y_offset
            
            ax.text(
                sizes[label_idx],
                final_y,
                name,
                fontsize=13,
                color=color,
            )

MODE = "bench" # "perf" or "bench"
PRIME = "1305"
data_dir = f"Data/{MODE}/"
data_type = ".txt"
save_dir = "Plots/"
save_type = ".svg"

fig, ax = plt.subplots(figsize=(10, 6))

if PRIME == "1305":
    read_and_plot_iopspercycle("Baseline", data_dir + "aead1305baseline" + data_type, ax, color="#1f77b4")
    # read_and_plot_iopspercycle("AEAD 1305 inlined", data_dir + "aead1305inlined" + data_type, ax, color="#1f77b4")
    read_and_plot_iopspercycle("No-alias + precompute", data_dir + "aead1305aliasing" + data_type, ax, color="#1f77b4")
    # read_and_plot_iopspercycle("AEAD 1305 basic opt", data_dir + "aead1305basicopt" + data_type, ax, color="#1f77b4")
    read_and_plot_iopspercycle("Streaming MAC", data_dir + "aead1305advancedopt" + data_type, ax, color="#1f77b4")
    read_and_plot_iopspercycle("OpenSSL", data_dir + "aead1305openssl" + data_type, ax, color="#ac0d8f")
    # read_and_plot_iopspercycle("AEAD 1305 intrinsics", data_dir + "aead1305intrinsics" + data_type, ax, color="#04811B")
    read_and_plot_iopspercycle("AVX2", data_dir + "aead1305optintrinsics" + data_type, ax, color="#04811B")
    # read_and_plot_iopspercycle("AEAD 1305 4blocks", data_dir + "aead13054blocks" + data_type, ax, color="#04811B")
    read_and_plot_iopspercycle("AVX512", data_dir + "aead1305avx512" + data_type, ax, color="#04811B")
    read_and_plot_iopspercycle("ILP", data_dir + "aead1305best" + data_type, ax, color="#04811B")
elif PRIME == "350":
    read_and_plot_iopspercycle("Baseline", data_dir + "aead350baseline" + data_type, ax, color="#1f77b4")
    # read_and_plot_iopspercycle("AEAD 350 inlined", data_dir + "aead350inlined" + data_type, ax, color="#f37a24")
    read_and_plot_iopspercycle("", data_dir + "aead350cache" + data_type, ax, color="#1f77b4")
    read_and_plot_iopspercycle("", data_dir + "aead350precompute" + data_type, ax, color="#1f77b4")
    read_and_plot_iopspercycle("Cache / Precompute / No-alias", data_dir + "aead350aliasing" + data_type, ax, color="#1f77b4")
    read_and_plot_iopspercycle("Unroll", data_dir + "aead350unroll" + data_type, ax, color="#1f77b4")
    read_and_plot_iopspercycle("AVX2", data_dir + "aead350intrinsics" + data_type, ax, color="#04811B", y_offset=-0.05)
    read_and_plot_iopspercycle("ILP", data_dir + "aead350ilp" + data_type, ax, color="#04811B")
    read_and_plot_iopspercycle("AVX512", data_dir + "aead350avx512" + data_type, ax, color="#04811B")
else: #baselines
    read_and_plot_iopspercycle("AEAD 1305 baseline", data_dir + "aead1305baseline" + data_type, ax, color="#1f77b4")
    read_and_plot_iopspercycle("AEAD 1305 OpenSSL", data_dir + "aead1305openssl" + data_type, ax, color="#ac0d8f")
    read_and_plot_iopspercycle("AEAD 350 baseline", data_dir + "aead350baseline" + data_type, ax, color="#f37a24")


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

if MODE == "perf":
    y_units = "[instructions/cycle]"
else:
    y_units = "Performance [iops/cycles]"
ax.set_xlabel("plaintext size [bytes]", fontsize=14)
ax.set_ylabel(y_units, fontsize=14, rotation=0, labelpad=20, horizontalalignment="left")
ax.yaxis.set_label_coords(0.0, 1.03)

plt.xscale("log", base=2)

ax.tick_params(axis="both", labelsize=12)
ax.spines["top"].set_visible(False)
ax.spines["right"].set_visible(False)

plt.tight_layout()
plt.savefig(save_dir + f"AEAD{PRIME}_{MODE}_iopspercycle" + save_type, dpi=300)
plt.show()