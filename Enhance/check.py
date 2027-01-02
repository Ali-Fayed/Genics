#!/usr/bin/env python3
"""Checks this app against ten engineering rules and gives it a score. STANDARDS.md says what each rule is for.

  python3 Enhance/check.py            builds the app, runs its tests and checks all ten rules
  python3 Enhance/check.py --quick    checks the eight rules that need no build

It ends with an error while a rule is broken. Words are compared, so it can be wrong about a line. Then, and only then, end that line
with a comment that says why: // rule-exception: <reason>. Exceptions are counted and shown."""

import argparse
from collections import Counter
import hashlib
import json
import os
import re
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PROJECT = ""
SCHEME = ""
PLATFORM = ""
EXTRA = []
LONGEST_FILE = 250
NAMED_PLACES = 12
RULES = (
    "Build Integrity — The app builds successfully across supported platforms and configurations",
    "Test Reliability — Automated tests verify functionality and prevent regressions",
    "Architecture Compliance — Code follows the selected architecture, separation of concerns and dependency boundaries",
    "Code Quality — Code remains modular, readable, reusable and maintainable",
    "Performance Efficiency — CPU usage, rendering, launch time and expensive operations are optimized",
    "Memory Management — Memory leaks, retain cycles and unnecessary allocations are addressed",
    "Concurrency & Thread Safety — Background operations, shared state and main-thread execution are handled safely",
    "Security & Privacy — Credentials, network communication and sensitive data are protected",
    "Asset & Resource Management — Images, icons, colors, fonts and other resources are centralized and optimized",
    "Production Readiness — Error handling, localization, accessibility and release configuration meet production standards",
)
BUILD, TESTS, ARCHITECTURE, QUALITY, PERFORMANCE, MEMORY, CONCURRENCY, SECURITY, ASSETS, PRODUCTION = range(10)

SKIPPED = {".git", ".build", ".swiftpm", "build", "DerivedData", "Pods", "Carthage", "node_modules", "vendor", "SourcePackages", "xcuserdata", "Enhance", "Wizard updates", ".wrangler"}
TEST_PLACE = re.compile(r"(?:^|/)(?:[^/]*Tests?|TestSupport|Preview Content)/|Tests?\.swift$|(?:^|/)Package\.swift$")
COMMENT_OR_TEXT = re.compile(r'"""[\s\S]*?"""|"(?:\\.|[^"\\\n])*"|//[^\n]*|/\*[\s\S]*?\*/')
EXCEPTION = re.compile(r"//\s*rule-exception:\s*\S.{5,}")
WORDS = r'(?=[^"\\\n]*[^\W\d_]{2})'
PRIVATE = r"(?:token|passw|passcode|secret|credential|jwt|api_?key)"

# Looked for in code without its comments and without what its texts say.
CODE = (
    (QUALITY, "a value is used without a check", re.compile(r"(?<=[\w)\]])(?<!\btry)(?<!\bas)!(?![=!])")),
    (QUALITY, "a forced cast or try!", re.compile(r"\btry!|\bas!")),
    (PERFORMANCE, "thread blocking or type-erased view", re.compile(r"\b(?:Thread\.sleep|usleep)\s*\(|\bAnyView\s*\(")),
    (MEMORY, "strong delegate or unowned self capture", re.compile(r"^\s*(?:private\s+|fileprivate\s+|internal\s+|public\s+|open\s+)?var\s+\w*[Dd]elegate\s*:|\[unowned\s+self\]", re.MULTILINE)),
    (CONCURRENCY, "unsafe thread blocking or concurrency escape hatch", re.compile(r"\bDispatchQueue\.main\.(?:sync|async)\b|\bDispatchSemaphore\b[^\n]*\.wait\s*\(|@unchecked\s+Sendable\b")),
    (SECURITY, "weak encryption", re.compile(r"\bInsecure\.(?:MD5|SHA1)\b|\bCC_(?:MD5|SHA1)\b|\bkCCAlgorithm(?:DES|3DES|RC4)\b|\bkCCOptionECBMode\b|\bkSecAttrAccessibleAlways")),
    (ASSETS, "a colour or image literal is hardcoded in code", re.compile(r"\b(?:Color|UIColor|NSColor)\s*\(\s*(?:red|hex|displayP3Red|calibratedRed|white|hue)\s*:|#colorLiteral|#imageLiteral")),
    (PRODUCTION, "an empty catch", re.compile(r"\bcatch\s*(?:let\s+\w+\s*)?\{\s*\}")),
    (PRODUCTION, "printed output", re.compile(r"(?<![\w.])(?:print|debugPrint|NSLog|dump)\s*\(")),
)
# Looked for with the texts still there.
WITH_TEXTS = (
    (QUALITY, "the app stops on purpose", re.compile(r"^(?!.*init\(coder).*\b(?:fatalError|preconditionFailure)\s*\(", re.MULTILINE)),
    (SECURITY, "an open connection", re.compile(r'"http://(?!localhost|127\.|0\.0\.0\.0|www\.w3\.org|schemas\.|www\.apple\.com/DTDs)|URLCredential\s*\(\s*trust\s*:|\.allowsInsecure')),
    (SECURITY, "private data outside the Keychain", re.compile(rf"(?:UserDefaults|@AppStorage)\b[^\n]*{PRIVATE}", re.IGNORECASE)),
    (SECURITY, "private data in a log", re.compile(rf"\b(?:print|NSLog|os_log|[lL]ogger\.\w+)\s*\([^\n]*\\\([^\n)]*{PRIVATE}", re.IGNORECASE)),
    (PRODUCTION, "a text in a view", re.compile(rf'\b(?:Text|Button|Label|TextField|SecureField|Toggle|Section|Menu|Picker|Link|ContentUnavailableView|navigationTitle|alert|confirmationDialog|accessibilityLabel|accessibilityHint|help|setTitle)\s*\(\s*"{WORDS}')),
    (PRODUCTION, "a text in code", re.compile(rf'\.(?:text|title|placeholder|message|prompt|accessibilityLabel)\s*=\s*"{WORDS}')),
)
LEFT_FOR_LATER = re.compile(r"(?://|/\*|\*)\s*(?:TODO|FIXME|HACK|XXX)\b")
OPEN_TRANSPORT = re.compile(r"<key>NSAllowsArbitraryLoads</key>\s*<true\s*/>")
SECRET = re.compile(r"AIza[\w-]{35}|\bsk[-_](?:live|proj|ant|test)[-_][A-Za-z0-9_-]{16,}|\bsb_secret_[\w-]{16,}|\bgh[pousr]_\w{30,}|\bAKIA[0-9A-Z]{16}\b|\bxox[bap]-[\w-]{20,}|-----BEGIN [A-Z ]*PRIVATE KEY-----\s*[A-Za-z0-9+/]"
                    r"""|(?i:api_?key|secret|password|access_?token|private_?key)\w*["']?\s*(?::\s*String\s*)?[:=]\s*["'][A-Za-z0-9+/_=-]{20,}["']""")
SECRET_KINDS = {".swift", ".m", ".mm", ".h", ".plist", ".xcconfig", ".json", ".strings", ".js", ".ts", ".py", ".sh", ".yml", ".yaml", ".toml"}
PUBLIC_FILES = {"GoogleService-Info.plist", "Package.resolved", "package-lock.json", "Contents.json"}
# What the Domain layer never knows about, and what a view never does itself.
OUTSIDE_DOMAIN = re.compile(r"^\s*(?:@\w+\s+)*import\s+(?:SwiftUI|UIKit|AppKit|WebKit|NetworkKit|BackendKit|Alamofire|Moya|Firebase\w*|Supabase|SwiftData|CoreData|RealmSwift|DataLayer|Presentation|DesignSystem)\b", re.MULTILINE)
IN_A_VIEW = re.compile(r"\bURLSession\b|\bURLRequest\s*\(|\bJSONDecoder\s*\(|\bSecItem(?:Add|CopyMatching|Update|Delete)\b")
HEAVY_IN_VIEW = re.compile(r"\b(?:DateFormatter|NumberFormatter)\s*\(\s*\)|\bData\s*\(\s*contentsOf\s*:")
SHOWS_A_VIEW = re.compile(r"\bvar\s+body\s*:\s*some\s+(?:View|Scene)\b|:\s*[^{\n]*\bUIViewController\b")
TOP_TYPE = re.compile(r"^\s*(?:(?:public|private|fileprivate|internal|open|final|indirect|nonisolated|@[\w.]+(?:\([^)]*\))?)\s+)*(?:struct|class|enum|actor|protocol)\s+([A-Za-z_]\w*)\b")
LEGACY_STRINGS = {".strings", ".stringsdict"}
STORYBOARDS = {".storyboard", ".xib"}
PBX_GROUP = re.compile(r'"?\bisa"?\s*=\s*"?PBXGroup"?\s*;')
BUILD_WARNING = re.compile(r":\d+(?::\d+)?:\s*warning:\s*(.+)")


class Report:
    """What breaks each rule, by file and line."""

    def __init__(self):
        self.places = {rule: [] for rule in range(len(RULES))}
        self.exceptions = []
        self.findings = Counter()

    def add(self, rule, path, line, what, text=""):
        """Notes one place, unless its line says why it is an exception."""
        # Keep findings stable through moves. Never store source or secrets in the ledger.
        if not EXCEPTION.search(text):
            kind = re.sub(r"^\d+ (lines|manual Xcode groups.*)$", r"\1", what)
            source = text.strip() if kind == what else ""
            fingerprint = hashlib.sha256(f"{rule}:{kind}:{source}".encode()).hexdigest()
            self.findings[fingerprint] += 1
        (self.exceptions if EXCEPTION.search(text) else self.places[rule]).append({"path": path, "line": line, "what": what})


def own_files(root):
    """Every file of the app's own folders. Links are never followed."""
    for folder, folders, names in os.walk(root):
        folders[:] = sorted(name for name in folders if name not in SKIPPED and not name.startswith("Enhance (before") and not name.endswith((".xcassets", ".framework", ".xcframework", ".xcodeproj", ".xcworkspace")) and not os.path.islink(os.path.join(folder, name)))
        for name in sorted(names):
            path = Path(folder) / name
            if not path.is_symlink() and path.resolve() != Path(__file__).resolve():
                yield path


def read(path):
    """A file's text, or nothing when it is no text or too large."""
    try:
        return path.read_text(encoding="utf-8") if path.stat().st_size < 2_000_000 else ""
    except (OSError, UnicodeDecodeError):
        return ""


def without(code, keeps_texts):
    """Swift without comments, and if wanted without what texts say. Lines stay where they are."""
    def replace(match):
        found = match[0]
        if found.startswith('"'):
            return found if keeps_texts else '""' + "\n" * found.count("\n")
        return "\n" * found.count("\n")
    return COMMENT_OR_TEXT.sub(replace, code)


def without_previews(code):
    """Swift without its previews, which people never see. Their lines stay, empty."""
    parts, place = [], 0
    for match in re.finditer(r"^[ \t]*#Preview\b[^{\n]*\{", code, re.MULTILINE):
        if match.start() < place:
            continue
        depth, end = 1, match.end()
        while depth and end < len(code):
            depth += {"{": 1, "}": -1}.get(code[end], 0)
            end += 1
        parts += [code[place:match.start()], "\n" * code.count("\n", match.start(), end)]
        place = end
    return "".join(parts) + code[place:]


def top_level_types(code):
    """Finds top-level Swift type declarations (depth 0), ignoring nested types like CodingKeys."""
    depth, types = 0, []
    for index, line in enumerate(code.split("\n"), 1):
        if depth == 0 and (match := TOP_TYPE.match(line)):
            types.append((index, match[1]))
        depth = max(0, depth + line.count("{") - line.count("}"))
    return types


def check_swift(report, name, text):
    """Everything that is checked in one Swift file of the app."""
    lines = text.split("\n")
    length = len(lines) - text.endswith("\n")
    if length > LONGEST_FILE:
        report.add(QUALITY, name, 1, f"{length} lines", lines[0])
    with_texts = without_previews(without(text, True))
    code = without(with_texts, False)
    declared = top_level_types(code)
    for line_no, type_name in declared[1:]:
        report.add(QUALITY, name, line_no, f"extra top-level type '{type_name}' in same file — keep one type per file", lines[line_no - 1])
    found = [(rule, what, pattern, code) for rule, what, pattern in CODE] + [(rule, what, pattern, with_texts) for rule, what, pattern in WITH_TEXTS]
    found.append((PRODUCTION, "left for later", LEFT_FOR_LATER, text))
    if re.search(r"(?:^|/)Domain/", name):
        found.append((ARCHITECTURE, "Domain imports an outside framework", OUTSIDE_DOMAIN, code))
    if SHOWS_A_VIEW.search(code):
        found.append((ARCHITECTURE, "a view loads or saves data itself", IN_A_VIEW, code))
        found.append((PERFORMANCE, "expensive formatter or synchronous I/O in a view", HEAVY_IN_VIEW, code))
    for rule, what, pattern, where in found:
        for match in pattern.finditer(where):
            start = match.start() + len(match[0]) - len(match[0].lstrip())
            line = where.count("\n", 0, start) + 1
            report.add(rule, name, line, what, lines[line - 1])


def check_pbxproj(report, root):
    """Checks that the Xcode project uses synchronized folders instead of manual PBXGroup entries."""
    projects = [root / PROJECT] if PROJECT and (root / PROJECT).is_dir() else sorted(root.glob("*.xcodeproj"))
    for proj in projects:
        pbx = proj / "project.pbxproj"
        if not pbx.is_file():
            continue
        text = read(pbx)
        groups = len(PBX_GROUP.findall(text))
        # Xcode always keeps mainGroup and Products (and optionally Frameworks) as PBXGroup; any extra groups should be synchronized folders.
        if groups > 3:
            report.add(QUALITY, pbx.relative_to(root).as_posix(), 1, f"{groups - 2} manual Xcode groups found — convert groups to synchronized folders")


def check_files(report, root, top):
    """Checks every file. Secrets count in the whole project, and everything else in the app's own Swift."""
    check_pbxproj(report, root)
    for path in own_files(top):
        text, name = read(path), path.relative_to(top).as_posix()
        if path.suffix in SECRET_KINDS and path.name not in PUBLIC_FILES:
            for match in SECRET.finditer(text):
                line = text.count("\n", 0, match.start()) + 1
                report.add(SECURITY, name, line, "looks like a key or password", text.split("\n")[line - 1])
        if path.suffix == ".plist" and (match := OPEN_TRANSPORT.search(text)):
            report.add(SECURITY, name, text.count("\n", 0, match.start()) + 1, "App Transport Security is off")
        if path.suffix in LEGACY_STRINGS and path.is_relative_to(root):
            report.add(PRODUCTION, name, 1, "legacy .strings/.stringsdict file — migrate to an iOS 17+ String Catalog (.xcstrings)")
        if path.suffix in STORYBOARDS and path.is_relative_to(root):
            report.add(ARCHITECTURE, name, 1, "storyboard/XIB file — remove all .storyboard and .xib files and rebuild in SwiftUI")
        if path.suffix == ".swift" and path.is_relative_to(root) and not TEST_PLACE.search(name):
            check_swift(report, name, text)


def destination():
    """Where the app is built: this Mac, or a simulator that is installed."""
    if PLATFORM == "mac":
        return "platform=macOS"
    try:
        found = json.loads(subprocess.run(["xcrun", "simctl", "list", "devices", "available", "--json"], capture_output=True, text=True, check=True).stdout)["devices"]
    except (OSError, ValueError, KeyError, subprocess.CalledProcessError):
        return ""
    version = lambda runtime: [int(part) for part in re.findall(r"\d+", runtime)]
    devices = [(device["state"] == "Booted", version(runtime), device["udid"]) for runtime, each in found.items() if "iOS" in runtime for device in each if PLATFORM in device["name"]]
    return f"platform=iOS Simulator,id={max(devices)[2]}" if devices else ""


def build_and_test(report, has_tests):
    """Builds the app and runs its tests. Returns how many tests ran."""
    place = destination()
    if not place:
        report.add(BUILD, PROJECT, 1, f"no {PLATFORM} simulator is installed. Add one in Xcode > Settings > Components")
        report.add(TESTS, PROJECT, 1, "not run")
        return 0
    with tempfile.TemporaryDirectory() as folder:
        base = ["-project", PROJECT, "-scheme", SCHEME, "-destination", place, *EXTRA]
        for rule, action in ((BUILD, ["build-for-testing" if has_tests else "build"]), (TESTS, ["test-without-building", "-resultBundlePath", f"{folder}/tests.xcresult"])):
            if rule == TESTS and not has_tests:
                report.add(TESTS, PROJECT, 1, "the app has no tests")
                return 0
            done = subprocess.run(["xcodebuild", *action, *base], cwd=ROOT, capture_output=True, text=True, errors="replace")
            if done.returncode != 0:
                errors = list(dict.fromkeys(line.strip() for line in (done.stdout + done.stderr).split("\n") if "remoteObjectProxy" not in line and re.search(r"error:|failed on|✘", line)))[:NAMED_PLACES]
                for line in errors or ["xcodebuild ended with an error"]:
                    report.add(rule, PROJECT, 1, line[:300])
                if rule == BUILD:
                    report.add(TESTS, PROJECT, 1, "not run, because the app doesn't build")
                return 0
            if rule == BUILD:
                warnings = list(dict.fromkeys(line.strip() for line in (done.stdout + done.stderr).split("\n") if BUILD_WARNING.search(line)))[:NAMED_PLACES]
                for line in warnings:
                    report.add(QUALITY, PROJECT, 1, f"compiler warning: {line[:260]}")
        summary = subprocess.run(["xcrun", "xcresulttool", "get", "test-results", "summary", "--path", f"{folder}/tests.xcresult"], capture_output=True, text=True)
    try:
        count = int(json.loads(summary.stdout)["passedTests"])
    except (ValueError, KeyError, TypeError):
        count = 0
    if not count:
        report.add(TESTS, PROJECT, 1, "no test ran")
    return count


def compare(report, file, checked):
    """An app that is being reorganised may never get worse: each rule has at most as many places as after the step before. Returns what got worse, and keeps better numbers."""
    now = {str(rule + 1): len(report.places[rule]) for rule in checked}
    try:
        before = json.loads(file.read_text(encoding="utf-8"))
    except FileNotFoundError:
        before = {}
    except (OSError, ValueError):
        return ["Cannot read the rule baseline."]
    if not isinstance(before, dict) or (before and not all(type(before.get(key)) is int for key in now)):
        return ["Invalid rule baseline."]
    worse = [f"{RULES[int(rule) - 1]}: {before[rule]} before, {count} now" for rule, count in now.items() if isinstance(before.get(rule), int) and count > before[rule]]
    if "findings" in before:
        added = report.findings - Counter(before["findings"])
        if added:
            worse.append(f"{sum(added.values())} new or changed findings. Check the reported lines.")
    now["findings"] = dict(report.findings)
    if not worse:
        file.write_text(json.dumps(now, indent=2) + "\n", encoding="utf-8")
    return worse


def main():
    """Runs the checks and says what is left to do."""
    options = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    options.add_argument("--quick", action="store_true", help="leave out the build and the tests")
    options.add_argument("--json", action="store_true", help="write the result as JSON")
    options.add_argument("--never-worse", metavar="FILE", help="only fail when a rule got worse than in this file")
    chosen = options.parse_args()
    # The admin panel, the website and the server lie beside the app's folder.
    top = ROOT.parent if False else ROOT
    report, tests = Report(), None
    check_files(report, ROOT, top)
    checked = list(range(ARCHITECTURE, len(RULES)))
    if PROJECT and not chosen.quick:
        checked = list(range(len(RULES)))
        tests = build_and_test(report, False)
    worse = compare(report, Path(chosen.never_worse), checked) if chosen.never_worse else []
    kept = [rule for rule in checked if not report.places[rule]]
    if chosen.json:
        print(json.dumps({"score": len(kept), "of": len(checked), "tests": tests, "exceptions": len(report.exceptions), "worse": worse,
                          "rules": [{"rule": rule + 1, "title": RULES[rule], "count": len(report.places[rule]), "places": report.places[rule][:NAMED_PLACES]} for rule in checked]}))
    else:
        for rule in checked:
            places = report.places[rule]
            print(f"{'✗' if places else '✓'} {rule + 1}. {RULES[rule]}" + (f" ({tests} tests)" if rule == TESTS and tests else ""))
            for each in places[:NAMED_PLACES]:
                print(f"    {each['path']}:{each['line']}: {each['what']}")
            if len(places) > NAMED_PLACES:
                print(f"    and {len(places) - NAMED_PLACES} more")
        if report.exceptions:
            print(f"Exceptions with a reason: {len(report.exceptions)}")
            for each in report.exceptions:
                print(f"    {each['path']}:{each['line']}: {each['what']}")
        for line in worse:
            print(f"Worse than before: {line}")
        print(f"{len(kept)} of {len(checked)} rules" + ("" if len(checked) == len(RULES) else ". The build and the tests were not run") + ".")
    sys.exit(1 if worse or (not chosen.never_worse and len(kept) < len(checked)) else 0)


if __name__ == "__main__":
    main()
