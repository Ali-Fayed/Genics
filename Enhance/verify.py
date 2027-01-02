"""Copied to Enhance/verify.py for new plans. Run from the app root with Python 3.9+."""

import json
import re
import subprocess
import sys
from pathlib import Path

FOLDER = Path("Enhance")
RECORD = FOLDER / "verification.json"


def require(condition, message):
    if not condition:
        raise SystemExit(message)


def committed(path, revision="HEAD"):
    return subprocess.check_output(["git", "show", f"{revision}:./{path}"], text=True)


def standards():
    return {i: line for i, line in enumerate(Path("STANDARDS.md").read_text().splitlines(), 1)
            if re.match(r"^(?:-|[0-9]+\.) ", line)}


def audit():
    """Require separate evidence for each generated rule. Human review still matters."""
    rules = standards()
    seen, notes = set(), set()
    for line in (FOLDER / "AUDIT.md").read_text().splitlines():
        match = re.fullmatch(r"L(\d+) (pass|n/a) (.+)", line)
        require(match, f"Expected L<number> pass <evidence> or L<number> n/a <reason>: {line[:12]}")
        key, evidence = int(match[1]), match[3].strip()
        require(key in rules and key not in seen and len(evidence) >= 12 and evidence != rules[key],
                f"Check the rule and evidence for L{key}.")
        require(evidence not in notes and not re.match(r"(?i)^(todo|pending|not checked|unknown|tbd)\b", evidence),
                f"Supply specific evidence for L{key}.")
        require(match[2] == "pass" or not rules[key][0].isdigit(), "The ten scored rules all need evidence.")
        notes.add(evidence)
        seen.add(key)
    require(seen == set(rules), f"Missing evidence for standards lines {sorted(set(rules) - seen)}")


def rows(text):
    entries = {}
    for line in text.splitlines():
        if not re.match(r"^\s*\|\s*B\d+", line):
            continue
        cells = [part.strip() for part in re.split(r"(?<!\\)\|", line.strip())[1:-1]]
        key = cells[0] if cells else "?"
        require(line.rstrip().endswith("|") and len(cells) == 7 and all(cells)
                and re.fullmatch(r"B[1-9]\d*", key) and key not in entries and cells[-1] in ("open", "ok"),
                f"Missing fields, duplicate ID or unresolved failure in BEHAVIOUR.md at {key}.")
        entries[key] = cells[1:]
    return entries


def preflight(recheck):
    plan = FOLDER / "PLAN.md"
    text = plan.read_text()
    for path in (FOLDER / "check.py", FOLDER / "verify.py", FOLDER / "before.json", Path("STANDARDS.md")):
        require(not path.is_symlink() and path.read_text() == committed(path), f"Restore {path} from Git.")
    require(text.split("\n## Notes\n")[0] == committed(plan).split("\n## Notes\n")[0], "Restore the plan above Notes.")
    require(not (FOLDER / "QUESTION.md").exists(), "Resolve the open question first.")
    steps = re.findall(r"^- \[([ xX])\] \*\*\d+\.", text, re.M)
    require(len(steps) >= 4, "The plan is incomplete.")
    stage = steps.index(" ") + 1 if " " in steps else len(steps)
    if recheck:
        stage = max((i for i, box in enumerate(steps, 1) if box != " "), default=0)
        require(stage, "First finish the original build step.")
    if stage <= 4:
        original = subprocess.check_output(["git", "log", "-1", "--format=%H", "--", "Enhance/before.json"], text=True).strip()
        paths = ["--", ".", ":(exclude)Enhance/", ":(exclude)STANDARDS.md"]
        changed = subprocess.check_output(["git", "diff", "--relative", "--name-only", "-z", original, *paths], text=True)
        added = subprocess.check_output(["git", "ls-files", "--others", "--exclude-standard", "-z", *paths], text=True)
        for name in (changed + added).split("\0"):
            if not name:
                continue
            test = re.search(r"(?:^|/)[^/]*Tests?(/|\.)", name) or name.endswith((".xctestplan", ".xcscheme", "project.pbxproj", "Package.swift"))
            require(stage == 4 and test, f"Capture the original behaviour before changing {name}.")
    if stage >= 2:
        require((FOLDER / "MAP.md").read_text().strip(), "Document the app map.")
    if stage >= 3:
        file = FOLDER / "BEHAVIOUR.md"
        current = rows(file.read_text())
        require(current, "Document the original behaviour in Enhance/BEHAVIOUR.md.")
        if stage > 3:
            for key, old in rows(committed(file)).items():
                require(key in current and current[key][:4] == old[:4], f"Restore the original contract for {key}.")
        if stage == len(steps):
            require(all(row[-1] == "ok" for row in current.values()), "Verify every open behaviour before finishing.")
            audit()
            require((FOLDER / "SUMMARY.md").read_text().strip(), "Write the final comparison.")
    return stage, stage == len(steps)


def result(bundle, *args):
    return json.loads(subprocess.check_output(["xcrun", "xcresulttool", "get", *args, "--path", bundle]))


def cases(nodes):
    for node in nodes:
        if node["nodeType"] == "Test Case":
            require(node.get("result") == "Passed", "A test did not pass.")
            yield node["nodeIdentifier"]
        else:
            yield from cases(node.get("children", []))


def verify(folder, stage, final, started):
    """Use independent Xcode reports, never the build script's printed totals."""
    tests, count = set(), 0
    bundles = sorted(folder.glob("*.xcresult"))
    require(bundles, "Missing Xcode result bundles in $STACK_SMITH_RESULTS.")
    for bundle in bundles:
        info = result(bundle, "build-results")
        require(info["status"] == "succeeded" and not info["errorCount"] and info["startTime"] >= started,
                f"Failed or stale build: {bundle.name}")
        if final:
            require(not info["warningCount"] and not info["analyzerWarningCount"], "Resolve the remaining build warnings.")
        if bundle.name.startswith("tests-"):
            summary = result(bundle, "test-results", "summary")
            require(summary["result"] == "Passed" and not summary["failedTests"] and not summary["skippedTests"]
                    and summary["passedTests"] > 0, "Resolve failed, skipped or empty test runs.")
            count += summary["passedTests"]
            ids = set(cases(result(bundle, "test-results", "tests")["testNodes"]))
            require(ids, "No test identities found.")
            tests.update(bundle.stem + "/" + name for name in ids)
    previous = json.loads(committed(RECORD)) if stage > 1 else {"tests": [], "count": 0}
    missing = set(previous["tests"]) - tests
    require(not missing and count >= previous["count"], f"Test coverage shrank. Restore tests: {sorted(missing)[:10]}")
    require(count or (stage < 4 and not json.loads((FOLDER / "before.json").read_text()).get("tests")),
            "Run all existing tests and add characterization tests before refactoring.")
    require(set(previous.get("bundles", [])) <= {b.name for b in bundles}, "Restore all previous build and test destinations.")
    if final:
        require(any(b.name.startswith("release-") for b in bundles), "Missing separate release-*.xcresult build.")
    return {"count": count, "tests": sorted(tests), "bundles": [b.name for b in bundles]}


if __name__ == "__main__":
    action = sys.argv[1]
    if action == "audit":
        for number, rule in standards().items():
            print(f"L{number} open {rule}")
    elif action == "before":
        try:
            stage, final = preflight(sys.argv[2] == "check")
        except FileNotFoundError as error:
            raise SystemExit(f"Missing required evidence: {error.filename}") from None
        if final:
            subprocess.run([sys.executable, "Enhance/check.py", "--quick"], check=True)
        print(f"{stage} {int(final)}")
    else:
        folder = Path(sys.argv[2])
        stage, final = map(int, (folder / "stage").read_text().splitlines()[-1].split())
        record = verify(folder, stage, final, float(sys.argv[3]))
        (folder / "verification.json").write_text(json.dumps(record, indent=2) + "\n")
        print(record["count"])
