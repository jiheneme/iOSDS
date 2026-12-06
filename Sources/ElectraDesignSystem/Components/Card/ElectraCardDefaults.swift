import SwiftUI

public enum ElectraCardVariant: Sendable, Equatable {
    case outlined
    case elevated
}

public struct ElectraCardColors: Sendable, Equatable {
    public let containerColor: Color
    public let contentColor: Color
    public let borderColor: Color

    public init(
        containerColor: Color,
        contentColor: Color,
        borderColor: Color
    ) {
        self.containerColor = containerColor
        self.contentColor = contentColor
        self.borderColor = borderColor
    }
}

public enum ElectraCardDefaults {
    public static func colors(
        theme: ElectraThemeValues,
        variant: ElectraCardVariant = .outlined,
        selected: Bool = false,
        containerColor: Color? = nil,
        contentColor: Color? = nil,
        borderColor: Color? = nil
    ) -> ElectraCardColors {
        let tokens = theme.components.card
        let defaultContainer: Color = if selected {
            tokens.backgroundSelected
        } else if variant == .elevated {
            tokens.backgroundElevated
        } else {
            tokens.background
        }
        let defaultBorder = selected ? tokens.borderSelected : tokens.borderDefault
        return ElectraCardColors(
            containerColor: containerColor ?? defaultContainer,
            contentColor: contentColor ?? theme.colors.content.primary,
            borderColor: borderColor ?? defaultBorder
        )
    }

    public static func contentPadding(theme: ElectraThemeValues) -> EdgeInsets {
        let padding = theme.components.card.padding
        return EdgeInsets(
            top: padding,
            leading: padding,
            bottom: padding,
            trailing: padding
        )
    }
}
