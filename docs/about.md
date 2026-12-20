# About WaveShell

WaveShell is a lightweight, click-through audio visualizer widget for [Quickshell](https://quickshell.outfoxxed.me/) on Wayland. It draws a smooth, reactive waveform/spectrum ridge along the edge of your screen, driven by real-time audio data from [`cava`](https://github.com/karlstav/cava).

## Fitur

- **Realtime audio visualizer** — waveform merespons audio sistem melalui PipeWire + cava
- **Click-through overlay** — transparan, always-on-top, tidak menghalangi klik di bawahnya
- **Multi-monitor** — satu window per layar secara otomatis
- **3 preset reaktivitas** — `high` (energetik), `medium` (seimbang, default), `low` (halus)
- **Warna dinamis (Matugen)** — ambil warna dari `~/.cache/matugen/colors.json`, update otomatis saat diganti wallpaper
- **Autostart via systemd** — berjalan sebagai layanan user, restart otomatis saat crash
- **Pengaturan lengkap** — sensitivity, bass/mid/high boost, smoothing, decay, beat sensitivity, dan masih banyak lagi

## Teknologi

- [Quickshell](https://quickshell.outfoxxed.me/) — Wayland shell toolkit
- [cava](https://github.com/karlstav/cava) — console audio visualizer / spectrum analyzer
- PipeWire — backend audio
- systemd --user — manajemen layanan autostart
- Matugen — generator palet warna dari wallpaper (opsional)

## Berkas penting

| Berkas | Fungsi |
|--------|--------|
| `WaveShell.qml` | Logika inti visualizer |
| `WaveShellWindow.qml` | Window transparan click-through |
| `PaletteAdapter.qml` | Pemaca palet warna JSON (Matugen) |
| `Config.qml` | Konfigurasi utama (edit di sini) |
| `cava.conf` | Konfigurasi backend audio cava |
| `install.sh` | Skrip pemasangan (dukungan `curl | bash`) |
| `uninstall.sh` | Skrip penghapusan |
| `switch-preset.sh` | Ganti preset cepat |
| `presets/` | 3 preset: high, medium, low |

## Cara pemasangan cepat

```bash
curl -fsSL https://raw.githubusercontent.com/Zoltraak57/WaveShell/main/install.sh | bash
```

## Lisensi

WaveShell adalah proyek open source. Silakan gunakan, modifikasi, dan distribusikan sesuai kebutuhan.
