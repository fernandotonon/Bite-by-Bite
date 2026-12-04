// Mission briefing: the mission's building on a turntable, objective, known hazards, squad limit, suggested abilities, capture target and challenges.
import QtQuick
import "config/characters.js" as Characters

Item {
    id: screen
    property var game: null
    property var mission: null
    signal proceed()
    signal back()
    function navigate(action) { if (action === "back") { back(); return true } return menu.navigate(action) }
    readonly property var target: mission && mission.briefing.capture ? Characters.get(mission.briefing.capture) : null

    Rectangle { anchors.fill: parent; color: Theme.bg }
    Text { x: 40; y: 26; text: Lang.tr("MISSION BRIEFING"); color: Theme.accent; font.pixelSize: 36; font.bold: true; font.family: Theme.font }
    Text { x: 40; y: 72; text: mission ? Lang.tr(mission.title) : ""; color: Theme.text; font.pixelSize: 20; font.family: Theme.font }
    Row {
        x: 40; y: 112; spacing: 20
        Panel {
            width: (screen.width - 100) / 2; height: screen.height - 210
            Column {
                x: 22; y: 22; width: parent.width - 44; spacing: 12
                Text { text: Lang.tr("MAIN OBJECTIVE"); color: Theme.accent; font.pixelSize: 12; font.bold: true; font.family: Theme.font }
                Text { text: mission ? Lang.tr(mission.briefing.objective) : ""; color: Theme.text; font.pixelSize: 22; font.bold: true; font.family: Theme.font; width: parent.width; wrapMode: Text.WordWrap }
                Text { text: mission ? Lang.tr(mission.story) : ""; color: Theme.muted; font.pixelSize: 14; font.family: Theme.font; width: parent.width; wrapMode: Text.WordWrap }
                Text { text: Lang.tr("KNOWN HAZARDS"); color: Theme.danger; font.pixelSize: 12; font.bold: true; font.family: Theme.font }
                Repeater { model: mission ? mission.briefing.hazards : []; delegate: Text { required property var modelData; text: "⚠ " + Lang.tr(modelData); color: Theme.text; font.pixelSize: 15; font.family: Theme.font } }
                Text { text: Lang.tr("SQUAD"); color: Theme.info; font.pixelSize: 12; font.bold: true; font.family: Theme.font }
                Text { text: mission ? Lang.fmt("Up to %d zombies. Infected specialists join the squad on the spot.", [mission.briefing.squadLimit]) : ""; color: Theme.text; font.pixelSize: 15; font.family: Theme.font; width: parent.width; wrapMode: Text.WordWrap }
            }
        }
        Panel {
            width: (screen.width - 100) / 2; height: screen.height - 210
            // the mission's building turning (baked frames, like the mission select)
            TurntableImage {
                id: building
                x: 16; y: 12; width: parent.width - 32; height: visible ? Math.min(150, parent.height * 0.3) : 0
                visible: !!(screen.mission && screen.mission.location)
                assetId: screen.mission && screen.mission.location ? screen.mission.location : ""
            }
            Column {
                x: 22; y: building.visible ? building.y + building.height + 8 : 22; width: parent.width - 44; spacing: 12
                Text { text: Lang.tr("SUGGESTED ABILITIES (guidance, not required)"); color: Theme.accent2; font.pixelSize: 12; font.bold: true; font.family: Theme.font }
                Repeater { model: mission ? mission.briefing.suggested : []; delegate: Text { required property var modelData; text: "• " + Lang.tr(modelData); color: Theme.text; font.pixelSize: 15; font.family: Theme.font } }
                Text { text: Lang.tr("CAPTURE TARGET (optional)"); color: Theme.accent; font.pixelSize: 12; font.bold: true; font.family: Theme.font }
                Text { text: screen.target ? Lang.tr(screen.target.name) + " - " + Lang.tr(screen.target.ability.label) + ": " + Lang.tr(screen.target.ability.hint) : Lang.tr("none"); color: Theme.text; font.pixelSize: 15; font.family: Theme.font; width: parent.width; wrapMode: Text.WordWrap }
                Text { text: Lang.tr("OPTIONAL CHALLENGES"); color: Theme.info; font.pixelSize: 12; font.bold: true; font.family: Theme.font }
                Repeater { model: mission ? mission.briefing.challenges : []; delegate: Text { required property var modelData; text: "○ " + Lang.tr(modelData); color: Theme.text; font.pixelSize: 15; font.family: Theme.font } }
            }
        }
    }
    MenuList {
        id: menu
        x: 40; anchors.bottom: parent.bottom; anchors.bottomMargin: 30; width: 420; rowHeight: 40
        options: [ { label: Lang.tr("Choose squad →") }, { label: Lang.tr("Back") } ]
        onMoved: game.audio.play("ui_move")
        onAccepted: function (i) { game.audio.play(i === 0 ? "ui_select" : "ui_back"); if (i === 0) screen.proceed(); else screen.back() }
    }
}
