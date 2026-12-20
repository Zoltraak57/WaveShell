
import QtQuick

QtObject {

    // ============================================================
    // PRESET: HIGH
    // Energetic, punchy, bass-heavy, very reactive.
    // ============================================================

    // POSITION
    readonly property string position: "bottom"
    readonly property string alignment: "center"
    readonly property int margin: 0

    // SIZE
    readonly property int visualizerWidth: 900
    readonly property int visualizerHeight: 120
    readonly property real maximumHeight: 70
    readonly property real minimumHeight: 2

    // DYNAMIC PALETTE (Matugen)
    readonly property bool usePalette: true
    readonly property string paletteFile: "~/.cache/matugen/colors.json"
    readonly property var paletteKeys: [
        "primary",
        "secondary",
        "tertiary"
    ]

    // COLOR
    readonly property color visualizerColor: "#ffffff"

    // SPECTRUM
    readonly property int barCount: 80

    // OVERALL AUDIO SENSITIVITY
    readonly property real sensitivity: 2.0

    // AUDIO RESPONSE
    readonly property real attack: 0.015
    readonly property real decay: 0.05
    readonly property real smoothing: 0.02

    // FREQUENCY BALANCE
    readonly property real bassBoost: 2.0
    readonly property real midBoost: 1.0
    readonly property real highBoost: 2.0

    // RIDGES / WAVE SHAPE
    readonly property real ridgeSharpness: 2.0
    readonly property real waveSmooth: 0.02

    // TRANSIENT / BEAT REACTION
    readonly property real beatSensitivity: 1.5
    readonly property real beatDecay: 0.08

    // SPECTRUM MAPPING
    readonly property real frequencyCurve: 0.70
    readonly property real centerBassWeight: 0.60
    readonly property real centerBassEnergy: 0.50
    readonly property real edgeHighWeight: 1.20

    // TRANSIENT FREQUENCY WEIGHTS
    readonly property real bassTransientWeight: 1.80
    readonly property real midTransientWeight: 1.40
    readonly property real highTransientWeight: 1.00

    readonly property real transientThreshold: 0.012
    readonly property real transientMultiplier: 9.00
    readonly property real beatPulseStrength: 0.80
}
