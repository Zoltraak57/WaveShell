# WaveShell

**English** | [Bahasa Indonesia](README-ID.md)

WaveShell is a lightweight, click-through audio visualizer widget for [Quickshell](https://quickshell.outfoxxed.me/) on Wayland. It draws a reactive waveform or spectrum ridge along the edge of your screen using real-time audio data from [`cava`](https://github.com/karlstav/cava).

<p align="center">
  <a href="https://github.com/Zoltraak57"><img src="https://img.shields.io/badge/Maintainer-Zoltraak57-blue.svg" alt="Maintainer"></a>
  <a href="https://github.com/Zoltraak57/WaveShell"><img src="https://img.shields.io/badge/Code-QML-blue.svg" alt="Code QML"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-GPLv3-blue.svg" alt="License GPLv3"></a>
</p>

## Preview

<table>
  <tr>
    <td align="center" width="33%">
      <strong>High</strong><br>
      <img src="images/preset-high.png" width="100%" alt="WaveShell high preset"><br>
      <sub>Energetic, punchy, bass-heavy</sub>
    </td>
    <td align="center" width="33%">
      <strong>Medium</strong> (default)<br>
      <img src="images/preset-medium.png" width="100%" alt="WaveShell medium preset"><br>
      <sub>Balanced, all-around</sub>
    </td>
    <td align="center" width="33%">
      <strong>Low</strong><br>
      <img src="images/preset-low.png" width="100%" alt="WaveShell low preset"><br>
      <sub>Smooth, ambient, light</sub>
    </td>
  </tr>
</table>

## Features

- Real-time waveform driven by system audio through PipeWire and `cava`.
- Click-through overlay that does not block clicks underneath.
- One overlay per monitor, created automatically.
- Three presets: High, Medium (default), and Low.
- Optional dynamic colors from Matugen palettes.
- Runs as a `systemd --user` service and restarts automatically on failure.
- Configurable sensitivity, frequency boosts, smoothing, decay, and beat response.

## Requirements

- [Quickshell](https://quickshell.outfoxxed.me/)
- [`cava`](https://github.com/karlstav/cava)
- PipeWire
- A Wayland compositor with layer-shell support (Hyprland, Sway, etc.)
- `systemd --user`

Matugen is optional. See [`docs/requirements.md`](docs/requirements.md) for details.

## Installation

### Quick install

```bash
curl -fsSL https://raw.githubusercontent.com/Zoltraak57/WaveShell/main/install.sh | bash
```

### Manual install

```bash
git clone https://github.com/Zoltraak57/WaveShell.git
cd WaveShell
./install.sh
```

The installer checks for `quickshell` and `cava`, lets you choose a preset (default: `medium`), copies the files to `~/.config/quickshell/waveshell/`, and creates the `waveshell.service` systemd user service.

### Change preset

After installation, run:

```bash
curl -fsSL https://raw.githubusercontent.com/Zoltraak57/WaveShell/main/install.sh | bash -s -- --switch-preset
```

Or, from a cloned repository:

```bash
./switch-preset.sh
```

Choose `1` (High), `2` (Medium), or `3` (Low), then press Enter. The service restarts with the selected preset.

## Service management

```bash
systemctl --user status waveshell    # check status and logs
systemctl --user stop waveshell      # stop WaveShell
systemctl --user restart waveshell   # restart after config changes
systemctl --user disable waveshell   # disable autostart
```

## Uninstallation

```bash
systemctl --user disable --now waveshell
rm -rf ~/.config/quickshell/waveshell
rm ~/.config/systemd/user/waveshell.service
systemctl --user daemon-reload
```

Or run the bundled uninstaller from the repository directory:

```bash
./uninstall.sh
```

## Documentation

| Topic | File | Description |
| --- | --- | --- |
| How it works | [`docs/overview.md`](docs/overview.md) | Data flow and architecture |
| Requirements | [`docs/requirements.md`](docs/requirements.md) | Required dependencies |
| Installation | [`docs/installation.md`](docs/installation.md) | Installation and service management |
| File overview | [`docs/file-overview.md`](docs/file-overview.md) | Description of repository files |
| Configuration | [`docs/config.md`](docs/config.md) | All `Config.qml` properties |
| Full config example | [`docs/full-config.md`](docs/full-config.md) | Complete `Config.qml` example |
| Presets | [`docs/presets.md`](docs/presets.md) | Available presets and how to switch |
| Matugen | [`docs/matugen.md`](docs/matugen.md) | Dynamic colors with Matugen |
| cava configuration | [`docs/cava.md`](docs/cava.md) | Audio backend configuration |
| Troubleshooting | [`docs/troubleshooting.md`](docs/troubleshooting.md) | Common issues and solutions |
| About | [`docs/about.md`](docs/about.md) | Project overview and main features |

## License

WaveShell is licensed under the [GNU General Public License v3.0](LICENSE). You can use, study, share, and modify it under the terms of that license. See [`LICENSE`](LICENSE) for the full text.
