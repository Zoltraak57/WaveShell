# WaveShell

A lightweight, click-through audio visualizer widget for [Quickshell](https://quickshell.outfoxxed.me/) on Wayland. WaveShell draws a smooth, reactive waveform/spectrum ridge along the edge of your screen, driven by real-time audio data from [`cava`](https://github.com/karlstav/cava).
# Preview

### Preset Previews

| Preset | Description |
|--------|-------------|
| **high** | Energetic, punchy, bass-heavy |
| **medium** | Balanced, all-around (default) |
| **low** | Smooth, ambient, light |

<p align="center">
  <img src="images/preset-high.png" width="320" alt="high preset">
  <img src="images/preset-medium.png" width="320" alt="medium preset">
  <img src="images/preset-low.png" width="320" alt="low preset">
</p>

It runs as a `systemd --user` service so it starts automatically with your graphical session and restarts itself if it ever crashes.

**Language:** [English]() | [Bahasa Indonesia](README-ID.md)

---

## Quick install via curl

```bash
curl -fsSL https://raw.githubusercontent.com/Zoltraak57/WaveShell/main/install.sh | bash
```

### Managing the service

```bash
systemctl --user status waveshell   # check status / logs
systemctl --user stop waveshell     # stop it
systemctl --user restart waveshell  # restart (e.g. after editing config)
systemctl --user disable waveshell  # turn off autostart
```

### Changing preset after quick install

```bash
curl -fsSL https://raw.githubusercontent.com/Zoltraak57/WaveShell/main/install.sh | bash -s -- --switch-preset
```

Then choose `1` (high), `2` (medium), or `3` (low), press Enter, and WaveShell will restart with the new preset.

### Uninstalling

```bash
systemctl --user disable --now waveshell
rm -rf ~/.config/quickshell/waveshell
rm ~/.config/systemd/user/waveshell.service
systemctl --user daemon-reload
```

Or simply run the bundled uninstaller:

```bash
./uninstall.sh
```

---

## Documentation

| Section | File | Description |
|---------|------|-------------|
| How it works | [`docs/overview.md`](docs/overview.md) | Data flow and architecture |
| Requirements | [`docs/requirements.md`](docs/requirements.md) | Dependencies needed |
| Installation | [`docs/installation.md`](docs/installation.md) | How to install and manage the service |
| File overview | [`docs/file-overview.md`](docs/file-overview.md) | Description of each repository file |
| Configuration | [`docs/config.md`](docs/config.md) | All `Config.qml` properties |
| Full config example | [`docs/full-config.md`](docs/full-config.md) | Complete `Config.qml` example |
| Presets | [`docs/presets.md`](docs/presets.md) | high/medium/low presets and how to switch |
| Matugen | [`docs/matugen.md`](docs/matugen.md) | Dynamic colors with Matugen |
| cava.conf | [`docs/cava.md`](docs/cava.md) | cava audio backend configuration |
| Troubleshooting | [`docs/troubleshooting.md`](docs/troubleshooting.md) | Common issues and solutions |
| About | [`docs/about.md`](docs/about.md) | About WaveShell and its main features |

---

## About

WaveShell is a lightweight audio visualizer for Quickshell on Wayland. Display a reactive waveform at the edge of your screen, driven by realtime audio from cava. Includes 3 presets (high/medium/low), Matugen integration for dynamic colors, and autostart via systemd. See full details in [`docs/about.md`](docs/about.md).

## License

This project is licensed under the [GNU General Public License v3.0](LICENSE).
