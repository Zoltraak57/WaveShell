#!/usr/bin/env bash

set -e

INSTALL_DIR="$HOME/.config/quickshell/waveshell"

echo "==> WaveShell Preset Switcher"
echo

# Daftar preset yang tersedia.
PRESETS=("high" "medium" "low")

echo "Preset yang tersedia:"
echo "  1) high    - Energetic, punchy, bass-heavy (reaktif tinggi)"
echo "  2) medium  - Seimbang, all-around (default)"
echo "  3) low     - Halus, ambient, ringan (reaktif rendah)"
echo

if [ ! -d "$INSTALL_DIR" ]; then
    echo "ERROR: Direktori instalasi tidak ditemukan: $INSTALL_DIR"
    echo "       Pastikan WaveShell telah diinstal dengan ./install.sh"
    exit 1
fi

if [ -t 0 ]; then
    read -rp "Pilih preset [1-3]: " choice
else
    echo "ERROR: Tidak dapat membaca input interaktif. Jalankan di terminal."
    exit 1
fi

case "$choice" in
    1) SELECTED="high" ;;
    2) SELECTED="medium" ;;
    3) SELECTED="low" ;;
    *)
        echo "Pilihan tidak valid."
        exit 1
        ;;
esac

SOURCE_PRESET="$INSTALL_DIR/Config-${SELECTED}.qml"
TARGET_CONFIG="$INSTALL_DIR/Config.qml"

if [ ! -f "$SOURCE_PRESET" ]; then
    echo "ERROR: Berkas preset tidak ditemukan: $SOURCE_PRESET"
    echo "       Salin semua preset terlebih dahulu dengan ./install.sh"
    exit 1
fi

echo "==> Mengaktifkan preset: $SELECTED"
cp "$SOURCE_PRESET" "$TARGET_CONFIG"

echo "==> Me-restart layanan WaveShell..."
systemctl --user restart waveshell.service

echo
echo "Preset '$SELECTED' aktif. Warna akan diperbarui otomatis"
echo "jika ~/.cache/matugen/colors.json telah tersedia."
echo
echo "Cek status:"
echo "  systemctl --user status waveshell"
