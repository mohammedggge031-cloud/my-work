#!/bin/bash
# Writes the tool tables in README.md and the list of sources in sources.md from tools.txt,
# so both always match the list.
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

# sources.md: every original source once, with the pinned version and a link to what changed since.
{
  cat <<'EOF'
# المصادر الأساسية — للتحديث

<!-- الملف ده بيتكتب لوحده من tools.txt بـ bash guide.sh — ما تعدّلش فيه باليد. -->

كل أداة في الجايد جاية من واحد من المصادر دي.

**عشان تحدّث:**
- **أسهل طريقة:** قول لـ Claude "شوف التحديثات في الجايد بتاعي". الـ skill اللي اسمها `my-toolkit` بتشوف كل مصدر اتغيّر فيه إيه، وتقولّك، وتحدّث اللي توافق عليه وترفعه.
- **باليد:** اضغط "إيه الجديد" قدام المصدر. لو فيه تغيير عايزه: حط الـ commit الجديد مكان القديم في سطور المصدر ده في `tools.txt`، وبعدين `bash guide.sh` و `bash install.sh`.

## Skills و Agents — مثبّتة على نسخة محددة

| المصدر | بناخد منه | النسخة المثبّتة | إيه الجديد |
|--------|-----------|-----------------|------------|
EOF
  awk '
    /^[ \t]*(#|$)/ { next }
    { sub(/[ \t]*#.*/, "") }
    $3 == "toolkit" { next }
    $1 == "plugin" {
      if (!($3 in plugins)) porder[++np] = $3
      plugins[$3] = plugins[$3] (plugins[$3] == "" ? "" : "، ") "`" $2 "`"
      next
    }
    {
      key = $3 " " $5
      if (!(key in seen)) { order[++n] = key; seen[key] = 1 }
      count[key, $1]++
    }
    END {
      for (i = 1; i <= n; i++) {
        split(order[i], k, " ")
        what = count[order[i], "skill"] ? count[order[i], "skill"] " skill" : ""
        if (count[order[i], "agent"]) what = what (what == "" ? "" : " · ") count[order[i], "agent"] " agent"
        printf "| [%s](https://github.com/%s) | %s | `%s` | [قارن بآخر نسخة](https://github.com/%s/compare/%s...HEAD) |\n",
          k[1], k[1], what, substr(k[2], 1, 7), k[1], k[2]
      }
      print "\n## Plugins — بتتحدّث من جوه Claude\n"
      print "النسخة بيحددها الـ marketplace. للتحديث: جوه Claude اكتب `/plugin` ← Marketplaces ← اختار المصدر ← Update.\n"
      print "| المصدر | الـ plugins |\n|--------|-------------|"
      for (i = 1; i <= np; i++) printf "| [%s](https://github.com/%s) | %s |\n", porder[i], porder[i], plugins[porder[i]]
    }
  ' "$HERE/tools.txt"
} >"$HERE/sources.md"
echo "sources.md: sources written from tools.txt"
