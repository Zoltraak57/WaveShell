# File Overview

| File | Description |
|------|-------------|
| `shell.qml` | Entry point. Spawns one `WaveShellWindow` per connected screen. You normally never need to touch this. |
| `WaveShellWindow.qml` | Creates the transparent, click-through overlay panel and positions the visualizer inside it based on `Config.qml`. |
| `WaveShell.qml` | Core logic: launches `cava`, parses spectrum data, applies audio processing (boosts, smoothing, beat/transient detection), and paints the waveform on a `Canvas`. Also instantiates `PaletteAdapter` and uses its colors for a gradient fill when dynamic palettes are enabled. |
| `PaletteAdapter.qml` | Watches and parses a JSON color-palette file (Matugen, Pywal, or similar), extracting up to a handful of colors to drive the waveform's dynamic gradient. |
| `Config.qml` | **The file you edit.** All user-facing settings live here. |
| `cava.conf` | Configuration for the `cava` audio-capture backend (sample rate, bar count, smoothing, etc). WaveShell launches `cava -p cava.conf` internally. |
| `install.sh` | Installer script — copies files, checks dependencies, lets you pick a preset, and sets up the systemd service. Supports `curl | bash`. |
| `uninstall.sh` | Removes WaveShell files and the systemd service. |
| `switch-preset.sh` | Quickly switch between `high`, `medium`, and `low` presets and restart the service. |
| `presets/Config-high.qml` | High-energy, punchy, bass-heavy preset. |
| `presets/Config-medium.qml` | Balanced, all-around preset (default). |
| `presets/Config-low.qml` | Subtle, ambient, light preset. |
