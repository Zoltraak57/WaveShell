# WaveShell

[English](README.md) | **Bahasa Indonesia**

WaveShell adalah widget audio visualizer ringan dan click-through untuk [Quickshell](https://quickshell.outfoxxed.me/) di Wayland. WaveShell menggambar waveform atau ridge spektrum yang reaktif di tepi layar menggunakan data audio real-time dari [`cava`](https://github.com/karlstav/cava).

<p align="center">
  <a href="https://github.com/Zoltraak57"><img src="https://img.shields.io/badge/Maintainer-Zoltraak57-blue.svg" alt="Maintainer"></a>
  <a href="https://github.com/Zoltraak57/WaveShell"><img src="https://img.shields.io/badge/Code-QML-blue.svg" alt="Code QML"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-GPLv3-blue.svg" alt="Lisensi GPLv3"></a>
</p>

## Pratinjau

<table>
  <tr>
    <td align="center" width="33%">
      <strong>High</strong><br>
      <img src="images/preset-high.png" width="100%" alt="Preset high WaveShell"><br>
      <sub>Energik, punchy, dominan bass</sub>
    </td>
    <td align="center" width="33%">
      <strong>Medium</strong> (default)<br>
      <img src="images/preset-medium.png" width="100%" alt="Preset medium WaveShell"><br>
      <sub>Seimbang untuk pemakaian sehari-hari</sub>
    </td>
    <td align="center" width="33%">
      <strong>Low</strong><br>
      <img src="images/preset-low.png" width="100%" alt="Preset low WaveShell"><br>
      <sub>Halus, ambient, ringan</sub>
    </td>
  </tr>
</table>

## Fitur

- Visualizer waveform real-time dari audio sistem melalui PipeWire dan `cava`.
- Overlay click-through yang tidak menghalangi klik di belakangnya.
- Satu overlay untuk setiap monitor, dibuat otomatis.
- Tiga preset: High, Medium (default), dan Low.
- Warna dinamis dari palet Matugen (opsional).
- Berjalan sebagai layanan `systemd --user` dan otomatis restart jika gagal.
- Sensitivitas, boost frekuensi, smoothing, decay, dan respons beat bisa diatur.

## Persyaratan

- [Quickshell](https://quickshell.outfoxxed.me/)
- [`cava`](https://github.com/karlstav/cava)
- PipeWire
- Wayland compositor dengan dukungan layer-shell (Hyprland, Sway, dll.)
- `systemd --user`

Matugen bersifat opsional. Lihat [`docs/requirements.md`](docs/requirements.md) untuk detailnya.

## Instalasi

### Instalasi cepat

```bash
curl -fsSL https://raw.githubusercontent.com/Zoltraak57/WaveShell/main/install.sh | bash
```

### Instalasi manual

```bash
git clone https://github.com/Zoltraak57/WaveShell.git
cd WaveShell
./install.sh
```

Pemasang akan memeriksa `quickshell` dan `cava`, meminta pilihan preset (default: `medium`), menyalin berkas ke `~/.config/quickshell/waveshell/`, lalu membuat layanan systemd user `waveshell.service`.

### Mengganti preset

Setelah instalasi, jalankan:

```bash
curl -fsSL https://raw.githubusercontent.com/Zoltraak57/WaveShell/main/install.sh | bash -s -- --switch-preset
```

Atau, jika sudah meng-clone repositori:

```bash
./switch-preset.sh
```

Pilih `1` (High), `2` (Medium), atau `3` (Low), lalu tekan Enter. Layanan akan restart dengan preset yang dipilih.

## Mengelola layanan

```bash
systemctl --user status waveshell    # cek status dan log
systemctl --user stop waveshell      # hentikan WaveShell
systemctl --user restart waveshell   # restart setelah mengubah konfigurasi
systemctl --user disable waveshell   # matikan autostart
```

## Uninstalasi

```bash
systemctl --user disable --now waveshell
rm -rf ~/.config/quickshell/waveshell
rm ~/.config/systemd/user/waveshell.service
systemctl --user daemon-reload
```

Atau jalankan uninstaller bawaan dari direktori repositori:

```bash
./uninstall.sh
```

## Dokumentasi

Dokumentasi detail tersedia dalam bahasa Inggris.

| Topik | Berkas | Deskripsi |
| --- | --- | --- |
| Cara kerja | [`docs/overview.md`](docs/overview.md) | Alur data dan arsitektur |
| Persyaratan | [`docs/requirements.md`](docs/requirements.md) | Dependensi yang dibutuhkan |
| Instalasi | [`docs/installation.md`](docs/installation.md) | Cara memasang dan mengelola layanan |
| Tinjauan berkas | [`docs/file-overview.md`](docs/file-overview.md) | Deskripsi setiap berkas di repositori |
| Konfigurasi | [`docs/config.md`](docs/config.md) | Semua properti `Config.qml` |
| Contoh konfigurasi lengkap | [`docs/full-config.md`](docs/full-config.md) | Contoh lengkap `Config.qml` |
| Preset | [`docs/presets.md`](docs/presets.md) | Preset High, Medium, dan Low serta cara menggantinya |
| Matugen | [`docs/matugen.md`](docs/matugen.md) | Warna dinamis dengan Matugen |
| Konfigurasi cava | [`docs/cava.md`](docs/cava.md) | Konfigurasi backend audio |
| Troubleshooting | [`docs/troubleshooting.md`](docs/troubleshooting.md) | Masalah umum dan solusinya |
| Tentang | [`docs/about.md`](docs/about.md) | Gambaran proyek dan fitur utama |

## Lisensi

WaveShell dilisensikan di bawah [GNU General Public License v3.0](LICENSE). Kamu bebas menggunakan, mempelajari, membagikan, dan memodifikasinya sesuai ketentuan lisensi tersebut. Teks lengkapnya ada di [`LICENSE`](LICENSE).
