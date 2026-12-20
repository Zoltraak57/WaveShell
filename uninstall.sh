#!/usr/bin/env bash

set -e

INSTALL_DIR="$HOME/.config/quickshell/waveshell"
SERVICE_DIR="$HOME/.config/systemd/user"
SERVICE_NAME="waveshell.service"

echo "==> Uninstalling WaveShell..."

# ------------------------------------------------------------
# Stop & disable systemd user service
# ------------------------------------------------------------

if systemctl --user list-unit-files | grep -q "^$SERVICE_NAME"; then
    echo "==> Stopping and disabling $SERVICE_NAME..."
    systemctl --user disable --now "$SERVICE_NAME" 2>/dev/null || true
else
    echo "==> Service $SERVICE_NAME not found, skipping."
fi

# ------------------------------------------------------------
# Remove service file
# ------------------------------------------------------------

if [ -f "$SERVICE_DIR/$SERVICE_NAME" ]; then
    echo "==> Removing $SERVICE_DIR/$SERVICE_NAME..."
    rm -f "$SERVICE_DIR/$SERVICE_NAME"
else
    echo "==> Service file not found, skipping."
fi

# ------------------------------------------------------------
# Remove WaveShell files
# ------------------------------------------------------------

if [ -d "$INSTALL_DIR" ]; then
    echo "==> Removing $INSTALL_DIR..."
    rm -rf "$INSTALL_DIR"
else
    echo "==> Install dir not found, skipping."
fi

# ------------------------------------------------------------
# Reload systemd
# ------------------------------------------------------------

echo "==> Reloading user systemd..."
systemctl --user daemon-reload 2>/dev/null || true

echo
echo "=========================================="
echo " WaveShell berhasil di-uninstall."
echo "=========================================="
echo
echo "Dihapus:"
echo "  $INSTALL_DIR"
echo "  $SERVICE_DIR/$SERVICE_NAME"
echo
