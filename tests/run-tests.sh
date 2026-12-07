#!/bin/bash
# Functional tests: does each tool this toolkit installed actually load and work on this computer?
#
#   bash tests/run-tests.sh            all tests (needs the internet for the Whisper model and yt-dlp)
#   bash tests/run-tests.sh --offline  skips the two that reach the internet
#
# Evidence (the files each test made, and summary.txt) goes to tests/out/<time>/, kept out of git.
# Nothing here signs in, spends credits or sends anything anywhere: the only network reads are the
# Whisper "tiny" model download and yt-dlp reading the title of yt-dlp's own public test video.
set -uo pipefail
HERE="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$HERE/tests/out/$(date +%Y%m%d-%H%M%S)"
OFFLINE=0
[ "${1:-}" = --offline ] && OFFLINE=1
mkdir -p "$OUT"
PASS=0 FAIL=0 SKIP=0
result() { # PASS|FAIL|SKIP name evidence
  printf '%-4s  %-34s %s\n' "$1" "$2" "$3" | tee -a "$OUT/summary.txt"
  case "$1" in PASS) PASS=$((PASS + 1)) ;; FAIL) FAIL=$((FAIL + 1)) ;; *) SKIP=$((SKIP + 1)) ;; esac
}
plugin_dir() { # market plugin -> the newest installed copy of that plugin
  find "$HOME/.claude/plugins/cache/$1/$2" -mindepth 1 -maxdepth 1 -type d 2>/dev/null | sort -V | tail -1
}
echo "Evidence: $OUT"

# 1. Claude Code finds every skill, plugin and MCP server (its start-up event lists them).
CLAUDE="$(command -v claude || find "$HOME/Library/Application Support/Claude/claude-code" \
  -path "*claude.app/Contents/MacOS/claude" -type f 2>/dev/null | sort -V | tail -1)"
if [ -n "$CLAUDE" ]; then
  # Its first lines may be start-up hooks; the "init" event is the one that lists everything.
  (cd "$OUT" && "$CLAUDE" -p "ok" --output-format stream-json --verbose </dev/null 2>/dev/null |
    grep -m1 '"subtype":"init"' >"$OUT/claude-init.json")
  python3 -I - "$OUT/claude-init.json" "$HERE/tools.txt" "$HERE/installers/drive-skills.txt" \
    "$HOME/.claude/toolkit-installed.txt" >"$OUT/discovery.txt" <<'PY'
import json, sys
init = json.load(open(sys.argv[1]))
skills = set(init.get("skills") or []) | set(init.get("slash_commands") or [])
agents = set(init.get("agents") or [])
plugins = {p["name"] for p in init.get("plugins") or []}
installed = {tuple(l.split()[:2]) for l in open(sys.argv[4])} if __import__("os").path.exists(sys.argv[4]) else set()
missing = []
for line in open(sys.argv[2]):
    line = line.split("#")[0].split()
    if len(line) < 5:
        continue
    kind, name = line[0], line[1]
    optional = len(line) > 5
    if kind == "plugin" and not optional and name not in plugins:
        missing.append(f"plugin {name}")
    if kind == "skill" and (not optional or ("skill", name) in installed) and name not in skills:
        missing.append(f"skill {name}")
    if kind == "agent" and name not in agents:
        missing.append(f"agent {name}")
for line in open(sys.argv[3]):
    if line.strip() and not line.startswith("#"):
        name = line.split("|")[0]
        if name not in skills:
            missing.append(f"skill {name}")
servers = {s["name"]: s.get("status") for s in init.get("mcp_servers") or []}
print(f"skills+commands={len(skills)} agents={len(agents)} plugins={len(plugins)} mcp={servers}")
print("missing: " + (", ".join(missing) if missing else "none"))
sys.exit(1 if missing else 0)
PY
  if [ $? = 0 ]; then result PASS "claude discovery" "$(head -1 "$OUT/discovery.txt")"
  else result FAIL "claude discovery" "$(tail -1 "$OUT/discovery.txt")"; fi
else
  result SKIP "claude discovery" "Claude Code's command line was not found"
fi

# 2. FFmpeg encodes H.264 with libx264 (what the video skills call).
if ffmpeg -hide_banner -loglevel error -y -f lavfi -i testsrc=duration=2:size=640x360:rate=30 \
  -f lavfi -i sine=frequency=440:duration=2 -c:v libx264 -c:a aac -shortest "$OUT/ffmpeg.mp4" 2>"$OUT/ffmpeg.err"; then
  result PASS "ffmpeg libx264 encode" "$(ffprobe -v error -show_entries stream=codec_name:format=duration -of csv=p=0 "$OUT/ffmpeg.mp4" | tr '\n' ' ')"
else result FAIL "ffmpeg libx264 encode" "$(tail -1 "$OUT/ffmpeg.err")"; fi

# 3. Whisper transcribes speech made by macOS (model "tiny", about 72 MB, downloaded once).
if [ "$OFFLINE" = 1 ]; then result SKIP "whisper transcribe" "--offline"
elif say -o "$OUT/speech.aiff" "Testing the toolkit speech recognition" 2>/dev/null &&
  whisper "$OUT/speech.aiff" --model tiny --language en --fp16 False --output_dir "$OUT" \
    --output_format txt >"$OUT/whisper.log" 2>&1 && grep -qi "toolkit" "$OUT/speech.txt"; then
  result PASS "whisper transcribe" "\"$(tr -d '\n' <"$OUT/speech.txt")\""
else result FAIL "whisper transcribe" "$(tail -1 "$OUT/whisper.log")"; fi

# 4. yt-dlp reads a public video's title without downloading it.
if [ "$OFFLINE" = 1 ]; then result SKIP "yt-dlp simulate" "--offline"
elif yt-dlp --simulate --print "%(title)s" "https://www.youtube.com/watch?v=jNQXAC9IVRw" >"$OUT/yt-dlp.txt" 2>"$OUT/yt-dlp.err"; then
  result PASS "yt-dlp simulate" "title: $(head -1 "$OUT/yt-dlp.txt")"
else result FAIL "yt-dlp simulate" "$(grep -m1 ERROR "$OUT/yt-dlp.err" || tail -1 "$OUT/yt-dlp.err")"; fi

# 5. A Drive skill's own script: cartoon-episodes assembles two scene clips into one episode.
A="$HOME/.claude/skills/cartoon-episodes/scripts/assemble.sh"
if [ -f "$A" ]; then
  mkdir -p "$OUT/cartoon/scenes"
  for n in 1 2; do
    ffmpeg -hide_banner -loglevel error -y -f lavfi -i "testsrc2=duration=2:size=1280x720:rate=24" \
      -f lavfi -i "sine=frequency=$((300 * n)):duration=2" -c:v libx264 -c:a aac -shortest "$OUT/cartoon/scenes/0$n.mp4"
  done
  if bash "$A" "$OUT/cartoon" --aspect 16:9 >"$OUT/cartoon.log" 2>&1; then
    result PASS "cartoon-episodes assemble.sh" "$(grep -E 'width|height|duration' "$OUT/cartoon.log" | tr '\n' ' ')"
  else result FAIL "cartoon-episodes assemble.sh" "$(tail -1 "$OUT/cartoon.log")"; fi
else result SKIP "cartoon-episodes assemble.sh" "skill not installed"; fi

# 6. 3d-animation's edit script builds its zoom-and-shake filter.
E="$HOME/.claude/skills/3d-animation/scripts/edit.py"
if [ -f "$E" ]; then
  echo '{"punches":[{"t":1.0,"dur":0.45}],"shakes":[{"t":2.0,"dur":0.3}]}' >"$OUT/edit_map.json"
  if python3 -I "$E" --map "$OUT/edit_map.json" --print-vf >"$OUT/edit-vf.txt" 2>&1 && grep -q crop= "$OUT/edit-vf.txt"; then
    result PASS "3d-animation edit.py" "filter of $(wc -c <"$OUT/edit-vf.txt" | tr -d ' ') characters"
  else result FAIL "3d-animation edit.py" "$(tail -1 "$OUT/edit-vf.txt")"; fi
else result SKIP "3d-animation edit.py" "skill not installed"; fi

# 7. youtube-agent scores a hook with its own scorer.
P="$(plugin_dir youtube-agent-skill youtube-agent)"
if [ -n "$P" ] && python3 -I "$P/skills/yt-script/hookscore.py" --hook \
  "97% of channels quit before video 30. Here is what the other 3% do." >"$OUT/hookscore.txt" 2>&1; then
  result PASS "youtube-agent hookscore.py" "$(grep -m1 VERDICT "$OUT/hookscore.txt" | tr -s ' ')"
else result FAIL "youtube-agent hookscore.py" "$(tail -1 "$OUT/hookscore.txt" 2>/dev/null)"; fi

# 8. founder-skill's own test suite (its calculators: pricing, unit economics, panel).
P="$(plugin_dir founder-skill founder-skill)"
if [ -n "$P" ] && [ -d "$P/tests" ]; then
  if (cd "$P/tests" && python3 -m unittest discover -q) >"$OUT/founder.log" 2>&1; then
    result PASS "founder-skill unit tests" "$(grep -E '^Ran ' "$OUT/founder.log")"
  else result FAIL "founder-skill unit tests" "$(tail -3 "$OUT/founder.log" | tr '\n' ' ')"; fi
else result SKIP "founder-skill unit tests" "no tests folder in the installed plugin"; fi

# 9. Cloudflare security-audit's own validator tests.
P="$HOME/.claude/skills/security-audit"
if [ -d "$P" ] && (cd "$P" && node --test validate-findings.test.cjs validate-coverage-ledger.test.cjs) >"$OUT/security-audit.log" 2>&1; then
  result PASS "security-audit validators" "$(grep -E '(pass|fail) [0-9]' "$OUT/security-audit.log" | tr '\n' ' ')"
else result FAIL "security-audit validators" "$(grep -E '(pass|fail) [0-9]' "$OUT/security-audit.log" | tr '\n' ' ')"; fi

# 10. Hallmark's lint finds AI-looking patterns in a page made to have them.
P="$(plugin_dir hallmark hallmark)"
if [ -n "$P" ]; then
  printf '%s\n' '<!doctype html><html><body style="background:linear-gradient(135deg,#7c3aed,#ec4899)">' \
    '<h1>🚀 Unlock the power of AI ✨</h1><div style="box-shadow:0 0 40px #a855f7">Revolutionize your workflow</div></body></html>' >"$OUT/sloppy.html"
  node "$(find "$P" -name sloplint.mjs -path '*scripts*' | head -1)" "$OUT/sloppy.html" >"$OUT/sloplint.txt" 2>&1
  if [ -s "$OUT/sloplint.txt" ] && grep -qiE 'gradient|emoji|glow|slop|violation|fail' "$OUT/sloplint.txt"; then
    result PASS "hallmark sloplint" "$(grep -ciE 'gradient|emoji|glow' "$OUT/sloplint.txt") findings lines on the sample"
  else result FAIL "hallmark sloplint" "$(head -1 "$OUT/sloplint.txt")"; fi
else result SKIP "hallmark sloplint" "plugin not installed"; fi

# 11. Anatomy builds its smallest example figure.
P="$HOME/.claude/skills/anatomy"
if [ -d "$P/examples/dial-indicator" ]; then
  cp -R "$P" "$OUT/anatomy" # a copy, so the build's output does not land in the installed skill
  if (cd "$OUT/anatomy/examples/dial-indicator" && node build.mjs) >"$OUT/anatomy.log" 2>&1 &&
    ls "$OUT/anatomy/examples/dial-indicator"/*.html >/dev/null 2>&1; then
    result PASS "anatomy example build" "$(ls "$OUT/anatomy/examples/dial-indicator"/*.html | xargs -n1 basename | tr '\n' ' ')"
  else result FAIL "anatomy example build" "$(tail -1 "$OUT/anatomy.log")"; fi
else result SKIP "anatomy example build" "skill not installed"; fi

echo
echo "Passed $PASS, failed $FAIL, skipped $SKIP. Evidence: $OUT"
[ "$FAIL" = 0 ]
