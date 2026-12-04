// The store-page take (--steam-capture, app/SteamCapture.qml) is Mission 1 played by the scripted player
// in app/scripts/CapturePlan.js against the real guards and camera. This runs the same plan headless, with
// the capture's own clock (1/60 s steps), so a mission or rule change that would get the scripted zombie
// caught - and ruin the recording - fails here first.
import assert from "node:assert/strict"
import { join, dirname } from "node:path"
import { fileURLToPath } from "node:url"
import { loadQmlJs } from "./qmljs-load.mjs"
import { Ch, Mi, Tu, DT, test, summary, createSim } from "./helpers.mjs"
const Plan = loadQmlJs(join(dirname(fileURLToPath(import.meta.url)), "..", "app", "scripts", "CapturePlan.js"))

for (const [missionId, plan] of Object.entries(Plan.plans)) {
    test(`capture plan ${missionId}: wins unseen with real vision, whatever the guards' search rolls`, () => {
        for (const seed of [1, 7, 42]) {
            let s = seed
            const rng = () => { s = (s * 16807) % 2147483647; return s / 2147483647 }
            const sim = createSim({ mission: Mi.get(missionId), characters: Ch.byId, tuning: Tu, squad: plan.squad, rng })
            const d = Plan.driver(sim, plan.steps, null)
            for (let f = 0; f < 60 * 180 && !d.done && !d.failed; f++) { sim.setInput(d.update(DT)); sim.step(DT); sim.takeEvents() }
            assert.equal(d.failed, "", `seed ${seed}: ${d.failed}`)
            assert.ok(d.done, `seed ${seed}: plan finished`)
            assert.equal(sim.state.phase, "won")
            const r = sim.results()
            assert.equal(r.restarts, 0)
            assert.ok(r.optional.find(o => o.id === "stealth").done, "never fully detected")
            assert.ok(r.time < 100, "a short take: " + r.time)
        }
    })
}
summary("capture plan")
