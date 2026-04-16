pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Services.Mpris

// lol
Singleton {
    id: root
    readonly property list<MprisPlayer> players: Mpris.players.values
    readonly property MprisPlayer active: players[0] ?? null
    readonly property bool isPlaying: Players.active?.playbackState == MprisPlaybackState.Playing

    // Reduced from 250ms (4 Hz) to 1000ms (1 Hz). Querying position 4 times
    // per second triggers constant MPRIS IPC calls and Qt property binding
    // re-evaluations. A 1s update is still smooth enough for a progress bar.
    property Timer posTimer: Timer {
        interval: 1000
        repeat: true
        running: !!root.active && root.isPlaying
        onTriggered: {
            if (Players.active) {
                Players.active.positionChanged()
            }
        }
    }
}
