
import QtQuick

QtObject {

    // ============================================================
    // PRESET: LOW
    // Subtle, ambient, gentle visualizer.
    // ============================================================

    // POSITION
    readonly property string position: "top"
    readonly property string alignment: "center"
    readonly property int margin: 0

    // SIZE
    readonly property int visualizerWidth: 600
    readonly property int visualizerHeight: 60
    readonly property real maximumHeight: 30
    readonly property real minimumHeight: 1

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
    readonly property int barCount: 48

    // OVERALL AUDIO SENSITIVITY
    readonly property real sensitivity: 0.7

    // AUDIO RESPONSE
    readonly property real attack: 0.05
    readonly property real decay: 0.20
    readonly property real smoothing: 0.06

    // FREQUENCY BALANCE
    readonly property real bassBoost: 1.20
    readonly property real midBoost: 0.90
    readonly property real highBoost: 1.20

    // RIDGES / WAVE SHAPE
    readonly property real ridgeSharpness: 1.30
    readonly property real waveSmooth: 0.10

    // TRANSIENT / BEAT REACTION
    readonly property real beatSensitivity: 0.60
    readonly property real beatDecay: 0.25

    // SPECTRUM MAPPING
    readonly property real frequencyCurve: 0.90
    readonly property real centerBassWeight: 0.30
    readonly property real centerBassEnergy: 0.20
    readonly property real edgeHighWeight: 0.80

    // TRANSIENT FREQUENCY WEIGHTS
    readonly property real bassTransientWeight: 1.00
    readonly property real midTransientWeight: 0.80
    readonly property real highTransientWeight: 0.60

    readonly property real transientThreshold: 0.030
    readonly property real transientMultiplier: 4.00
    readonly property real beatPulseStrength: 0.40
}
