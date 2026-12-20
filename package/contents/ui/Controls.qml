import QtQuick
import QtQuick.Layouts
import org.kde.plasma.components as PC3
import org.kde.plasma.private.mpris as Mpris

RowLayout {
    id: controls
    property var player: null
    readonly property bool playing: !!player && player.playbackStatus === Mpris.PlaybackStatus.Playing
    spacing: 0

    PC3.ToolButton {
        icon.name: "media-skip-backward"
        enabled: !!controls.player && controls.player.canGoPrevious
        onClicked: controls.player.Previous()
        Accessible.name: "Previous track"
    }
    PC3.ToolButton {
        icon.name: controls.playing ? "media-playback-pause" : "media-playback-start"
        enabled: !!controls.player && controls.player.canControl
        onClicked: controls.player.PlayPause()
        Accessible.name: controls.playing ? "Pause" : "Play"
    }
    PC3.ToolButton {
        icon.name: "media-skip-forward"
        enabled: !!controls.player && controls.player.canGoNext
        onClicked: controls.player.Next()
        Accessible.name: "Next track"
    }
}
