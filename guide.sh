#!/bin/bash
# Writes the tool tables in README.md from tools.txt, so the guide always matches the list.
#
#   bash guide.sh
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
grep -q '<!-- tools:start -->' "$HERE/README.md" && grep -q '<!-- tools:end -->' "$HERE/README.md" || {
  echo "README.md needs the lines <!-- tools:start --> and <!-- tools:end -->"
  exit 1
}

TABLES="$(awk '
  /^[ \t]*(#|$)/ { next }
  {
    line = $0; what = ""
    if (i = index(line, "#")) { what = substr(line, i + 1); line = substr(line, 1, i - 1) }
    sub(/^[ \t]+/, "", what)
    split(line, f, " ")
    kind = f[1]; name = f[2]; source = f[3]; where = f[4]; version = f[5]
    if (source == "toolkit") from = "[الجايد ده](" where ")"
    else if (kind == "plugin") from = "[" source "](https://github.com/" source ")"
    else from = "[" source "](https://github.com/" source "/" (kind == "agent" ? "blob" : "tree") "/" version "/" where ")"
    rows[kind] = rows[kind] "| `" name "`" (f[6] == "optional" ? " (اختياري)" : "") " | " what " | " from " |\n"
    count[kind]++
  }
  function table(kind, title, column) {
    printf "### %s (%d)\n\n| %s | بتعمل إيه | المصدر |\n|---|---|---|\n%s\n", title, count[kind], column, rows[kind]
  }
  END {
    table("plugin", "Plugins", "الـ Plugin")
    table("skill", "Skills", "الـ Skill")
    table("agent", "Agents — مراجعين مستقلين", "الـ Agent")
  }
' "$HERE/tools.txt")"

TABLES="$TABLES" awk '
  /<!-- tools:start -->/ { print; print ENVIRON["TABLES"]; skip = 1; next }
  /<!-- tools:end -->/ { skip = 0 }
  !skip
' "$HERE/README.md" >"$HERE/README.md.new"
mv "$HERE/README.md.new" "$HERE/README.md"
echo "README.md: tables written from tools.txt"
