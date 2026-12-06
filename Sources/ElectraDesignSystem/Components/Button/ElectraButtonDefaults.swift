import SwiftUI

public enum ElectraButtonVariant: Sendable, Equatable {
    case primary
    case secondary
    case tertiary
    case destructive
}

public enum ElectraButtonSize: Sendable, Equatable {
    case `default`
    case compact
}

public struct ElectraButtonColors: Sendable, Equatable {
    public let containerColor: Color
    public let contentColor: Color
    public let disabledContainerColor: Color
    public let disabledContentColor: Color
    public let borderColor: Color
    public let disabledBorderColor: Color

    public init(
        containerColor: Color,
        contentColor: Color,
        disabledContainerColor: Color,
        disabledContentColor: Color,
        borderColor: Color,
        disabledBorderColor: Color
    ) {
        self.containerColor = containerColor
        self.contentColor = contentColor
        self.disabledContainerColor = disabledContainerColor
        self.disabledContentColor = disabledContentColor
        self.borderColor = borderColor
        self.disabledBorderColor = disabledBorderColor
    }
}

/// Static factory that resolves default colors, typography, and padding for `ElectraButton` from the active `ElectraThemeValues`.
/// Feature screens can use it to override individual styling properties with semantic tokens while keeping all other defaults intact.
public enum ElectraButtonDefaults {
    public static func colors(
        theme: ElectraThemeValues,
        variant: ElectraButtonVariant = .primary,
        containerColor: Color? = nil,
        contentColor: Color? = nil,
        disabledContainerColor: Color? = nil,
        disabledContentColor: Color? = nil,
        borderColor: Color? = nil,
        disabledBorderColor: Color? = nil
    ) -> ElectraButtonColors {
        let tokens = theme.components.button
        let stateTokens: ElectraButtonStateTokens = switch variant {
        case .primary: tokens.primary
        case .secondary: tokens.secondary
        case .tertiary: tokens.tertiary
        case .destructive: tokens.destructive
        }
        return ElectraButtonColors(
            containerColor: containerColor ?? stateTokens.backgroundDefault,
            contentColor: contentColor ?? stateTokens.contentDefault,
            disabledContainerColor: disabledContainerColor ?? stateTokens.backgroundDisabled,
            disabledContentColor: disabledContentColor ?? stateTokens.contentDisabled,
            borderColor: borderColor ?? stateTokens.borderDefault,
            disabledBorderColor: disabledBorderColor ?? stateTokens.borderDisabled
        )
    }

    public static func textStyle(
        theme: ElectraThemeValues,
        size: ElectraButtonSize = .default
    ) -> ElectraTextStyle {
        size == .default ? theme.typography.labelLarge : theme.typography.label
    }

    public static func contentPadding(
        theme: ElectraThemeValues,
        size: ElectraButtonSize = .default
    ) -> EdgeInsets {
        size == .default ? theme.components.button.contentPadding : theme.components.button.compactPadding
    }
}
