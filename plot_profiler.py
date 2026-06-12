import argparse
import html
import os
import re
import subprocess
from dataclasses import dataclass


@dataclass
class ProfileSection:
    name: str
    total_ms: float
    min_us: float
    mean_us: float
    max_us: float
    percent: float


@dataclass
class ProfileResult:
    profile_name: str
    total_ms: float
    function_name: str
    profile_style: str
    plaintext_size: str
    measured_runs: str
    average_call_us: str
    sections: list[ProfileSection]
    raw_text: str


SECTION_RE = re.compile(
    r"^(.+?)\s+([\d.]+)\s+([\d.]+)\s+([\d.]+)\s+([\d.]+)\s+([\d.]+)%\s*$"
)


def run_profiler(exe: str, mode: str, size: int, runs: int) -> str:
    completed = subprocess.run(
        [exe, mode, str(size), str(runs)],
        check=True,
        text=True,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
    )
    return completed.stdout


def match_value(pattern: str, text: str, default: str = "") -> str:
    found = re.search(pattern, text, re.MULTILINE)
    return found.group(1).strip() if found else default


def parse_profile(text: str) -> ProfileResult:
    sections = []

    for line in text.splitlines():
        match = SECTION_RE.match(line)
        if not match:
            continue

        sections.append(
            ProfileSection(
                name=match.group(1).strip(),
                total_ms=float(match.group(2)),
                min_us=float(match.group(3)),
                mean_us=float(match.group(4)),
                max_us=float(match.group(5)),
                percent=float(match.group(6)),
            )
        )

    profile_name = match_value(r"^Profile:\s+(.+)$", text, "Profiler result")
    total_ms = float(match_value(r"^Total:\s+([\d.]+)\s+ms$", text, "0"))

    return ProfileResult(
        profile_name=profile_name,
        total_ms=total_ms,
        function_name=match_value(r"^Function:\s+(.+)$", text, profile_name),
        profile_style=match_value(r"^Profile style:\s+(.+)$", text),
        plaintext_size=match_value(r"^Plaintext size:\s+(.+)$", text),
        measured_runs=match_value(r"^Measured runs:\s+(.+)$", text),
        average_call_us=match_value(r"^Average call:\s+(.+)$", text),
        sections=sections,
        raw_text=text,
    )


def svg_text(
    x: float,
    y: float,
    value: str,
    size: int = 28,
    color: str = "#172033",
    weight: str = "400",
    anchor: str = "start",
) -> str:
    return (
        f'<text x="{x:.1f}" y="{y:.1f}" font-family="Inter, Segoe UI, Arial, '
        f'sans-serif" font-size="{size}" fill="{color}" font-weight="{weight}" '
        f'text-anchor="{anchor}">{html.escape(value)}</text>'
    )


def svg_rect(
    x: float,
    y: float,
    width: float,
    height: float,
    fill: str,
    radius: float = 0,
    stroke: str | None = None,
    stroke_width: float = 1,
) -> str:
    stroke_attrs = ""
    if stroke is not None:
        stroke_attrs = f' stroke="{stroke}" stroke-width="{stroke_width}"'

    return (
        f'<rect x="{x:.1f}" y="{y:.1f}" width="{width:.1f}" '
        f'height="{height:.1f}" rx="{radius:.1f}" fill="{fill}"{stroke_attrs}/>'
    )


def format_ms(value: float) -> str:
    if value >= 10:
        return f"{value:.1f} ms"
    return f"{value:.3f} ms"


def format_us_from_ms(value: float) -> str:
    return f"{value * 1000.0:.3f} us"


def format_us(value: float) -> str:
    return f"{value:.3f} us"


def phase_label_parts(name: str) -> tuple[str, str]:
    match = re.match(r"^(\d+)\s+(.+)$", name)
    if match:
        return f"{match.group(1)}.", match.group(2)
    return "", name


def timing_summary(min_us: float, mean_us: float, max_us: float) -> str:
    return f"min {min_us:.3f} | mean {mean_us:.3f} | max {max_us:.3f} us"


def display_title(profile: ProfileResult) -> str:
    title = profile.function_name.strip()
    if title.upper().startswith("CHACHA20"):
        return title
    return f"CHACHA20 {title}"


def mean_function_call_us(profile: ProfileResult) -> float:
    if profile.average_call_us:
        found = re.search(r"([\d.]+)", profile.average_call_us)
        if found:
            return float(found.group(1))

    return sum(section.mean_us for section in profile.sections)


def total_function_call_stats_us(profile: ProfileResult) -> tuple[float, float, float]:
    if len(profile.sections) == 1 and profile.sections[0].name == "function call":
        section = profile.sections[0]
        return section.min_us, section.mean_us, section.max_us

    return (
        sum(section.min_us for section in profile.sections),
        sum(section.mean_us for section in profile.sections),
        sum(section.max_us for section in profile.sections),
    )


def render_svg(profile: ProfileResult, output_path: str) -> None:
    width = 1600
    height = 900
    margin_x = 96
    plot_x = margin_x
    plot_y = 316
    plot_width = width - 2 * margin_x
    available_rows_height = height - plot_y - 96
    row_count = max(1, len(profile.sections))
    row_height = max(54, min(82, available_rows_height / row_count))
    bar_height = max(24, min(34, row_height * 0.42))
    label_width = 430
    bar_x = plot_x + label_width
    bar_width = plot_width - label_width - 170
    colors = ["#2457C5", "#17A398", "#F28C28", "#7A4FB3", "#C84557", "#557A35"]
    title = display_title(profile)

    parts = [
        '<svg xmlns="http://www.w3.org/2000/svg" '
        f'width="{width}" height="{height}" viewBox="0 0 {width} {height}">',
        svg_rect(0, 0, width, height, "#FFFFFF"),
        svg_text(margin_x, 92, title, 52, "#101828", "700"),
    ]

    min_call_us, mean_call_us, max_call_us = total_function_call_stats_us(profile)
    metric_y = 126
    metric_text_x = margin_x + 28
    parts.extend(
        [
            svg_rect(margin_x, metric_y, 570, 104, "#FFFFFF", 8, "#EAECF0"),
            svg_text(metric_text_x, metric_y + 40, "total function call", 28, "#101828", "700"),
            svg_text(
                metric_text_x,
                metric_y + 72,
                timing_summary(min_call_us, mean_call_us, max_call_us),
                20,
                "#667085",
                "600",
            ),
        ]
    )

    if not profile.sections:
        parts.append(svg_text(margin_x, 390, "No profiler sections found in input.", 30, "#C84557", "700"))
    else:
        for index, section in enumerate(profile.sections):
            y = plot_y + index * row_height
            color = colors[index % len(colors)]
            section_bar_width = max(4.0, bar_width * section.percent / 100.0)
            section_number, section_text = phase_label_parts(section.name)
            if not section_number:
                section_number = f"{index + 1}."
            section_text_x = plot_x + 42

            parts.append(svg_text(plot_x, y + 28, section_number, 24, "#101828", "700"))
            parts.append(svg_text(section_text_x, y + 28, section_text, 24, "#101828", "700"))
            parts.append(
                svg_text(
                    section_text_x,
                    y + 52,
                    timing_summary(section.min_us, section.mean_us, section.max_us),
                    18,
                    "#667085",
                    "600",
                )
            )
            parts.append(svg_rect(bar_x, y + 9, bar_width, bar_height, "#F2F4F7", 6))
            parts.append(svg_rect(bar_x, y + 9, section_bar_width, bar_height, color, 6))
            parts.append(svg_text(bar_x + bar_width + 24, y + 32, f"{section.percent:.1f}%", 23, "#101828", "700"))

    if profile.plaintext_size:
        parts.append(svg_text(width - margin_x, height - 34, f"Plaintext size: {profile.plaintext_size}", 18, "#98A2B3", "500", "end"))

    parts.append("</svg>")

    os.makedirs(os.path.dirname(output_path) or ".", exist_ok=True)
    with open(output_path, "w", encoding="utf-8") as file:
        file.write("\n".join(parts))


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Create a slide-friendly SVG image from ASL profiler output."
    )
    source = parser.add_mutually_exclusive_group(required=True)
    source.add_argument("--input", help="Text file containing profiler output.")
    source.add_argument("--exe", help="Profiler executable to run.")
    parser.add_argument("--mode", default="aead350baseline", help="Profiler mode/function name.")
    parser.add_argument("--size", type=int, default=1024, help="Plaintext size in bytes.")
    parser.add_argument(
        "--runs",
        type=int,
        default=100,
        help="Number of measured calls for whole-function fallback modes.",
    )
    parser.add_argument("--output", default="Plots/profiler/profile.svg", help="Output SVG path.")
    parser.add_argument("--raw-output", help="Optional path to save raw profiler text.")
    args = parser.parse_args()

    if args.input:
        with open(args.input, "r", encoding="utf-8") as file:
            raw_text = file.read()
    else:
        raw_text = run_profiler(args.exe, args.mode, args.size, args.runs)

    if args.raw_output:
        os.makedirs(os.path.dirname(args.raw_output) or ".", exist_ok=True)
        with open(args.raw_output, "w", encoding="utf-8") as file:
            file.write(raw_text)

    profile = parse_profile(raw_text)
    render_svg(profile, args.output)
    print(f"Wrote {args.output}")
    if args.raw_output:
        print(f"Wrote {args.raw_output}")


if __name__ == "__main__":
    main()
