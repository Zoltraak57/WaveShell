# Requirements

| Dependency | Purpose |
|------------|---------|
| [Quickshell](https://quickshell.outfoxxed.me/) | Wayland shell toolkit that runs the `.qml` files |
| [`cava`](https://github.com/karlstav/cava) | Console audio visualizer, used here as a headless spectrum data source |
| PipeWire | Audio backend that `cava` reads from (`method = pipewire` in `cava.conf`) |
| A Wayland compositor that supports layer-shell (e.g. Hyprland, Sway) | Required for the click-through overlay window |
| `systemd --user` | Used to autostart and supervise WaveShell |

Make sure `quickshell` and `cava` are installed and on your `PATH` before installing.

Matugen is optional — WaveShell works without it using a static color, but dynamic palette colors require `matugen` to be installed and a palette file generated.
