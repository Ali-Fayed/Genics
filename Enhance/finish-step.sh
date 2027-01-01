#!/bin/sh
# Finishes one step of Enhance/PLAN.md: builds and tests the app, ticks the step, and commits everything.
# Use it in the app's folder: sh Enhance/finish-step.sh 3 "What changed, in one sentence"
set -u
cd "$(dirname "$0")/.." || exit 2
number="${1:-}"
note="${2:-}"
plan="Enhance/PLAN.md"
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
if ! bash Enhance/build.sh; then
  echo "The app doesn't build, or a test fails. Repair it and run this again. Step $number stays open and nothing was committed." >&2
  exit 1
fi
cp "$plan" "$plan.before" || exit 2
sed "s/^- \[ \] \*\*$number\. /- [x] **$number. /" "$plan.before" > "$plan"
mv "$plan.before" "${TMPDIR:-/tmp}/stack-smith-plan.$$"
if git add --all && git commit --quiet --message "Step $number: $title" --message "${note:-The app builds and its tests pass.}"; then
  rm -f "${TMPDIR:-/tmp}/stack-smith-plan.$$"
  echo "Step $number is finished, built and committed as $(git rev-parse --short HEAD)."
else
  mv "${TMPDIR:-/tmp}/stack-smith-plan.$$" "$plan"
  echo "Git didn't commit, so step $number stays open. Read its message above." >&2
  exit 1
fi
next="$(sed -n 's/^- \[ \] \*\*\([0-9][0-9]*\)\. .*/\1/p' "$plan" | head -n 1)"
if [ -n "$next" ] && [ -e "$(git rev-parse --git-path stack-smith-hold)" ]; then echo "Stop here and end your answer now. The AI limit is nearly used up, and the person decides how to go on with step $next."
elif [ -n "$next" ]; then echo "Go on with step $next now, without waiting."; else echo "All steps are finished."; fi
