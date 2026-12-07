#!/bin/bash
# Installs the skills listed in drive-skills.txt from their Google Drive files.
#
#   bash installers/drive-skills.sh                   for every project on this computer (~/.claude)
#   bash installers/drive-skills.sh --project /path   for one project only (/path/.claude)
#
# Each file is checked against the sha256 in drive-skills.txt before anything is installed. A copy
# of each checked file stays in archives/local/ (kept out of git), so a second run, or a run
# without the internet, uses it. Like install.sh, a skill this toolkit did not install is never touched.
set -euo pipefail
HERE="$(cd "$(dirname "$0")/.." && pwd)"
DEST="$HOME/.claude"
if [ "${1:-}" = --project ]; then
  [ -d "${2:-}" ] || { echo "Folder not found: ${2:-(none given)}"; exit 1; }
  DEST="$(cd "$2" && pwd)/.claude"
elif [ -n "${1:-}" ]; then
  echo "Unknown option: $1"; exit 1
fi
command -v python3 >/dev/null || { echo "python3 is needed."; exit 1; }
CACHE="${DRIVE_CACHE:-$HERE/archives/local}" # DRIVE_CACHE: another folder for the checked copies
mkdir -p "$DEST/skills" "$CACHE"
python3 -I - "$HERE/installers/drive-skills.txt" "$DEST" "$CACHE" <<'PY'
import hashlib, io, os, shutil, sys, tempfile, urllib.request, zipfile

manifest, dest, cache = sys.argv[1:4]
state_path = os.path.join(dest, "toolkit-installed.txt")
state = {}
if os.path.exists(state_path):
    for line in open(state_path):
        parts = line.split()
        if len(parts) == 3:
            state[(parts[0], parts[1])] = parts[2]

def sha256(data):
    return hashlib.sha256(data).hexdigest()

def fetch(file_id, expected):
    local = os.path.join(cache, file_id)
    if os.path.exists(local):
        data = open(local, "rb").read()
        if sha256(data) == expected:
            return data
    url = f"https://drive.usercontent.google.com/download?id={file_id}&export=download&confirm=t"
    with urllib.request.urlopen(url, timeout=120) as response:
        data = response.read()
    if sha256(data) != expected:
        raise RuntimeError("the file on Drive is not the one that was reviewed (sha256 differs)")
    with open(local, "wb") as out:
        out.write(data)
    return data

def safe_extract(data, into):
    root = os.path.realpath(into)
    with zipfile.ZipFile(io.BytesIO(data)) as z:
        for item in z.infolist():
            name = item.filename
            if name.startswith("__MACOSX/") or "/__pycache__/" in "/" + name or name.endswith((".pyc", ".DS_Store")):
                continue
            if (item.external_attr >> 16) & 0o170000 == 0o120000:
                continue  # no links out of the folder
            target = os.path.realpath(os.path.join(into, name))
            if target != root and not target.startswith(root + os.sep):
                raise RuntimeError(f"unsafe path in the zip: {name}")
            z.extract(item, into)

counts = {"installed": 0, "updated": 0, "current": 0, "kept": 0, "failed": 0}
files = {}
for line in open(manifest, encoding="utf-8"):
    line = line.strip()
    if not line or line.startswith("#"):
        continue
    name, file_id, expected, inside, _ = line.split("|", 4)
    stamp = f"drive:{file_id}@{expected[:12]}"
    target = os.path.join(dest, "skills", name)
    had = state.get(("skill", name))
    if os.path.lexists(target):
        if had is None:
            print(f"  kept, not installed by this toolkit: skill {name}")
            counts["kept"] += 1
            continue
        if had == stamp:
            counts["current"] += 1
            continue
    try:
        if file_id not in files:
            files[file_id] = fetch(file_id, expected)
        with tempfile.TemporaryDirectory() as tmp:
            outer, _, inner = inside.partition("!")
            safe_extract(files[file_id], tmp)
            folder = os.path.join(tmp, outer)
            if inner:
                nested = os.path.join(tmp, "nested")
                safe_extract(open(folder, "rb").read(), nested)
                folder = os.path.join(nested, inner)
            if not os.path.isfile(os.path.join(folder, "SKILL.md")):
                raise RuntimeError(f"no SKILL.md at {inside}")
            existed = os.path.lexists(target)
            if existed:
                shutil.rmtree(target)
            shutil.copytree(folder, target)
        state[("skill", name)] = stamp
        counts["updated" if existed else "installed"] += 1
        print(f"  skill {name}")
    except Exception as error:
        print(f"  FAILED: skill {name}: {error}")
        counts["failed"] += 1

with open(state_path + ".new", "w") as out:
    for (kind, name), stamp in sorted(state.items()):
        out.write(f"{kind} {name} {stamp}\n")
os.replace(state_path + ".new", state_path)
print("Drive skills: {installed} installed, {updated} updated, {current} already up to date, "
      "{kept} kept as they were, {failed} failed.".format(**counts))
sys.exit(1 if counts["failed"] else 0)
PY
