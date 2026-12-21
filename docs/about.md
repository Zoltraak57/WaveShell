# About WaveShell

WaveShell is a lightweight, click-through audio visualizer widget for [Quickshell](https://quickshell.outfoxxed.me/) on Wayland. It draws a smooth, reactive waveform/spectrum ridge along the edge of your screen, driven by real-time audio data from [`cava`](https://github.com/karlstav/cava).

## Features

- **Realtime audio visualizer** — waveform responds to system audio through PipeWire + cava
- **Click-through overlay** — transparent, always-on-top, does not block clicks underneath
- **Multi-monitor** — one window per screen automatically
- **3 reactivity presets** — `high` (energetic), `medium` (balanced, default), `low` (subtle)
- **Dynamic colors (Matugen)** — reads colors from `~/.cache/matugen/colors.json`, updates automatically when wallpaper changes
- **Autostart via systemd** — runs as a user service, restarts automatically on crash
- **Full settings** — sensitivity, bass/mid/high boost, smoothing, decay, beat sensitivity, and more

## Technologies

- [Quickshell](https://quickshell.outfoxxed.me/) — Wayland shell toolkit
- [cava](https://github.com/karlstav/cava) — console audio visualizer / spectrum analyzer
- PipeWire — audio backend
- systemd --user — service management for autostart
- Matugen — wallpaper color palette generator (optional)

## Important files

| File | Function |
|------|----------|
| `WaveShell.qml` | Core visualizer logic |
| `WaveShellWindow.qml` | Transparent click-through window |
| `PaletteAdapter.qml` | JSON color palette reader (Matugen) |
| `Config.qml` | Main configuration (edit here) |
| `cava.conf` | cava audio backend configuration |
| `install.sh` | Installation script (supports `curl | bash`) |
| `uninstall.sh` | Uninstallation script |
| `switch-preset.sh` | Quick preset switcher |
| `presets/` | 3 presets: high, medium, low |

## Quick install

```bash
curl -fsSL https://raw.githubusercontent.com/Zoltraak57/WaveShell/main/install.sh | bash
```

## License

WaveShell is licensed under the [GNU General Public License v3.0](../LICENSE). See the [`LICENSE`](../LICENSE) file for the full text.
