#!/bin/bash
# Installs the command-line tools in tools/cli-tools.txt for this user, without sudo or Homebrew:
# Python tools through uv (each in its own environment), FFmpeg built from its official source
# with x264. A tool that is already on this computer is kept as it is.
#
#   bash installers/cli-tools.sh            yt-dlp, Whisper and FFmpeg
#   bash installers/cli-tools.sh --no-ffmpeg   skip the FFmpeg build (about 5 minutes)
#
# Needs: uv (https://docs.astral.sh/uv/), and for FFmpeg the Xcode command line tools
# (xcode-select --install) and git.
set -euo pipefail
FFMPEG=1
[ "${1:-}" = --no-ffmpeg ] && FFMPEG=0
BIN="$HOME/.local/bin"
OPT="$HOME/.local/opt"
mkdir -p "$BIN" "$OPT"
command -v uv >/dev/null || {
  echo "uv is needed: see https://docs.astral.sh/uv/getting-started/installation/ then run this again."
  exit 1
}

uv_tool() { # package==version [uv options]: installs it unless that version is there already
  local package="${1%%==*}" version="${1#*==}"
  shift
  if uv tool list 2>/dev/null | grep -q "^$package v$version\$"; then
    echo "  already installed: $package $version"
  else
    uv tool install -q --force "$@" "$package==$version" && echo "  installed: $package $version"
  fi
}
echo "Python tools (uv)"
uv_tool pkgconf==3.0.7.post0
uv_tool yt-dlp==2026.12.6
uv_tool openai-whisper==20250625 --python 3.12

[ "$FFMPEG" = 1 ] || exit 0
echo "FFmpeg"
if command -v ffmpeg >/dev/null && ffmpeg -hide_banner -encoders 2>/dev/null | grep -q libx264; then
  echo "  kept: $(command -v ffmpeg) is already here, with libx264"
  exit 0
fi
command -v clang >/dev/null || { echo "  The Xcode command line tools are needed: xcode-select --install"; exit 1; }
SRC="$(mktemp -d)"
trap 'rm -rf "$SRC"' EXIT
X264=b35605ace3ddf7c1a5d67a2eb553f034aef41d55
FF_TAG=n8.1.4
FF_COMMIT=c76d21d928d5f6e10e3c7c896ce0c29681baacff
JOBS="$(sysctl -n hw.ncpu 2>/dev/null || echo 4)"
if [ ! -f "$OPT/x264/lib/libx264.a" ]; then
  echo "  building x264 ($X264)"
  git clone -q https://code.videolan.org/videolan/x264.git "$SRC/x264"
  (cd "$SRC/x264" && git checkout -q "$X264" &&
    ./configure --prefix="$OPT/x264" --enable-static --enable-pic --disable-cli >/dev/null &&
    make -j"$JOBS" >/dev/null && make install >/dev/null)
fi
echo "  building FFmpeg $FF_TAG with libx264 (a few minutes)"
git clone -q --depth 1 --branch "$FF_TAG" https://github.com/FFmpeg/FFmpeg.git "$SRC/ffmpeg"
[ "$(git -C "$SRC/ffmpeg" rev-parse HEAD)" = "$FF_COMMIT" ] || { echo "  FFmpeg $FF_TAG is not the reviewed commit"; exit 1; }
(cd "$SRC/ffmpeg" && PKG_CONFIG_PATH="$OPT/x264/lib/pkgconfig" ./configure --prefix="$OPT/ffmpeg-8.1.4" \
  --disable-doc --disable-debug --enable-gpl --enable-libx264 --pkg-config="$BIN/pkg-config" >/dev/null &&
  make -j"$JOBS" >/dev/null && make install >/dev/null)
for tool in ffmpeg ffprobe; do
  if [ -e "$BIN/$tool" ] && [ "$(readlink "$BIN/$tool")" != "$OPT/ffmpeg-8.1.4/bin/$tool" ]; then
    echo "  kept: $BIN/$tool is something else; the new one is in $OPT/ffmpeg-8.1.4/bin"
  else
    ln -sf "$OPT/ffmpeg-8.1.4/bin/$tool" "$BIN/$tool"
  fi
done
"$OPT/ffmpeg-8.1.4/bin/ffmpeg" -hide_banner -version | head -1
case ":$PATH:" in *":$BIN:"*) ;; *) echo "  Add $BIN to your PATH (uv tool update-shell does it)." ;; esac
