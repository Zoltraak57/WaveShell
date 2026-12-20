#!/usr/bin/env bash
# Copyright (C) 2026 Zoltraak57
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, either version 3 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program.  If not, see <https://www.gnu.org/licenses/>.

set -e

# ------------------------------------------------------------
# Handle --switch-preset when piped via curl|bash
# Stdin is consumed by the pipe, so re-download to a file and
# re-exec with /dev/tty as stdin for the interactive preset menu.
# ------------------------------------------------------------

if [ "${1:-}" = "--switch-preset" ] || [ "${1:-}" = "switch-preset" ]; then
    if [ ! -t 0 ] && [ "${WAVESHELL_PRESET_REEXEC:-}" != "1" ]; then
        export WAVESHELL_PRESET_REEXEC=1
        TMPDIR="$(mktemp -d)"
        trap 'rm -rf "${TMPDIR}"' EXIT
        curl -fsSL "https://raw.githubusercontent.com/Zoltraak57/WaveShell/main/install.sh" -o "${TMPDIR}/install.sh"
        exec bash "${TMPDIR}/install.sh" "$1" < /dev/tty
    fi
fi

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

switch_preset() {
    echo "==> WaveShell Preset Switcher"
    echo
    echo "Available presets:"
    echo "  1) high    - Energetic, punchy, bass-heavy (high reactivity)"
    echo "  2) medium  - Balanced, all-around (default)"
    echo "  3) low     - Smooth, ambient, light (low reactivity)"
    echo

    if [ ! -d "$INSTALL_DIR" ]; then
        echo "ERROR: Installation directory not found: $INSTALL_DIR"
        echo "       Make sure WaveShell is installed with ./install.sh"
        exit 1
    fi

    if [ -t 0 ]; then
        read -rp "Choose preset [1-3]: " choice
    else
        echo "ERROR: Cannot read interactive input. Run in a terminal."
        exit 1
    fi

    case "$choice" in
        1) SELECTED="high" ;;
        2) SELECTED="medium" ;;
        3) SELECTED="low" ;;
        *)
            echo "Invalid choice."
            exit 1
            ;;
    esac

    SOURCE_PRESET="$INSTALL_DIR/Config-${SELECTED}.qml"
    TARGET_CONFIG="$INSTALL_DIR/Config.qml"

    if [ ! -f "$SOURCE_PRESET" ]; then
        echo "ERROR: Preset file not found: $SOURCE_PRESET"
        echo "       Copy all presets first with ./install.sh"
        exit 1
    fi

    echo "==> Activating preset: $SELECTED"
    cp "$SOURCE_PRESET" "$TARGET_CONFIG"

    echo "==> Restarting WaveShell service..."
    systemctl --user restart waveshell.service

    echo
    echo "Preset '$SELECTED' is now active. Colors will update automatically"
    echo "if ~/.cache/matugen/colors.json is available."
    echo
    echo "Check status:"
    echo "  systemctl --user status waveshell"
}

# ------------------------------------------------------------
# Command handling
# ------------------------------------------------------------

case "${1:-}" in
    switch-preset|--switch-preset)
        switch_preset
        exit 0
        ;;
esac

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
    echo
    echo "Choose visualizer preset:"
    echo "  1) high    - Energetic, punchy, bass-heavy (high reactivity)"
    echo "  2) medium  - Balanced, all-around (default)"
    echo "  3) low     - Smooth, ambient, light (low reactivity)"
    echo
    read -rp "Choice [1-3] (default 2): " choice
    case "$choice" in
        1) SELECTED_PRESET="high" ;;
        3) SELECTED_PRESET="low" ;;
        2|"") SELECTED_PRESET="medium" ;;
        *) echo "Invalid choice, using default: medium"; SELECTED_PRESET="medium" ;;
    esac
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
echo "  ./install.sh --switch-preset"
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
