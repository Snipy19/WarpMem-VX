import json
import html
import argparse
from pathlib import Path
from collections import defaultdict
from statistics import mean

ROOT = Path(__file__).resolve().parents[2]

parser = argparse.ArgumentParser()
parser.add_argument("--report", type=Path)
args = parser.parse_args()

if args.report:
    report = args.report
else:
    reports = list(
        (ROOT / "reports" / "v6").glob(
            "standard_*/regression_summary.json"
        )
    )
    if not reports:
        raise SystemExit("No regression reports found")
    report = max(reports, key=lambda p: p.stat().st_mtime)

data = json.loads(report.read_text())
summary = data["summary"]
runs = data["runs"]

groups = defaultdict(list)

for run in runs:
    groups[run["test"]].append(run)

cards = [
    ("PASS RATE", f'{summary["pass_rate"]:.2f}%'),
    ("SIMULATION RUNS", summary["total_runs"]),
    ("VERIFIED TRANSACTIONS",
     f'{summary["verified_transactions"]:,}'),
    ("CHECKED BYTES",
     f'{summary["verified_bytes"]:,}'),
    ("ASSERTION INSTANCE-RUNS",
     f'{summary["assertion_instance_runs"]:,}'),
    ("ASSERTION FAILURES",
     summary["assertion_failures"]),
    ("MEAN RUN COVERAGE",
     f'{summary["mean_run_coverage"]:.2f}%'),
    ("MAX RUN COVERAGE",
     f'{summary["max_run_coverage"]:.2f}%'),
    ("RUNTIME",
     f'{summary["runtime_seconds"] / 60:.2f} min'),
]

card_html = ""

for label, value in cards:
    card_html += f"""
    <div class="card">
        <div class="label">{label}</div>
        <div class="value">{value}</div>
    </div>
    """

coverage_html = ""

for test, records in groups.items():

    coverage = mean(
        r["functional_coverage"] for r in records
    )

    passed = sum(
        r["status"] == "PASS" for r in records
    )

    transactions = sum(
        r["transactions"] for r in records
    )

    coverage_html += f"""
    <div class="coverage-item">
        <div class="coverage-label">
            <span>{html.escape(test)}</span>
            <span>{coverage:.2f}%</span>
        </div>

        <div class="track">
            <div class="fill"
                 style="width:{coverage}%">
            </div>
        </div>

        <p>
            {passed}/{len(records)} passed |
            {transactions:,} transactions
        </p>
    </div>
    """

rows = ""

for r in runs:

    status = html.escape(r["status"])
    color = "pass" if status == "PASS" else "fail"

    rows += f"""
    <tr>
        <td>{html.escape(r["test"])}</td>
        <td>{r["seed"]}</td>
        <td class="{color}">{status}</td>
        <td>{r["transactions"]:,}</td>
        <td>{r["functional_coverage"]:.2f}%</td>
        <td>{r["checked_bytes"]:,}</td>
        <td>{r["assertion_failures"]}</td>
        <td>{r["peak_outstanding"]}</td>
        <td>{r["runtime_seconds"]:.2f}s</td>
    </tr>
    """

overall = (
    "REGRESSION PASSED"
    if summary["failed"] == 0
    else "REGRESSION FAILED"
)

overall_class = (
    "pass" if summary["failed"] == 0 else "fail"
)

page = f"""
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport"
      content="width=device-width, initial-scale=1">

<title>GPU Memory Verification Dashboard</title>

<style>

* {{
    box-sizing: border-box;
}}

body {{
    margin: 0;
    background: #090d14;
    color: #e5e7eb;
    font-family: Arial, sans-serif;
}}

.container {{
    max-width: 1500px;
    margin: auto;
    padding: 32px;
}}

header {{
    border-bottom: 2px solid #76b900;
    padding-bottom: 24px;
    margin-bottom: 30px;
}}

h1 {{
    font-size: 32px;
    margin-bottom: 8px;
}}

.subtitle {{
    color: #94a3b8;
}}

.status {{
    font-size: 20px;
    font-weight: bold;
    margin-top: 20px;
}}

.grid {{
    display: grid;
    grid-template-columns:
        repeat(auto-fit, minmax(220px, 1fr));
    gap: 16px;
}}

.card, .panel {{
    background: #111827;
    border: 1px solid #263244;
    border-radius: 10px;
    padding: 22px;
}}

.label {{
    font-size: 12px;
    color: #94a3b8;
    letter-spacing: 1px;
}}

.value {{
    font-size: 32px;
    color: #76b900;
    font-weight: bold;
    margin-top: 12px;
}}

.panel {{
    margin-top: 28px;
}}

.coverage-item {{
    margin: 24px 0;
}}

.coverage-label {{
    display: flex;
    justify-content: space-between;
    margin-bottom: 10px;
}}

.track {{
    height: 12px;
    background: #263244;
    border-radius: 8px;
    overflow: hidden;
}}

.fill {{
    height: 100%;
    background: #76b900;
}}

p {{
    color: #94a3b8;
    font-size: 14px;
}}

.table-wrapper {{
    overflow-x: auto;
}}

table {{
    width: 100%;
    border-collapse: collapse;
    font-size: 13px;
}}

th, td {{
    text-align: left;
    padding: 13px;
    border-bottom: 1px solid #263244;
    white-space: nowrap;
}}

th {{
    background: #182233;
    color: #94a3b8;
}}

tr:hover {{
    background: #182233;
}}

.pass {{
    color: #76b900;
    font-weight: bold;
}}

.fail {{
    color: #ef4444;
    font-weight: bold;
}}

footer {{
    margin-top: 30px;
    text-align: center;
    color: #64748b;
    font-size: 13px;
}}

</style>
</head>

<body>

<div class="container">

<header>

    <h1>GPU Memory Subsystem Verification</h1>

    <div class="subtitle">
        SystemVerilog | UVM 1.2 |
        AXI Burst Subsystem | Multi-Agent Verification
    </div>

    <div class="status {overall_class}">
        {overall}
    </div>

</header>

<div class="grid">
    {card_html}
</div>

<div class="panel">
    <h2>Functional Coverage by Test</h2>
    {coverage_html}
</div>

<div class="panel">

    <h2>Detailed Regression Results</h2>

    <div class="table-wrapper">

    <table>

        <thead>
            <tr>
                <th>Test</th>
                <th>Seed</th>
                <th>Status</th>
                <th>Transactions</th>
                <th>Coverage</th>
                <th>Checked Bytes</th>
                <th>Assertion Failures</th>
                <th>Peak Outstanding</th>
                <th>Runtime</th>
            </tr>
        </thead>

        <tbody>
            {rows}
        </tbody>

    </table>

    </div>

</div>

<div class="panel">

    <h2>Verification Scope</h2>

    <p>
        Functional coverage refers to implemented
        verification coverage bins, not RTL code coverage.
    </p>

    <p>
        Assertion instance-runs represent assertion
        instances across simulations, not the total
        number of assertion evaluations.
    </p>

    <p>
        Transaction totals are cumulative across runs.
    </p>

</div>

<footer>
    Automated Verification Infrastructure |
    GPU Memory Subsystem | V6.3
</footer>

</div>

</body>
</html>
"""

output = report.parent / "verification_dashboard.html"

output.write_text(page, encoding="utf-8")

print("=" * 65)
print("DASHBOARD_GENERATION_PASS")
print(f"TOTAL_RUNS={len(runs)}")
print(f"PASS_RATE={summary['pass_rate']}%")
print(f"DASHBOARD={output}")
print("=" * 65)