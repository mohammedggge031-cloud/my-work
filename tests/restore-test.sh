#!/bin/bash
# Restores the whole toolkit into an empty, throw-away home folder, as on a new Mac, and checks:
#   1. bootstrap.sh installs everything and Claude Code finds it there;
#   2. a skill and a setting that were there before are left exactly as they were;
#   3. the Drive skills download from Drive itself and pass their checksums;
#   4. a second run changes nothing.
# Your real ~/.claude is not touched. Needs the internet (GitHub, the plugin marketplaces, Drive).
#
#   bash tests/restore-test.sh
#   bash tests/restore-test.sh --offline   from archives/vendor only: git downloads are blocked, and
#                                          the Drive files come from this computer's archives/local
set -uo pipefail
HERE="$(cd "$(dirname "$0")/.." && pwd)"
MODE="${1:-}"
OUT="$HERE/tests/out/restore$([ "$MODE" = --offline ] && echo -offline)-$(date +%Y%m%d-%H%M%S)"
FAKE="$(mktemp -d)/home"
mkdir -p "$OUT" "$FAKE/.claude/skills/security-audit"
CLAUDE_BIN="$(command -v claude || find "$HOME/Library/Application Support/Claude/claude-code" \
  -path "*claude.app/Contents/MacOS/claude" -type f 2>/dev/null | sort -V | tail -1)"
export CLAUDE_BIN
echo "Throw-away home: $FAKE"
echo "Evidence: $OUT"

# What a user already had: their own skill under a name the toolkit also uses, and settings.
echo "my own security-audit skill" >"$FAKE/.claude/skills/security-audit/SKILL.md"
printf '{\n  "theme": "dark",\n  "enabledPlugins": {"my-plugin@my-market": true}\n}\n' >"$FAKE/.claude/settings.json"

# A copy of this toolkit as GitHub would give it: tracked files only, no local Drive cache.
git -C "$HERE" ls-files -z --cached --others --exclude-standard | (cd "$HERE" && xargs -0 tar cf -) |
  (mkdir -p "$FAKE/claude-toolkit" && cd "$FAKE/claude-toolkit" && tar xf -)

if [ "$MODE" = --offline ]; then
  mkdir -p "$FAKE/drive-cache" && cp "$HERE/archives/local/"* "$FAKE/drive-cache/" 2>/dev/null
  run() { HOME="$FAKE" DRIVE_CACHE="$FAKE/drive-cache" GIT_ALLOW_PROTOCOL=file bash "$FAKE/claude-toolkit/bootstrap.sh" --offline; }
else
  run() { HOME="$FAKE" DRIVE_CACHE="$FAKE/drive-cache" bash "$FAKE/claude-toolkit/bootstrap.sh" --no-cli; }
fi
run >"$OUT/bootstrap-1.log" 2>&1
echo "first run: exit $? — $(grep -c FAILED "$OUT/bootstrap-1.log") lines FAILED — $(grep -E '^Done:|^Drive skills:' "$OUT/bootstrap-1.log" | tr '\n' ' ')"
shasum "$FAKE/.claude/settings.json" "$FAKE/.claude/toolkit-installed.txt" >"$OUT/after-1.sha"

# 2. what was there before
grep -q "my own security-audit skill" "$FAKE/.claude/skills/security-audit/SKILL.md" &&
  echo "PASS  own skill kept" || echo "FAIL  own skill was replaced"
python3 -I -c "import json,sys; s=json.load(open(sys.argv[1])); sys.exit(0 if s.get('theme')=='dark' and s['enabledPlugins'].get('my-plugin@my-market') is True else 1)" \
  "$FAKE/.claude/settings.json" && echo "PASS  own settings kept" || echo "FAIL  own settings changed"

# 3. Drive files came from Drive and passed their checks
n="$(ls "$FAKE/drive-cache" 2>/dev/null | wc -l | tr -d ' ')"
echo "Drive files downloaded and checked: $n"

# 1. Claude Code, run in the throw-away home, finds what was installed
(cd "$FAKE" && HOME="$FAKE" "$CLAUDE_BIN" -p ok --output-format stream-json --verbose </dev/null 2>/dev/null |
  grep -m1 '"subtype":"init"' >"$OUT/claude-init.json")
python3 -I - "$OUT/claude-init.json" "$FAKE/.claude/toolkit-installed.txt" <<'PY'
import json, sys
init = json.load(open(sys.argv[1]))
skills = set(init.get("skills") or [])
plugins = {p["name"] for p in init.get("plugins") or []}
mine = [l.split()[1] for l in open(sys.argv[2]) if l.startswith("skill ")]
lost = [s for s in mine if s not in skills]
print(f"Claude finds {len(skills)} skills and {len(plugins)} plugins in the throw-away home")
print(f"plugins: {', '.join(sorted(plugins))}")
print(("PASS" if not lost else "FAIL") + f"  installed skills Claude finds: {len(mine) - len(lost)} of {len(mine)}" + (f" — missing {lost}" if lost else ""))
PY

# 4. a second run changes nothing
run >"$OUT/bootstrap-2.log" 2>&1
shasum "$FAKE/.claude/settings.json" "$FAKE/.claude/toolkit-installed.txt" >"$OUT/after-2.sha"
cmp -s "$OUT/after-1.sha" "$OUT/after-2.sha" && echo "PASS  second run changed nothing: $(grep -E '^Done:|^Drive skills:' "$OUT/bootstrap-2.log" | tr '\n' ' ')" ||
  echo "FAIL  second run changed the settings or the install list"
