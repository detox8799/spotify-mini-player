import QtQuick
import QtQml.Models
import org.kde.plasma.private.mpris as Mpris

// Finds Spotify among all running media players.
Item {
    id: source
    visible: false
    property var player: null

    function refresh() {
        for (let i = 0; i < players.count; ++i) {
            const o = players.objectAt(i);
            if (o && o.container && !o.isMultiplexer
                    && (o.container.desktopEntry === "spotify" || o.container.identity === "Spotify")) {
                player = o.container;
                return;
            }
        }
        player = null;
    }

    Instantiator {
        id: players
        model: Mpris.Mpris2Model {}
        delegate: QtObject {
            required property var model
            readonly property var container: model.container
            readonly property bool isMultiplexer: model.isMultiplexer === true
            readonly property string ident: container ? container.identity + container.desktopEntry : ""
            onIdentChanged: Qt.callLater(source.refresh)
        }
        onObjectAdded: Qt.callLater(source.refresh)
        onObjectRemoved: Qt.callLater(source.refresh)
    }
}
