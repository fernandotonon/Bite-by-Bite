#!/usr/bin/env python3
"""Bake the menu turntables of the buildings: assets/turntables/<id>/NNN.png (transparent frames).

    python3 scripts/bake-turntables.py                     # every *_building in the asset manifest
    python3 scripts/bake-turntables.py lab_building        # only these

The menus (title, mission select, briefing) show these frames in TurntableImage.qml instead of loading
the building models: a building is ~90k triangles with three 4096^2 maps (~250 MB of GPU memory and a
long texture decode) just to spin behind a menu. The models stay in assets/runtime as the source; they
are not shipped (app/CMakeLists.txt, scripts/build-wasm.sh skip *_building).

How: app/TurntableRender.qml renders a grid of frames per clayrender capture (the model loads once),
each sheet on black and on white; alpha = 1 - (white - black). All frames are cropped to the union of
their silhouettes so the building stays put and centred, then scaled to --width. 144 frames (2.5 deg
steps): at 72 the cross-fade between neighbours showed a double image instead of a turn.
Needs a GPU session and nothing else rendering (TRELLIS runs get killed).
"""
import argparse
import os
import re
import shutil
import subprocess
import sys
import tempfile

import numpy as np
from PIL import Image

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
# the title screen shows the hospital large; the others only appear in ~150 px tall menu panels
WIDTH = {"hospital_building": 640}
CLAYRENDER = os.environ.get("CLAYRENDER", os.path.expanduser("~/clayground/build/bin/clayrender"))


def render(asset, first, cols, rows, cell, bg, out, args):
    cmd = ["perl", "-e", "alarm 300; exec @ARGV", "--", CLAYRENDER, "app/TurntableRender.qml",
           "--out", out, "--size", f"{cols * cell[0]}x{rows * cell[1]}",
           "--set", f'assetId="{asset}"', "--set", f"frames={args.frames}", "--set", f"first={first}",
           "--set", f"cols={cols}", "--set", f"rows={rows}", "--set", f'background="{bg}"',
           "--set", f"distance={args.distance}", "--set", f"modelHeight={args.model_height}",
           "--wait-for", "flagInfo().ready", "--frames", "30"]
    r = subprocess.run(cmd, cwd=ROOT, capture_output=True, text=True)
    if r.returncode != 0 or not os.path.exists(out):
        sys.exit(f"clayrender failed for {asset} sheet {first} ({bg}): {(r.stdout + r.stderr).strip().splitlines()[-1:]}")


def bake(asset, args):
    cols, rows, cell = 4, 3, (args.cell_w, args.cell_h)
    per = cols * rows
    tmp = tempfile.mkdtemp()
    frames = []
    try:
        for first in range(0, args.frames, per):
            sheets = {}
            for bg in ("black", "white"):
                path = os.path.join(tmp, f"{bg}.png")
                render(asset, first, cols, rows, cell, bg, path, args)
                sheets[bg] = np.asarray(Image.open(path).convert("RGB"), dtype=np.float32) / 255
            for k in range(min(per, args.frames - first)):
                x, y = (k % cols) * cell[0], (k // cols) * cell[1]
                b = sheets["black"][y:y + cell[1], x:x + cell[0]]
                w = sheets["white"][y:y + cell[1], x:x + cell[0]]
                a = np.clip(1 - (w - b).mean(axis=2), 0, 1)
                rgb = np.where(a[..., None] > 1e-3, b / np.maximum(a[..., None], 1e-3), 0)
                frames.append((np.dstack([np.clip(rgb, 0, 1), a]) * 255).round().astype(np.uint8))
    finally:
        shutil.rmtree(tmp)
    # union of all silhouettes -> one crop for every frame (no jitter), with a small margin
    mask = np.zeros(frames[0].shape[:2], bool)
    for f in frames:
        mask |= f[..., 3] > 5
    ys, xs = np.nonzero(mask)
    if len(xs) == 0:
        sys.exit(f"{asset}: nothing rendered")
    if xs.min() == 0 or ys.min() == 0 or xs.max() == cell[0] - 1 or ys.max() == cell[1] - 1:
        return False                          # leaves the frame at some angle: caller pulls the camera back
    m = 4
    x0, y0 = max(0, xs.min() - m), max(0, ys.min() - m)
    x1, y1 = min(cell[0], xs.max() + 1 + m), min(cell[1], ys.max() + 1 + m)
    scale = min(1.0, WIDTH.get(asset, args.width) / (x1 - x0))
    size = (round((x1 - x0) * scale), round((y1 - y0) * scale))
    out_dir = os.path.join(ROOT, "assets", "turntables", asset)
    shutil.rmtree(out_dir, ignore_errors=True)
    os.makedirs(out_dir)
    total = 0
    for i, f in enumerate(frames):
        im = Image.fromarray(f[y0:y1, x0:x1], "RGBA")
        if scale < 1:
            im = im.resize(size, Image.LANCZOS)
        p = os.path.join(out_dir, f"{i:03d}.png")
        if not args.truecolor:   # 256-colour palette + alpha (libimagequant): ~1/3 the size, visually identical
            im = im.quantize(256, method=Image.Quantize.LIBIMAGEQUANT, dither=Image.Dither.FLOYDSTEINBERG)
        im.save(p, optimize=True)
        total += os.path.getsize(p)
    print(f"OK   {asset}: {len(frames)} frames {size[0]}x{size[1]}, {total / 1048576:.1f} MB "
          f"(silhouette {x1 - x0}x{y1 - y0} of a {cell[0]}x{cell[1]} cell, distance {args.distance:.2f})")
    return True


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("ids", nargs="*")
    ap.add_argument("--frames", type=int, default=144, help="frames per full turn (keep in sync with TurntableImage.qml)")
    ap.add_argument("--width", type=int, default=480, help="output frame width in px (see WIDTH for exceptions)")
    ap.add_argument("--distance", type=float, default=1.3, help="camera pull-back over CharacterStage's framing")
    ap.add_argument("--model-height", type=float, default=3.2)
    ap.add_argument("--truecolor", action="store_true", help="keep RGBA frames instead of palette PNGs")
    ap.add_argument("--cell-w", type=int, default=900)
    ap.add_argument("--cell-h", type=int, default=600)
    args = ap.parse_args()
    ids = args.ids or re.findall(r"^\s+(\w+_building):", open(os.path.join(ROOT, "app/config/assets.js")).read(), re.M)
    base, failed = args.distance, []
    for asset in ids:
        args.distance = base
        for _ in range(4):
            if bake(asset, args):
                break
            print(f"--   {asset}: leaves the frame at distance {args.distance:.2f}, pulling back")
            args.distance *= 1.25
        else:
            failed.append(asset)
    if failed:
        sys.exit("FAIL " + ", ".join(failed))


if __name__ == "__main__":
    main()
