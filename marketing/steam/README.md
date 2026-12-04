# Bite by Bite store-page gameplay media

Captured from the desktop game on 2026-12-04. The take runs the title screen, mission select, briefing
and squad screen, then plays Mission 1 (*Night Shift at St. Rotter Hospital*) with the Standard Zombie:

1. Out of the patient room while the ward guard walks away.
2. Throws the radio to pull him off the corridor, then collects the hidden brain.
3. Slips into the electrical room behind the hall guard and out of the camera's sweep.
4. Bites the electrician, who joins the squad.
5. Sabotages the laser barrier and camera with the new Electrician Zombie.
6. Runs both zombies out through the ambulance bay: S rating, 1:15, no detection, no restarts.

These are rendered frames of the real game. The scripted player (`app/scripts/CapturePlan.js`) only gives
the inputs a player would (move, run, sneak, interact, bite, ability, switch) against the real guards,
cameras and rules. Nothing in the match is forced, sped up or interpolated.

| File | Format | Size | Use |
|---|---|---|---|
| [bite-by-bite-gameplay.mp4](bite-by-bite-gameplay.mp4) | 1920×1080, H.264, 60 fps, 62.1 s | 49.2 MiB | **Steam trailer upload**: menus, then the mission with the waits cut |
| [bite-by-bite-gameplay-short.mp4](bite-by-bite-gameplay-short.mp4) | 1280×720, H.264, 30 fps, 19 s | 5.2 MiB | Short clip for social posts; same cut as the GIFs |
| [bite-by-bite-gameplay.gif](bite-by-bite-gameplay.gif) | 800×450, 10 fps, looping, 19 s | 8.6 MiB | Store description GIF: radio throw, bite, sabotage, escape |
| [bite-by-bite-gameplay-compact.gif](bite-by-bite-gameplay-compact.gif) | 480×270, 8 fps, looping, 19 s | 3.1 MiB | Smaller transfer; text is small |
| [bite-by-bite-gameplay-master.mp4](bite-by-bite-gameplay-master.mp4) | 1920×1080, H.264, 60 fps, 93.8 s | 37.9 MiB | Complete uncut take, for further editing |
| [bite-by-bite-gameplay-poster.jpg](bite-by-bite-gameplay-poster.jpg) | 1920×1080 | 0.2 MiB | Still: the squad slipping past the disabled laser to the ambulance |

None of the files has audio. Nothing has been uploaded to Steam. Cuts only remove time: menus held too
long, and the zombie waiting in the maintenance doorway for the hall guard and the camera to look away.
Gameplay speed is never changed. [capture-manifest.json](capture-manifest.json) records the cut points,
frame counts and checksums.

## Reproduce

Build the desktop target. Then run the capture from an empty directory outside the source tree; it
writes about 5,600 JPEG frames (~1.3 GB) and quits by itself (about 4 minutes on the development Mac):

```sh
mkdir -p /tmp/bite-capture && cd /tmp/bite-capture
QT_SCALE_FACTOR=0.75 /Users/fernandotonon/Bite-by-Bite/build-desktop/bin/bite_by_bite.app/Contents/MacOS/bite_by_bite --steam-capture --lang=en | tee capture.log
```

* `QT_SCALE_FACTOR=0.75` turns the 1280×720 window into 1920×1080 pixels on the Mac's 2× display. On a
  1× display use `1.5`. Frames of any other size are scaled to 1920×1080.
* `--steam-capture` uses its own progress store (`BiteByBiteCapture`), reset at start, with tutorial
  toasts off and sound muted. It never touches the player's save.
* The clock is offline (`app/src/framecapture.cpp`): every frame advances the game, rig animations and
  turntables by exactly 1/60 s, however long the grab takes. The result is an even 60 fps take.

Then encode it (needs FFmpeg with libx264):

```sh
cd /Users/fernandotonon/Bite-by-Bite
python3 scripts/make-gameplay-media.py /tmp/bite-capture
```

The cut points are seconds into the complete take (frame ÷ 60). The `CAPTURE step` lines in
`capture.log` give the frame of every scripted step. Check them after changing the plan or the mission;
the take is deterministic, so an unchanged build reproduces the same frames. `tests/capture.test.js`
runs the plan headless in CI and fails if a change would get the scripted zombie caught.
