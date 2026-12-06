import SwiftUI

/// Generated from design-tokens/primitives.json — DO NOT EDIT MANUALLY.
///
/// Visibility is strictly `internal` to enforce DESIGN.md §2 & §7:
/// components and feature modules MUST NEVER reference raw primitives directly.
///
/// Provenance legend:
/// - [Observed]: Extracted from Electra showcase / visual references.
/// - [Proposed]: Proposed for Night Driving dark polarity or standard Apple Human Interface Guidelines scale.
internal enum ElectraPrimitives {

    internal struct ColorToken: Sendable, Equatable {
        let red: Double
        let green: Double
        let blue: Double
        let opacity: Double

        init(hex: UInt32, opacity: Double = 1.0) {
            self.red = Double((hex >> 16) & 0xFF) / 255.0
            self.green = Double((hex >> 8) & 0xFF) / 255.0
            self.blue = Double(hex & 0xFF) / 255.0
            self.opacity = opacity
        }

        var color: Color {
            Color(.sRGB, red: red, green: green, blue: blue, opacity: opacity)
        }
    }

    internal enum Colors {
        // Brand & Accent [Observed]
        static let brandTeal500 = ColorToken(hex: 0x45A3A9)
        static let brandTeal700 = ColorToken(hex: 0x2D6E76)
        static let brandTeal900 = ColorToken(hex: 0x0D242B)
        static let brandTeal100 = ColorToken(hex: 0xE0F0F2)
        static let brandTeal50 = ColorToken(hex: 0xE9F2F4)
        static let brandTeal200 = ColorToken(hex: 0xB2CDD0)
        static let accentMint400 = ColorToken(hex: 0x70F3B0)
        static let accentMint950 = ColorToken(hex: 0x071E25)
        static let accentOrange500 = ColorToken(hex: 0xF27D3D)

        // Sky Teal Scale [Proposed - Night Driving Dark Theme]
        static let skyTeal300 = ColorToken(hex: 0x92D1DA)
        static let skyTeal200 = ColorToken(hex: 0x7AD5DB)
        static let skyTeal100 = ColorToken(hex: 0xD2F2F6)
        static let skyTeal150 = ColorToken(hex: 0xCFE6F0)
        static let skyTeal800 = ColorToken(hex: 0x1E4D53)
        static let skyTeal900 = ColorToken(hex: 0x00363C)
        static let skyTeal950 = ColorToken(hex: 0x003739)

        // Light Neutrals [Observed]
        static let neutral0 = ColorToken(hex: 0xFFFFFF)
        static let neutral50 = ColorToken(hex: 0xF6F8F8)
        static let neutral100 = ColorToken(hex: 0xEEF2F2)
        static let neutral200 = ColorToken(hex: 0xE2E8E8)
        static let neutral400 = ColorToken(hex: 0x899294)
        static let neutral500 = ColorToken(hex: 0x5B6B70)
        static let neutral600 = ColorToken(hex: 0x545454)
        static let neutral900 = ColorToken(hex: 0x0E262E)

        // Dark Neutrals [Proposed - Night Driving Dark Theme]
        static let darkNeutral950 = ColorToken(hex: 0x091418)
        static let darkNeutral900 = ColorToken(hex: 0x0F1E24)
        static let darkNeutral850 = ColorToken(hex: 0x13242B)
        static let darkNeutral800 = ColorToken(hex: 0x172D34)
        static let darkNeutral750 = ColorToken(hex: 0x192D35)
        static let darkNeutral700 = ColorToken(hex: 0x223841)
        static let darkNeutral650 = ColorToken(hex: 0x243940)
        static let darkNeutral600 = ColorToken(hex: 0x263B43)
        static let darkNeutral400 = ColorToken(hex: 0x91A1A5)
        static let darkNeutral300 = ColorToken(hex: 0x9FB2B8)
        static let darkNeutral100 = ColorToken(hex: 0xE6F1F3)

        // Functional Palette [Observed / >= 4.5:1 contrast verified]
        static let green600 = ColorToken(hex: 0x2A8247)
        static let green700 = ColorToken(hex: 0x1F6E39)
        static let green100 = ColorToken(hex: 0xDCFCE7)
        static let amber700 = ColorToken(hex: 0xB45309)
        static let amber100 = ColorToken(hex: 0xFEF3C7)
        static let orange700 = ColorToken(hex: 0xC2410C)
        static let red600 = ColorToken(hex: 0xBA1A1A)
        static let red900 = ColorToken(hex: 0x93000A)
        static let red950 = ColorToken(hex: 0x690005)
        static let red200 = ColorToken(hex: 0xFFB4AB)
        static let red100 = ColorToken(hex: 0xFFDAD6)
        static let cyan700 = ColorToken(hex: 0x00696E)
    }

    internal enum Spacing {
        static let space0: CGFloat = 0
        static let space50: CGFloat = 4
        static let space100: CGFloat = 8
        static let space150: CGFloat = 12
        static let space200: CGFloat = 16
        static let space250: CGFloat = 20
        static let space300: CGFloat = 24
        static let space400: CGFloat = 32
        static let space600: CGFloat = 48
    }

    internal enum Radius {
        static let radius0: CGFloat = 0
        static let radius100: CGFloat = 8
        static let radius150: CGFloat = 12
        static let radius200: CGFloat = 16
        static let radius250: CGFloat = 20
        static let radius350: CGFloat = 28
        static let radiusFull: CGFloat = 9999
    }

    internal enum BorderWidth {
        static let width100: CGFloat = 1
        static let width200: CGFloat = 2
    }

    internal enum Elevation {
        static let level0: CGFloat = 0
        static let level100: CGFloat = 2
        static let level200: CGFloat = 6
        static let level300: CGFloat = 12
    }

    internal enum IconSize {
        static let size100: CGFloat = 16
        static let size200: CGFloat = 20
        static let size300: CGFloat = 24
        static let size400: CGFloat = 32
        static let size500: CGFloat = 48
    }

    internal enum Opacity {
        static let disabled: Double = 0.38
        static let scrim: Double = 0.50
        static let pressedOverlay: Double = 0.12
        static let subtleContainer: Double = 0.16
    }

    internal enum Typography {
        static let size100: CGFloat = 12
        static let size150: CGFloat = 13
        static let size200: CGFloat = 14
        static let size250: CGFloat = 15
        static let size300: CGFloat = 16
        static let size350: CGFloat = 18
        static let size400: CGFloat = 20
        static let size500: CGFloat = 24
        static let size600: CGFloat = 28
        static let size700: CGFloat = 36

        static let lineHeight100: CGFloat = 16
        static let lineHeight150: CGFloat = 18
        static let lineHeight200: CGFloat = 20
        static let lineHeight250: CGFloat = 22
        static let lineHeight300: CGFloat = 24
        static let lineHeight400: CGFloat = 26
        static let lineHeight500: CGFloat = 30
        static let lineHeight600: CGFloat = 34
        static let lineHeight700: CGFloat = 44

        static let trackingTightLg: CGFloat = -0.5
        static let trackingTightMd: CGFloat = -0.25
        static let trackingTightSm: CGFloat = -0.1
        static let trackingZero: CGFloat = 0
        static let trackingWideSm: CGFloat = 0.1
        static let trackingWideMd: CGFloat = 0.4
    }

    internal enum Motion {
        static let durationFastSec: Double = 0.10
        static let durationExitSec: Double = 0.18
        static let durationEnterSec: Double = 0.28
        static let durationSheetSec: Double = 0.32
    }
}
