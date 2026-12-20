# WaveShell (Bahasa Indonesia)

WaveShell adalah widget audio visualizer ringan, click-through untuk [Quickshell](https://quickshell.outfoxxed.me/) pada Wayland. WaveShell menggambarkan garis spektrum gelombang audio yang halus dan responsif di tepi layar, didorong oleh data audio realtime dari [`cava`](https://github.com/karlstav/cava).

WaveShell berjalan sebagai layanan `systemd --user`, sehingga akan otomatis memulai bersama sesi grafis Anda dan memulai ulang dirinya sendiri jika pernah crash.

**Bahasa:** [English](README.md) | [Bahasa Indonesia]()

---

## Instalasi

```bash
git clone <this-repo-url>
cd waveshell
./install.sh
```

`install.sh` akan:

1. Menyalin `shell.qml`, `Config.qml`, `WaveShell.qml`, `WaveShellWindow.qml`, dan `cava.conf` ke `~/.config/quickshell/waveshell/`.
2. Membuat layanan `systemd --user` di `~/.config/systemd/user/waveshell.service` yang menjalankan `quickshell -c waveshell`.
3. Me-reload daemon systemd user, mengaktifkan layanan (autostart saat login), dan memulainya segera.

Pemasang akan meminta Anda memilih preset (`high`, `medium`, atau `low`) dan memeriksa apakah `quickshell` serta `cava` telah terpasang sebelum melanjutkan.

### Instalasi cepat via curl

```bash
curl -fsSL https://raw.githubusercontent.com/Zoltraak57/WaveShell/main/install.sh | bash
```

### Mengelola layanan

```bash
systemctl --user status waveshell   # cek status / log
systemctl --user stop waveshell     # hentikan
systemctl --user restart waveshell  # mulai ulang (mis. setelah mengedit konfigurasi)
systemctl --user disable waveshell  # matikan autostart
```

### Menghapas pemasangan

```bash
systemctl --user disable --now waveshell
rm -rf ~/.config/quickshell/waveshell
rm ~/.config/systemd/user/waveshell.service
systemctl --user daemon-reload
```

Atau cukup jalankan uninstaller yang disertakan:

```bash
./uninstall.sh
```

---

## Dokumentasi

| Bagian | Berkas | Deskripsi |
|--------|--------|-----------|
| Cara kerja | [`docs/overview.md`](docs/overview.md) | Alur data dan arsitektur |
| Persyaratan | [`docs/requirements.md`](docs/requirements.md) | Dependensi yang dibutuhkan |
| Instalasi | [`docs/installation.md`](docs/installation.md) | Cara memasang dan mengelola layanan |
| Tinjauan berkas | [`docs/file-overview.md`](docs/file-overview.md) | Deskripsi setiap berkas di repositori |
| Konfigurasi | [`docs/config.md`](docs/config.md) | Semua properti `Config.qml` |
| Contoh konfigurasi lengkap | [`docs/full-config.md`](docs/full-config.md) | Contoh lengkap `Config.qml` |
| Preset | [`docs/presets.md`](docs/presets.md) | Preset high/medium/low dan cara mengganti |
| Matugen | [`docs/matugen.md`](docs/matugen.md) | Warna dinamis dengan Matugen |
| cava.conf | [`docs/cava.md`](docs/cava.md) | Konfigurasi backend audio cava |
| Troubleshooting | [`docs/troubleshooting.md`](docs/troubleshooting.md) | Masalah umum dan solusinya |
| Tentang | [`docs/about.md`](docs/about.md) | Tentang WaveShell dan fitur utamanya |

---

## Tentang

WaveShell adalah audio visualizer ringan untuk Quickshell di Wayland. Tampilkan waveform reaktif di tepi layar, didorong oleh audio realtime dari cava. Dilengkapi 3 preset (high/medium/low), integrasi Matugen untuk warna dinamis, dan autostart melalui systemd. Lihat detail lengkap di [`docs/about.md`](docs/about.md).
