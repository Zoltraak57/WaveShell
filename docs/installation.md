# Installation

```bash
git clone https://github.com/Zoltraak57/WaveShell.git
cd WaveShell
./install.sh
```

`install.sh` will:

1. Copy `shell.qml`, `Config.qml`, `WaveShell.qml`, `WaveShellWindow.qml`, and `cava.conf` into `~/.config/quickshell/waveshell/`.
2. Create a `systemd --user` service at `~/.config/systemd/user/waveshell.service` that runs `quickshell -c waveshell`.
3. Reload the systemd user daemon, enable the service (autostart on login), and start it immediately.

The installer will prompt you to choose a preset (`high`, `medium`, or `low`) and will check that `quickshell` and `cava` are installed before proceeding.

### Quick install via curl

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
