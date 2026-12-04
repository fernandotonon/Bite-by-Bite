#!/usr/bin/env bash
# Bake the Horde Deck card portraits: assets/ui/portrait_<charId>.png (transparent PNG, 270x300).
#   scripts/render-portraits.sh                 # every character in app/config/characters.js
#   scripts/render-portraits.sh brute nurse     # only these
# Each portrait is rendered twice with app/PortraitRender.qml (on black, on white): clayrender captures
# opaque pixels, and the difference of the two gives exact alpha, anti-aliased edges included.
# Needs a GPU session (not over bare ssh) and nothing else rendering (TRELLIS runs get killed).
set -euo pipefail
cd "$(dirname "$0")/.."
CR="${CLAYRENDER:-$HOME/clayground/build/bin/clayrender}"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
if [ $# -gt 0 ]; then ids=("$@"); else
    ids=($(node -e '
        const s = require("fs").readFileSync("app/config/characters.js", "utf8").replace(/^\.pragma.*$/m, "");
        const m = {}; new Function("module", s + "\n;module.ids = Object.keys(byId)")(m); console.log(m.ids.join(" "))'))
fi
for id in "${ids[@]}"; do
    for bg in black white; do
        perl -e 'alarm 240; exec @ARGV' -- "$CR" app/PortraitRender.qml --out "$tmp/$bg.png" --size 270x300 \
            --set "charId=\"$id\"" --set "background=\"$bg\"" --wait-for 'flagInfo().ready' --frames 60 > "$tmp/log" 2>&1 \
            || { echo "FAIL $id ($bg): $(tail -1 "$tmp/log")"; continue 2; }
    done
    python3 - "$tmp/black.png" "$tmp/white.png" "assets/ui/portrait_$id.png" <<'PY'
import sys
import numpy as np
from PIL import Image
b = np.asarray(Image.open(sys.argv[1]).convert("RGB"), dtype=np.float32) / 255
w = np.asarray(Image.open(sys.argv[2]).convert("RGB"), dtype=np.float32) / 255
a = np.clip(1 - (w - b).mean(axis=2), 0, 1)                       # on white minus on black = 1 - alpha
rgb = np.where(a[..., None] > 1e-3, b / np.maximum(a[..., None], 1e-3), 0)   # on black = colour * alpha
out = np.dstack([np.clip(rgb, 0, 1), a]) * 255
Image.fromarray(out.round().astype(np.uint8), "RGBA").save(sys.argv[3], optimize=True)
PY
    echo "OK   $id -> assets/ui/portrait_$id.png"
done
