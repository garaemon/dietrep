import json
import unittest

from coverage_report import COMMENT_MARKER, format_markdown, parse_llvm_cov_export


def make_export(files: list[tuple[str, int, int]]) -> str:
    return json.dumps(
        {
            "data": [
                {
                    "files": [
                        {"filename": name, "summary": {"lines": {"covered": covered, "count": count}}}
                        for name, covered, count in files
                    ]
                }
            ]
        }
    )


class ParseLlvmCovExportTest(unittest.TestCase):
    def test_should_keep_only_files_under_include_dir(self) -> None:
        export_text = make_export(
            [
                ("/repo/Packages/DietRepKit/Sources/DietRepKit/A.swift", 8, 10),
                ("/repo/Packages/DietRepKit/Tests/DietRepKitTests/ATests.swift", 5, 5),
            ]
        )

        report = parse_llvm_cov_export(export_text, "/repo", "Packages/DietRepKit/Sources/")

        self.assertEqual([file.path for file in report.files], ["Packages/DietRepKit/Sources/DietRepKit/A.swift"])

    def test_should_sum_lines_across_files(self) -> None:
        export_text = make_export(
            [
                ("/repo/Packages/DietRepKit/Sources/DietRepKit/A.swift", 8, 10),
                ("/repo/Packages/DietRepKit/Sources/DietRepKit/B.swift", 2, 10),
            ]
        )

        report = parse_llvm_cov_export(export_text, "/repo", "Packages/DietRepKit/Sources/")

        self.assertAlmostEqual(report.percent, 50.0)


class FormatMarkdownTest(unittest.TestCase):
    def test_should_start_with_marker(self) -> None:
        report = parse_llvm_cov_export(
            make_export([("/repo/Packages/DietRepKit/Sources/A.swift", 9, 10)]),
            "/repo",
            "Packages/DietRepKit/Sources/",
        )

        markdown = format_markdown(report, 80.0)

        self.assertTrue(markdown.startswith(COMMENT_MARKER))

    def test_should_flag_files_below_threshold(self) -> None:
        report = parse_llvm_cov_export(
            make_export([("/repo/Packages/DietRepKit/Sources/A.swift", 5, 10)]),
            "/repo",
            "Packages/DietRepKit/Sources/",
        )

        markdown = format_markdown(report, 80.0)

        self.assertIn("50.0% (below target)", markdown)

    def test_should_say_no_lines_when_report_is_empty(self) -> None:
        report = parse_llvm_cov_export(make_export([]), "/repo", "Packages/DietRepKit/Sources/")

        markdown = format_markdown(report, 80.0)

        self.assertIn("No executable lines were measured.", markdown)


if __name__ == "__main__":
    unittest.main()
