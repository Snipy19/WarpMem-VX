import subprocess
import re
import csv
import json
import time
import argparse
from pathlib import Path
from datetime import datetime

ROOT = Path(__file__).resolve().parents[2]

XSIM = Path(
    r"C:\Xilinx\2025.1\Vivado\bin\xsim.bat"
)

SIM_DIR = (
    ROOT / "vivado_build"
    / "GPU_Memory_Final.sim"
    / "sim_1" / "behav" / "xsim"
)

SNAPSHOT = "tb_axi_uvm_behav"

REPORT_DIR = ROOT / "reports" / "v6"

TESTS = {
    "smoke": "axi_smoke_test",
    "random": "axi_random_test",
    "stress": "axi_stress_test",
    "error": "axi_error_test",
    "full": "axi_full_test"
}


def extract(pattern, text, cast=int, default=None):

    matches = re.findall(pattern, text, re.MULTILINE)

    return cast(matches[-1]) if matches else default


def run_test(test, seed, log_dir):

    log_file = log_dir / f"{test}_seed{seed}.log"

    command = (
        f'"{XSIM}" {SNAPSHOT} '
        f'--runall --sv_seed {seed} '
        f'--testplusarg "UVM_TESTNAME={test}" '
        f'--log "{log_file}"'
    )

    start = time.perf_counter()

    return_code = -1
    execution_error = ""

    try:

        result = subprocess.run(
            command,
            cwd=SIM_DIR,
            shell=True,
            capture_output=True,
            text=True,
            errors="replace",
            timeout=1800
        )

        return_code = result.returncode

        console = result.stdout + "\n" + result.stderr

    except subprocess.TimeoutExpired:

        execution_error = "TIMEOUT"
        console = "SIMULATION TIMEOUT"

    except Exception as exc:

        execution_error = str(exc)
        console = str(exc)

    elapsed = round(time.perf_counter() - start, 2)

    console_file = log_dir / f"{test}_seed{seed}.console.txt"

    console_file.write_text(console, encoding="utf-8")

    if log_file.exists():

        text = log_file.read_text(
            encoding="utf-8",
            errors="replace"
        )

    else:

        text = console

    transactions = extract(
        r"TOTAL_TRANSACTIONS=(\d+)", text
    )

    coverage = extract(
        r"FUNCTIONAL_COVERAGE=([\d.]+)%",
        text, float
    )

    errors = extract(
        r"UVM_ERROR\s*:\s*(\d+)", text
    )

    fatals = extract(
        r"UVM_FATAL\s*:\s*(\d+)", text
    )

    warnings = extract(
        r"UVM_WARNING\s*:\s*(\d+)", text
    )

    checked_bytes = extract(
        r"CHECKED_BYTES=(\d+)", text
    )

    sva = re.findall(
        r"SVA_RESULT PORT=(\d+)"
        r"\s+ASSERTIONS=(\d+)"
        r"\s+FAILURES=(\d+)",
        text
    )

    assertion_count = sum(
        int(row[1]) for row in sva
    )

    assertion_failures = sum(
        int(row[2]) for row in sva
    )

    sva_ports = {int(row[0]) for row in sva}

    scoreboard_pass = "SCOREBOARD_PASS" in text

    correct_test = (
        f"TEST={test} MUTATION=0" in text
    )

    completed = (
        "ALL ENABLED PHASES COMPLETED" in text
    )

    peak = re.findall(
        r"PEAK_OUTSTANDING=(\d+)", text
    )

    simulator_error = bool(re.search(
        r"(?im)^\s*(?:ERROR|FATAL)\s*:",
        text + "\n" + console
    ))

    passed = (
        return_code == 0
        and not execution_error
        and correct_test
        and completed
        and scoreboard_pass
        and errors == 0
        and fatals == 0
        and transactions is not None
        and transactions > 0
        and coverage is not None
        and sva_ports == {0, 1, 2, 3}
        and assertion_count == 40
        and assertion_failures == 0
        and not simulator_error
    )

    return {
        "test": test,
        "seed": seed,
        "status": "PASS" if passed else "FAIL",
        "transactions": transactions,
        "functional_coverage": coverage,
        "checked_bytes": checked_bytes,
        "assertions": assertion_count,
        "assertion_failures": assertion_failures,
        "uvm_warnings": warnings,
        "uvm_errors": errors,
        "uvm_fatals": fatals,
        "peak_outstanding": max(
            map(int, peak), default=0
        ),
        "scoreboard_pass": scoreboard_pass,
        "simulator_error": simulator_error,
        "return_code": return_code,
        "execution_error": execution_error,
        "runtime_seconds": elapsed,
        "log": str(log_file)
    }


def save_reports(results, output_dir):

    with open(
        output_dir / "regression_results.csv",
        "w", newline="", encoding="utf-8"
    ) as file:

        writer = csv.DictWriter(
            file, fieldnames=results[0].keys()
        )

        writer.writeheader()
        writer.writerows(results)

    passed = [
        r for r in results if r["status"] == "PASS"
    ]

    coverage = [
        r["functional_coverage"]
        for r in passed
        if r["functional_coverage"] is not None
    ]

    summary = {
        "total_runs": len(results),
        "passed": len(passed),
        "failed": len(results) - len(passed),

        "pass_rate": round(
            100 * len(passed) / len(results), 2
        ),

        "verified_transactions": sum(
            r["transactions"] or 0 for r in passed
        ),

        "verified_bytes": sum(
            r["checked_bytes"] or 0 for r in passed
        ),

        "assertion_instance_runs": sum(
            r["assertions"] for r in passed
        ),

        "assertion_failures": sum(
            r["assertion_failures"] for r in results
        ),

        "mean_run_coverage": round(
            sum(coverage) / len(coverage), 2
        ) if coverage else None,

        "max_run_coverage": max(
            coverage, default=None
        ),

        "min_run_coverage": min(
            coverage, default=None
        ),

        "runtime_seconds": round(
            sum(r["runtime_seconds"] for r in results),
            2
        )
    }

    with open(
        output_dir / "regression_summary.json",
        "w", encoding="utf-8"
    ) as file:

        json.dump(
            {"summary": summary, "runs": results},
            file, indent=4
        )

    return summary


def main():

    parser = argparse.ArgumentParser()

    parser.add_argument(
        "--mode",
        choices=["quick", "standard", "full"],
        default="quick"
    )

    args = parser.parse_args()

    if not XSIM.exists():
        raise FileNotFoundError(XSIM)

    if not (SIM_DIR / "xsim.dir" / SNAPSHOT).exists():
        raise FileNotFoundError("Snapshot not found")

    if args.mode == "quick":

        plan = [
            (TESTS["smoke"], seed)
            for seed in [42, 101, 202]
        ]

    elif args.mode == "standard":

        plan = [
            (test, seed)
            for test in TESTS.values()
            for seed in [42, 101, 202, 303, 404]
        ]

    else:

        plan = [
            (test, seed)
            for test in TESTS.values()
            for seed in range(1, 101)
        ]

    run_id = datetime.now().strftime(
        "%Y%m%d_%H%M%S_%f"
    )

    output_dir = REPORT_DIR / f"{args.mode}_{run_id}"

    log_dir = output_dir / "logs"

    log_dir.mkdir(parents=True, exist_ok=False)

    results = []

    print("=" * 65)
    print("GPU MEMORY ASIC VERIFICATION REGRESSION V6")
    print(f"MODE={args.mode}")
    print(f"PLANNED_RUNS={len(plan)}")
    print("=" * 65)

    for index, (test, seed) in enumerate(plan, 1):

        print(
            f"\n[{index}/{len(plan)}] "
            f"TEST={test} SEED={seed}",
            flush=True
        )

        result = run_test(test, seed, log_dir)

        results.append(result)

        save_reports(results, output_dir)

        print(
            f"STATUS={result['status']} | "
            f"TXNS={result['transactions']} | "
            f"COV={result['functional_coverage']}% | "
            f"TIME={result['runtime_seconds']}s",
            flush=True
        )

    summary = save_reports(results, output_dir)

    print("\n" + "=" * 65)
    print("REGRESSION SUMMARY")
    print(json.dumps(summary, indent=4))
    print(f"REPORT_DIRECTORY={output_dir}")
    print("=" * 65)

    raise SystemExit(
        0 if summary["failed"] == 0 else 1
    )


if __name__ == "__main__":
    main()