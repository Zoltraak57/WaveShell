# Troubleshooting

## Nothing shows up

Confirm the service is running with `systemctl --user status waveshell`, and
check logs with `journalctl --user -u waveshell -f`.

## No audio reactivity

Verify `cava` runs correctly standalone:

```bash
cava -p ~/.config/quickshell/waveshell/cava.conf
```

and that PipeWire is your active audio backend.

## Wrong monitor / multi-monitor issues

WaveShell spawns one window per screen via `Quickshell.screens` in `shell.qml` —
this is automatic and doesn't need per-monitor config.

## Config changes not applying

Restart the service after editing `Config.qml`:

```bash
systemctl --user restart waveshell
```

## Matugen colors not showing

- Confirm `usePalette: true` in `Config.qml`.
- Confirm `~/.cache/matugen/colors.json` exists and contains valid colors.
- Run `matugen apply <gambar>` to generate a real palette.
- WaveShell watches the file for changes; no restart needed after regenerating.

If the palette file is missing or unparseable, WaveShell falls back to the
static `visualizerColor`.
