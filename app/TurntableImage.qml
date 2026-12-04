// A building turning in a menu, played from baked frames (assets/turntables/<id>/NNN.png, made by
// scripts/bake-turntables.py) instead of loading the ~90k-triangle model with three 4096^2 maps.
// Played like Ironfang's loading-screen turntable: hard frame steps, no blending, at a frame rate that
// reads as motion - 144 frames (2.5 deg) over a 6 s turn = 24 new frames a second. (A slow 30 s turn
// cross-fading 5 frames a second looked like a morph, not a turn.) To never wait on a PNG decode, a
// ring of `slots` Images holds the current frame and the next ones, each loading asynchronously ahead.
import QtQuick

Item {
    id: tt
    property string assetId: ""
    property int frames: 144                // must match the bake (scripts/bake-turntables.py --frames)
    property int period: 6000               // ms per full turn: 144 frames / 6 s = 24 fps
    property bool spinning: true
    property int slots: 12                  // frames held: current + 11 loading ahead (~0.45 s of lead)
    property real pos: 0                    // 0 .. frames
    NumberAnimation on pos { from: 0; to: tt.frames; duration: tt.period; loops: Animation.Infinite; running: tt.spinning && tt.visible && tt.assetId !== "" }

    readonly property int i0: Math.floor(pos) % frames
    function frameUrl(i) {
        if (!assetId) return ""
        var f = "assets/turntables/" + assetId + "/" + ("00" + i).slice(-3) + ".png"
        // desktop: compiled into the binary (qrc); WebAssembly: preloaded into /game/assets/...
        return Qt.platform.os === "wasm" ? "file:///game/" + f : Qt.resolvedUrl("../" + f)
    }
    Repeater {
        model: tt.slots
        delegate: Image {
            required property int index
            // slot k always holds the frame in [i0, i0 + slots) that is congruent to k: when i0 moves on,
            // only the slot of the frame just left gets a new source, `slots - 1` steps before it is needed
            readonly property int ahead: ((index - tt.i0 % tt.slots) % tt.slots + tt.slots) % tt.slots
            readonly property int frame: (tt.i0 + ahead) % tt.frames
            anchors.fill: parent
            source: tt.frameUrl(frame)
            asynchronous: true
            fillMode: Image.PreserveAspectFit; smooth: true; mipmap: true
            visible: ahead === 0 && status === Image.Ready
        }
    }
}
