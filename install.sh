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

echo "==> Checking dependencies..."

MISSING=0

if ! have_cmd quickshell; then
    echo "ERROR: 'quickshell' not found in PATH."
    echo "       Install Quickshell first (https://quickshell.outfoxxed.me/)."
    MISSING=1
fi

if ! have_cmd cava; then
    echo "ERROR: 'cava' not found in PATH."
    echo "       Install cava first (https://github.com/karlstav/cava)."
    MISSING=1
fi

if [ "$MISSING" -ne 0 ]; then
    echo
    echo "Installation cancelled because required dependencies are not met."
    exit 1
fi

# matugen optional (used for dynamic color palette).
MATUGEN_AVAILABLE=0
if have_cmd matugen; then
    MATUGEN_AVAILABLE=1
else
    echo
    echo "WARNING: 'matugen' not found in PATH."
    echo "            Dynamic colors (palette) will not work until matugen is installed."
    echo "            Installation will still proceed, and a placeholder colors.json file will be created."
    echo
    read -rp "Try to install matugen automatically now? [y/N] (skip if you want to install it yourself later): " install_matugen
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
                echo "Unable to detect package manager. Install matugen manually."
                echo "See: https://github.com/InioX/matugen"
            fi
            if have_cmd matugen; then
                MATUGEN_AVAILABLE=1
                echo "matugen installed successfully."
            else
                echo "matugen is still not available. You can install it later and run 'matugen apply <image>'."
            fi
            ;;
        *)
            echo "Skipped. Install matugen yourself later if desired."
            ;;
    esac
fi

echo "==> Dependencies ready."

# ------------------------------------------------------------
# Create directories
# ------------------------------------------------------------

mkdir -p "$INSTALL_DIR"
mkdir -p "$SERVICE_DIR"

# ------------------------------------------------------------
# Copy WaveShell files
# ------------------------------------------------------------

echo "==> Copying WaveShell files..."

cp "$SOURCE_DIR/shell.qml" \
   "$SOURCE_DIR/WaveShell.qml" \
   "$SOURCE_DIR/WaveShellWindow.qml" \
   "$SOURCE_DIR/PaletteAdapter.qml" \
   "$SOURCE_DIR/cava.conf" \
   "$INSTALL_DIR/"

# ------------------------------------------------------------
# Matugen integration
# ------------------------------------------------------------

echo "==> Configuring Matugen integration..."

# Ensure matugen cache directory exists (used by PaletteAdapter).
mkdir -p "$HOME/.cache/matugen"

# Create sample colors.json if it doesn't exist, so PaletteAdapter
# does not fail on first run before matugen is run.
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
    echo "==> Sample matugen colors.json created at ~/.cache/matugen/colors.json"
fi

if [ "$MATUGEN_AVAILABLE" -eq 1 ]; then
    echo "==> matugen is available. Run 'matugen apply <image>' to set the real palette."
else
    echo "==> matugen is not yet available. Placeholder palette will be used until matugen is installed and run."
fi

# ------------------------------------------------------------
# Create systemd user service
# ------------------------------------------------------------

echo "==> Creating systemd service..."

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

echo "==> Reloading user systemd..."

systemctl --user daemon-reload

# ------------------------------------------------------------
# Enable at login
# ------------------------------------------------------------

echo "==> Enabling WaveShell..."

systemctl --user enable waveshell.service

# ------------------------------------------------------------
# Start now
# ------------------------------------------------------------

echo "==> Starting WaveShell..."

systemctl --user restart waveshell.service

# ------------------------------------------------------------
# Preset selection (after install)
# ------------------------------------------------------------

DEFAULT_PRESET="medium"
SELECTED_PRESET="$DEFAULT_PRESET"

if [ -t 0 ]; then
    opts=("high" "medium" "low")
    desc=("Energetic, punchy, bass-heavy (high reactivity)" "Balanced, all-around (default)" "Smooth, ambient, light (low reactivity)")
    sel=1

    echo
    echo "Choose visualizer preset (arrow keys / Enter):"

    # hide cursor
    echo -ne "\033[?25l"

    draw_menu() {
        for i in "${!opts[@]}"; do
            if [ "$i" -eq "$sel" ]; then
                printf "  > %s - %s\n" "${opts[$i]}" "${desc[$i]}"
            else
                printf "    %s - %s\n" "${opts[$i]}" "${desc[$i]}"
            fi
        done
    }

    draw_menu

    while true; do
        read -s -n 1 key
        if [[ $key == $'\x1b' ]]; then
            read -s -n 2 rest
            case "$rest" in
                '[A') ((sel--)); [ "$sel" -lt 0 ] && sel=$((${#opts[@]} - 1)) ;;
                '[B') ((sel++)); [ "$sel" -ge ${#opts[@]} ] && sel=0 ;;
            esac
            echo -ne "\033[${#opts[@]}A"
            draw_menu
        elif [[ $key == '' || $key == $'\n' ]]; then
            break
        fi
    done

    # show cursor
    echo -ne "\033[?25h"

    SELECTED_PRESET="${opts[$sel]}"
    echo
    echo "==> Selected preset: $SELECTED_PRESET"
else
    echo "==> Non-interactive, using default preset: $DEFAULT_PRESET"
fi

echo "==> Installing preset: $SELECTED_PRESET..."

# Copy all presets so user can switch later.
cp "$PRESETS_DIR/Config-high.qml" \
   "$PRESETS_DIR/Config-medium.qml" \
   "$PRESETS_DIR/Config-low.qml" \
   "$INSTALL_DIR/"

# Enable selected preset as Config.qml.
cp "$PRESETS_DIR/Config-${SELECTED_PRESET}.qml" "$INSTALL_DIR/Config.qml"

echo "==> Restarting WaveShell with selected preset..."
systemctl --user restart waveshell.service

echo
echo "=========================================="
echo " WaveShell installed successfully!"
echo "=========================================="
echo
echo "Selected preset: $SELECTED_PRESET"
echo
echo "Files:"
echo "  $INSTALL_DIR"
echo "  Available presets: high, medium, low"
echo
echo "Service:"
echo "  waveshell.service"
echo
echo "Visualizer will automatically start when graphical session"
echo "starts."
echo
echo "Matugen:"
echo "  Palette read from ~/.cache/matugen/colors.json"
if [ "$MATUGEN_AVAILABLE" -eq 1 ]; then
    echo "  Run 'matugen apply <image>' to update colors directly."
else
    echo "  Install matugen first, then run 'matugen apply <image>'."
fi
echo
echo "Change preset:"
echo "  ./switch-preset.sh"
echo "  or"
echo "  cp \$INSTALL_DIR/Config-<preset>.qml \$INSTALL_DIR/Config.qml"
echo "  systemctl --user restart waveshell"
echo
echo "Check status:"
echo "  systemctl --user status waveshell"
echo
echo "Stop:"
echo "  systemctl --user stop waveshell"
echo
echo "Disable autostart:"
echo "  systemctl --user disable waveshell"
echo
