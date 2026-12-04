#!/usr/bin/env python3
"""Encode a --steam-capture take into the store-page media in marketing/steam/ (needs FFmpeg with libx264).

    python3 scripts/make-gameplay-media.py /path/to/take           # frame-00000.jpg ... from the capture

The capture's clock advances exactly 1/60 s per frame (app/src/framecapture.cpp), so the frames are
encoded at a constant 60 fps: real game speed, nothing interpolated or sped up. Cuts only remove time
(menus held too long, waiting for a guard to turn); they never reorder or change what happened.
Segments are seconds into the complete take; review a fresh take before reusing them (CAPTURE lines in
the capture's log give the frame of every scripted step: seconds = frame / 60).
"""
import argparse
import hashlib
import json
import shutil
import subprocess
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
# title, mission select, briefing, squad, then the mission: out of the room, the radio, the brain,
# (the wait in the maintenance doorway cut), the bite, the sabotage, the escape and the results
TRAILER = "0.5:3.5,3.6:5.8,6.6:9.6,10.6:12.6,13.0:16.2,18.3:38.0,64.7:93.7"
# a 19 s gameplay-only loop for the GIFs (and a small MP4 of it): the radio throw, then
# bite -> recruit -> sabotage -> escape. The camera follows the zombie, so nearly every pixel changes
# each frame: GIFs stay small only when short, ~10 fps and on a 128-colour palette.
SHORT = "25.5:29.5,74.0:89.0"
FPS = 60


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("frames", type=Path)
    ap.add_argument("--ffmpeg", default=shutil.which("ffmpeg"))
    ap.add_argument("--out", type=Path, default=ROOT / "marketing" / "steam")
    ap.add_argument("--segments", default=TRAILER, help="trailer cut: start:end seconds, comma separated")
    ap.add_argument("--short", default=SHORT, help="GIF cut: start:end seconds, comma separated")
    args = ap.parse_args()
    if not args.ffmpeg:
        ap.error("pass --ffmpeg or install FFmpeg on PATH")
    frames = sorted(args.frames.glob("frame-*.jpg"))
    if not frames:
        ap.error("no frame-*.jpg in " + str(args.frames))
    if any(p.name != f"frame-{i:05d}.jpg" for i, p in enumerate(frames)):
        ap.error("the frame sequence has a gap")
    args.out.mkdir(parents=True, exist_ok=True)

    def run(*options):
        subprocess.run([args.ffmpeg, "-hide_banner", "-loglevel", "error", "-y", *map(str, options)], check=True)

    def ranges(spec):
        return [tuple(map(float, part.split(":"))) for part in spec.split(",") if part]

    def cut(src, spec, dst, extra, post=""):
        r = ranges(spec)
        graph = ";".join(f"[0:v]trim=start={a}:end={b},setpts=PTS-STARTPTS[v{i}]" for i, (a, b) in enumerate(r))
        graph += ";" + "".join(f"[v{i}]" for i in range(len(r))) + f"concat=n={len(r)}:v=1:a=0" + ("," + post if post else "") + "[out]"
        run("-i", src, "-filter_complex", graph, "-map", "[out]", "-an", *extra, dst)

    h264 = ["-c:v", "libx264", "-preset", "slow", "-profile:v", "high", "-pix_fmt", "yuv420p", "-movflags", "+faststart"]
    master = args.out / "bite-by-bite-gameplay-master.mp4"
    run("-framerate", FPS, "-i", args.frames / "frame-%05d.jpg", "-an", *h264, "-crf", "20", master)
    trailer = args.out / "bite-by-bite-gameplay.mp4"            # Steam trailer upload: 1920x1080, 60 fps
    cut(master, args.segments, trailer, h264 + ["-crf", "16"])
    short = args.out / "bite-by-bite-gameplay-short.mp4"
    cut(master, args.short, short, h264 + ["-crf", "18"], post="scale=1280:-2:flags=lanczos,fps=30")
    for name, width, fps, bayer in [("bite-by-bite-gameplay.gif", 800, 10, 4), ("bite-by-bite-gameplay-compact.gif", 480, 8, 5)]:
        graph = (f"fps={fps},scale={width}:-2:flags=lanczos,split[s0][s1];[s0]palettegen=max_colors=128:stats_mode=diff[p];"
                 f"[s1][p]paletteuse=dither=bayer:bayer_scale={bayer}:diff_mode=rectangle")
        run("-i", short, "-filter_complex", graph, "-loop", "0", args.out / name)
    run("-ss", "87.17", "-i", master, "-frames:v", "1", "-q:v", "2", "-update", "1", args.out / "bite-by-bite-gameplay-poster.jpg")

    media = {}
    for f in sorted(args.out.iterdir()):
        if f.suffix not in (".mp4", ".gif", ".jpg"):
            continue
        info = {"bytes": f.stat().st_size, "sha256": hashlib.sha256(f.read_bytes()).hexdigest()}
        probe = subprocess.run(["ffprobe", "-v", "error", "-select_streams", "v:0", "-count_frames", "-show_entries",
                                "stream=width,height,nb_read_frames,r_frame_rate:format=duration", "-of", "json", str(f)],
                               capture_output=True, text=True)
        if probe.returncode == 0:
            j = json.loads(probe.stdout)
            s = j["streams"][0]
            info.update(width=s["width"], height=s["height"])
            if f.suffix != ".jpg":
                info.update(frames=int(s.get("nb_read_frames", 0)), duration_seconds=round(float(j["format"].get("duration", 0)), 3))
        media[f.name] = info
        print(f"{f.name}: {info['bytes'] / 1048576:.2f} MiB")
    manifest = {
        "exported_at_utc": datetime.now(timezone.utc).isoformat(),
        "mission": "hospital_night_shift", "squad": ["standard"], "fps": FPS,
        "raw_frames": len(frames), "raw_duration_seconds": round(len(frames) / FPS, 3),
        "trailer_segments_seconds": ranges(args.segments), "short_segments_seconds": ranges(args.short),
        "media": media,
    }
    (args.out / "capture-manifest.json").write_text(json.dumps(manifest, indent=2) + "\n")


if __name__ == "__main__":
    main()
