// Dev sandbox: bakes one Horde Deck card portrait (assets/ui/portrait_<charId>.png) - a character's
// model in its Idle pose, three-quarter view, head to knees. clayrender captures opaque pixels, so the
// script renders it on black and on white and recovers exact alpha from the difference.
//   scripts/render-portraits.sh                      # all characters
//   clayrender app/PortraitRender.qml --out p.png --size 270x300 --set 'charId="brute"' --frames 90
import QtQuick
import QtQuick3D
import "config/characters.js" as Characters
import "config/assets.js" as Assets

Item {
    id: root
    anchors.fill: parent
    property string charId: "standard"
    property color background: "black"     // rendered on black and on white; render-portraits.sh derives alpha
    readonly property var ch: Characters.get(charId)
    readonly property string assetId: ch ? ch.asset : ""
    readonly property real h: assetId ? Assets.get(assetId).height : 1.75
    function flagInfo() { return { charId: charId, assetId: assetId, ready: prop.modelReady } }
    View3D {
        anchors.fill: parent
        environment: SceneEnvironment { backgroundMode: SceneEnvironment.Color; clearColor: root.background; antialiasingMode: SceneEnvironment.SSAA; antialiasingQuality: SceneEnvironment.VeryHigh }
        // aim at the chest, frame ~70% of the body (head to knees) whatever the character's height
        PerspectiveCamera {
            fieldOfView: 24
            readonly property real aimY: root.h * 100 * 0.62
            readonly property real dist: root.h * 100 * 0.42 / Math.tan(12 * Math.PI / 180)
            position: Qt.vector3d(0, aimY + dist * Math.sin(8 * Math.PI / 180), dist * Math.cos(8 * Math.PI / 180))
            eulerRotation.x: -8
        }
        DirectionalLight { eulerRotation: Qt.vector3d(-35, -35, 0); brightness: 1.25 }
        DirectionalLight { eulerRotation: Qt.vector3d(-15, 150, 0); brightness: 0.55; color: "#b8c8ff" }   // rim
        DirectionalLight { eulerRotation: Qt.vector3d(-5, 20, 0); brightness: 0.35 }                       // fill
        PropVisual { id: prop; assetId: root.assetId; clip: "Idle"; eulerRotation.y: -28; height: root.h }
    }
}
