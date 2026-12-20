import QtQuick
import Quickshell
import Quickshell.Wayland

ShellRoot {

    Variants {

        model: Quickshell.screens

        WaveShellWindow {

            required property var modelData

            targetScreen: modelData
        }
    }
}
