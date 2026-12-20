import QtQuick
import QtQuick.Layouts
import org.kde.kirigami as Kirigami
import org.kde.plasma.components as PC3

Item {
    id: full
    property var player: null
    Layout.minimumWidth: 300
    Layout.preferredWidth: 300
    Layout.minimumHeight: 430
    Layout.preferredHeight: 430

    function time(us) {
        const s = Math.max(0, Math.floor(us / 1000000));
        return Math.floor(s / 60) + ":" + String(s % 60).padStart(2, "0");
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Kirigami.Units.largeSpacing
        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true
            Kirigami.ShadowedImage {
                anchors.centerIn: parent
                width: Math.min(parent.width, parent.height)
                height: width
                radius: 14
                color: "transparent"
                source: full.player ? full.player.artUrl : ""
                fillMode: Image.PreserveAspectCrop
                asynchronous: true
            }
        }
        PC3.Label {
            Layout.fillWidth: true
            horizontalAlignment: Text.AlignHCenter
            text: full.player ? full.player.track : "Spotify isn't running"
            textFormat: Text.PlainText
            font.bold: true
            elide: Text.ElideRight
        }
        PC3.Label {
            Layout.fillWidth: true
            horizontalAlignment: Text.AlignHCenter
            text: full.player ? full.player.artist : ""
            textFormat: Text.PlainText
            opacity: 0.75
            elide: Text.ElideRight
        }
        PC3.Slider {
            id: seek
            Layout.fillWidth: true
            enabled: !!full.player && full.player.canSeek && full.player.length > 0
            from: 0
            to: full.player ? Math.max(1, full.player.length) : 1
            onPressedChanged: if (!pressed && full.player) full.player.position = value
            Binding on value {
                when: !seek.pressed
                value: full.player ? full.player.position : 0
                restoreMode: Binding.RestoreNone
            }
        }
        RowLayout {
            Layout.fillWidth: true
            PC3.Label { text: full.time(seek.value) }
            Item { Layout.fillWidth: true }
            PC3.Label { text: full.time(full.player ? full.player.length : 0) }
        }
        Controls {
            Layout.alignment: Qt.AlignHCenter
            player: full.player
        }
    }
}
