#!/usr/bin/env bash

set -e

# ------------------------------------------------------------
# Support running via curl | bash
# If the script file isn't available locally (piped from curl),
# download all needed project files to a temp directory first.
# ------------------------------------------------------------

SCRIPT_SOURCE="${BASH_SOURCE[0]}"
SCRIPT_DIR="$(cd "$(dirname "${SCRIPT_SOURCE}")" 2>/dev/null && pwd)"

if [ -z "${SCRIPT_DIR}" ] || [ ! -f "${SCRIPT_DIR}/install.sh" ]; then
    echo "==> Detected curl|bash runner. Downloading WaveShell files to temp directory..."
    TMPDIR="$(mktemp -d)"
    trap 'rm -rf "${TMPDIR}"' EXIT

    RAW_BASE="https://raw.githubusercontent.com/Zoltraak57/WaveShell/main"

    for f in shell.qml WaveShell.qml WaveShellWindow.qml PaletteAdapter.qml cava.conf \
             presets/Config-high.qml presets/Config-medium.qml presets/Config-low.qml; do
        mkdir -p "${TMPDIR}/$(dirname "${f}")"
        curl -fsSL "${RAW_BASE}/${f}" -o "${TMPDIR}/${f}"
    done

    cd "${TMPDIR}"
    SCRIPT_DIR="${TMPDIR}"
fi

SOURCE_DIR="${SCRIPT_DIR}"
INSTALL_DIR="$HOME/.config/quickshell/waveshell"
SERVICE_DIR="$HOME/.config/systemd/user"
PRESETS_DIR="$SOURCE_DIR/presets"

# ------------------------------------------------------------
# Helpers
# ------------------------------------------------------------

have_cmd() {
    command -v "$1" >/dev/null 2>&1
}

# ------------------------------------------------------------
# Dependency checks
# ------------------------------------------------------------

echo "==> Memeriksa dependensi..."

MISSING=0

if ! have_cmd quickshell; then
    echo "ERROR: 'quickshell' tidak ditemukan di PATH."
    echo "       Pasang Quickshell terlebih dahulu (https://quickshell.outfoxxed.me/)."
    MISSING=1
fi

if ! have_cmd cava; then
    echo "ERROR: 'cava' tidak ditemukan di PATH."
    echo "       Pasang cava terlebih dahulu (https://github.com/karlstav/cava)."
    MISSING=1
fi

if [ "$MISSING" -ne 0 ]; then
    echo
    echo "Installasi dibatalkan karena dependensi wajib belum terpenuhi."
    exit 1
fi

# matugen opsional (digunakan untuk palet warna dinamis).
MATUGEN_AVAILABLE=0
if have_cmd matugen; then
    MATUGEN_AVAILABLE=1
else
    echo
    echo "PERINGATAN: 'matugen' tidak ditemukan di PATH."
    echo "            Warna dinamis (palette) tidak akan berfungsi sampai matugen terpasang."
    echo "            Instalasi akan tetap dilanjutkan, dan berkas placeholder colors.json akan dibuat."
    echo
    read -rp "Coba pasang matugen otomatis sekarang? [y/N] (lewati jika ingin pasang sendiri nanti): " install_matugen
    case "$install_matugen" in
        y|Y)
            if have_cmd pacman; then
                sudo pacman -S --needed matugen || true
            elif have_cmd apt; then
                sudo apt update && sudo apt install -y matugen || true
            elif have_cmd dnf; then
                sudo dnf install -y matugen || true
            elif have_cmd zypper; then
                sudo zypper install -y matugen || true
            elif have_cmd apk; then
                sudo apk add matugen || true
            elif have_cmd brew; then
                brew install matugen || true
            else
                echo "Tidak dapat mendeteksi manajer paket. Pasang matugen secara manual."
                echo "Lihat: https://github.com/InioX/matugen"
            fi
            if have_cmd matugen; then
                MATUGEN_AVAILABLE=1
                echo "matugen berhasil dipasang."
            else
                echo "matugen tetap tidak tersedia. Anda dapat memasangnya nanti dan menjalankan 'matugen apply <gambar>'."
            fi
            ;;
        *)
            echo "Dilewati. Pasang matugen sendiri nanti jika diinginkan."
            ;;
    esac
fi

echo "==> Dependensi siap."

# ------------------------------------------------------------
# Create directories
# ------------------------------------------------------------

mkdir -p "$INSTALL_DIR"
mkdir -p "$SERVICE_DIR"

# ------------------------------------------------------------
# Copy WaveShell files
# ------------------------------------------------------------

echo "==> Menyalin berkas WaveShell..."

cp "$SOURCE_DIR/shell.qml" \
   "$SOURCE_DIR/WaveShell.qml" \
   "$SOURCE_DIR/WaveShellWindow.qml" \
   "$SOURCE_DIR/PaletteAdapter.qml" \
   "$SOURCE_DIR/cava.conf" \
   "$INSTALL_DIR/"

# ------------------------------------------------------------
# Preset selection
# ------------------------------------------------------------

DEFAULT_PRESET="medium"
SELECTED_PRESET="$DEFAULT_PRESET"

if [ -t 0 ]; then
    echo
    echo "Pilih preset visualizer:"
    echo "  1) high    - Energetic, punchy, bass-heavy (reaktif tinggi)"
    echo "  2) medium  - Seimbang, all-around (default)"
    echo "  3) low     - Halus, ambient, ringan (reaktif rendah)"
    echo
    read -rp "Pilihan [1-3] (default 2): " choice
    case "$choice" in
        1) SELECTED_PRESET="high" ;;
        3) SELECTED_PRESET="low" ;;
        2|"") SELECTED_PRESET="medium" ;;
        *) echo "Pilihan tidak valid, menggunakan default: medium"; SELECTED_PRESET="medium" ;;
    esac
else
    echo "==> Non-interaktif, menggunakan preset default: $DEFAULT_PRESET"
fi

echo "==> Memasang preset: $SELECTED_PRESET..."

# Copy all presets so user can switch later.
cp "$PRESETS_DIR/Config-high.qml" \
   "$PRESETS_DIR/Config-medium.qml" \
   "$PRESETS_DIR/Config-low.qml" \
   "$INSTALL_DIR/"

# Aktifkan preset yang dipilih sebagai Config.qml.
cp "$PRESETS_DIR/Config-${SELECTED_PRESET}.qml" "$INSTALL_DIR/Config.qml"

# ------------------------------------------------------------
# Matugen integration
# ------------------------------------------------------------

echo "==> Mengonfigurasi integrasi Matugen..."

# Pastikan direktori cache matugen ada (digunakan oleh PaletteAdapter).
mkdir -p "$HOME/.cache/matugen"

# Buat berkas contoh colors.json jika belum ada, agar PaletteAdapter
# tidak gagal saat pertama kali dijalankan sebelum matugen dijalankan.
if [ ! -f "$HOME/.cache/matugen/colors.json" ]; then
    cat > "$HOME/.cache/matugen/colors.json" <<'EOF'
{
  "colors": {
    "default": {
      "primary": "#d0bcff",
      "secondary": "#ccc2dc",
      "tertiary": "#efb8c8"
    }
  }
}
EOF
    echo "==> Berkas contoh matugen colors.json dibuat di ~/.cache/matugen/colors.json"
fi

if [ "$MATUGEN_AVAILABLE" -eq 1 ]; then
    echo "==> matugen tersedia. Jalankan 'matugen apply <gambar>' untuk menetapkan palet asli."
else
    echo "==> matugen belum tersedia. Palet placeholder akan digunakan sampai matugen dipasang dan dijalankan."
fi

# ------------------------------------------------------------
# Create systemd user service
# ------------------------------------------------------------

echo "==> Membuat systemd service..."

cat > "$SERVICE_DIR/waveshell.service" <<EOF
[Unit]
Description=WaveShell Quickshell Visualizer
After=graphical-session.target
Wants=graphical-session.target

[Service]
Type=simple
ExecStart=/usr/bin/quickshell -c waveshell
Restart=on-failure
RestartSec=2

[Install]
WantedBy=graphical-session.target
EOF

# ------------------------------------------------------------
# Reload systemd
# ------------------------------------------------------------

echo "==> Me-reload user systemd..."

systemctl --user daemon-reload

# ------------------------------------------------------------
# Enable at login
# ------------------------------------------------------------

echo "==> Mengaktifkan WaveShell..."

systemctl --user enable waveshell.service

# ------------------------------------------------------------
# Start now
# ------------------------------------------------------------

echo "==> Memulai WaveShell..."

systemctl --user restart waveshell.service

echo
echo "=========================================="
echo " WaveShell terinstal dengan sukses!"
echo "=========================================="
echo
echo "Preset terpilih: $SELECTED_PRESET"
echo
echo "Files:"
echo "  $INSTALL_DIR"
echo "  Preset tersedia: high, medium, low"
echo
echo "Service:"
echo "  waveshell.service"
echo
echo "Visualizer akan otomatis mulai saat sesi"
echo "grafis dimulai."
echo
echo "Matugen:"
echo "  Palet dibaca dari ~/.cache/matugen/colors.json"
if [ "$MATUGEN_AVAILABLE" -eq 1 ]; then
    echo "  Jalankan 'matugen apply <gambar>' untuk memperbarui warna secara langsung."
else
    echo "  Pasang matugen terlebih dahulu, lalu jalankan 'matugen apply <gambar>'."
fi
echo
echo "Ganti preset:"
echo "  ./switch-preset.sh"
echo "  atau"
echo "  cp \$INSTALL_DIR/Config-<preset>.qml \$INSTALL_DIR/Config.qml"
echo "  systemctl --user restart waveshell"
echo
echo "Cek status:"
echo "  systemctl --user status waveshell"
echo
echo "Hentikan:"
echo "  systemctl --user stop waveshell"
echo
echo "Matikan autostart:"
echo "  systemctl --user disable waveshell"
echo
