// Dev sandbox: one sheet of menu-turntable frames for scripts/bake-turntables.py. The asset is loaded
// once in a shared scene; a grid of View3Ds each looks at it through its own camera + light rig turned
// by -yaw, which renders exactly what CharacterStage shows with the model turned by +yaw.
// clayrender captures opaque pixels and cannot grab a hidden window, so the script renders each sheet
// on black and on white and recovers alpha from the difference.
//   clayrender app/TurntableRender.qml --out sheet.png --size 2560x1200 --set 'assetId="lab_building"' \
//       --set 'first=12' --set 'cols=4' --set 'rows=3' --wait-for 'flagInfo().ready' --frames 30
import QtQuick
import QtQuick3D

Item {
    id: root
    anchors.fill: parent
    property string assetId: "hospital_building"
    property real modelHeight: 3.2
    property real distance: 1.75         // camera pull-back over CharacterStage's framing (buildings are wide)
    property int frames: 72               // frames in a full turn
    property int first: 0                 // first frame index on this sheet
    property int cols: 4
    property int rows: 3
    property color background: "black"
    function flagInfo() { return { assetId: assetId, ready: prop.modelReady } }

    Rectangle { anchors.fill: parent; color: root.background }
    Node {
        id: shared
        PropVisual { id: prop; assetId: root.assetId; height: root.modelHeight }
    }
    Grid {
        columns: root.cols
        Repeater {
            model: root.cols * root.rows
            delegate: View3D {
                required property int index
                width: root.width / root.cols; height: root.height / root.rows
                importScene: shared
                camera: cam
                environment: SceneEnvironment { clearColor: root.background; backgroundMode: SceneEnvironment.Color; antialiasingMode: SceneEnvironment.SSAA; antialiasingQuality: SceneEnvironment.VeryHigh }
                Node {
                    eulerRotation.y: -(root.first + index) * 360 / root.frames
                    // CharacterStage's camera and lights
                    PerspectiveCamera { id: cam; position: Qt.vector3d(0, root.modelHeight * 55 * root.distance, root.modelHeight * 280 * root.distance); eulerRotation.x: -6; fieldOfView: 30 }
                    DirectionalLight { eulerRotation: Qt.vector3d(-45, -30, 0); brightness: 1.1; castsShadow: true; shadowMapQuality: Light.ShadowMapQualityHigh }
                    DirectionalLight { eulerRotation: Qt.vector3d(-20, 150, 0); brightness: 0.45; color: "#b8c8ff" }
                }
            }
        }
    }
}
