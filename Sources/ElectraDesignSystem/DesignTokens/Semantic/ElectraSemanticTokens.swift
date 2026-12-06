import SwiftUI

public struct ElectraBackgroundColors: Sendable, Equatable {
    public let canvas: Color
    public let surface: Color
    public let surfaceLow: Color
    public let surfaceElevated: Color
    public let surfaceHigh: Color
    public let inverse: Color
}

public struct ElectraContentColors: Sendable, Equatable {
    public let primary: Color
    public let secondary: Color
    public let disabled: Color
    public let inverse: Color
    public let onPrimary: Color
}

public struct ElectraActionColors: Sendable, Equatable {
    public let primary: Color
    public let primaryContainer: Color
    public let onPrimaryContainer: Color
    public let secondary: Color
    public let secondaryContainer: Color
    public let onSecondaryContainer: Color
    public let destructive: Color
    public let onDestructive: Color
    public let disabledContainer: Color
}

public struct ElectraBorderColors: Sendable, Equatable {
    public let `default`: Color
    public let strong: Color
    public let focused: Color
    public let disabled: Color
    public let error: Color
}

public struct ElectraFeedbackColors: Sendable, Equatable {
    public let success: Color
    public let onSuccess: Color
    public let successContainer: Color
    public let warning: Color
    public let onWarning: Color
    public let warningContainer: Color
    public let error: Color
    public let onError: Color
    public let errorContainer: Color
    public let onErrorContainer: Color
    public let info: Color
    public let onInfo: Color
    public let infoContainer: Color
}

public struct ElectraSelectionColors: Sendable, Equatable {
    public let active: Color
    public let onActive: Color
    public let inactive: Color
    public let onInactive: Color
}

public struct ElectraAccentColors: Sendable, Equatable {
    public let highlight: Color
    public let onHighlight: Color
    public let brandSecondary: Color
}

/// Generic semantic color roles resolved by the active `ElectraTheme`.
/// Named strictly by purpose, never by hue, screen, or business domain.
public struct ElectraColors: Sendable, Equatable {
    public let isDark: Bool
    public let background: ElectraBackgroundColors
    public let content: ElectraContentColors
    public let action: ElectraActionColors
    public let border: ElectraBorderColors
    public let feedback: ElectraFeedbackColors
    public let selection: ElectraSelectionColors
    public let accent: ElectraAccentColors
    public let scrim: Color
}

internal func electraLightColors() -> ElectraColors {
    ElectraColors(
        isDark: false,
        background: ElectraBackgroundColors(
            canvas: ElectraPrimitives.Colors.neutral50.color,
            surface: ElectraPrimitives.Colors.neutral0.color,
            surfaceLow: ElectraPrimitives.Colors.neutral50.color,
            surfaceElevated: ElectraPrimitives.Colors.neutral100.color,
            surfaceHigh: ElectraPrimitives.Colors.neutral200.color,
            inverse: ElectraPrimitives.Colors.neutral900.color
        ),
        content: ElectraContentColors(
            primary: ElectraPrimitives.Colors.brandTeal900.color,
            secondary: ElectraPrimitives.Colors.neutral500.color,
            disabled: ElectraPrimitives.Colors.neutral600.color,
            inverse: ElectraPrimitives.Colors.neutral0.color,
            onPrimary: ElectraPrimitives.Colors.neutral0.color
        ),
        action: ElectraActionColors(
            primary: ElectraPrimitives.Colors.brandTeal700.color,
            primaryContainer: ElectraPrimitives.Colors.brandTeal100.color,
            onPrimaryContainer: ElectraPrimitives.Colors.brandTeal900.color,
            secondary: ElectraPrimitives.Colors.brandTeal900.color,
            secondaryContainer: ElectraPrimitives.Colors.brandTeal50.color,
            onSecondaryContainer: ElectraPrimitives.Colors.brandTeal900.color,
            destructive: ElectraPrimitives.Colors.red600.color,
            onDestructive: ElectraPrimitives.Colors.neutral0.color,
            disabledContainer: ElectraPrimitives.Colors.brandTeal200.color
        ),
        border: ElectraBorderColors(
            default: ElectraPrimitives.Colors.neutral200.color,
            strong: ElectraPrimitives.Colors.neutral400.color,
            focused: ElectraPrimitives.Colors.brandTeal700.color,
            disabled: ElectraPrimitives.Colors.brandTeal200.color,
            error: ElectraPrimitives.Colors.red600.color
        ),
        feedback: ElectraFeedbackColors(
            success: ElectraPrimitives.Colors.green700.color,
            onSuccess: ElectraPrimitives.Colors.neutral0.color,
            successContainer: ElectraPrimitives.Colors.green100.color,
            warning: ElectraPrimitives.Colors.amber700.color,
            onWarning: ElectraPrimitives.Colors.neutral0.color,
            warningContainer: ElectraPrimitives.Colors.amber100.color,
            error: ElectraPrimitives.Colors.red600.color,
            onError: ElectraPrimitives.Colors.neutral0.color,
            errorContainer: ElectraPrimitives.Colors.red100.color,
            onErrorContainer: ElectraPrimitives.Colors.red900.color,
            info: ElectraPrimitives.Colors.brandTeal700.color,
            onInfo: ElectraPrimitives.Colors.neutral0.color,
            infoContainer: ElectraPrimitives.Colors.brandTeal100.color
        ),
        selection: ElectraSelectionColors(
            active: ElectraPrimitives.Colors.brandTeal100.color,
            onActive: ElectraPrimitives.Colors.brandTeal900.color,
            inactive: ElectraPrimitives.Colors.neutral50.color,
            onInactive: ElectraPrimitives.Colors.brandTeal900.color
        ),
        accent: ElectraAccentColors(
            highlight: ElectraPrimitives.Colors.accentMint400.color,
            onHighlight: ElectraPrimitives.Colors.accentMint950.color,
            brandSecondary: ElectraPrimitives.Colors.brandTeal500.color
        ),
        scrim: ElectraPrimitives.Colors.brandTeal900.color.opacity(ElectraPrimitives.Opacity.scrim)
    )
}

internal func electraDarkColors() -> ElectraColors {
    ElectraColors(
        isDark: true,
        background: ElectraBackgroundColors(
            canvas: ElectraPrimitives.Colors.darkNeutral950.color,
            surface: ElectraPrimitives.Colors.darkNeutral900.color,
            surfaceLow: ElectraPrimitives.Colors.darkNeutral850.color,
            surfaceElevated: ElectraPrimitives.Colors.darkNeutral750.color,
            surfaceHigh: ElectraPrimitives.Colors.darkNeutral700.color,
            inverse: ElectraPrimitives.Colors.darkNeutral100.color
        ),
        content: ElectraContentColors(
            primary: ElectraPrimitives.Colors.darkNeutral100.color,
            secondary: ElectraPrimitives.Colors.darkNeutral300.color,
            disabled: ElectraPrimitives.Colors.darkNeutral400.color,
            inverse: ElectraPrimitives.Colors.brandTeal900.color,
            onPrimary: ElectraPrimitives.Colors.skyTeal900.color
        ),
        action: ElectraActionColors(
            primary: ElectraPrimitives.Colors.skyTeal300.color,
            primaryContainer: ElectraPrimitives.Colors.skyTeal800.color,
            onPrimaryContainer: ElectraPrimitives.Colors.skyTeal100.color,
            secondary: ElectraPrimitives.Colors.skyTeal200.color,
            secondaryContainer: ElectraPrimitives.Colors.darkNeutral800.color,
            onSecondaryContainer: ElectraPrimitives.Colors.skyTeal150.color,
            destructive: ElectraPrimitives.Colors.red200.color,
            onDestructive: ElectraPrimitives.Colors.red950.color,
            disabledContainer: ElectraPrimitives.Colors.darkNeutral650.color
        ),
        border: ElectraBorderColors(
            default: ElectraPrimitives.Colors.darkNeutral600.color,
            strong: ElectraPrimitives.Colors.neutral500.color,
            focused: ElectraPrimitives.Colors.skyTeal300.color,
            disabled: ElectraPrimitives.Colors.darkNeutral650.color,
            error: ElectraPrimitives.Colors.red200.color
        ),
        feedback: ElectraFeedbackColors(
            success: ElectraPrimitives.Colors.accentMint400.color,
            onSuccess: ElectraPrimitives.Colors.accentMint950.color,
            successContainer: ElectraPrimitives.Colors.skyTeal800.color,
            warning: ElectraPrimitives.Colors.accentOrange500.color,
            onWarning: ElectraPrimitives.Colors.accentMint950.color,
            warningContainer: ElectraPrimitives.Colors.darkNeutral750.color,
            error: ElectraPrimitives.Colors.red200.color,
            onError: ElectraPrimitives.Colors.red950.color,
            errorContainer: ElectraPrimitives.Colors.red900.color,
            onErrorContainer: ElectraPrimitives.Colors.red100.color,
            info: ElectraPrimitives.Colors.skyTeal300.color,
            onInfo: ElectraPrimitives.Colors.skyTeal900.color,
            infoContainer: ElectraPrimitives.Colors.skyTeal800.color
        ),
        selection: ElectraSelectionColors(
            active: ElectraPrimitives.Colors.skyTeal800.color,
            onActive: ElectraPrimitives.Colors.skyTeal100.color,
            inactive: ElectraPrimitives.Colors.darkNeutral750.color,
            onInactive: ElectraPrimitives.Colors.darkNeutral100.color
        ),
        accent: ElectraAccentColors(
            highlight: ElectraPrimitives.Colors.accentMint400.color,
            onHighlight: ElectraPrimitives.Colors.accentMint950.color,
            brandSecondary: ElectraPrimitives.Colors.brandTeal500.color
        ),
        scrim: ElectraPrimitives.Colors.darkNeutral950.color.opacity(ElectraPrimitives.Opacity.scrim)
    )
}
