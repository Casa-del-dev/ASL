import argparse
import os

import plot_profiler


PROFILER_MODES = [
    "aead350baseline",
    "aead350inlined",
    "aead350cache",
    "aead350precompute",
    "aead350aliasing",
    "aead350unroll",
    "aead350intrinsics",
    "aead350ilp",
    "aead350avx512",
    "aead1305baseline",
    "aead1305inlined",
    "aead1305basicopt",
    "aead1305aliasing",
    "aead1305advancedopt",
    "aead1305best",
    "aead1305intrinsics",
    "aead1305optintrinsics",
    "aead13054blocks",
    "aead1305avx512",
    "aead1305openssl",
]

def normalize_exe(path: str) -> str:
    return path.replace("\\", "/")


def write_text(path: str, text: str) -> None:
    os.makedirs(os.path.dirname(path) or ".", exist_ok=True)
    with open(path, "w", encoding="utf-8") as file:
        file.write(text)


def generate_profiler_outputs(
    profile_exe: str,
    output_dir: str,
    raw_dir: str,
    size: int,
    runs: int,
    modes: list[str],
) -> list[str]:
    skipped = []
    os.makedirs(output_dir, exist_ok=True)
    os.makedirs(raw_dir, exist_ok=True)

    for mode in modes:
        image_path = os.path.join(output_dir, f"profile_{mode}_{size}.svg")
        raw_path = os.path.join(raw_dir, f"profile_{mode}_{size}.txt")

        try:
            raw_text = plot_profiler.run_profiler(profile_exe, mode, size, runs)
            write_text(raw_path, raw_text)
            profile = plot_profiler.parse_profile(raw_text)
            plot_profiler.render_svg(profile, image_path)
            print(f"profiler: wrote {image_path}")
        except Exception as exc:
            skipped.append(f"{mode}: {exc}")
            print(f"profiler: skipped {mode}: {exc}")

    return skipped


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Generate all slide-ready profiler images."
    )
    parser.add_argument("--profile-exe", required=True)
    parser.add_argument("--profiler-dir", default="Plots/profiler")
    parser.add_argument("--raw-profiler-dir", default="Data/profiler")
    parser.add_argument("--profile-size", type=int, default=1024)
    parser.add_argument("--profile-runs", type=int, default=100)
    parser.add_argument(
        "--modes",
        default=",".join(PROFILER_MODES),
        help="Comma-separated profiler modes to run.",
    )
    args = parser.parse_args()

    profile_exe = normalize_exe(args.profile_exe)
    modes = [mode.strip() for mode in args.modes.split(",") if mode.strip()]

    profiler_skipped = generate_profiler_outputs(
        profile_exe,
        args.profiler_dir,
        args.raw_profiler_dir,
        args.profile_size,
        args.profile_runs,
        modes,
    )

    summary_lines = [
        "Analysis output generation summary",
        "",
        f"Profiler folder: {args.profiler_dir}",
        f"Profiler modes: {', '.join(modes)}",
        "",
        "Skipped profiler modes:",
        *(profiler_skipped if profiler_skipped else ["none"]),
        "",
    ]
    write_text(os.path.join(args.profiler_dir, "summary.txt"), "\n".join(summary_lines))

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
