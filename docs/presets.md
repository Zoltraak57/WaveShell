# WaveShell Presets

Three presets ship with the installer and are copied to
`~/.config/quickshell/waveshell/`:

| Preset | Character |
|--------|-----------|
| `high` | Energetic, punchy, bass-heavy, highly reactive |
| `medium` | Balanced, all-around (default) |
| `low` | Subtle, ambient, light on CPU |

The installer prompts you to pick one (default: `medium`). The chosen preset is
installed as `Config.qml`; all three are kept as `Config-high.qml`,
`Config-medium.qml`, and `Config-low.qml`.

## Preset files

All presets are available in the `presets/` directory:

- `presets/Config-high.qml`
- `presets/Config-medium.qml`
- `presets/Config-low.qml`

## How to switch presets after installation

### Using the switch-preset script

```bash
./switch-preset.sh
```

Choose the preset you want (`1` = high, `2` = medium, `3` = low), and the service
will automatically restart.

### Manually

```bash
cp ~/.config/quickshell/waveshell/Config-high.qml \
   ~/.config/quickshell/waveshell/Config.qml
systemctl --user restart waveshell
```

Replace `Config-high.qml` with `Config-medium.qml` or `Config-low.qml` as desired.

## Simple preset examples (custom)

**Minimal / subtle (top bar, thin line):**

```qml
readonly property string position: "top"
readonly property int visualizerHeight: 40
readonly property real maximumHeight: 20
readonly property real sensitivity: 0.8
readonly property real waveSmooth: 0.10
```

**Extra punchy / EDM-style:**

```qml
readonly property real sensitivity: 2.0
readonly property real bassBoost: 2.0
readonly property real beatSensitivity: 1.5
readonly property real transientMultiplier: 9.0
```

**Ultra smooth / ambient:**

```qml
readonly property real smoothing: 0.08
readonly property real waveSmooth: 0.15
readonly property real decay: 0.20
readonly property real beatDecay: 0.25
```
