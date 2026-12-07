#!/bin/bash
# One command for a new Mac (or a new user on this one): installs everything in this toolkit for
# every project, without touching what is already set up.
#
#   bash bootstrap.sh                  skills, agents, plugins, Drive skills, command-line tools
#   bash bootstrap.sh --with-optional  also the tools that run by themselves (hooks): read
#                                      INSTALLATION-REPORT.md first, each one is explained there
#   bash bootstrap.sh --with claude-mem  only the optional tools named (comma-separated)
#   bash bootstrap.sh --no-cli         without the command-line tools (FFmpeg, Whisper, yt-dlp)
#   bash bootstrap.sh --offline        from the archived copies in archives/vendor, no download;
#                                      Drive skills only if their files are in archives/local
#
# What it never does: overwrite a skill, agent or setting it did not install, remove anything,
# ask for or store a password or key. Before it changes anything it copies ~/.claude/settings.json
# and the plugin lists to ~/.claude/backups/toolkit-<time>/.
set -uo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
OPTIONAL=""
CLI=1
OFFLINE=""
while [ $# -gt 0 ]; do
  arg="$1"
  case "$arg" in
    --with-optional) OPTIONAL="$OPTIONAL --with-optional" ;;
    --with)
      [ -n "${2:-}" ] || { echo "--with needs the names of optional tools, e.g. --with claude-mem"; exit 1; }
      OPTIONAL="$OPTIONAL --with $2"
      shift
      ;;
    --no-cli) CLI=0 ;;
    --offline) OFFLINE=--offline CLI=0 ;;
    *) echo "Unknown option: $arg (the options are at the top of bootstrap.sh)"; exit 1 ;;
  esac
  shift
done

echo "== Checking this computer"
missing=0
for tool in git python3 node npm; do
  if command -v "$tool" >/dev/null; then echo "  ok: $tool"; else echo "  MISSING: $tool"; missing=1; fi
done
command -v uv >/dev/null && echo "  ok: uv" || echo "  missing (only for the command-line tools): uv — https://docs.astral.sh/uv/"
xcode-select -p >/dev/null 2>&1 && echo "  ok: Xcode command line tools" ||
  echo "  missing (only to build FFmpeg): Xcode command line tools — xcode-select --install"
[ "$missing" = 0 ] || { echo "Install what is missing, then run this again."; exit 1; }

echo "== Backing up the current Claude settings"
BACKUP="$HOME/.claude/backups/toolkit-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP"
for file in "$HOME/.claude/settings.json" "$HOME/.claude/plugins/installed_plugins.json" \
  "$HOME/.claude/plugins/known_marketplaces.json"; do
  [ -f "$file" ] && cp "$file" "$BACKUP/"
done
ls "$HOME/.claude/skills" >"$BACKUP/skills-before.txt" 2>/dev/null || true
ls "$HOME/.claude/agents" >"$BACKUP/agents-before.txt" 2>/dev/null || true
echo "  $BACKUP"

status=0
echo "== Skills, agents and plugins (tools.txt)"
bash "$HERE/install.sh" $OPTIONAL $OFFLINE || status=1
echo "== Skills from Google Drive (installers/drive-skills.txt)"
bash "$HERE/installers/drive-skills.sh" || status=1
[ -n "$OFFLINE" ] && echo "== Command-line tools: left out offline (they download from PyPI, GitHub and FFmpeg's site)"
if [ "$CLI" = 1 ]; then
  echo "== Command-line tools (tools/cli-tools.txt)"
  bash "$HERE/installers/cli-tools.sh" || status=1
fi

echo
echo "== Left for you"
echo "  - Sign in to MCP servers that need it: in Claude Code type /mcp (21st needs a free key or sign-in)."
echo "  - Keys some tools can use are listed in configurations/.env.example; set them yourself, never in this repo."
echo "  - Check it all: bash tests/run-tests.sh"
[ "$status" = 0 ] && echo "Bootstrap finished." || echo "Bootstrap finished with failures: read the lines marked FAILED above."
exit $status
