import QtQuick
import org.kde.plasma.plasmoid
import org.kde.plasma.private.mpris as Mpris

PlasmoidItem {
    id: root
    readonly property var player: source.player

    preferredRepresentation: compactRepresentation
    toolTipMainText: player ? player.track : "Spotify"
    toolTipSubText: player ? player.artist : "Click to open"

    SpotifySource { id: source }

    Timer {
        interval: 1000
        repeat: true
        triggeredOnStart: true
        running: !!root.player && (root.expanded || root.player.playbackStatus === Mpris.PlaybackStatus.Playing)
        onTriggered: root.player.updatePosition()
    }

    compactRepresentation: CompactView {
        player: root.player
        progressColor: Plasmoid.configuration.progressColor
        progressEndColor: Plasmoid.configuration.progressEndColor
        useGradient: Plasmoid.configuration.useGradient
        playerWidth: Plasmoid.configuration.playerWidth
        popupOpen: root.expanded
        onSetPopupOpen: open => root.expanded = open
        onLaunch: Qt.openUrlExternally("spotify:")
    }
    fullRepresentation: FullView { player: root.player }
}
