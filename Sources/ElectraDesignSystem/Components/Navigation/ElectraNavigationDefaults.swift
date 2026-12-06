import SwiftUI

public struct ElectraNavDestination<Route: Equatable>: Equatable {
    public let route: Route
    public let label: String
    public let systemImage: String
    public let selectedSystemImage: String

    public init(
        route: Route,
        label: String,
        systemImage: String,
        selectedSystemImage: String? = nil
    ) {
        self.route = route
        self.label = label
        self.systemImage = systemImage
        self.selectedSystemImage = selectedSystemImage ?? systemImage
    }
}

extension ElectraNavDestination: Sendable where Route: Sendable {}

public struct ElectraNavigationColors: Sendable, Equatable {
    public let containerColor: Color
    public let contentColor: Color
    public let borderColor: Color
    public let activeIndicatorColor: Color
    public let activeContentColor: Color
    public let inactiveContentColor: Color

    public init(
        containerColor: Color,
        contentColor: Color,
        borderColor: Color,
        activeIndicatorColor: Color,
        activeContentColor: Color,
        inactiveContentColor: Color
    ) {
        self.containerColor = containerColor
        self.contentColor = contentColor
        self.borderColor = borderColor
        self.activeIndicatorColor = activeIndicatorColor
        self.activeContentColor = activeContentColor
        self.inactiveContentColor = inactiveContentColor
    }
}

public enum ElectraNavigationDefaults {
    public static func colors(
        theme: ElectraThemeValues,
        containerColor: Color? = nil,
        contentColor: Color? = nil,
        borderColor: Color? = nil,
        activeIndicatorColor: Color? = nil,
        activeContentColor: Color? = nil,
        inactiveContentColor: Color? = nil
    ) -> ElectraNavigationColors {
        let tokens = theme.components.navigation
        return ElectraNavigationColors(
            containerColor: containerColor ?? tokens.barBackground,
            contentColor: contentColor ?? tokens.barContent,
            borderColor: borderColor ?? tokens.barBorder,
            activeIndicatorColor: activeIndicatorColor ?? tokens.activeIndicator,
            activeContentColor: activeContentColor ?? tokens.activeContent,
            inactiveContentColor: inactiveContentColor ?? tokens.inactiveContent
        )
    }
}
