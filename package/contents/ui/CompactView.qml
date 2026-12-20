import QtQuick
import QtQuick.Layouts
import org.kde.kirigami as Kirigami
import org.kde.plasma.components as PC3

Item {
    id: compact
    property var player: null
    property color progressColor: "#2de2e6"
    property color progressEndColor: "#fa1bf8"
    property bool useGradient: true
    property int playerWidth: 280
    property bool popupOpen: false
    signal setPopupOpen(bool open)
    signal launch()

    Layout.minimumWidth: playerWidth
    Layout.preferredWidth: playerWidth
    Layout.maximumWidth: playerWidth

    // Waits out the double-click interval so a double-click doesn't flash the popup.
    Timer {
        id: singleClick
        property bool open: false
        interval: Application.styleHints.mouseDoubleClickInterval
        onTriggered: compact.setPopupOpen(open)
    }

    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.LeftButton | Qt.MiddleButton
        onClicked: mouse => {
            if (!compact.player) compact.launch();
            else if (mouse.button === Qt.MiddleButton) compact.player.Raise();
            else singleClick.restart();
        }
        // Remember the state at press time: the press itself can close the popup.
        onPressed: if (!singleClick.running) singleClick.open = !compact.popupOpen
        onDoubleClicked: mouse => {
            if (mouse.button !== Qt.LeftButton) return;
            singleClick.stop();
            if (compact.player) compact.player.Raise();
        }
    }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 3
        anchors.rightMargin: 3
        spacing: Kirigami.Units.smallSpacing * 2

        Item {
            id: artBox
            Layout.fillHeight: true
            Layout.topMargin: 3
            Layout.bottomMargin: 3
            Layout.preferredWidth: height
            Kirigami.ShadowedImage {
                id: art
                anchors.fill: parent
                radius: 9
                color: "transparent"
                source: compact.player ? compact.player.artUrl : ""
                fillMode: Image.PreserveAspectCrop
                sourceSize: Qt.size(128, 128)
                asynchronous: true
            }
            Kirigami.Icon {
                anchors.fill: parent
                source: "spotify-launcher"
                visible: art.status !== Image.Ready
            }
        }
        ColumnLayout {
            id: labels
            Layout.fillWidth: true
            Layout.bottomMargin: 6
            spacing: 0
            PC3.Label {
                Layout.fillWidth: true
                text: compact.player ? (compact.player.track || "Nothing playing") : "Open Spotify"
                textFormat: Text.PlainText
                font.bold: true
                elide: Text.ElideRight
                maximumLineCount: 1
            }
            PC3.Label {
                Layout.fillWidth: true
                visible: text.length > 0
                text: compact.player ? compact.player.artist : ""
                textFormat: Text.PlainText
                font: Kirigami.Theme.smallFont
                opacity: 0.75
                elide: Text.ElideRight
                maximumLineCount: 1
            }
        }
        Controls {
            visible: !!compact.player
            player: compact.player
            Layout.bottomMargin: 4
        }
    }

    // Starts beside the art, and ends short of rounded panel corners (up to about 18 px).
    Rectangle {
        anchors {
            left: parent.left; right: parent.right; bottom: parent.bottom
            leftMargin: labels.x + 3; rightMargin: 14; bottomMargin: 1
        }
        height: 2
        radius: 1
        visible: !!compact.player && compact.player.length > 0
        color: Qt.alpha(Kirigami.Theme.textColor, 0.2)
        Rectangle {
            height: parent.height
            radius: 1
            gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop { position: 0; color: compact.progressColor }
                GradientStop { position: 1; color: compact.useGradient ? compact.progressEndColor : compact.progressColor }
            }
            width: compact.player && compact.player.length > 0
                ? parent.width * Math.min(1, compact.player.position / compact.player.length) : 0
        }
    }
}
