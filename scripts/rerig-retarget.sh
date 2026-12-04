#!/usr/bin/env bash
# Re-rig newly generated character meshes and retarget the previous animation clips onto them.
#   scripts/rerig-retarget.sh                 # every assets/rigged/*/
#   scripts/rerig-retarget.sh guard nurse     # specific ids
#
# Expects: assets/exported/<id>/<id>.glb (fresh mesh)
#          assets/qtmesh-projects/anim-backup/<id>/<id>_rigged.glb (previous clips)
# Writes:  assets/rigged/<id>/<id>_rigged.glb
#
# ALGO=unirig|pinocchio (default: pinocchio). UniRig currently jetsams on this 24 GB Mac
# even at 4k tris (~40 GB peak footprint), so pinocchio + --retarget preserves the old clips
# on the new mesh. Set ALGO=unirig to retry when a machine can host it.
set -euo pipefail
cd "$(dirname "$0")/.."
export QTMESH_NO_TELEMETRY=1
export QTMESH_ONNX_PREFER_GPU=0   # UniRig CoreML fallback on macOS
Q="${QTMESH:-/opt/homebrew/bin/qtmesh}"
SKILL="$HOME/.claude/skills/qtmesh-character-pipeline/scripts"
IN_ROOT="${IN_ROOT:-assets/exported}"
BACKUP="${BACKUP:-assets/qtmesh-projects/anim-backup}"
TRIM="${TRIM:-0.005}"
ALGO="${ALGO:-pinocchio}"
DECIMATE_TRIS="${DECIMATE_TRIS:-15000}"

if [ $# -gt 0 ]; then ids=("$@"); else
  ids=(); for d in "$BACKUP"/*/; do ids+=("$(basename "$d")"); done
fi

for id in "${ids[@]}"; do
  glb="$IN_ROOT/$id/$id.glb"
  [ -s "$glb" ] || { echo "SKIP $id (no exported glb)"; continue; }
  src="$BACKUP/$id/${id}_rigged.glb"
  [ -s "$src" ] || { echo "SKIP $id (no anim backup)"; continue; }

  OUT_DIR="assets/rigged/$id"; mkdir -p "$OUT_DIR"
  WORK="$(mktemp -d)"
  echo "== $id: trim + $ALGO + retarget"

  python3 scripts/trim-base.py "$glb" "$WORK/trim.glb" --trim "$TRIM" | tail -1
  mesh="$WORK/trim.glb"
  if [ -n "$DECIMATE_TRIS" ] && [ "$DECIMATE_TRIS" -gt 0 ]; then
    "$Q" decimate "$WORK/trim.glb" --target-tris "$DECIMATE_TRIS" --algo ogre -o "$WORK/dec.glb" >/dev/null
    mesh="$WORK/dec.glb"
  fi
  "$Q" rig "$mesh" --skeleton humanoid --skin --algo "$ALGO" --up-axis y \
      -o "$WORK/rig.glb" --json > "$WORK/rig.json"
  bones=$(python3 -c "import json; print(json.load(open('$WORK/rig.json')).get('boneCount',0))" 2>/dev/null || echo 0)
  echo "   bones=$bones algo=$ALGO"
  if [ "$ALGO" = unirig ]; then
    if grep -q 'fallbackReason' "$WORK/rig.json"; then
      echo "FAIL $id: UniRig fell back ($(grep -o '"fallbackReason":[^,]*' "$WORK/rig.json"))"
      rm -rf "$WORK"; exit 1
    fi
    if [ "${bones:-0}" -le 19 ] 2>/dev/null; then
      echo "FAIL $id: only $bones bones (template?)"; rm -rf "$WORK"; exit 1
    fi
    python3 "$SKILL/swap_left_right_names.py" "$WORK/rig.glb" --check >/dev/null 2>&1 \
      || python3 "$SKILL/swap_left_right_names.py" "$WORK/rig.glb" -o "$WORK/rig.glb"
    python3 "$SKILL/fix_arm_names.py" "$WORK/rig.glb" --check >/dev/null 2>&1 \
      || python3 "$SKILL/fix_arm_names.py" "$WORK/rig.glb" -o "$WORK/rig.glb"
  fi

  "$Q" anim "$src" --retarget "$WORK/rig.glb" -o "$OUT_DIR/${id}_rigged.glb" --json | tail -1
  # refresh textures next to the rigged glb
  shopt -s nullglob 2>/dev/null || setopt NULL_GLOB
  rm -f "$OUT_DIR"/*.png "$OUT_DIR"/*.material
  cp "$IN_ROOT/$id"/*.png "$OUT_DIR/" 2>/dev/null || true
  cp "${WORK}/rig.material" "$OUT_DIR/${id}_rigged.material" 2>/dev/null || \
    cp "$IN_ROOT/$id"/*.material "$OUT_DIR/${id}_rigged.material" 2>/dev/null || true
  echo "== clips:"; "$Q" anim "$OUT_DIR/${id}_rigged.glb" --list
  rm -rf "$WORK"
  echo "OK   $id"
done
