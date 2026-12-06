import SwiftUI

public struct ElectraTextStyle: Sendable, Equatable {
    public let size: CGFloat
    public let lineHeight: CGFloat
    public let weight: Font.Weight
    public let tracking: CGFloat
    public let design: Font.Design
    public let isTabularNumbers: Bool

    public var font: Font {
        let base = Font.system(size: size, weight: weight, design: design)
        return isTabularNumbers ? base.monospacedDigit() : base
    }

    public var lineSpacing: CGFloat {
        max(0, lineHeight - size)
    }
}

public extension View {
    func electraTextStyle(_ style: ElectraTextStyle) -> some View {
        self
            .font(style.font)
            .tracking(style.tracking)
            .lineSpacing(style.lineSpacing)
    }
}

/// Semantic typography hierarchy matching Electra Mobile Design System.
/// Supports Dynamic Type scaling via SwiftUI system metrics and tabular numerals on prices/metrics.
public struct ElectraTypography: Sendable, Equatable {
    public let display: ElectraTextStyle
    public let headingLarge: ElectraTextStyle
    public let headingMedium: ElectraTextStyle
    public let headingSmall: ElectraTextStyle
    public let bodyLarge: ElectraTextStyle
    public let bodyMedium: ElectraTextStyle
    public let bodySmall: ElectraTextStyle
    public let labelLarge: ElectraTextStyle
    public let label: ElectraTextStyle
    public let caption: ElectraTextStyle
    public let price: ElectraTextStyle
    public let metric: ElectraTextStyle
    public let mono: ElectraTextStyle
}

internal func defaultElectraTypography() -> ElectraTypography {
    ElectraTypography(
        display: ElectraTextStyle(
            size: ElectraPrimitives.Typography.size700,
            lineHeight: ElectraPrimitives.Typography.lineHeight700,
            weight: .bold,
            tracking: ElectraPrimitives.Typography.trackingTightLg,
            design: .default,
            isTabularNumbers: false
        ),
        headingLarge: ElectraTextStyle(
            size: ElectraPrimitives.Typography.size500,
            lineHeight: ElectraPrimitives.Typography.lineHeight500,
            weight: .bold,
            tracking: ElectraPrimitives.Typography.trackingTightMd,
            design: .default,
            isTabularNumbers: false
        ),
        headingMedium: ElectraTextStyle(
            size: ElectraPrimitives.Typography.size400,
            lineHeight: ElectraPrimitives.Typography.lineHeight400,
            weight: .bold,
            tracking: ElectraPrimitives.Typography.trackingTightSm,
            design: .default,
            isTabularNumbers: false
        ),
        headingSmall: ElectraTextStyle(
            size: ElectraPrimitives.Typography.size350,
            lineHeight: ElectraPrimitives.Typography.lineHeight300,
            weight: .semibold,
            tracking: ElectraPrimitives.Typography.trackingZero,
            design: .default,
            isTabularNumbers: false
        ),
        bodyLarge: ElectraTextStyle(
            size: ElectraPrimitives.Typography.size300,
            lineHeight: ElectraPrimitives.Typography.lineHeight300,
            weight: .medium,
            tracking: ElectraPrimitives.Typography.trackingZero,
            design: .default,
            isTabularNumbers: false
        ),
        bodyMedium: ElectraTextStyle(
            size: ElectraPrimitives.Typography.size250,
            lineHeight: ElectraPrimitives.Typography.lineHeight250,
            weight: .regular,
            tracking: ElectraPrimitives.Typography.trackingZero,
            design: .default,
            isTabularNumbers: false
        ),
        bodySmall: ElectraTextStyle(
            size: ElectraPrimitives.Typography.size150,
            lineHeight: ElectraPrimitives.Typography.lineHeight150,
            weight: .regular,
            tracking: ElectraPrimitives.Typography.trackingWideSm,
            design: .default,
            isTabularNumbers: false
        ),
        labelLarge: ElectraTextStyle(
            size: ElectraPrimitives.Typography.size300,
            lineHeight: ElectraPrimitives.Typography.lineHeight200,
            weight: .semibold,
            tracking: ElectraPrimitives.Typography.trackingZero,
            design: .default,
            isTabularNumbers: false
        ),
        label: ElectraTextStyle(
            size: ElectraPrimitives.Typography.size200,
            lineHeight: ElectraPrimitives.Typography.lineHeight150,
            weight: .medium,
            tracking: ElectraPrimitives.Typography.trackingWideSm,
            design: .default,
            isTabularNumbers: false
        ),
        caption: ElectraTextStyle(
            size: ElectraPrimitives.Typography.size100,
            lineHeight: ElectraPrimitives.Typography.lineHeight100,
            weight: .semibold,
            tracking: ElectraPrimitives.Typography.trackingWideMd,
            design: .default,
            isTabularNumbers: false
        ),
        price: ElectraTextStyle(
            size: ElectraPrimitives.Typography.size300,
            lineHeight: ElectraPrimitives.Typography.lineHeight200,
            weight: .bold,
            tracking: ElectraPrimitives.Typography.trackingZero,
            design: .default,
            isTabularNumbers: true
        ),
        metric: ElectraTextStyle(
            size: ElectraPrimitives.Typography.size600,
            lineHeight: ElectraPrimitives.Typography.lineHeight600,
            weight: .bold,
            tracking: ElectraPrimitives.Typography.trackingTightMd,
            design: .default,
            isTabularNumbers: true
        ),
        mono: ElectraTextStyle(
            size: ElectraPrimitives.Typography.size150,
            lineHeight: ElectraPrimitives.Typography.lineHeight150,
            weight: .medium,
            tracking: ElectraPrimitives.Typography.trackingZero,
            design: .monospaced,
            isTabularNumbers: true
        )
    )
}
