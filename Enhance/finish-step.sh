#!/bin/sh
# Finishes one step of Enhance/PLAN.md: checks the rules, builds and tests the app, ticks the step, and commits what is in this app's folder.
# Use it in the app's folder: sh Enhance/finish-step.sh 3 "What changed, in one sentence"
# To build and test the last commit once more, without a new one: sh Enhance/finish-step.sh check
# When the app didn't build before the plan: sh Enhance/finish-step.sh repair "What was broken, and what repaired it"
set -u
cd "$(dirname "$0")/.." || exit 2
number="${1:-}"
note="${2:-}"
plan="Enhance/PLAN.md"
prefix="$(git rev-parse --show-prefix)" || exit 2
place() { git rev-parse --git-path "$1"; }
# What is in this app's folder now, as Git would commit it. The real index stays as it is.
tree_now() {
  index="$(mktemp "${TMPDIR:-/tmp}/stack-smith-index.XXXXXX")" || return 1
  cp "$(place index)" "$index" && GIT_INDEX_FILE="$index" git add --all -- . && GIT_INDEX_FILE="$index" git write-tree ${prefix:+--prefix="$prefix"}
  result=$?
  rm -f "$index"
  return $result
}
# Files with Git beside this app, in the same repository, whose open changes the build would use without anyone seeing them in the commit.
changed_outside() { [ -z "$prefix" ] || git diff --name-only HEAD -- ":(top)" ":(top,exclude,literal)$prefix"; }
# Plans generated before strict verification keep their original build contract.
strict=false
origin="$(git log -1 --format=%H -- Enhance/before.json)"
if [ -n "$origin" ] && git cat-file -e "$origin:./Enhance/verify.py" 2>/dev/null; then
  strict=true
  STACK_SMITH_RESULTS="$(mktemp -d "${TMPDIR:-/tmp}/stack-smith-results.XXXXXX")" || exit 2
  export STACK_SMITH_RESULTS
  trap 'rm -rf "$STACK_SMITH_RESULTS"' EXIT
  git diff --quiet "$origin" -- Enhance/verify.py || { echo "Restore Enhance/verify.py." >&2; exit 2; }
  if [ "$number" = repair ]; then echo "1 0" > "$STACK_SMITH_RESULTS/stage"; else
  python3 Enhance/verify.py before "$number" > "$STACK_SMITH_RESULTS/stage" || { cat "$STACK_SMITH_RESULTS/stage" >&2; exit 1; }
  fi
fi
check_rules() {
  if grep -q '^- \*\*Rename target:' "$plan" || git show HEAD:./Enhance/PLAN.md | grep -q '^- \*\*Rename target:'; then
    python3 - "$number" <<'RENAME_CHECK' || return 1
"""Embedded in finish-step.sh so both new and resumed Xcode plans verify renames."""

import json
import re
import subprocess
import sys
import xml.etree.ElementTree as XML
from pathlib import Path
from urllib.parse import unquote


def require_rename(ok, message):
    if not ok:
        raise SystemExit("Rename incomplete. " + message)


def check_rename(plan, step, root):
    request = re.search(r"^- \*\*Rename target:\*\* `([^`\n]+)` → `([^`\n]+)`", plan, re.M)
    if not request:
        return
    old, new = request.groups()
    rename = re.search(r"^- \[([ xX])\] \*\*(\d+)\. Rename target to ", plan, re.M)
    require_rename(rename, "Restore the rename step in PLAN.md.")
    if rename[1] == " " and step != rename[2]:
        return
    entry = re.search(r"^- \*\*Project:\*\* `([^`\n]+)`", plan, re.M)
    require_rename(entry, "Restore the original project path in PLAN.md.")
    original = Path(entry[1])
    if original.name == "Package.swift":
        return
    require_rename(not original.is_absolute() and ".." not in original.parts and
                   original.suffix in (".xcworkspace", ".xcodeproj") and
                   not re.search(r"[/\\:\x00-\x1f]", new) and new not in (".", ".."),
                   "Use a valid project name and relative path.")
    folder = root / original.parent
    require_rename(folder.resolve().is_relative_to(root.resolve()), "Keep the project in the app folder.")
    project = folder / (new + ".xcodeproj")
    workspace = folder / (new + ".xcworkspace")
    # Use directory entries for exact case even on a case-insensitive volume.
    names = {p.name for p in folder.iterdir()}
    require_rename(project.name in names and not project.is_symlink() and (project / "project.pbxproj").is_file(),
                   f"Expected {project} with its project.pbxproj.")
    for suffix in (".xcodeproj", ".xcworkspace"):
        require_rename(old + suffix not in names, f"Remove stale {old}{suffix} after migrating its references.")
    pbx = subprocess.check_output(["plutil", "-convert", "json", "-o", "-", project / "project.pbxproj"])
    objects = json.loads(pbx)["objects"]
    targets = {key: obj for key, obj in objects.items() if obj.get("isa") == "PBXNativeTarget"}
    apps = {key for key, obj in targets.items() if obj.get("name") == new and obj.get("productType") == "com.apple.product-type.application"}
    require_rename(apps, f"Expected an application target named {new}.")
    for key, target in targets.items():
        require_rename(target.get("name") not in (old, old + "Tests", old + "UITests"), "Rename the matching app and test targets.")
        if key in apps:
            require_rename(target.get("productName", new) in (new, "$(TARGET_NAME)", "${TARGET_NAME}"), "Update the app product name.")
    if workspace.name in names:
        data = workspace / "contents.xcworkspacedata"
        require_rename(data.is_file(), "Restore the workspace contents.")
        locations = [unquote(x.get("location", "")) for x in XML.parse(data).iter("FileRef")]
        require_rename(any(x.endswith((":" + project.name, "/" + project.name)) for x in locations)
                       and not any(x.endswith((":" + old + ".xcodeproj", "/" + old + ".xcodeproj")) for x in locations),
                       "Point the workspace at the renamed project.")
    linked = False
    for container in (project, workspace):
        for scheme in (container / "xcshareddata/xcschemes").glob("*.xcscheme"):
            for ref in XML.parse(scheme).iter("BuildableReference"):
                source = unquote(ref.get("ReferencedContainer", ""))
                require_rename(not source.endswith((":" + old + ".xcodeproj", "/" + old + ".xcodeproj")), f"Fix the old container in {scheme.name}.")
                if ref.get("BlueprintIdentifier") in apps:
                    require_rename(ref.get("BlueprintName") == new and source.endswith((":" + project.name, "/" + project.name)),
                                   f"Correct the app reference in {scheme.name}.")
                    linked |= scheme.stem == new or scheme.stem.startswith((new + " ", new + "-"))
    require_rename(linked, f"Share a scheme named {new} or {new} Debug linked to the app target.")


if __name__ == "__main__":
    committed_plan = subprocess.check_output(["git", "show", "HEAD:./Enhance/PLAN.md"], text=True)
    check_rename(committed_plan, sys.argv[1], Path.cwd())
RENAME_CHECK
  fi
  if $strict; then
    # Never accept a hand-edited count file as the baseline, even on a retry.
    baseline="$STACK_SMITH_RESULTS/rules.json"
    if git cat-file -e HEAD:./Enhance/rules.json 2>/dev/null; then
      git show HEAD:./Enhance/rules.json > "$baseline" || return 1
    elif [ "$number" != 1 ]; then
      echo "Missing committed rule baseline." >&2; return 1
    fi
    python3 Enhance/check.py --quick --never-worse "$baseline" || return 1
    if [ "$number" != check ]; then cp "$baseline" "$1" || return 1; fi
    return 0
  fi
  [ -f Enhance/check.py ] || return 0
  python3 Enhance/check.py --quick --never-worse "$1" && return 0
  echo "A rule is broken in more places than before. Repair them, or write // rule-exception: <reason> at the place." >&2
  return 1
}
# Builds and tests, and refuses when that changed a file, because then the commit wouldn't be what was tested. Leaves the tree in $tested.
build_and_test() {
  tested="$(tree_now)" || { echo "Git can't read the files. Is a merge still open?" >&2; return 1; }
  log="$(place stack-smith-build.log)"
  started="$(date +%s)"
  { bash Enhance/build.sh 2>&1; echo "$?" > "$log.end"; } | tee "$log"
  if [ "$(cat "$log.end")" != "0" ]; then
    echo "The app doesn't build, or a test fails. Repair it and run this again. Nothing was committed." >&2
    if [ "$number" = 1 ]; then
      git rev-parse HEAD > "$(place stack-smith-broken)"
      cat >&2 <<'REPAIR_HELP'
If Enhance/build.sh is right and the app itself was broken before this plan, repair it now and go on. Don't stop and don't ask, also when step 1 of the plan says so:
1. Repair only what keeps it from building or its tests from running: run pod install or resolve the packages, raise a deployment target to the lowest one this Xcode accepts, add a missing import, use the new name of a renamed API, remove a reference to a file that exists nowhere. Change nothing else, and never weaken or delete a test.
2. Run: sh Enhance/finish-step.sh repair "What was broken, and what repaired it". It builds, tests and commits the repairs on their own. The repaired app is then what the work is compared with.
3. Delete Enhance/QUESTION.md if it was about this, and finish step 1.
REPAIR_HELP
    fi
    return 1
  fi
  after="$(tree_now)" || return 1
  if [ "$tested" != "$after" ]; then
    echo "Building changed these files, so what was tested is not what is here now:" >&2
    git diff-tree -r --name-only "$tested" "$after" | head -n 10 >&2
    echo "Keep them if they belong to the app, or add them to .gitignore. Then run this again." >&2
    return 1
  fi
  if $strict; then
    verified_tests="$(python3 Enhance/verify.py after "$STACK_SMITH_RESULTS" "$started")" || return 1
    if [ "$number" != check ] && [ "$number" != repair ]; then
      cp "$STACK_SMITH_RESULTS/verification.json" Enhance/verification.json || return 1
      # Only the generated evidence file may differ from the tested tree.
      recorded="$(tree_now)" || return 1
      git diff-tree --quiet -r "$tested" "$recorded" -- ':(top,exclude,literal)Enhance/verification.json' || return 1
      tested="$recorded"
    fi
  fi
}
# Notes that this very commit was built and tested. Stack Smith only puts commits online that have such a note.
write_receipt() {
  different="$(git diff-tree -r --name-only "$tested" "HEAD:$prefix" | grep -vx 'Enhance/PLAN.md')"
  if [ -n "$different" ]; then echo "Git changed files during the commit, so it still has to be checked: sh Enhance/finish-step.sh check" >&2; return 1; fi
  if [ -n "$(changed_outside)" ]; then echo "Files outside this app's folder have open changes, so the build doesn't prove the commit. Once they are committed, run: sh Enhance/finish-step.sh check" >&2; return 1; fi
  log="$(place stack-smith-build.log)"
  # How many tests ran, when the build says so: the largest XCTest suite and every run of Swift Testing.
  tests="$(awk '/Executed [0-9]+ test/ { for (i = 1; i < NF; i++) if ($i == "Executed" && $(i + 1) + 0 >= most) { most = $(i + 1) + 0; seen = 1 } } /Test run with [0-9]+ test/ { for (i = 1; i < NF; i++) if ($i == "with") { sum += $(i + 1); seen = 1; break } } END { print seen ? most + sum : "null" }' "$log")"
  if $strict; then tests="$verified_tests"; fi
  hash_of() { shasum -a 256 "$1" | cut -d ' ' -f 1; }
  printf '{"step":%s,"plan":"%s","commit":"%s","tree":"%s","build":"%s","script":"%s","tests":%s,"at":%s}\n' "$1" "$(git log -1 --format=%H -- Enhance/before.json)" "$(git rev-parse HEAD)" "$(git rev-parse "HEAD:$prefix")" "$(hash_of Enhance/build.sh)" "$(hash_of Enhance/finish-step.sh)" "$tests" "$(date +%s)" >> "$(place stack-smith-receipts)"
  if [ "$tests" = 0 ]; then echo "No test ran. The app builds, but nothing proves yet that it does what it did."; fi
}
if [ "$number" = check ]; then
  case "$(git branch --show-current)" in stack-smith/enhance*) ;; *) echo "This is not the branch of the plan." >&2; exit 2 ;; esac
  if [ ! -f Enhance/build.sh ]; then echo "There is no Enhance/build.sh yet. The first step writes it." >&2; exit 2; fi
  if [ -n "$(git status --porcelain -- .)" ]; then echo "There are open changes. Finish the step first, or put them aside." >&2; exit 2; fi
  numbers="$(mktemp "${TMPDIR:-/tmp}/stack-smith-rules.XXXXXX")"
  [ ! -f Enhance/rules.json ] || cp Enhance/rules.json "$numbers"
  check_rules "$numbers" && build_and_test && write_receipt 0
  result=$?
  rm -f "$numbers"
  [ "$result" -ne 0 ] || echo "The commit $(git rev-parse --short HEAD) is built and tested."
  exit "$result"
fi
# Repairs an app that was broken before the plan. Its commit also changes before.json, so everything later is compared with the app that builds.
if [ "$number" = repair ]; then
  case "$(git branch --show-current)" in stack-smith/enhance*) ;; *) echo "This is not the branch of the plan." >&2; exit 2 ;; esac
  if grep -q '^- \[[xX]\]' "$plan" || [ -n "$(git log --format=%s "$origin..HEAD" | grep '^Step [0-9]')" ]; then echo "Repairs come before step 1. A step is finished already, so repair the app as part of the open step." >&2; exit 2; fi
  if [ -z "$note" ]; then echo "Say what was broken: sh Enhance/finish-step.sh repair \"What was broken, and what repaired it\"" >&2; exit 2; fi
  if [ ! -f Enhance/build.sh ]; then echo "Write Enhance/build.sh first." >&2; exit 2; fi
  if [ "$(cat "$(place stack-smith-broken)" 2>/dev/null)" != "$(git rev-parse HEAD)" ]; then echo "First show that the app is broken without your changes: put them aside with git stash, run sh Enhance/finish-step.sh 1, and take them back with git stash pop." >&2; exit 2; fi
  if ! git diff --quiet HEAD -- Enhance/before.json Enhance/check.py STANDARDS.md; then echo "Restore Enhance/before.json, Enhance/check.py and STANDARDS.md." >&2; exit 2; fi
  python3 - <<'REPAIR_PLAN' || { echo "Restore the plan above Notes." >&2; exit 2; }
import pathlib, subprocess, sys
steps = lambda text: text.split("\n## Notes\n")[0]
sys.exit(steps(pathlib.Path("Enhance/PLAN.md").read_text(encoding="utf-8")) != steps(subprocess.check_output(["git", "show", "HEAD:./Enhance/PLAN.md"]).decode("utf-8")))
REPAIR_PLAN
  # Step 1 counts these from the repaired app.
  rm -f Enhance/rules.json Enhance/verification.json
  build_and_test || { echo "The app is still broken. Nothing was committed." >&2; exit 1; }
  python3 - "$note" <<'REPAIR_NOTE' || exit 1
import json, pathlib, sys
file = pathlib.Path("Enhance/before.json")
before = json.loads(file.read_text(encoding="utf-8"))
before["repairs"] = [*before.get("repairs", []), sys.argv[1][:500]]
file.write_text(json.dumps(before, indent=2), encoding="utf-8")
REPAIR_NOTE
  if git add --all -- . && git commit --quiet --message "Repair the app before the plan" --message "$note" -- .; then
    rm -f "$(place stack-smith-broken)"
    echo "The app builds again. The repairs are committed as $(git rev-parse --short HEAD). Write them under Notes, and go on with step 1 now."
    exit 0
  fi
  git checkout --quiet HEAD -- Enhance/before.json
  echo "Git didn't commit. Read its message above." >&2
  exit 1
fi
case "$number" in ''|*[!0-9]*) echo "Say which step: sh Enhance/finish-step.sh 3 \"What changed\"" >&2; exit 2 ;; esac
case "$(git branch --show-current)" in stack-smith/enhance*) ;; *) echo "This is not the branch of the plan. Switch back to the stack-smith/enhance branch first." >&2; exit 2 ;; esac
next="$(sed -n 's/^- \[ \] \*\*\([0-9][0-9]*\)\. .*/\1/p' "$plan" | head -n 1)"
if [ "$next" != "$number" ]; then echo "The next open step is ${next:-none}. Steps are finished in order." >&2; exit 2; fi
if [ ! -f Enhance/build.sh ]; then echo "Write Enhance/build.sh first. It builds the app and runs its tests, and fails when one of them fails." >&2; exit 2; fi
if [ -e Enhance/QUESTION.md ]; then echo "Enhance/QUESTION.md still waits for an answer. Delete it once the person has answered." >&2; exit 2; fi
behaviour="Enhance/BEHAVIOUR.md"
count_rows() { grep -cE '^\| *B[0-9]+ *\|' || true; }
before="$(git show "HEAD:./$behaviour" 2>/dev/null | count_rows)"
now="$(cat "$behaviour" 2>/dev/null | count_rows)"
if [ "$now" -lt "$before" ]; then echo "$behaviour had $before rows and has $now. Put the missing ones back. Something the app did may not disappear." >&2; exit 2; fi
if grep -qiE '^\| *B[0-9]+ *\|.*\| *broken *\| *$' "$behaviour" 2>/dev/null; then echo "$behaviour still has a row that is broken. Repair the app first. Step $number stays open." >&2; exit 1; fi
title="$(sed -n "s/^- \[ \] \*\*$number\. \([^*]*\)\*\*.*/\1/p" "$plan" | head -n 1)"
pods="Enhance/PODS.md"
pod_rows() { grep -cE '^\| *P[0-9]+ *\|' || true; }
before="$(git show "HEAD:./$pods" 2>/dev/null | pod_rows)"
now="$(cat "$pods" 2>/dev/null | pod_rows)"
if [ "$now" -lt "$before" ]; then echo "$pods had $before rows and has $now. Put the missing ones back." >&2; exit 2; fi
case "$title" in *CocoaPods*)
  if [ ! -f "$pods" ]; then echo "$pods is missing. It lists every pod with what was done." >&2; exit 2; fi
  if grep -E '^\| *P[0-9]+ *\|' "$pods" | grep -qviE '\| *(done|kept) *\| *$'; then echo "$pods still has a pod that isn't done. Step $number stays open." >&2; exit 1; fi
  if ! grep -qiE '^\| *P[0-9]+ *\|.*\| *kept *\| *$' "$pods"; then
    source_file="$(sed -n 's/^Counted from `\([^`]*\)`.*/\1/p' "$pods" | head -n 1)"
    case "/$source_file/" in //*|*/../*|/) echo "Restore the relative Podfile path in $pods." >&2; exit 2 ;; esac
    place="$(dirname "./$source_file")"
    case "$(cd "$place" && pwd -P)/" in "$(pwd -P)/"*) ;; *) echo "Check the Podfile folder in $pods." >&2; exit 2 ;; esac
    left=""
    for name in Podfile Podfile.lock Pods; do [ ! -e "$place/$name" ] || left="$left $name"; done
    [ -n "$left" ] || left="$(find "$place" -maxdepth 2 -name project.pbxproj -exec grep -lE '\[CP\]|Target Support Files/Pods-|Pods_[A-Za-z0-9_]+\.framework' {} + | head -n 3)"
    if [ -n "$left" ]; then echo "CocoaPods is still here: $left. Remove it first. Step $number stays open." >&2; exit 1; fi
  fi ;;
esac
if ! check_rules Enhance/rules.json || ! build_and_test; then echo "Step $number stays open." >&2; exit 1; fi
cp "$plan" "$plan.before" || exit 2
sed "s/^- \[ \] \*\*$number\. /- [x] **$number. /" "$plan.before" > "$plan"
mv "$plan.before" "${TMPDIR:-/tmp}/stack-smith-plan.$$"
if git add --all -- . && git commit --quiet --message "Step $number: $title" --message "${note:-The app builds and its tests pass.}" -- .; then
  rm -f "${TMPDIR:-/tmp}/stack-smith-plan.$$"
  echo "Step $number is finished, built and committed as $(git rev-parse --short HEAD)."
  write_receipt "$number" || true
else
  mv "${TMPDIR:-/tmp}/stack-smith-plan.$$" "$plan"
  echo "Git didn't commit, so step $number stays open. Read its message above." >&2
  exit 1
fi
next="$(sed -n 's/^- \[ \] \*\*\([0-9][0-9]*\)\. .*/\1/p' "$plan" | head -n 1)"
if [ -n "$next" ] && [ -e "$(git rev-parse --git-path stack-smith-hold)" ]; then echo "Stop here and end your answer now. The AI limit is nearly used up, and the person decides how to go on with step $next."
elif [ -n "$next" ]; then echo "Go on with step $next now, without waiting."; else echo "All steps are finished."; fi
