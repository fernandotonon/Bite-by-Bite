// Store-page gameplay capture, loaded by Main.qml with --steam-capture (see marketing/steam/README.md):
//   title -> mission select -> briefing -> squad -> Mission 1 played by scripts/CapturePlan.js -> results.
// FrameCapture owns the clock: every frame advances the whole game by exactly 1/60 s and is written as
// frame-NNNNN.jpg into the working directory, so the take is evenly timed however slow the grab is.
// The progress store is a separate one (SaveSystem: BiteByBiteCapture) and is reset first.
import QtQuick
import bite_by_bite
import "scripts/CapturePlan.js" as Plan

Item {
    id: root
    BiteGame { id: game; anchors.fill: parent; focus: true; externalClock: true }
    readonly property string missionId: "hospital_night_shift"
    readonly property var plan: Plan.plans[missionId]
    property real wonAt: -1
    property var marks: ({})
    function key(k) { game.input.keyPressed({ key: k, isAutoRepeat: false, accepted: false }); game.input.keyReleased({ key: k, isAutoRepeat: false, accepted: false }) }
    function once(name, cond, fn) { if (!marks[name] && cond) { marks[name] = true; console.log("CAPTURE", name, "frame", capture.frame); fn() } }

    FrameCapture {
        id: capture
        onAdvanced: function (frame, t) {
            // FrameAnimation measures wall time, so the game steps here: exactly one 1/60 s tick per frame
            if (game.screen === "playing") game.tick(1 / 60)
            once("missions", t >= 3.5, function () { root.key(Qt.Key_Return) })
            once("briefing", t >= 6.5, function () { root.key(Qt.Key_Return) })
            once("squad", t >= 10.5, function () { root.key(Qt.Key_Return) })
            once("pick", t >= 11.5, function () { root.key(Qt.Key_Return) })
            once("start", t >= 13.0, function () {
                game.debugStart(root.missionId, root.plan.squad)
                game.autopilot = Plan.driver(game.sim, root.plan.steps, function (m) { console.log(m, "frame", capture.frame) })
                capture.hold(6000)
            })
            if (game.autopilot && game.autopilot.failed) { console.error("CAPTURE FAILED:", game.autopilot.failed); Qt.exit(1) }
            if (game.screen === "results" && root.wonAt < 0) { root.wonAt = t; console.log("CAPTURE won at", t.toFixed(2), JSON.stringify(game.lastResults)) }
            if (root.wonAt >= 0 && t > root.wonAt + 5) capture.stop()
        }
        onFinished: function (n) { console.log("CAPTURE DONE", n, "frames"); Qt.quit() }
        onFailed: function (reason) { console.error("CAPTURE FAILED:", reason); Qt.exit(1) }
    }
    Component.onCompleted: {
        game.save.clearAll()
        game.save.writeSettings({ showTutorial: false, muted: true })
        var max = 0, a = Qt.application.arguments
        for (var i = 0; i < a.length; i++) if (String(a[i]).indexOf("--capture-frames=") === 0) max = parseInt(String(a[i]).substring(17))
        // let the window, fonts and the title turntable settle, then start the clock
        Qt.callLater(function () { capture.start(root, ".", 60, max || 60 * 150, Qt.size(1920, 1080)); capture.hold(2500) })
    }
}
