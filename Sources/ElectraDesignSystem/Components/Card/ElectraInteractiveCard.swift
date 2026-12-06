import SwiftUI

public struct ElectraInteractiveCard<Content: View>: View {
    @Environment(\.electraTheme) private var theme

    private let selected: Bool
    private let enabled: Bool
    private let colorsOverride: ElectraCardColors?
    private let shapeOverride: ElectraShape?
    private let borderWidthOverride: CGFloat?
    private let elevationOverride: CGFloat?
    private let contentPaddingOverride: EdgeInsets?
    private let onClick: () -> Void
    private let content: () -> Content

    public init(
        selected: Bool = false,
        enabled: Bool = true,
        colors: ElectraCardColors? = nil,
        shape: ElectraShape? = nil,
        borderWidth: CGFloat? = nil,
        elevation: CGFloat? = nil,
        contentPadding: EdgeInsets? = nil,
        onClick: @escaping () -> Void,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.selected = selected
        self.enabled = enabled
        self.colorsOverride = colors
        self.shapeOverride = shape
        self.borderWidthOverride = borderWidth
        self.elevationOverride = elevation
        self.contentPaddingOverride = contentPadding
        self.onClick = onClick
        self.content = content
    }

    public var body: some View {
        let tokens = theme.components.card
        let resolvedColors = colorsOverride ?? ElectraCardDefaults.colors(theme: theme, selected: selected)
        let resolvedShape = shapeOverride ?? tokens.shape
        let resolvedBorderWidth = borderWidthOverride ?? (
            selected ? tokens.selectedBorderWidth : tokens.borderWidth
        )
        let resolvedElevation = elevationOverride ?? tokens.elevation
        let resolvedPadding = contentPaddingOverride ?? ElectraCardDefaults.contentPadding(theme: theme)

        let containerColor = enabled ? resolvedColors.containerColor : theme.colors.background.surfaceLow
        let contentColor = enabled ? resolvedColors.contentColor : theme.colors.content.disabled
        let borderColor = enabled ? resolvedColors.borderColor : theme.colors.border.disabled

        Button(action: onClick) {
            VStack(alignment: .leading, spacing: theme.spacing.none) {
                content()
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .foregroundStyle(contentColor)
            .padding(resolvedPadding)
            .background(containerColor, in: resolvedShape)
            .overlay {
                if borderColor != .clear {
                    resolvedShape.stroke(borderColor, lineWidth: resolvedBorderWidth)
                }
            }
            .shadow(
                color: resolvedElevation > theme.elevation.none ? theme.colors.scrim : .clear,
                radius: resolvedElevation,
                x: theme.elevation.none,
                y: resolvedElevation
            )
            .animation(theme.motion.feedbackAnimation, value: selected)
        }
        .buttonStyle(.plain)
        .disabled(!enabled)
        .accessibilityAddTraits(selected ? [.isButton, .isSelected] : .isButton)
    }
}
