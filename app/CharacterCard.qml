// A Horde Deck card: rendered portrait + name + ability line, or a locked silhouette.
import QtQuick
import "config/characters.js" as Characters

Rectangle {
    id: card
    property string charId: ""
    property bool unlocked: false
    property bool current: false
    property bool picked: false
    property int order: 0
    readonly property var ch: Characters.get(charId)
    readonly property bool capturable: ch ? ch.capturable !== false : false
    width: 150; height: 190
    radius: 10
    color: current ? Theme.panelLight : Theme.panel
    border.color: picked ? Theme.accent : (current ? Theme.accent2 : Theme.border)
    border.width: picked || current ? 3 : 2

    // unlocked: the baked render of the zombie (assets/ui/portrait_<id>.png, scripts/render-portraits.sh)
    Image {
        id: render
        visible: card.unlocked && status === Image.Ready
        width: 120; height: 114; anchors.horizontalCenter: parent.horizontalCenter; y: 4
        source: card.unlocked && card.charId ? Qt.resolvedUrl("../assets/ui/portrait_" + card.charId + ".png") : ""
        fillMode: Image.PreserveAspectFit; smooth: true; mipmap: true; asynchronous: true
        sourceSize: Qt.size(270, 300)
    }
    // locked (or no render yet): a toon silhouette made of rectangles
    Item {
        id: portrait
        visible: !render.visible
        width: 90; height: 100; anchors.horizontalCenter: parent.horizontalCenter; y: 12
        readonly property color body: card.unlocked && ch ? ch.color : (ch && ch.silhouette ? ch.silhouette : "#333")
        readonly property color skin: card.unlocked ? "#8fd48a" : "#222"
        Rectangle { width: 34; height: 34; radius: 8; color: portrait.skin; anchors.horizontalCenter: parent.horizontalCenter; y: 0 }
        Rectangle { width: 52; height: 44; radius: 8; color: portrait.body; anchors.horizontalCenter: parent.horizontalCenter; y: 38 }
        Rectangle { width: 18; height: 30; radius: 4; color: portrait.body; x: 22; y: 80 }
        Rectangle { width: 18; height: 30; radius: 4; color: portrait.body; x: 50; y: 80 }
        Rectangle { width: 14; height: 36; radius: 4; color: portrait.skin; x: 6; y: 42 }
        Rectangle { width: 14; height: 36; radius: 4; color: portrait.skin; x: 70; y: 42 }
        Text { visible: !card.unlocked; anchors.centerIn: parent; text: "?"; color: "#666"; font.pixelSize: 44; font.bold: true }
    }
    // pick order badge, over either portrait
    Rectangle { visible: card.picked; width: 26; height: 26; radius: 13; color: Theme.accent; x: card.width / 2 + 21; y: 6; Text { anchors.centerIn: parent; text: card.order; color: "#102"; font.bold: true; font.pixelSize: 15 } }
    Text { y: 120; width: parent.width - 12; anchors.horizontalCenter: parent.horizontalCenter; horizontalAlignment: Text.AlignHCenter; text: card.unlocked ? Lang.tr(ch.name) : (ch ? Lang.tr(ch.occupation) : Lang.tr("???")); color: card.unlocked ? Theme.text : Theme.muted; font.pixelSize: 15; font.bold: true; font.family: Theme.font; elide: Text.ElideRight }
    Text { y: 142; width: parent.width - 12; anchors.horizontalCenter: parent.horizontalCenter; horizontalAlignment: Text.AlignHCenter; wrapMode: Text.WordWrap; maximumLineCount: 2
           text: card.unlocked ? Lang.tr(ch.ability.label) : (card.capturable ? Lang.tr("Capture in a mission") : Lang.tr("Not yet in this outbreak")); color: card.unlocked ? Theme.accent : Theme.muted; font.pixelSize: 12; font.family: Theme.font }
}
