# Integrasi Matugen

WaveShell reads its waveform colors from a JSON palette file via
`PaletteAdapter.qml`. The default config now points at Matugen:

```qml
readonly property string paletteFile: "~/.cache/matugen/colors.json"
readonly property var paletteKeys: ["primary", "secondary", "tertiary"]
```

## Cara kerja

The installer creates `~/.cache/matugen/` and a placeholder
`colors.json`. Generate your real palette with:

```bash
matugen apply /path/to/wallpaper.jpg
```

WaveShell watches the file for changes (`watchChanges: usePalette`), so
regenerating the palette (e.g. after changing wallpaper) updates the waveform
colors live — no restart needed.

## Bentuk palet yang diharapkan

Matugen's default output matches the expected shape:

```json
{
  "colors": {
    "default": {
      "primary": "#d0bcff",
      "secondary": "#ccc2dc",
      "tertiary": "#efb8c8"
    }
  }
}
```

If `usePalette` is `false` or the file is missing/unparseable, WaveShell
falls back to the static `visualizerColor`.

## Matugen belum terpasang?

If `matugen` is not installed, the installer will warn you and offer to
attempt installation via your system package manager (`pacman`, `apt`, `dnf`,
`zypper`, `apk`, or `brew`). You can also install it manually:

```bash
# Arch Linux
sudo pacman -S matugen

# Debian/Ubuntu
sudo apt update && sudo apt install -y matugen

# Fedora
sudo dnf install -y matugen
```

Then generate a palette:

```bash
matugen apply /path/to/wallpaper.jpg
```
