// Scripted player for the store-page gameplay capture (--steam-capture): a list of ordinary player
// actions (walk/run/sneak towards a point along the sim's own path, interact, bite, ability, switch
// zombie, wait) executed against the real mission with real guards and cameras. It only produces the
// input a player would and calls the same sim actions the keys do; nothing in the match is forced.
// tests/capture.test.js runs the same plan headless so a change to the mission or the rules that would
// break the take shows up as a failing test instead of a ruined recording.
.pragma library

// hospital_night_shift, squad ["standard"]: out of the patient room, past the ward guard, the radio
// thrown to pull him away, the hidden brain, the electrician bitten and recruited, the laser sabotaged,
// both zombies out through the ambulance bay.
var hospital = [
    { say: "out of the patient room" },
    { go: [7.2, 4.8] }, { act: "interact" },
    { waitUntil: function (sim) { var g = human(sim, "guard_ward"); return !g || g.z > 9 }, timeout: 20 },
    { go: [9.6, 5.2], sneak: true }, { go: [12.6, 6.2], sneak: true },
    { say: "radio" },
    { go: [13.0, 6.2] }, { act: "interact" },
    { face: [10.5, 14.0] }, { act: "interact" },
    { wait: 1.2 },
    { go: [17.0, 7.6], sneak: true },
    { waitUntil: function (sim) { var g = human(sim, "guard_hall"); return !g || g.x > 20.5 || g.state !== "patrol" }, timeout: 15 },
    { go: [17.0, 12.5], run: true }, { go: [18.6, 18.4] },
    { say: "electrician" },
    { go: [14.0, 12.2] },
    // slip into the electrical room behind the hall guard while he walks east
    { waitUntil: function (sim) { var g = human(sim, "guard_hall"); return !g || (g.x > 16 && g.x < 19.5 && Math.sin(g.facing) > 0.7) && camAway(sim, "cam_hall", 3.0) }, timeout: 60 },
    { go: [21.9, 12.6] }, { go: [22.6, 16.6], sneak: true },
    // out of the camera's reach (6 m from the corridor wall) before the bite
    { waitUntil: function (sim) { var h = human(sim, "electrician"); return !h || h.z > 15.2 }, timeout: 30 },
    { bite: "electrician" },
    { wait: 1.0 },
    { act: "select", index: 1 },
    { go: [26.9, 16.0] }, { act: "ability" },
    { wait: 0.8 },
    { say: "exit" },
    { go: [23.6, 15.4] },
    // run for the nurse station once the hall guard has walked west past it, his back to the crossing
    { waitUntil: function (sim) { var g = human(sim, "guard_hall"); return !g || (g.x < 15.8 && Math.sin(g.facing) < -0.7) }, timeout: 40 },
    { go: [17.0, 9.6], run: true }, { go: [17.0, 7.0], run: true }, { go: [21.6, 5.5], run: true }, { go: [24.0, 5.5], run: true },
    { until: "won", timeout: 12 }
]

var plans = { hospital_night_shift: { squad: ["standard"], steps: hospital } }

// will the camera sweep be pointing away from its base direction's west side `ahead` seconds from now?
function camAway(sim, id, ahead) {
    var C = sim.state.cameras, c = null
    for (var i = 0; i < C.length; i++) if (C[i].id === id) c = C[i]
    if (!c) return true
    var s0 = Math.sin((sim.state.time + ahead - 1) * 2 * Math.PI / c.period), s1 = Math.sin((sim.state.time + ahead + 1) * 2 * Math.PI / c.period)
    return s0 > 0.1 && s1 > 0.1
}
function human(sim, id) { var H = sim.state.humans; for (var i = 0; i < H.length; i++) if (H[i].id === id) return H[i]; return null }

// driver(sim, steps, log) -> { update(dt): input for sim.setInput, done, failed }
function driver(sim, steps, log) {
    var i = 0, t = 0, chase = 0
    var d = { done: false, failed: "", step: 0 }
    function next() { i++; t = 0; chase = 0; d.step = i; if (i >= steps.length) d.done = true }
    function toward(x, z, s) {
        var zb = sim.activeZombie()
        var p = sim.findPath(zb.x, zb.z, x, z)[0] || { x: x, z: z }
        var dx = p.x - zb.x, dz = p.z - zb.z, len = Math.hypot(dx, dz) || 1
        return { x: dx / len, z: dz / len, run: !!s.run, sneak: !!s.sneak }
    }
    d.update = function (dt) {
        var idle = { x: 0, z: 0, run: false, sneak: false }
        if (d.done || d.failed) return idle
        var S = sim.state
        if (S.phase === "caught") { d.failed = "caught at step " + i; return idle }
        var s = steps[i]
        if (log && t === 0) log("CAPTURE step " + i + " " + Object.keys(s)[0] + " at " + S.time.toFixed(2))
        t += dt
        if (s.say) { if (log) log("CAPTURE scene: " + s.say); next(); return idle }
        if (s.wait !== undefined) { if (t >= s.wait) next(); return idle }
        if (s.waitUntil) { if (s.waitUntil(sim)) next(); else if (t > (s.timeout || 30)) d.failed = "waitUntil timed out at step " + i; return idle }
        if (s.until) { if (S.phase === s.until) next(); else if (t > (s.timeout || 30)) d.failed = "never reached " + s.until; return idle }
        var zb = sim.activeZombie()
        if (s.go) {
            if (Math.hypot(zb.x - s.go[0], zb.z - s.go[1]) < (s.tol || 0.25)) { next(); return idle }
            if (t > (s.timeout || 40)) { d.failed = "could not reach " + s.go + " at step " + i; return idle }
            return toward(s.go[0], s.go[1], s)
        }
        if (s.face) { zb.facing = Math.atan2(s.face[0] - zb.x, s.face[1] - zb.z); next(); return idle }
        if (s.act) {
            var ok = s.act === "interact" ? sim.interact() : s.act === "ability" ? sim.ability()
                   : s.act === "select" ? sim.selectZombie(s.index) : s.act === "bite" ? sim.bite() : false
            if (!ok) d.failed = s.act + " did nothing at step " + i + " (prompt " + JSON.stringify(sim.prompt()) + ")"
            next(); return idle
        }
        if (s.bite) {
            var h = human(sim, s.bite)
            if (!h || h.bitten) { next(); return idle }
            if (zb.bite) return idle                       // the bite is playing out
            if (t > (s.timeout || 40)) { d.failed = "could not bite " + s.bite; return idle }
            var pr = sim.prompt()
            if (pr && pr.kind === "bite" && pr.target === s.bite) { sim.bite(); return idle }
            return toward(h.x, h.z, { sneak: true })
        }
        d.failed = "unknown step " + i
        return idle
    }
    return d
}
