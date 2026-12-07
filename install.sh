#!/bin/bash
# Installs every tool in tools.txt into Claude Code, each one from its original source.
#
#   bash install.sh                     for every project on this computer (~/.claude)
#   bash install.sh --project /path     for one project only (/path/.claude)
#   bash install.sh --with-optional     also the tools marked "optional" in tools.txt
#   bash install.sh --with claude-mem   only the optional tools named (comma-separated, or --with again)
#   bash install.sh --no-plugins        skills and agents only
#   bash install.sh --offline           from the copies in archives/vendor, with no download
#
# Run it again any time: new lines in tools.txt get installed, tools whose version changed get
# updated, and a skill or agent this script did not install is never touched.
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
DEST="$HOME/.claude"
SCOPE=user
RUN_IN="$HOME"
OPTIONAL=0
WITH="," # optional tools asked for by name, between commas
PLUGINS=1
OFFLINE=0
VENDOR="$HERE/archives/vendor"
while [ $# -gt 0 ]; do
  case "$1" in
    --project)
      [ -d "${2:-}" ] || { echo "Folder not found: ${2:-(none given)}"; exit 1; }
      RUN_IN="$(cd "$2" && pwd)"
      DEST="$RUN_IN/.claude"
      SCOPE=project
      shift
      ;;
    --with-optional) OPTIONAL=1 ;;
    --with)
      [ -n "${2:-}" ] && [ "${2#--}" = "$2" ] || { echo "--with needs the names of optional tools, e.g. --with claude-mem"; exit 1; }
      WITH="$WITH$(echo "$2" | tr -d ' '),"
      shift
      ;;
    --no-plugins) PLUGINS=0 ;;
    --offline) OFFLINE=1 ;;
    *) echo "Unknown option: $1 (the options are at the top of install.sh)"; exit 1 ;;
  esac
  shift
done
command -v git >/dev/null || { echo "git is needed: install it, then run this again."; exit 1; }

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

# tools.txt without its comments, checked: kind name source where version flag
awk -v out="$TMP/list" '
  function err(message) { printf "tools.txt line %d (%s): %s\n", NR, $2, message; bad = 1 }
  { sub(/[ \t]*#.*/, "") }
  !NF { next }
  { flag = NF >= 6 ? $6 : "-" }
  $1 !~ /^(plugin|skill|agent)$/ { err("unknown kind \"" $1 "\""); next }
  NF < 5 || NF > 6 { err("needs 5 columns, and \"optional\" as a 6th when it applies") }
  flag != "-" && flag != "optional" { err("unknown 6th column \"" flag "\"") }
  $2 !~ /^[A-Za-z0-9][A-Za-z0-9._-]*$/ { err("the name may only have letters, digits, dots, dashes and underscores") }
  $3 != "toolkit" && $3 !~ /^[A-Za-z0-9_.-]+\/[A-Za-z0-9_.-]+$/ { err("the source must be owner/repo, or toolkit") }
  $4 ~ /(^\/|\.\.)/ { err("the place must be a path inside the source, without .. or a leading /") }
  $1 != "plugin" && $3 != "toolkit" && (length($5) != 40 || $5 ~ /[^0-9a-f]/) {
    err("the version must be the full 40-character commit id")
  }
  seen[$1 " " $2]++ { err("listed twice") }
  { print $1, $2, $3, $4, $5, flag > out }
  END { exit bad }
' "$HERE/tools.txt" || exit 1

for name in $(echo "$WITH" | tr ',' ' '); do # every name asked for must be an optional tool in the list
  awk -v n="$name" '$2 == n && $6 == "optional" { found = 1 } END { exit !found }' "$TMP/list" || {
    echo "--with $name: there is no optional tool by that name in tools.txt. The optional ones are:"
    awk '$6 == "optional" { print "  " $2 }' "$TMP/list"
    exit 1
  }
done

STATE="$DEST/toolkit-installed.txt" # what this script installed: kind name stamp
mkdir -p "$DEST/skills" "$DEST/agents"
touch "$STATE"
echo "$HERE" >"$DEST/toolkit-home" # where this toolkit is, for the my-toolkit skill

installed=0
updated=0
current=0
kept=0
skipped=0
failed=0

target() { # kind name
  if [ "$1" = skill ]; then echo "$DEST/skills/$2"; else echo "$DEST/agents/$2.md"; fi
}

fingerprint() { # the version of a file or folder kept in this toolkit: a hash of its content
  (cd "$HERE" && find "$1" -type f -print0 | LC_ALL=C sort -z | xargs -0 cat | shasum | cut -c1-12)
}

unpack() { # owner/repo commit-or-"any" folder: one archived copy, checked against MANIFEST.sha256, into the folder
  local file
  if [ "$2" = any ]; then
    file="$(cd "$VENDOR" 2>/dev/null && ls "$(echo "$1" | sed 's#/#__#')"@*.tar.gz 2>/dev/null | head -1)"
  else
    file="$(echo "$1" | sed 's#/#__#')@$(echo "$2" | cut -c1-12).tar.gz"
  fi
  [ -n "$file" ] && [ -f "$VENDOR/$file" ] || { echo "no archived copy of $1${2:+ at $2} in archives/vendor"; return 1; }
  (cd "$VENDOR" && grep "  $file\$" MANIFEST.sha256 | shasum -a 256 -c - >/dev/null 2>&1) ||
    { echo "$file does not match archives/vendor/MANIFEST.sha256"; return 1; }
  rm -rf "$3" && mkdir -p "$3" && tar -xzf "$VENDOR/$file" -C "$3" --strip-components=1
}

place() { # kind name from stamp: puts one tool in its place and records it
  local path
  path="$(target "$1" "$2")"
  if [ -e "$path" ]; then updated=$((updated + 1)); else installed=$((installed + 1)); fi
  rm -rf "$path"
  cp -R "$3" "$path"
  rm -rf "$path/.git" # a whole-source skill brings the download's own git folder with it
  awk -v k="$1" -v n="$2" '!($1 == k && $2 == n)' "$STATE" >"$STATE.new"
  echo "$1 $2 $4" >>"$STATE.new"
  mv "$STATE.new" "$STATE"
  echo "  $1 $2"
}

echo "Skills and agents -> $DEST"
: >"$TMP/todo"
while read -r kind name source where version flag; do
  [ "$kind" = plugin ] && continue
  if [ "$flag" = optional ] && [ "$OPTIONAL" = 0 ] && [ "${WITH#*,$name,}" = "$WITH" ]; then
    skipped=$((skipped + 1))
    continue
  fi
  if [ "$source" = toolkit ]; then
    if [ ! -e "$HERE/$where" ]; then
      echo "  FAILED: $kind $name: $where is not in this toolkit"
      failed=$((failed + 1))
      continue
    fi
    stamp="$(fingerprint "$where")"
  else
    stamp="$source/$where@$version" # a new source, place or commit means a new install
  fi
  path="$(target "$kind" "$name")"
  had="$(awk -v k="$kind" -v n="$name" '$1 == k && $2 == n { v = $3 } END { print v }' "$STATE")"
  if [ -e "$path" ] || [ -L "$path" ]; then
    if [ -z "$had" ]; then
      echo "  kept, not installed by this toolkit: $kind $name"
      kept=$((kept + 1))
      continue
    fi
    if [ "$had" = "$stamp" ]; then
      current=$((current + 1))
      continue
    fi
  fi
  echo "$source $version $kind $name $where $stamp" >>"$TMP/todo"
done <"$TMP/list"

for group in $(cut -d' ' -f1,2 "$TMP/todo" | sort -u | tr ' ' '@'); do
  source="${group%@*}"
  version="${group#*@}"
  grep "^$source $version " "$TMP/todo" >"$TMP/group"
  if [ "$source" = toolkit ]; then
    while read -r _ _ kind name where stamp; do place "$kind" "$name" "$HERE/$where" "$stamp"; done <"$TMP/group"
    continue
  fi
  # Only the files these tools need, at the pinned commit: no full download of the source.
  src="$TMP/$(echo "$source" | tr / _)"
  # A place of "." is the whole source: a skill whose SKILL.md sits at the top of its repository.
  patterns="$(awk '{ print ($5 == "." ? "/*" : "/" $5 ($3 == "skill" ? "/" : "")) }' "$TMP/group")"
  if [ "$OFFLINE" = 1 ]; then
    got() { unpack "$source" "$version" "$src" >"$TMP/error" 2>&1; }
  else
    got() { (mkdir -p "$src" && cd "$src" && git init -q && git remote add origin "https://github.com/$source.git" &&
    printf '%s\n' "$patterns" | git sparse-checkout set --no-cone --stdin &&
    git fetch -q --depth 1 --filter=blob:none origin "$version" && git checkout -q FETCH_HEAD) 2>"$TMP/error"; }
  fi
  if got; then
    while read -r _ _ kind name where stamp; do
      if [ -e "$src/$where" ]; then
        place "$kind" "$name" "$src/$where" "$stamp"
      else
        echo "  FAILED: $kind $name: $where is not in $source at that commit"
        failed=$((failed + 1))
      fi
    done <"$TMP/group"
  else
    echo "  FAILED: could not download from $source: $(tail -1 "$TMP/error")"
    failed=$((failed + $(wc -l <"$TMP/group")))
  fi
done

if [ "$PLUGINS" = 1 ]; then
  awk -v opt="$OPTIONAL" -v with="$WITH" \
    '$1 == "plugin" && ($6 != "optional" || opt == 1 || index(with, "," $2 ",")) { print $3, $4, $2 }' \
    "$TMP/list" >"$TMP/plugins"
  echo "Plugins -> $DEST/settings.json"
  if [ "$OFFLINE" = 1 ]; then # each plugin's source unpacked into a folder that serves as its marketplace
    while read -r repo market name; do
      folder="$DEST/toolkit-offline/$(echo "$repo" | sed 's#/#__#')"
      unpack "$repo" any "$folder" >"$TMP/error" 2>&1 || echo "  no offline copy: plugin $name ($(cat "$TMP/error"))"
    done <"$TMP/plugins"
    # Claude Code fetches Anthropic's own marketplace from GitHub and refuses any other marketplace
    # with a name like it, so offline the archived copy is added as "toolkit-offline", listing only
    # the plugins archived with it.
    folder="$DEST/toolkit-offline/anthropics__claude-plugins-official"
    if [ -f "$folder/.claude-plugin/marketplace.json" ]; then
      python3 -I -c 'import json, os, sys
folder = sys.argv[1]; p = os.path.join(folder, ".claude-plugin", "marketplace.json")
m = json.load(open(p)); m["name"] = "toolkit-offline"
m["plugins"] = [x for x in m["plugins"] if isinstance(x.get("source"), str) and os.path.isdir(os.path.join(folder, x["source"]))]
json.dump(m, open(p, "w"), indent=2)' "$folder"
      sed -i.bak 's/ claude-plugins-official / toolkit-offline /' "$TMP/plugins" && rm -f "$TMP/plugins.bak"
    fi
  fi
  python3 - "$DEST/settings.json" "$TMP/plugins" "$([ "$OFFLINE" = 1 ] && echo "$DEST/toolkit-offline")" <<'PY'
import json, os, sys

path, plugins, offline = sys.argv[1], sys.argv[2], sys.argv[3]
settings = json.load(open(path)) if os.path.exists(path) else {}
markets = settings.setdefault("extraKnownMarketplaces", {})
enabled = settings.setdefault("enabledPlugins", {})
for line in open(plugins):
    repo, market, name = line.split()
    if market != "claude-plugins-official":  # Claude Code knows this one already
        folder = os.path.join(offline, repo.replace("/", "__")) if offline else ""
        if folder and os.path.isdir(folder):
            markets.setdefault(market, {"source": {"source": "directory", "path": folder}})
        else:
            markets.setdefault(market, {"source": {"source": "github", "repo": repo}})
    enabled.setdefault(f"{name}@{market}", True)
with open(path, "w") as out:
    json.dump(settings, out, indent=2, ensure_ascii=False)
    out.write("\n")
print(f"  {len(enabled)} plugins on in the settings")
PY
  CLAUDE="${CLAUDE_BIN:-$(command -v claude || true)}" # CLAUDE_BIN: a Claude Code command line to use instead
  if [ -z "$CLAUDE" ]; then # the command line that comes inside the Claude desktop app
    CLAUDE="$(find "$HOME/Library/Application Support/Claude/claude-code" \
      -path "*claude.app/Contents/MacOS/claude" -type f 2>/dev/null | sort -V | tail -1 || true)"
  fi
  if [ -z "$CLAUDE" ]; then
    echo "  Claude Code's command line was not found: open Claude and accept the plugins it offers."
  else
    cd "$RUN_IN"
    while read -r repo market name; do
      from="$repo"
      [ "$OFFLINE" = 1 ] && [ -d "$DEST/toolkit-offline/$(echo "$repo" | sed 's#/#__#')" ] &&
        from="$DEST/toolkit-offline/$(echo "$repo" | sed 's#/#__#')"
      "$CLAUDE" plugin marketplace add "$from" </dev/null >/dev/null 2>&1 || true
      if "$CLAUDE" plugin install "$name@$market" --scope "$SCOPE" </dev/null >/dev/null 2>&1; then
        echo "  plugin $name"
      else
        echo "  FAILED: plugin $name: install it from Claude with /plugin"
        failed=$((failed + 1))
      fi
    done <"$TMP/plugins"
  fi
fi

echo
echo "Done: $installed installed, $updated updated, $current already up to date," \
  "$kept kept as they were, $skipped optional left out, $failed failed."
echo "Close and reopen Claude so it loads them."
[ "$failed" = 0 ]
