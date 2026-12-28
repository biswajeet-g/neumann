
#!/usr/bin/env python3

import os
import sys
import subprocess

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, "..", "..", ".."))

sys.path.insert(0, HERE)
import tests

WORK = os.path.join(ROOT, "vcs_work")
LOG_DIR = os.path.join(WORK, "logs", "arch")
os.makedirs(LOG_DIR, exist_ok=True)

SIMULATORS = {
    "std": os.path.join(WORK, "simv_arch"),
    "big": os.path.join(WORK, "simv_arch_big"),
}

def main():
    manifest = tests.read_maps()
    selected = tests.select(sys.argv[1:])

    passed = failed = skipped = 0

    print("\nStarting RISC-V Architecture Verification\n")

    for suite, name in selected:
        tid = tests.tid(suite, name)

        if tid in tests.SKIP:
            print("[SKIP] {} - {}".format(tid, tests.SKIP[tid]))
            skipped += 1
            continue

        if tid not in manifest:
            print("[FAIL] {} - missing from manifest".format(tid))
            failed += 1
            continue

        memory_map = manifest[tid]
        sim = SIMULATORS[memory_map]

        if not os.path.isfile(sim):
            print("[FAIL] {} - simulator not found".format(tid))
            failed += 1
            continue

        signature = os.path.join(tests.B, tid + ".signature")
        log = os.path.join(LOG_DIR, tid + ".log")

        if os.path.exists(signature):
            os.remove(signature)

        command = [sim, "-no_save"] + tests.plusargs(suite, name)

        with open(log, "w") as logfile:
            result = subprocess.run(
                command,
                cwd=ROOT,
                stdout=logfile,
                stderr=subprocess.STDOUT
            )

        with open(log, "r", errors="replace") as logfile:
            output = logfile.read()

        if result.returncode != 0:
            print("[FAIL] {} - simulator exit code {}".format(
                tid, result.returncode))
            failed += 1
            continue

        if "RESULT: DONE" not in output:
            print("[FAIL] {} - simulation did not complete".format(tid))
            failed += 1
            continue

        ok, message = tests.check(suite, name)

        if ok:
            print("[PASS] {:20s} [{}] {}".format(
                tid, memory_map, message))
            passed += 1
        else:
            print("[FAIL] {:20s} [{}] {}".format(
                tid, memory_map, message))
            print("       Log:", log)
            failed += 1

    print("\n========== ARCHITECTURE TEST SUMMARY ==========")
    print("Passed :", passed)
    print("Failed :", failed)
    print("Skipped:", skipped)
    print("Total  :", passed + failed + skipped)
    print("================================================")

    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
