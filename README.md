# Spotify Mini Player

A small Spotify player for the KDE Plasma 6 panel. It shows the album art, track, artist and playback controls, with a thin progress bar along the bottom.

## Using it

| Action | What happens |
| --- | --- |
| Click | Opens a popup with large album art and a seek bar |
| Double-click | Brings up the Spotify window |
| Middle-click | Brings up the Spotify window |
| Click while Spotify is closed | Starts Spotify |

Right-click the player and open its settings to change the progress bar color, fade it into a second color, or set the player's width.

## Requirements

- KDE Plasma 6
- The Spotify desktop app, registered to open `spotify:` links

## Install

```sh
git clone https://github.com/detox8799/spotify-mini-player.git
cd spotify-mini-player
kpackagetool6 --type Plasma/Applet --install package
```

Then right-click your panel, choose to add widgets, and search for **Spotify Mini Player**.

## Update

```sh
git pull
kpackagetool6 --type Plasma/Applet --upgrade package
systemctl --user restart plasma-plasmashell.service
```

The restart makes your panels disappear for a few seconds. Plasma keeps using the old version until then.

## Uninstall

```sh
kpackagetool6 --type Plasma/Applet --remove local.spotify.panelplayer
```

## License

MIT. This is an unofficial project and is not affiliated with Spotify.
