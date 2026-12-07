#!/bin/bash
# Renders a one-second video with Remotion and with HyperFrames, each in a throw-away folder, to
# prove both work on this computer. Downloads their npm packages and a headless Chrome the first
# time (a few hundred MB, into the npm cache and each tool's own cache). Nothing is published.
#
#   bash tests/video-frameworks.sh
#
# Remotion's license: free for individuals and companies of up to 3 people; bigger companies need
# a paid company license (remotion.dev/license). HyperFrames is Apache-2.0.
set -uo pipefail
HERE="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$HERE/tests/out/video-$(date +%Y%m%d-%H%M%S)"
REMOTION=4.0.548
HYPERFRAMES=0.10.17
mkdir -p "$OUT/remotion/src"
STATUS=0

cd "$OUT/remotion"
cat >package.json <<JSON
{ "name": "toolkit-remotion-check", "private": true, "type": "module",
  "dependencies": { "remotion": "$REMOTION", "@remotion/cli": "$REMOTION", "react": "19.2.0", "react-dom": "19.2.0" } }
JSON
cat >src/index.jsx <<'JSX'
import { registerRoot, Composition, AbsoluteFill, useCurrentFrame } from "remotion";
const Card = () => {
  const frame = useCurrentFrame();
  return <AbsoluteFill style={{ background: "#143759", color: "white", justifyContent: "center", alignItems: "center", fontSize: 40 }}>
    toolkit check {frame}
  </AbsoluteFill>;
};
registerRoot(() => <Composition id="Check" component={Card} durationInFrames={30} fps={30} width={320} height={180} />);
JSX
if npm install --no-audit --no-fund --loglevel=error >"$OUT/remotion-install.log" 2>&1 &&
  npx remotion render src/index.jsx Check "$OUT/remotion.mp4" --log=error >"$OUT/remotion-render.log" 2>&1; then
  echo "PASS  remotion $REMOTION render: $(ffprobe -v error -show_entries stream=codec_name,width,height:format=duration -of csv=p=0 "$OUT/remotion.mp4" | tr '\n' ' ')"
else
  echo "FAIL  remotion $REMOTION render: $(tail -2 "$OUT/remotion-render.log" "$OUT/remotion-install.log" 2>/dev/null | tr '\n' ' ')"; STATUS=1
fi

cd "$OUT"
if npx -y "hyperframes@$HYPERFRAMES" init hf-check >"$OUT/hyperframes-init.log" 2>&1 && cd hf-check &&
  npx -y "hyperframes@$HYPERFRAMES" render -o "$OUT/hyperframes.mp4" >"$OUT/hyperframes-render.log" 2>&1; then
  F="$(ls "$OUT"/hyperframes.mp4 "$OUT"/hf-check/*.mp4 "$OUT"/hf-check/renders/*.mp4 2>/dev/null | head -1)"
  echo "PASS  hyperframes $HYPERFRAMES render: $(ffprobe -v error -show_entries stream=codec_name,width,height:format=duration -of csv=p=0 "$F" | tr '\n' ' ')"
else
  echo "FAIL  hyperframes $HYPERFRAMES: $(tail -3 "$OUT"/hyperframes-*.log 2>/dev/null | tr '\n' ' ' | cut -c1-400)"; STATUS=1
fi
echo "Evidence: $OUT"
exit $STATUS
