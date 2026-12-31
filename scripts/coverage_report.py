"""Turn an llvm-cov JSON export into a Markdown coverage report for a PR comment."""

import argparse
import json
import sys
from dataclasses import dataclass
from pathlib import Path

COMMENT_MARKER = "<!-- dietrep-coverage-report -->"


@dataclass(frozen=True)
class FileCoverage:
    path: str
    covered_lines: int
    total_lines: int

    @property
    def percent(self) -> float:
        if self.total_lines == 0:
            return 100.0
        return 100.0 * self.covered_lines / self.total_lines


@dataclass(frozen=True)
class CoverageReport:
    files: list[FileCoverage]

    @property
    def covered_lines(self) -> int:
        return sum(file.covered_lines for file in self.files)

    @property
    def total_lines(self) -> int:
        return sum(file.total_lines for file in self.files)

    @property
    def percent(self) -> float:
        if self.total_lines == 0:
            return 100.0
        return 100.0 * self.covered_lines / self.total_lines


def parse_llvm_cov_export(export_text: str, source_root: str, include_dir: str) -> CoverageReport:
    """Returns the coverage of the files under `include_dir`, with paths relative to `source_root`."""
    export_json: object = json.loads(export_text)
    if not isinstance(export_json, dict):
        raise ValueError("llvm-cov export must be a JSON object")
    data_entries = export_json.get("data")
    if not isinstance(data_entries, list) or not data_entries:
        raise ValueError("llvm-cov export has no data entries")
    first_entry = data_entries[0]
    if not isinstance(first_entry, dict):
        raise ValueError("llvm-cov data entry must be a JSON object")
    raw_files = first_entry.get("files", [])
    if not isinstance(raw_files, list):
        raise ValueError("llvm-cov files must be a list")
    root_prefix = source_root.rstrip("/") + "/"
    file_coverages: list[FileCoverage] = []
    for raw_file in raw_files:
        file_coverage = parse_file_entry(raw_file, root_prefix)
        if file_coverage is not None and file_coverage.path.startswith(include_dir):
            file_coverages.append(file_coverage)
    return CoverageReport(files=sorted(file_coverages, key=lambda file: file.path))


def parse_file_entry(raw_file: object, root_prefix: str) -> FileCoverage | None:
    """Returns one file's line coverage, or None when the entry lacks the expected fields."""
    if not isinstance(raw_file, dict):
        return None
    filename = raw_file.get("filename")
    summary = raw_file.get("summary")
    if not isinstance(filename, str) or not isinstance(summary, dict):
        return None
    lines = summary.get("lines")
    if not isinstance(lines, dict):
        return None
    covered = lines.get("covered")
    count = lines.get("count")
    if not isinstance(covered, int) or not isinstance(count, int):
        return None
    relative_path = filename.removeprefix(root_prefix)
    return FileCoverage(path=relative_path, covered_lines=covered, total_lines=count)


def format_markdown(report: CoverageReport, threshold_percent: float) -> str:
    """Returns the PR comment body, which starts with a marker so CI can find and update it."""
    if report.total_lines == 0:
        return f"{COMMENT_MARKER}\n## Test coverage\n\nNo executable lines were measured.\n"
    meets_threshold = report.percent >= threshold_percent
    status = "meets" if meets_threshold else "is below"
    lines = [
        COMMENT_MARKER,
        "## Test coverage",
        "",
        f"Line coverage is **{report.percent:.1f}%** "
        f"({report.covered_lines}/{report.total_lines} lines), "
        f"which {status} the {threshold_percent:.0f}% target.",
        "",
        "| File | Lines | Coverage |",
        "| --- | ---: | ---: |",
    ]
    for file in report.files:
        below_mark = "" if file.percent >= threshold_percent else " (below target)"
        lines.append(
            f"| `{file.path}` | {file.covered_lines}/{file.total_lines} | {file.percent:.1f}%{below_mark} |"
        )
    return "\n".join(lines) + "\n"


def parse_arguments(argv: list[str]) -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("export_json", type=Path, help="Output of `llvm-cov export -summary-only`.")
    parser.add_argument("--source-root", required=True, help="Absolute path of the repository root.")
    parser.add_argument("--include-dir", default="Packages/DietRepKit/Sources/")
    parser.add_argument("--threshold", type=float, default=80.0)
    return parser.parse_args(argv)


def main(argv: list[str]) -> int:
    arguments = parse_arguments(argv)
    report = parse_llvm_cov_export(
        arguments.export_json.read_text(), arguments.source_root, arguments.include_dir
    )
    sys.stdout.write(format_markdown(report, arguments.threshold))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
