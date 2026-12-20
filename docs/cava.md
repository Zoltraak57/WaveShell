# Konfigurasi `cava.conf`

WaveShell launches `cava -p cava.conf` internally to get raw spectrum data —
this file controls how `cava` captures and pre-processes audio, **before** it
ever reaches `Config.qml`'s tuning knobs. You generally don't need to touch
this, but it's here if you want to change the audio source or cava's own
smoothing.

```ini
[general]
framerate = 60              # How many frames per second cava outputs. Matches WaveShell's redraw rate.
bars = 64                   # Number of frequency bars cava computes internally (raw resolution).
autosens = 1                # 1 = cava automatically adjusts sensitivity to avoid clipping; 0 = fixed.
lower_cutoff_freq = 25      # Lowest frequency (Hz) included in the analysis.
higher_cutoff_freq = 18000  # Highest frequency (Hz) included in the analysis.
sleep_timer = 0             # Seconds of silence before cava sleeps to save CPU (0 = never sleep).

[input]
method = pipewire           # Audio backend. pipewire is required for the default setup.
source = auto                # Audio source to capture; "auto" picks the default sink monitor.
sample_rate = 48000          # Sample rate cava reads audio at.
sample_bits = 16             # Bit depth of captured audio.
channels = mono              # mono or stereo capture.
mono_option = average         # How stereo is downmixed to mono (average/left/right), when channels=mono.

[output]
method = raw                 # Output raw ASCII data instead of drawing cava's own terminal UI.
raw_target = /dev/stdout     # Where cava writes frame data — WaveShell.qml reads this via its Process's stdout.
data_format = ascii           # Format of the raw output values.
ascii_max_range = 1000        # Maximum value of each ASCII bar sample (used to normalize in WaveShell.qml).
bar_delimiter = 32            # ASCII code separating bar values within a frame (32 = space).
frame_delimiter = 10          # ASCII code separating frames (10 = newline).

[smoothing]
noise_reduction = 8           # Cava's own noise gate / smoothing (0–100). Higher = smoother, less noisy input.
monstercat = 0                # Monstercat-style bar smoothing filter (0 = off).
waves = 0                     # Wave-based smoothing filter (0 = off).
```

> ⚠️ Don't change `method = raw`, `data_format = ascii`, `bar_delimiter`, or
> `frame_delimiter` — `WaveShell.qml`'s `SplitParser` is written specifically
> to parse this raw ASCII, space-delimited, newline-framed format. Changing
> these will break parsing.
>
> Safe to tweak: `bars`, `framerate`, `autosens`, `lower_cutoff_freq`,
> `higher_cutoff_freq`, `source`, and everything under `[smoothing]`.
