#!/bin/bash
# Gets a project ready to work with this toolkit, in one command:
#
#   bash ~/claude-toolkit/new-project.sh                  the folder you are in
#   bash ~/claude-toolkit/new-project.sh /path/to/project another folder
#
# It brings the toolkit up to date, installs or updates every tool for all projects on this
# computer (any install.sh option can follow, e.g. --with-optional), and copies the rule files
# from templates/ into the project. A file the project already has is never overwritten.
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
PROJECT="$PWD"
if [ $# -gt 0 ] && [ "${1#--}" = "$1" ]; then
  PROJECT="$1"
  shift
fi
[ -d "$PROJECT" ] || { echo "Folder not found: $PROJECT"; exit 1; }
PROJECT="$(cd "$PROJECT" && pwd)"

echo "Toolkit -> latest version"
git -C "$HERE" pull -q --ff-only 2>/dev/null || echo "  could not update it: using the copy on this computer"

bash "$HERE/install.sh" "$@" || echo "Some tools did not install: see FAILED above."

echo
echo "Rule files -> $PROJECT"
for file in "$HERE"/templates/*.md; do
  name="$(basename "$file")"
  if [ -e "$PROJECT/$name" ]; then
    echo "  kept, already there: $name"
  else
    cp "$file" "$PROJECT/$name"
    echo "  $name"
  fi
done
echo
echo "Next: fill in what is between [ ] in CLAUDE.md, then close and reopen Claude."
