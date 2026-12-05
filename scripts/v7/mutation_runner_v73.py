import subprocess
import re
import csv
import json
import time
import argparse

from pathlib import Path
from datetime import datetime


ROOT = Path(__file__).resolve().parents[2]

VIVADO_BIN = Path(
    r"C:\Xilinx\2025.1\Vivado\bin"
)

XELAB = VIVADO_BIN / "xelab.bat"
XSIM = VIVADO_BIN / "xsim.bat"

SIM_DIR = (
    ROOT / "vivado_build"
    / "GPU_Memory_Final.sim"
    / "sim_1" / "behav" / "xsim"
)

REPORT_DIR = ROOT / "reports" / "v7"

MUTATIONS = {
    0: "Golden RTL",
    1: "Byte Strobe Corruption",
    2: "Read Data Corruption",
    3: "Bank aliasing",
    4: "Incorrect BID",
    5: "Incorrect RLAST",
    6: "Incorrect error response",
    7: "Read response instability",
    8: "Dropped AR request",
    9: "Port 3 starvation"
}

TEST = "axi_smoke_test"


def extract(pattern, text, default=None):

    matches = re.findall(
        pattern, text, re.MULTILINE
    )

    return int(matches[-1]) if matches else default


def read_log(path):

    if path.exists():

        return path.read_text(
            encoding="utf-8",
            errors="replace"
        )

    return ""


def execute(command, console_file, timeout):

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
            timeout=timeout
        )

        return_code = result.returncode

        console = (
            result.stdout + "\n" + result.stderr
        )

    except subprocess.TimeoutExpired:

        execution_error = "TIMEOUT"
        console = "PROCESS TIMEOUT"

    except Exception as exc:

        execution_error = str(exc)
        console = str(exc)

    elapsed = round(
        time.perf_counter() - start, 2
    )

    console_file.write_text(
        console, encoding="utf-8"
    )

    return (
        return_code,
        console,
        execution_error,
        elapsed
    )


def build_snapshot(mutation, build_dir, run_id):

    snapshot = (
        f"tb_axi_uvm_m{mutation}_{run_id}"
    )

    log_file = (
        build_dir / f"mutation_{mutation}.log"
    )

    console_file = (
        build_dir / f"mutation_{mutation}.console.txt"
    )

    command = (
        f'"{XELAB}" '
        '--debug typical --relax --mt 2 '
        '-L xil_defaultlib '
        '-L uvm '
        '-L unisims_ver '
        '-L unimacro_ver '
        '-L secureip '
        f'--generic_top "MUTATION={mutation}" '
        f'--snapshot {snapshot} '
        'xil_defaultlib.tb_axi_uvm '
        'xil_defaultlib.glbl '
        f'-log "{log_file}"'
    )

    print(
        f"\nBUILDING M{mutation}: "
        f"{MUTATIONS[mutation]}",
        flush=True
    )

    rc, console, error, elapsed = execute(
        command,
        console_file,
        timeout=600
    )

    text = read_log(log_file) + "\n" + console

    snapshot_path = (
        SIM_DIR / "xsim.dir" / snapshot
    )

    success = (
        rc == 0
        and not error
        and snapshot_path.exists()
        and not re.search(
            r"(?im)^\s*ERROR\s*:",
            text
        )
    )

    print(
        f"BUILD_STATUS={'PASS' if success else 'FAIL'} "
        f"TIME={elapsed}s",
        flush=True
    )

    return {
        "mutation": mutation,
        "snapshot": snapshot,
        "success": success,
        "return_code": rc,
        "execution_error": error,
        "runtime_seconds": elapsed,
        "log": str(log_file)
    }


def run_mutation(mutation, snapshot, seed, log_dir):

    name = f"m{mutation}_seed{seed}"

    log_file = log_dir / f"{name}.log"

    console_file = (
        log_dir / f"{name}.console.txt"
    )

    command = (
        f'"{XSIM}" {snapshot} '
        f'--runall --sv_seed {seed} '
        f'--testplusarg "UVM_TESTNAME={TEST}" '
        f'--log "{log_file}"'
    )

    rc, console, execution_error, elapsed = execute(
        command,
        console_file,
        timeout=1800
    )

    text = read_log(log_file)

    if not text:
        text = console

    return classify(mutation, seed, log_file, text, console, rc, execution_error, elapsed)


def classify(mutation, seed, log_file, text, console, rc, execution_error, elapsed):
    combined = text + "\n" + console

    correct_configuration = (
        f"TEST={TEST} MUTATION={mutation}" in text
    )

    completed = (
        "ALL ENABLED PHASES COMPLETED" in text
    )

    scoreboard_pass = (
        "SCOREBOARD_PASS" in text
    )

    transactions = extract(
        r"TOTAL_TRANSACTIONS=(\d+)",
        text
    )

    checked_bytes = extract(
        r"CHECKED_BYTES=(\d+)",
        text
    )

    uvm_errors = extract(
        r"UVM_ERROR\s*:\s*(\d+)",
        text
    )

    uvm_fatals = extract(
        r"UVM_FATAL\s*:\s*(\d+)",
        text
    )

    sva = re.findall(
        r"SVA_RESULT PORT=(\d+)"
        r"\s+ASSERTIONS=(\d+)"
        r"\s+FAILURES=(\d+)",
        text
    )

    sva_ports = {
        int(row[0]) for row in sva
    }

    assertion_count = sum(
        int(row[1]) for row in sva
    )

    assertion_failures = sum(
        int(row[2]) for row in sva
    )

    data_mismatches = extract(
        r"DATA_MISMATCHES=(\d+)",
        text
    )

    response_mismatches = extract(
        r"RESPONSE_MISMATCHES=(\d+)",
        text
    )

    id_mismatches = extract(
        r"ID_MISMATCHES=(\d+)",
        text
    )

    simulator_crash = bool(
        re.search(
            r"EXCEPTION_ACCESS_VIOLATION"
            r"|SEGMENTATION FAULT"
            r"|INTERNAL SIMULATOR ERROR"
            r"|SIGNAL SIGSEGV"
            r"|\[XSIM 43-3294\]",
            combined,
            re.IGNORECASE
        )
    )

    simulator_error = bool(
        re.search(
            r"(?im)^\s*(?:ERROR|FATAL)\s*:",
            combined
        )
    )

    # Only count evidence relevant to the injected fault.
    patterns = {
        1: r"\[SCB_DATA_MISMATCH\]",
        2: r"\[SCB_DATA_MISMATCH\]",
        3: r"\[SCB_DATA_MISMATCH\]",
        4: r"\[(?:MON_BID|SCB_ID|B_ID)\]",
        5: r"\[(?:MON_RLAST|R_LAST)\]",
        6: r"\[(?:SCB_RESPONSE|SCB_RRESP|MON_RRESP|MON_BRESP|R_RESP|B_RESP|SEQ_RESPONSE)\]",
        7: r"SVA_FAIL PORT=\d+ R_STABILITY",
        8: r"MUTATION_CHECK FIFO_ACCOUNTING_FAIL expected=\d+ actual=\d+",
        9: r"MUTATION_CHECK BANK_PROGRESS_FAIL BANK=\d+ PORT=\d+",
    }
    evidence = []
    for line in text.splitlines():
        if mutation in patterns and re.search(patterns[mutation], line, re.I):
            if mutation <= 6 and not re.search(r"UVM_(?:ERROR|FATAL)\s+", line):
                continue
            evidence.append(line.strip())
    checker_failure = bool(re.search(r"SVA_FAIL PORT=\d+|MUTATION_CHECK (?:FIFO_ACCOUNTING_FAIL|BANK_PROGRESS_FAIL)", combined))

    clean_pass = (
        rc == 0
        and not execution_error
        and not simulator_crash
        and not simulator_error
        and not checker_failure
        and correct_configuration
        and completed
        and scoreboard_pass
        and uvm_errors == 0
        and uvm_fatals == 0
        and transactions is not None
        and transactions > 0
        and sva_ports == {0, 1, 2, 3}
        and assertion_count == 40
        and assertion_failures == 0
    )

    if (
        execution_error
        or simulator_crash
        or not correct_configuration
    ):

        status = "INFRA_ERROR"

    elif mutation == 0:

        status = (
            "GOLDEN_PASS"
            if clean_pass
            else "GOLDEN_FAIL"
        )

    elif evidence:

        status = "DETECTED"

    elif clean_pass:

        status = "SURVIVED"

    else:

        status = "INCONCLUSIVE"

    return {
        "mutation": mutation,
        "fault": MUTATIONS[mutation],
        "seed": seed,
        "test": TEST,
        "status": status,
        "transactions": transactions,
        "checked_bytes": checked_bytes,
        "uvm_errors": uvm_errors,
        "uvm_fatals": uvm_fatals,
        "assertions": assertion_count,
        "assertion_failures": assertion_failures,
        "data_mismatches": data_mismatches,
        "response_mismatches": response_mismatches,
        "id_mismatches": id_mismatches,
        "scoreboard_pass": scoreboard_pass,
        "correct_configuration": correct_configuration,
        "completed": completed,
        "simulator_crash": simulator_crash,
        "return_code": rc,
        "execution_error": execution_error,
        "runtime_seconds": elapsed,
        "evidence_count": len(evidence),
        "first_evidence": (
            evidence[0] if evidence else ""
        ),
        "log": str(log_file)
    }


def save_reports(results, builds, output_dir):

    if results:

        with open(
            output_dir / "mutation_results.csv",
            "w",
            newline="",
            encoding="utf-8"
        ) as file:

            writer = csv.DictWriter(
                file,
                fieldnames=results[0].keys()
            )

            writer.writeheader()
            writer.writerows(results)

    golden = [
        r for r in results
        if r["mutation"] == 0
    ]

    mutants = [
        r for r in results
        if r["mutation"] != 0
    ]

    golden_passed = sum(
        r["status"] == "GOLDEN_PASS"
        for r in golden
    )

    golden_pass_seeds = {
        r["seed"] for r in golden
        if r["status"] == "GOLDEN_PASS"
    }

    detected_runs = [
        r for r in mutants
        if r["status"] == "DETECTED"
        and r["seed"] in golden_pass_seeds
    ]

    detected_ids = sorted({
        r["mutation"] for r in detected_runs
    })

    tested_ids = sorted({
        r["mutation"] for r in mutants
    })

    survived = [
        r for r in mutants
        if r["status"] == "SURVIVED"
    ]

    infra_errors = sum(
        r["status"] == "INFRA_ERROR"
        for r in results
    )

    inconclusive = sum(
        r["status"] == "INCONCLUSIVE"
        for r in results
    )

    total_mutants = len(MUTATIONS) - 1

    summary = {
        "total_runs": len(results),
        "golden_runs": len(golden),
        "golden_passed": golden_passed,
        "golden_failed": len(golden) - golden_passed,

        "golden_pass_rate": round(
            100 * golden_passed / len(golden), 2
        ) if golden else None,

        "mutants_planned": total_mutants,
        "mutants_tested": len(tested_ids),
        "mutants_detected": len(detected_ids),
        "detected_mutation_ids": detected_ids,

        "mutation_score": round(
            100 * len(detected_ids) / total_mutants, 2
        ) if mutants else None,

        "mutant_runs": len(mutants),
        "detected_runs": len(detected_runs),
        "survived_runs": len(survived),
        "infrastructure_errors": infra_errors,
        "inconclusive_runs": inconclusive,

        "detection_rate": round(
            100 * len(detected_runs) / len(mutants), 2
        ) if mutants else None,

        "build_failures": sum(
            not b["success"] for b in builds
        ),

        "runtime_seconds": round(
            sum(
                r["runtime_seconds"]
                for r in results
            ) +
            sum(
                b["runtime_seconds"]
                for b in builds
            ),
            2
        )
    }

    with open(
        output_dir / "mutation_summary.json",
        "w",
        encoding="utf-8"
    ) as file:

        json.dump(
            {
                "summary": summary,
                "builds": builds,
                "runs": results
            },
            file,
            indent=4
        )

    return summary


def reclassify(source):
    source = Path(source).resolve()
    original = json.loads((source / "mutation_summary.json").read_text(encoding="utf-8"))
    builds = original["builds"]
    results = []
    for old in original["runs"]:
        mutation, seed = old["mutation"], old["seed"]
        name = f"m{mutation}_seed{seed}"
        log = source / "logs" / f"{name}.log"
        if not log.is_file():
            raise FileNotFoundError(log)
        console = read_log(source / "logs" / f"{name}.console.txt")
        result = classify(mutation, seed, log, read_log(log), console,
                          old["return_code"], old["execution_error"], old["runtime_seconds"])
        results.append(result)
        print(f"M{mutation} SEED={seed}: {old['status']} -> {result['status']}")
        if result["first_evidence"]:
            print("EVIDENCE=" + result["first_evidence"])
    output = source / ("reclassified_" + datetime.now().strftime("%Y%m%d_%H%M%S_%f"))
    output.mkdir()
    summary = save_reports(results, builds, output)
    (output / "provenance.json").write_text(json.dumps({
        "source": str(source), "method": "offline log reclassification",
        "new_simulations": 0, "original_summary": original["summary"]
    }, indent=4), encoding="utf-8")
    success = (summary["golden_runs"] > 0 and summary["golden_failed"] == 0
               and summary["mutation_score"] == 100 and summary["detection_rate"] == 100
               and summary["build_failures"] == 0 and summary["infrastructure_errors"] == 0
               and summary["inconclusive_runs"] == 0)
    print(json.dumps(summary, indent=4))
    print("FINAL_STATUS=" + ("PASS" if success else "REVIEW_REQUIRED"))
    print(f"REPORT_DIRECTORY={output}")
    raise SystemExit(0 if success else 1)


def main():

    parser = argparse.ArgumentParser()

    parser.add_argument(
        "--mode",
        choices=["quick", "standard"],
        default="quick"
    )

    parser.add_argument("--golden-only", action="store_true")
    parser.add_argument("--reclassify", type=Path, metavar="REPORT_DIRECTORY")
    args = parser.parse_args()
    if args.reclassify:
        reclassify(args.reclassify)
    if args.golden_only:
        MUTATIONS_KEYS = [0]
    else:
        MUTATIONS_KEYS = list(MUTATIONS)

    for path in [XELAB, XSIM, SIM_DIR]:

        if not path.exists():

            raise FileNotFoundError(path)

    seeds = (
        [42]
        if args.mode == "quick"
        else [42, 101, 202, 303, 404]
    )

    run_id = datetime.now().strftime(
        "%Y%m%d_%H%M%S_%f"
    )

    output_dir = (
        REPORT_DIR / f"{args.mode}_{run_id}"
    )

    log_dir = output_dir / "logs"
    build_dir = output_dir / "build"

    log_dir.mkdir(
        parents=True, exist_ok=False
    )

    build_dir.mkdir(
        parents=True, exist_ok=False
    )

    results = []
    builds = []

    planned_runs = (
        len(MUTATIONS_KEYS) * len(seeds)
    )

    print("=" * 70)
    print("GPU MEMORY MUTATION VERIFICATION V7.4")
    print(f"MODE={args.mode}")
    print(f"PLANNED_RUNS={planned_runs}")
    print(f"SEEDS={seeds}")
    print("=" * 70)

    index = 0

    for mutation in MUTATIONS_KEYS:

        build = build_snapshot(
            mutation,
            build_dir,
            run_id
        )

        builds.append(build)

        save_reports(
            results, builds, output_dir
        )

        if not build["success"]:

            print(
                f"BUILD_FAILED M{mutation}"
            )

            print(
                f"CHECK_LOG={build['log']}"
            )

            break

        for seed in seeds:

            index += 1

            print(
                f"\n[{index}/{planned_runs}] "
                f"MUTATION={mutation} SEED={seed}",
                flush=True
            )

            result = run_mutation(
                mutation,
                build["snapshot"],
                seed,
                log_dir
            )

            results.append(result)

            save_reports(
                results, builds, output_dir
            )

            print(
                f"STATUS={result['status']} | "
                f"UVM_ERRORS={result['uvm_errors']} | "
                f"SVA_FAILURES="
                f"{result['assertion_failures']} | "
                f"TIME={result['runtime_seconds']}s",
                flush=True
            )

            if result["first_evidence"]:

                print(
                    "EVIDENCE="
                    + result["first_evidence"],
                    flush=True
                )

        if mutation == 0:

            if any(
                r["status"] != "GOLDEN_PASS"
                for r in results
            ):

                print(
                    "STOP: Golden baseline failed"
                )

                break

    summary = save_reports(
        results, builds, output_dir
    )

    success = (
        len(results) == planned_runs
        and summary["build_failures"] == 0
        and summary["golden_failed"] == 0
        and summary["mutation_score"] == 100
        and summary["detection_rate"] == 100
        and summary["infrastructure_errors"] == 0
        and summary["inconclusive_runs"] == 0
    )

    if args.golden_only:
        success = len(results) == planned_runs and all(r["status"] == "GOLDEN_PASS" for r in results) and all(b["success"] for b in builds)

    print("\n" + "=" * 70)
    print("MUTATION VERIFICATION SUMMARY")
    print(json.dumps(summary, indent=4))

    print(
        "FINAL_STATUS="
        + ("PASS" if success else "REVIEW_REQUIRED")
    )

    print(f"REPORT_DIRECTORY={output_dir}")
    print("=" * 70)

    raise SystemExit(0 if success else 1)


if __name__ == "__main__":
    main()
