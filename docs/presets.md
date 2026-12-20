# Preset WaveShell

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

## Berkas preset

Semua preset tersedia di direktori `presets/`:

- `presets/Config-high.qml`
- `presets/Config-medium.qml`
- `presets/Config-low.qml`

## Cara ganti preset setelah instalasi

### Menggunakan skrip switch-preset

```bash
./switch-preset.sh
```

Pilih preset yang diinginkan (`1` = high, `2` = medium, `3` = low), lalu layanan
akan otomatis di-restart.

### Secara manual

```bash
cp ~/.config/quickshell/waveshell/Config-high.qml \
   ~/.config/quickshell/waveshell/Config.qml
systemctl --user restart waveshell
```

Ganti `Config-high.qml` dengan `Config-medium.qml` atau `Config-low.qml`
sesuai keinginan.

## Contoh preset sederhana (custom)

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
