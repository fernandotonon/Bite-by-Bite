#!/usr/bin/env bash
# UniRig + Kimodo for every character: new mesh → UniRig → Idle/Walk/Run/Bite → assets/rigged.
#   scripts/unirig-kimodo-all.sh              # all characters with an exported GLB + anim-backup (or all humans/zombies)
#   scripts/unirig-kimodo-all.sh nurse guard  # specific ids
#
# One character at a time (UniRig RAM). Rejects template fallback. Clips are in-place Kimodo.
set -euo pipefail
cd "$(dirname "$0")/.."
export QTMESH_NO_TELEMETRY=1
export QTMESH_ONNX_PREFER_GPU=0
Q="${QTMESH:-/opt/homebrew/bin/qtmesh}"
SKILL="$HOME/.claude/skills/qtmesh-character-pipeline/scripts"
IN_ROOT="${IN_ROOT:-assets/exported}"
OUT_ROOT="${OUT_ROOT:-assets/rigged}"
TRIM="${TRIM:-0.005}"
LOG_DIR=assets/qtmesh-projects/logs
mkdir -p "$LOG_DIR"

if [ $# -gt 0 ]; then
  ids=("$@")
else
  ids=()
  for d in "$OUT_ROOT"/*/; do
    id=$(basename "$d")
    [ -s "$IN_ROOT/$id/$id.glb" ] && ids+=("$id")
  done
fi

human_clips() {
  # name|seconds|prompt|seed
  cat <<'EOF'
Idle|3|a person standing idle, relaxed, breathing, shifting weight slightly|42
Walk|2|a person walking forward at a steady, natural, upright pace|12
Run|1.6|a person running forward at a jog|22
Bite|1.2|a person lunging forward and biting with the mouth, arms reaching|32
EOF
}
zombie_clips() {
  cat <<'EOF'
Idle|3.5|a zombie standing idle, swaying, head drooping, breathing heavily|42
Walk|2.2|a zombie walking forward with a shambling, uneven upright gait|12
Run|1.6|a zombie running forward clumsily but urgently|22
Bite|1.3|a zombie lunging forward to bite, arms reaching toward the prey|32
EOF
}

json_field() {
  python3 -c "import json,sys; d=json.load(open(sys.argv[1])); print(d.get(sys.argv[2],''))" "$1" "$2" 2>/dev/null || true
}

process_one() {
  local id="$1"
  local glb="$IN_ROOT/$id/$id.glb"
  local out_dir="$OUT_ROOT/$id"
  local log="$LOG_DIR/unirig_kimodo_$id.log"
  local work; work=$(mktemp -d)
  echo "== $id $(date '+%H:%M:%S')" | tee -a "$log"

  python3 scripts/trim-base.py "$glb" "$work/trim.glb" --trim "$TRIM" | tee -a "$log" | tail -1
  QTMESH_ONNX_PREFER_GPU=0 "$Q" rig "$work/trim.glb" --skeleton humanoid --skin --algo unirig --up-axis y \
      -o "$work/rig.glb" --json >"$work/rig.json" 2>>"$log"
  local fb bones
  fb=$(json_field "$work/rig.json" fallbackReason)
  bones=$(json_field "$work/rig.json" boneCount)
  echo "   UniRig bones=$bones fallback='${fb:-none}'" | tee -a "$log"
  if [ -n "$fb" ] || [ "${bones:-0}" -le 19 ]; then
    echo "FAIL $id: not a real UniRig (bones=$bones fallback=$fb)" | tee -a "$log"
    rm -rf "$work"; return 1
  fi

  # Side / arm name repairs when needed (idempotent)
  python3 "$SKILL/swap_left_right_names.py" "$work/rig.glb" --check >>"$log" 2>&1 \
    || python3 "$SKILL/swap_left_right_names.py" "$work/rig.glb" -o "$work/rig.glb" >>"$log" 2>&1
  python3 "$SKILL/fix_arm_names.py" "$work/rig.glb" --check >>"$log" 2>&1 \
    || python3 "$SKILL/fix_arm_names.py" "$work/rig.glb" -o "$work/rig.glb" >>"$log" 2>&1

  local clip_fn=human_clips
  [[ "$id" == zombie_* ]] && clip_fn=zombie_clips

  local files=() first=""
  while IFS='|' read -r name dur prompt seed; do
    [ -z "$name" ] && continue
    local clip_glb="$work/3_$name.glb"
    echo "   Kimodo $name ${dur}s" | tee -a "$log"
    "$Q" anim "$work/rig.glb" --generate "$prompt" --backend kimodo --duration "$dur" \
        --no-root-motion --name "$name" --seed "$seed" -o "$clip_glb" --json >>"$log" 2>&1
    # Reject template mapping
    if grep -E "^\($name: 19 bones mapped, 0 fingers" "$log" >/dev/null 2>&1; then
      echo "FAIL $id: Kimodo saw template rig on $name" | tee -a "$log"
      rm -rf "$work"; return 1
    fi
    # Prefer the Kimodo-named clip if source already had Idle etc. (Name_2)
    if "$Q" anim "$clip_glb" --list 2>/dev/null | grep -q "${name}_2"; then
      # strip to Name_2 then rename — handled after merge via rename of lowercase merge issues
      :
    fi
    files+=("$clip_glb")
    [ -z "$first" ] && first="$clip_glb"
  done < <("$clip_fn")

  mkdir -p "$out_dir"
  local final="$out_dir/${id}_rigged.glb"
  if [ ${#files[@]} -eq 1 ]; then
    cp "$first" "$final"
  else
    "$Q" anim "${files[0]}" --merge "${files[@]:1}" -o "$final" >>"$log" 2>&1
  fi

  # Merge may lowercase names; ensure Idle/Walk/Run/Bite
  python3 - "$final" <<'PY'
import json, struct, sys
path = sys.argv[1]
data = open(path, 'rb').read()
jlen = struct.unpack('<I', data[12:16])[0]
doc = json.loads(data[20:20 + jlen])
rest = data[20 + jlen:]
want = {'idle': 'Idle', 'walk': 'Walk', 'run': 'Run', 'bite': 'Bite',
        'Idle_2': 'Idle', 'Walk_2': 'Walk', 'Run_2': 'Run', 'Bite_2': 'Bite'}
kept = {}
for a in doc.get('animations', []):
    n = a.get('name', '')
    key = want.get(n, n if n in ('Idle', 'Walk', 'Run', 'Bite') else None)
    if key is None:
        continue
    # Prefer *_2 / exact Capitalized over old library clips
    score = 2 if n.endswith('_2') or n in ('Idle', 'Walk', 'Run', 'Bite') else 1
    if n.islower():
        score = 2  # merged kimodo often lowercased
    prev = kept.get(key)
    if prev is None or score >= prev[0]:
        a['name'] = key
        kept[key] = (score, a)
doc['animations'] = [kept[k][1] for k in ('Idle', 'Walk', 'Run', 'Bite') if k in kept]
j = json.dumps(doc, separators=(',', ':')).encode()
j += b' ' * ((4 - len(j) % 4) % 4)
body = struct.pack('<I4s', len(j), b'JSON') + j + rest
open(path, 'wb').write(struct.pack('<4sII', b'glTF', 2, 12 + len(body)) + body)
print('clips:', [a['name'] for a in doc['animations']])
PY

  # Refresh textures next to rigged glb
  shopt -s nullglob 2>/dev/null || setopt NULL_GLOB 2>/dev/null || true
  rm -f "$out_dir"/*.png "$out_dir"/*.material 2>/dev/null || true
  cp "$IN_ROOT/$id"/*.png "$out_dir/" 2>/dev/null || true
  cp "$IN_ROOT/$id"/*.material "$out_dir/${id}_rigged.material" 2>/dev/null || true

  echo "== clips:"; "$Q" anim "$final" --list | tee -a "$log"
  for c in Idle Walk Run Bite; do
    echo -n "   facing $c: "
    "$Q" anim "$final" --facing --animation "$c" 2>&1 | grep -E 'faces|forward' | head -1 | tee -a "$log"
  done
  rm -rf "$work"
  echo "OK   $id" | tee -a "$log"
}

fail=0
for id in "${ids[@]}"; do
  if ! process_one "$id"; then
    fail=$((fail + 1))
  fi
done
echo "DONE unirig-kimodo: $((${#ids[@]} - fail))/${#ids[@]} ok, $fail failed"
exit "$fail"
