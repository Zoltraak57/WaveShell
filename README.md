# WaveShell

A lightweight, click-through audio visualizer widget for [Quickshell](https://quickshell.outfoxxed.me/) on Wayland. WaveShell draws a smooth, reactive waveform/spectrum ridge along the edge of your screen, driven by real-time audio data from [`cava`](https://github.com/karlstav/cava).

It runs as a `systemd --user` service so it starts automatically with your graphical session and restarts itself if it ever crashes.

---

## Instalasi

```bash
git clone <this-repo-url>
cd waveshell
./install.sh
```

`install.sh` will:

1. Copy `shell.qml`, `Config.qml`, `WaveShell.qml`, `WaveShellWindow.qml`, and `cava.conf` into `~/.config/quickshell/waveshell/`.
2. Create a `systemd --user` service at `~/.config/systemd/user/waveshell.service` that runs `quickshell -c waveshell`.
3. Reload the systemd user daemon, enable the service (autostart on login), and start it immediately.

The installer will prompt you to choose a preset (`high`, `medium`, or `low`) and will check that `quickshell` and `cava` are installed before proceeding.

### Pemasangan cepat via curl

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

## Dokumentasi

| Bagian | Berkas | Deskripsi |
|--------|--------|-----------|
| Cara kerja | [`docs/overview.md`](docs/overview.md) | Alur data dan arsitektur singkat |
| Persyaratan | [`docs/requirements.md`](docs/requirements.md) | Dependensi yang dibutuhkan |
| Instalasi | [`docs/installation.md`](docs/installation.md) | Cara memasang dan mengelola layanan |
| Berkas | [`docs/file-overview.md`](docs/file-overview.md) | Penjelasan setiap berkas di repositori |
| Konfigurasi | [`docs/config.md`](docs/config.md) | Semua properti `Config.qml` |
| Contoh konfigurasi | [`docs/full-config.md`](docs/full-config.md) | Contoh lengkap `Config.qml` |
| Preset | [`docs/presets.md`](docs/presets.md) | Preset high/medium/low dan cara ganti |
| Matugen | [`docs/matugen.md`](docs/matugen.md) | Integrasi warna dinamis dengan Matugen |
| cava.conf | [`docs/cava.md`](docs/cava.md) | Konfigurasi backend audio cava |
| Troubleshooting | [`docs/troubleshooting.md`](docs/troubleshooting.md) | Masalah umum dan solusinya |
| About | [`docs/about.md`](docs/about.md) | Tentang WaveShell dan fitur-fitur utamanya |

---

## About

WaveShell adalah audio visualizer ringan untuk Quickshell di Wayland. Tampilkan waveform reaktif di tepi layar, driven oleh audio realtime dari cava. Dilengkapi 3 preset (high/medium/low), integrasi Matugen untuk warna dinamis, dan autostart via systemd. Lihat detail lengkap di [`docs/about.md`](docs/about.md).
