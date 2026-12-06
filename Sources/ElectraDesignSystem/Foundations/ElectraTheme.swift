import SwiftUI

/// Complete resolved theme values exposed via SwiftUI `@Environment(\.electraTheme)`.
public struct ElectraThemeValues: Sendable, Equatable {
    public let colors: ElectraColors
    public let typography: ElectraTypography
    public let spacing: ElectraSpacing
    public let shapes: ElectraShapes
    public let elevation: ElectraElevation
    public let iconography: ElectraIconography
    public let motion: ElectraMotion
    public let components: ElectraComponentTokens

    public static func make(
        darkTheme: Bool = false,
        reducedMotion: Bool = false
    ) -> ElectraThemeValues {
        let colors = darkTheme ? electraDarkColors() : electraLightColors()
        let typography = defaultElectraTypography()
        let spacing = defaultElectraSpacing()
        let shapes = defaultElectraShapes()
        let elevation = defaultElectraElevation()
        let iconography = defaultElectraIconography()
        let motion = defaultElectraMotion(reducedMotion: reducedMotion)
        let components = createElectraComponentTokens(
            colors: colors,
            spacing: spacing,
            shapes: shapes,
            elevation: elevation,
            iconography: iconography
        )
        return ElectraThemeValues(
            colors: colors,
            typography: typography,
            spacing: spacing,
            shapes: shapes,
            elevation: elevation,
            iconography: iconography,
            motion: motion,
            components: components
        )
    }
}

private struct ElectraThemeEnvironmentKey: EnvironmentKey {
    static let defaultValue: ElectraThemeValues = ElectraThemeValues.make()
}

public extension EnvironmentValues {
    var electraTheme: ElectraThemeValues {
        get { self[ElectraThemeEnvironmentKey.self] }
        set { self[ElectraThemeEnvironmentKey.self] = newValue }
    }
}

/// Root theme container for Electra SwiftUI applications (DESIGN.md §3).
/// Automatically adapts to system `colorScheme` and `accessibilityReduceMotion` unless overridden.
public struct ElectraTheme<Content: View>: View {
    @Environment(\.colorScheme) private var systemColorScheme
    @Environment(\.accessibilityReduceMotion) private var systemReduceMotion

    private let darkTheme: Bool?
    private let reducedMotion: Bool?
    private let content: () -> Content

    public init(
        darkTheme: Bool? = nil,
        reducedMotion: Bool? = nil,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.darkTheme = darkTheme
        self.reducedMotion = reducedMotion
        self.content = content
    }

    public var body: some View {
        let resolvedDark = darkTheme ?? (systemColorScheme == .dark)
        let resolvedReducedMotion = reducedMotion ?? systemReduceMotion
        let theme = ElectraThemeValues.make(
            darkTheme: resolvedDark,
            reducedMotion: resolvedReducedMotion
        )

        content()
            .environment(\.electraTheme, theme)
            .preferredColorScheme(darkTheme.map { $0 ? .dark : .light })
            .tint(theme.colors.action.primary)
    }
}
