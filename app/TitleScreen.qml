// Main menu with the hospital turning (baked turntable frames) behind the logo.
import QtQuick
import QtQuick3D
import Clayground.Canvas3D

Item {
    id: screen
    property var game: null
    signal play()
    signal deck()
    signal quit()
    // 0 Play, 1 Horde Deck, 2 cones, 3 sound, 4 language, 5 quit — Play/Deck indices stay for autotest.
    property int index: 0
    readonly property int count: 6

    function navigate(action) {
        if (lang.stealingNav) {
            if (lang.navigate(action)) {
                if (action === "menuUp" || action === "menuDown") game.audio.play("ui_move")
                return true
            }
        }
        if (action === "menuUp" || action === "menuDown") {
            var dir = action === "menuUp" ? -1 : 1
            index = (index + dir + count) % count
            game.audio.play("ui_move")
            return true
        }
        if (action === "accept" || action === "menuLeft" || action === "menuRight") {
            if (index === 4) {
                if (lang.navigate(action)) {
                    game.audio.play("ui_select")
                    return true
                }
            } else if (action === "accept") {
                acceptIndex(index)
                return true
            }
        }
        return false
    }
    function acceptIndex(i) {
        game.audio.play("ui_select")
        if (i === 0) screen.play()
        else if (i === 1) screen.deck()
        else if (i === 2) game.save.writeSettings({ showCones: !game.save.settings.showCones })
        else if (i === 3) game.save.writeSettings({ muted: !game.save.settings.muted })
        else if (i === 5) screen.quit()
    }

    Rectangle { anchors.fill: parent; color: Theme.bg }

    // the hospital turning behind the menu: baked frames, not the model (see TurntableImage.qml)
    TurntableImage {
        anchors.right: parent.right; anchors.rightMargin: parent.width * 0.03
        anchors.verticalCenter: parent.verticalCenter; anchors.verticalCenterOffset: -parent.height * 0.05
        width: parent.width * 0.58; height: parent.height * 0.62
        assetId: "hospital_building"
    }

    // Accent zombies beside the turntable (static poses in a light View3D overlay).
    View3D {
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        width: parent.width * 0.35
        height: parent.height * 0.45
        environment: SceneEnvironment { clearColor: "transparent"; backgroundMode: SceneEnvironment.Transparent; antialiasingMode: game && game.reducedFx ? SceneEnvironment.NoAA : SceneEnvironment.MSAA }
        PerspectiveCamera { position: Qt.vector3d(0, 280, 700); eulerRotation.x: -18; fieldOfView: 30 }
        DirectionalLight { eulerRotation: Qt.vector3d(-45, -30, 0); brightness: 1.0; castsShadow: false }
        Node { x: -80; z: 40; eulerRotation.y: 25; PropVisual { assetId: "zombie_standard"; height: 1.9 } }
        Node { x: 90; z: -20; eulerRotation.y: -15; PropVisual { assetId: "zombie_brute"; height: 2.1 } }
    }

    Rectangle { anchors.fill: parent; gradient: Gradient { orientation: Gradient.Horizontal; GradientStop { position: 0; color: Qt.rgba(0.08, 0.1, 0.13, 0.92) } GradientStop { position: 0.55; color: Qt.rgba(0.08, 0.1, 0.13, 0.0) } } }

    Column {
        x: 70; y: parent.height * 0.14; spacing: 8
        Text { text: "BITE"; color: Theme.accent; font.pixelSize: 84; font.bold: true; font.family: Theme.font; lineHeight: 0.85 }
        Text { text: "by BITE"; color: Theme.text; font.pixelSize: 48; font.bold: true; font.family: Theme.font; lineHeight: 0.9 }
        Text { text: Lang.tr("Capture humans. Build the perfect horde."); color: Theme.muted; font.pixelSize: 18; font.family: Theme.font }
        Item { width: 1; height: 26 }
        Column {
            id: menu
            width: 520
            spacing: 6
            readonly property var options: {
                var _rev = Lang.rev
                var cones = game && game.save.settings.showCones
                var muted = game && game.save.settings.muted
                return [
                    { label: Lang.tr("Play"), hint: Lang.tr("Mission select") },
                    { label: Lang.tr("Horde Deck"), hint: game ? Lang.fmt("%d zombies", [game.save.progress.unlocked.length]) : "" },
                    { label: Lang.fmt("Show detection cones: %s", [Lang.tr(cones ? "on" : "off")]) },
                    { label: Lang.fmt("Sound: %s", [Lang.tr(muted ? "muted" : "on")]) }
                ]
            }
            Repeater {
                model: menu.options.length
                delegate: Rectangle {
                    required property int index
                    readonly property var opt: menu.options[index]
                    readonly property bool current: index === screen.index
                    width: menu.width; height: 46; radius: 8
                    color: current ? Qt.rgba(Theme.accent.r, Theme.accent.g, Theme.accent.b, 0.22) : "transparent"
                    border.color: current ? Theme.accent : "transparent"; border.width: 2
                    Row {
                        anchors.verticalCenter: parent.verticalCenter; x: 14; spacing: 12
                        Text { text: current ? "▶" : ""; color: Theme.accent; font.pixelSize: 16; width: 16; anchors.verticalCenter: parent.verticalCenter }
                        Text { text: opt.label; color: Theme.text; font.pixelSize: 20; font.family: Theme.font; font.bold: current; anchors.verticalCenter: parent.verticalCenter }
                        Text { text: opt.hint || ""; color: Theme.muted; font.pixelSize: 15; font.family: Theme.font; anchors.verticalCenter: parent.verticalCenter }
                    }
                    MouseArea {
                        anchors.fill: parent; hoverEnabled: true
                        onEntered: { if (!lang.open) screen.index = index }
                        onClicked: { screen.index = index; screen.acceptIndex(index) }
                    }
                }
            }
            LanguageDropdown {
                id: lang
                width: menu.width
                overlay: screen
                current: screen.index === 4
                onActivated: screen.index = 4
                onMoved: game.audio.play("ui_move")
                onPicked: function (code) { game.audio.play("ui_select"); game.pickLanguage(code) }
            }
            Rectangle {
                width: menu.width; height: 46; radius: 8
                readonly property bool current: screen.index === 5
                color: current ? Qt.rgba(Theme.accent.r, Theme.accent.g, Theme.accent.b, 0.22) : "transparent"
                border.color: current ? Theme.accent : "transparent"; border.width: 2
                Row {
                    anchors.verticalCenter: parent.verticalCenter; x: 14; spacing: 12
                    Text { text: parent.parent.current ? "▶" : ""; color: Theme.accent; font.pixelSize: 16; width: 16; anchors.verticalCenter: parent.verticalCenter }
                    Text { text: Lang.tr("Quit"); color: Theme.text; font.pixelSize: 20; font.family: Theme.font; font.bold: parent.parent.current; anchors.verticalCenter: parent.verticalCenter }
                }
                MouseArea {
                    anchors.fill: parent; hoverEnabled: true
                    onEntered: { if (!lang.open) screen.index = 5 }
                    onClicked: { screen.index = 5; screen.acceptIndex(5) }
                }
            }
        }
    }
    Text { x: 70; anchors.bottom: parent.bottom; anchors.bottomMargin: 18; text: Lang.tr("Built with Clayground · Assets made with QtMeshEditor · v0.1 vertical slice"); color: Theme.muted; font.pixelSize: 12; font.family: Theme.font }
    Text { anchors.right: parent.right; anchors.rightMargin: 24; anchors.bottom: parent.bottom; anchors.bottomMargin: 18; text: Lang.tr("↑↓ navigate · Enter select · Esc back"); color: Theme.muted; font.pixelSize: 12; font.family: Theme.font }
}
