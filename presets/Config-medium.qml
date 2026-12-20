
import QtQuick

QtObject {

    // ============================================================
    // PRESET: MEDIUM
    // Balanced, all-around responsive visualizer.
    // ============================================================

    // POSITION
    readonly property string position: "bottom"
    readonly property string alignment: "center"
    readonly property int margin: 0

    // SIZE
    readonly property int visualizerWidth: 700
    readonly property int visualizerHeight: 100
    readonly property real maximumHeight: 50
    readonly property real minimumHeight: 0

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
    readonly property int barCount: 64

    // OVERALL AUDIO SENSITIVITY
    readonly property real sensitivity: 1.5

    // AUDIO RESPONSE
    readonly property real attack: 0.035
    readonly property real decay: 0.10
    readonly property real smoothing: 0.035

    // FREQUENCY BALANCE
    readonly property real bassBoost: 1.70
    readonly property real midBoost: 1.00
    readonly property real highBoost: 1.70

    // RIDGES / WAVE SHAPE
    readonly property real ridgeSharpness: 1.70
    readonly property real waveSmooth: 0.04

    // TRANSIENT / BEAT REACTION
    readonly property real beatSensitivity: 1.00
    readonly property real beatDecay: 0.11

    // SPECTRUM MAPPING
    readonly property real frequencyCurve: 0.82
    readonly property real centerBassWeight: 0.45
    readonly property real centerBassEnergy: 0.35
    readonly property real edgeHighWeight: 1.00

    // TRANSIENT FREQUENCY WEIGHTS
    readonly property real bassTransientWeight: 1.50
    readonly property real midTransientWeight: 1.20
    readonly property real highTransientWeight: 0.90

    readonly property real transientThreshold: 0.018
    readonly property real transientMultiplier: 7.50
    readonly property real beatPulseStrength: 0.65
}
