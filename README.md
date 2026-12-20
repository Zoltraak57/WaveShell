# WaveShell

A lightweight, click-through audio visualizer widget for [Quickshell](https://quickshell.outfoxxed.me/) on Wayland. WaveShell displays a smooth, reactive waveform or spectrum ridge along the edge of your screen, powered by real-time audio data from [`cava`](https://github.com/karlstav/cava).

**Language:** [English](README.md) · [Bahasa Indonesia](README-ID.md)

## Preview

<div align="center">

### Preset previews

<table>
  <thead>
    <tr>
      <th align="center">Preset</th>
      <th align="center">Description</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center"><strong>High</strong></td>
      <td align="center">Energetic, punchy, and bass-heavy</td>
    </tr>
    <tr>
      <td align="center"><strong>Medium</strong></td>
      <td align="center">Balanced, all-around (default)</td>
    </tr>
    <tr>
      <td align="center"><strong>Low</strong></td>
      <td align="center">Smooth, ambient, and light</td>
    </tr>
  </tbody>
</table>

</div>

<table>
  <tr>
    <td align="center" width="33%">
      <strong>High</strong><br>
      <img src="images/preset-high.png" width="100%" alt="WaveShell high preset">
    </td>
    <td align="center" width="33%">
      <strong>Medium</strong><br>
      <img src="images/preset-medium.png" width="100%" alt="WaveShell medium preset">
    </td>
    <td align="center" width="33%">
      <strong>Low</strong><br>
      <img src="images/preset-low.png" width="100%" alt="WaveShell low preset">
    </td>
  </tr>
</table>

WaveShell runs as a `systemd --user` service. It starts automatically with your graphical session and restarts if it crashes.

## Installation

### Quick install

Run the following command:

```bash
curl -fsSL https://raw.githubusercontent.com/Zoltraak57/WaveShell/main/install.sh | bash
```

### Change the preset

After installation, run:

```bash
curl -fsSL https://raw.githubusercontent.com/Zoltraak57/WaveShell/main/install.sh | bash -s -- --switch-preset
```

Choose one of the following options, then press Enter:

1. **High**
2. **Medium**
3. **Low**

WaveShell will restart with the selected preset.

## Service management

Use these commands to manage the WaveShell user service:

```bash
systemctl --user status waveshell    # Check status and logs
systemctl --user stop waveshell      # Stop WaveShell
systemctl --user restart waveshell   # Restart WaveShell
systemctl --user disable waveshell   # Disable automatic startup
```

## Uninstallation

You can uninstall WaveShell manually:

```bash
systemctl --user disable --now waveshell
rm -rf ~/.config/quickshell/waveshell
rm ~/.config/systemd/user/waveshell.service
systemctl --user daemon-reload
```

Or, run the bundled uninstaller from the repository directory:

```bash
./uninstall.sh
```

## Documentation

| Topic | Documentation | Description |
|:--|:--|:--|
| How it works | [`docs/overview.md`](docs/overview.md) | Data flow and architecture |
| Requirements | [`docs/requirements.md`](docs/requirements.md) | Required dependencies |
| Installation | [`docs/installation.md`](docs/installation.md) | Installation and service management |
| File overview | [`docs/file-overview.md`](docs/file-overview.md) | Description of repository files |
| Configuration | [`docs/config.md`](docs/config.md) | `Config.qml` properties |
| Full config example | [`docs/full-config.md`](docs/full-config.md) | Complete `Config.qml` example |
| Presets | [`docs/presets.md`](docs/presets.md) | Available presets and how to switch |
| Matugen | [`docs/matugen.md`](docs/matugen.md) | Dynamic colors with Matugen |
| Cava configuration | [`docs/cava.md`](docs/cava.md) | Audio backend configuration |
| Troubleshooting | [`docs/troubleshooting.md`](docs/troubleshooting.md) | Common issues and solutions |
| About | [`docs/about.md`](docs/about.md) | Project overview and main features |

## About

WaveShell is a lightweight audio visualizer for Quickshell on Wayland. It displays a reactive waveform along the edge of your screen using real-time audio data from `cava`.

### Features

- Lightweight audio visualization.
- Three built-in presets: High, Medium, and Low.
- Matugen integration for dynamic colors.
- Automatic startup through `systemd --user`.
- Automatic service restart if the process crashes.

For more information, see [`docs/about.md`](docs/about.md).

## License

WaveShell is licensed under the [GNU General Public License v3.0](LICENSE).
